#!/usr/bin/env python3.11
"""Qwen3 in lowbit's arithmetic, the executable form of lowbit/NUMERICS.md (lowbit L1).

One token at a time, the way generation runs and the way a transcript is replayed. Every sum
is either an exact integer (any order gives the same answer) or a float64 sum in a written
order; every transcendental is Rail's fixed-point integer algorithm (fixed.py). What is left
to choose, and what L1 measures, is the activation rule: how a float vector becomes the small
integers a 4-bit weight multiplies.

    rule "f64"    no activation quantization; float64 dot products (BLAS order). A precision
                  ceiling to measure the others against, not a spec path.
    rule "row8"   one power-of-two scale per vector, int8 codes
    rule "blk8"   one power-of-two scale per block of 64 (the weight group), int8 codes
    rule "blk16"  the same with int16 codes (still exact: 64 * 15 * 32767 < 2^26)

Integer group sums are computed with float32 BLAS on integer-valued arrays: every partial sum
of an int8 rule is an integer below 2^24 (64 * 15 * 127 = 121,920), so float32 holds each one
exactly and the order cannot matter. That is lowbit's own argument, used here for speed.
"""
import math
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
import fixed
from st import Checkpoint

TURN_BITS = 44   # RoPE frequencies as fractions of a turn, 44 fractional bits (NUMERICS.md, R1)


def seqsum(a, axis=-1):
    """A float64 sum left to right along axis: the written order (numpy's sum is pairwise)."""
    return np.add.accumulate(a, axis=axis).take(-1, axis=axis)


def pow2_scale(amax, levels):
    """The smallest power of two e with amax / 2^e <= levels; 2^e, exactly. amax 0 gives 1."""
    m, ex = np.frexp(np.where(amax > 0, amax / levels, 1.0))   # amax/levels = m * 2^ex, m in [0.5, 1)
    ex = np.where(m == 0.5, ex - 1, ex)                       # an exact power of two needs no extra bit
    return np.ldexp(1.0, ex)


def round_away(x):
    """Round to the nearest integer, ties away from zero: ARM's fcvtas, exactly.

    Until 2026-11-04 this was floor(x + 0.5) for x >= 0, which rounds 0.5 - 2^-54 up to 1 (the add
    itself rounds); a tie is now tested exactly, since x - trunc(x) is exact in binary floating point."""
    r = np.rint(x)                           # nearest, ties to even
    t = np.trunc(x)
    return np.where(np.abs(x - t) == 0.5, t + np.sign(x), r)


class QLinear:
    """An MLX affine 4-bit matrix: w = scale * q + bias per group."""

    def __init__(self, ck, prefix):
        codes, self.scales, self.biases, self.group = ck.quantized(prefix)
        self.out, self.k = codes.shape
        self.groups = self.k // self.group
        # [groups, group, out] float32 so each group's sum is one BLAS matvec
        self.codes = np.ascontiguousarray(codes.reshape(self.out, self.groups, self.group)
                                          .transpose(1, 2, 0).astype(np.float32))
        self.sT = np.ascontiguousarray(self.scales.T)   # [groups, out]
        self.bT = np.ascontiguousarray(self.biases.T)

    def dequant_row(self, r):
        q = np.empty(self.k)
        for g in range(self.groups):
            q[g * self.group:(g + 1) * self.group] = self.codes[g, :, r]
        return self.scales[r].repeat(self.group) * q + self.biases[r].repeat(self.group)

    def __call__(self, x, rule):
        xb = x.reshape(self.groups, self.group)
        if rule == "f64":
            acc = np.zeros(self.out)
            for g in range(self.groups):
                s = xb[g].astype(np.float64) @ self.codes[g].astype(np.float64)
                acc = acc + (self.sT[g] * s + self.bT[g] * seqsum(xb[g]))
            return acc
        levels = 127 if rule.endswith("8") else 32767
        if rule.startswith("row"):
            a = np.full(self.groups, pow2_scale(np.abs(x).max(), levels))
        else:
            a = pow2_scale(np.abs(xb).max(axis=1), levels)
        xq = np.clip(round_away(xb / a[:, None]), -levels, levels)    # exact: a is a power of two
        acc = np.zeros(self.out)
        for g in range(self.groups):                                   # groups in order (R3)
            gsum = (xq[g].astype(np.float32) @ self.codes[g]).astype(np.float64)   # exact integers
            xsum = xq[g].sum()                                          # exact integer
            acc = acc + a[g] * (self.sT[g] * gsum + self.bT[g] * xsum)
        return acc


def rmsnorm(x, w, eps):
    ss = seqsum(x * x)[..., None]
    return x / np.sqrt(ss / x.shape[-1] + eps) * w


def rope_turns(head_dim, theta):
    """Each pair's frequency as an integer fraction of a turn: round(2^44 * theta^(-2i/d) / 2pi).

    Computed once from exact rationals and decimal arithmetic at 50 digits; NUMERICS.md lists the
    integers, so an implementation needs no transcendental at run time."""
    from decimal import Decimal, getcontext
    getcontext().prec = 50
    two_pi = Decimal("6.2831853071795864769252867665590057683943387987502")
    out = []
    for i in range(head_dim // 2):
        f = (Decimal(theta).ln() * Decimal(-2 * i) / Decimal(head_dim)).exp()
        out.append(int((f / two_pi * (1 << TURN_BITS)).to_integral_value()))
    return np.array(out, dtype=np.int64)


def rope_sincos(pos, turns):
    """(sin, cos) for every pair at a position, from integers only: the turn fraction of
    pos * frequency, as a 24-bit angle in [0, 2pi), through Rail's fx_sin and fx_cos."""
    frac = (np.int64(pos) * turns) & ((1 << TURN_BITS) - 1)          # pos * f mod 1 turn, exact
    # floor(frac * 2pi*2^24 / 2^44) without the 2^70 product: frac = hi * 2^22 + lo, and
    # floor((hi*T + floor(lo*T / 2^22)) / 2^22) is the same floor (nested floors over integers)
    hi, lo = frac >> 22, frac & ((1 << 22) - 1)
    angle = (hi * fixed.TWO_PI + ((lo * fixed.TWO_PI) >> 22)) >> 22   # in [0, 2pi * 2^24)
    s, c = fixed.sincos_fx(angle)
    return fixed.back(s), fixed.back(c)


def rope(x, sin, cos):
    """Rotate-half pairs (i, i + d/2), as mlx_lm's traditional=False rope."""
    h = x.shape[-1] // 2
    x1, x2 = x[..., :h], x[..., h:]
    return np.concatenate([x1 * cos - x2 * sin, x2 * cos + x1 * sin], axis=-1)


def silu(x):
    e = fixed.back(fixed.exp_fx(fixed.quant(-x)))
    return x / (1.0 + e)


class Qwen3:
    def __init__(self, snapshot, rule="blk8"):
        self.ck = ck = Checkpoint(snapshot)
        c = ck.config
        self.rule = rule
        self.eps = c["rms_norm_eps"]
        self.nh, self.nkv, self.hd = c["num_attention_heads"], c["num_key_value_heads"], c["head_dim"]
        self.embed = QLinear(ck, "model.embed_tokens")
        self.layers = []
        for i in range(c["num_hidden_layers"]):
            p = f"model.layers.{i}."
            self.layers.append({
                "in_norm": ck.vector(p + "input_layernorm.weight"),
                "post_norm": ck.vector(p + "post_attention_layernorm.weight"),
                "q_norm": ck.vector(p + "self_attn.q_norm.weight"),
                "k_norm": ck.vector(p + "self_attn.k_norm.weight"),
                **{n: QLinear(ck, p + m) for n, m in (
                    ("q", "self_attn.q_proj"), ("k", "self_attn.k_proj"), ("v", "self_attn.v_proj"),
                    ("o", "self_attn.o_proj"), ("gate", "mlp.gate_proj"), ("up", "mlp.up_proj"),
                    ("down", "mlp.down_proj"))},
            })
        self.norm = ck.vector("model.norm.weight")
        self.turns = rope_turns(self.hd, c["rope_theta"])
        self.scale = 1.0 / math.sqrt(self.hd)    # a float64 constant, the same everywhere
        self.reset()

    def reset(self):
        self.pos = 0
        self.kcache = [[] for _ in self.layers]
        self.vcache = [[] for _ in self.layers]

    def attention(self, i, L, x):
        q = L["q"](x, self.rule).reshape(self.nh, self.hd)
        k = L["k"](x, self.rule).reshape(self.nkv, self.hd)
        v = L["v"](x, self.rule).reshape(self.nkv, self.hd)
        q = rmsnorm(q, L["q_norm"], self.eps)
        k = rmsnorm(k, L["k_norm"], self.eps)
        sin, cos = rope_sincos(self.pos, self.turns)
        q, k = rope(q, sin, cos), rope(k, sin, cos)
        self.kcache[i].append(k.astype(np.float32))               # the cache holds float32 (R6)
        self.vcache[i].append(v.astype(np.float32))
        K = np.stack(self.kcache[i]).astype(np.float64)           # [n, kv heads, hd]
        V = np.stack(self.vcache[i]).astype(np.float64)
        out = np.empty((self.nh, self.hd))
        group = self.nh // self.nkv
        for h in range(self.nh):
            kv = h // group
            s = seqsum(K[:, kv, :] * q[h]) * self.scale            # [n]
            e = fixed.exp_fx(fixed.quant(s - s.max())).astype(np.float64)   # exact integers
            out[h] = seqsum(e[:, None] * V[:, kv, :], axis=0) / e.sum()
        return L["o"](out.reshape(-1), self.rule)

    def step(self, token, trace=None):
        """One token through the model; returns the logits (float64). trace gets each layer's output."""
        x = self.embed.dequant_row(token)
        for i, L in enumerate(self.layers):
            x = x + self.attention(i, L, rmsnorm(x, L["in_norm"], self.eps))
            h = rmsnorm(x, L["post_norm"], self.eps)
            x = x + L["down"](silu(L["gate"](h, self.rule)) * L["up"](h, self.rule), self.rule)
            if trace is not None:
                trace.append(x.copy())
        self.pos += 1
        return self.embed(rmsnorm(x, self.norm, self.eps), self.rule)


def argmax_first(logits):
    """The greedy token: the highest logit, the lowest id on a tie."""
    return int(np.flatnonzero(logits == logits.max())[0])


if __name__ == "__main__":
    import glob
    snap = glob.glob(str(Path.home() / ".cache/huggingface/hub/models--mlx-community--Qwen3-0.6B-4bit/snapshots/*"))[0]
    m = Qwen3(snap, sys.argv[1] if len(sys.argv) > 1 else "blk8")
    ids = [151644, 872, 198, 9707, 151645, 198, 151644, 77091, 198]   # <|im_start|>user\nHello<|im_end|>\n<|im_start|>assistant\n
    for t in ids:
        logits = m.step(t)
    out = []
    for _ in range(8):
        t = argmax_first(logits)
        out.append(t)
        logits = m.step(t)
    print(m.rule, out)
