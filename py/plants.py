#!/usr/bin/env python3
"""plants.py: what the archive notices and what it does not, measured on archive/quick.rz.

    python3 py/plants.py <snapshot dir>          about four minutes on a laptop
    python3 py/plants.py <snapshot dir> --full   the "different arithmetic" lines only, on
                                                 archive/enwik4.rz (2,989 tokens): about an hour

Each line changes one thing in the Python reference and tries to open the archive. "refused" means a
chunk's mark failed; "opened" means the change never reached a row of logits, so the archive cannot
see it. The lines under "required" are requirements (exit 1 if one is wrong). The rest are
measurements of one archive: a longer archive gives a small error more chances to cross a rounding
boundary, so "opened" on 91 tokens is not a promise for every file.
"""
import hashlib
import subprocess
import sys
import tempfile
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import fixed  # noqa: E402
import qwen3_ref  # noqa: E402
import railz  # noqa: E402
from tok_table import load  # noqa: E402

LB = "565e21a553419f4b587433809a49df9911d21a13a00788f0c989d97e4ae5e2be"
STEP = 21     # the model step a one-step plant fires on (the row that codes token 20 of the chunk)


class Model:
    def __init__(self, snap):
        self.m, self.n = qwen3_ref.Qwen3(snap, "blk8"), 0

    def reset(self):
        self.m.reset()
        self.n = 0

    def step(self, t):
        self.n += 1
        return self.m.step(int(t))


def main():
    a = sys.argv[1:]
    full = "--full" in a
    if full:
        a.remove("--full")
    if len(a) != 1:
        print(__doc__)
        return 2
    snap = a[0]
    name = "enwik4" if full else "quick"
    blob = (HERE.parent / "archive" / f"{name}.rz").read_bytes()
    print(f"archive: archive/{name}.rz", flush=True)
    with tempfile.TemporaryDirectory() as d:
        tok = Path(d) / "table.tok"
        subprocess.run([sys.executable, "-I", str(HERE / "tok_table.py"), snap, str(tok)], check=True, stdout=subprocess.DEVNULL)
        vsha = hashlib.sha256(tok.read_bytes()).hexdigest()
        tb = load(str(tok))
    m = Model(snap)
    bad = 0

    def run(name, want=None, blob=blob, **kw):
        nonlocal bad
        try:
            railz.decompress(m, blob, tb, LB, vsha, **kw)
            got = "opened"
        except railz.Fail:
            got = "refused"
        tag = "    " if want is None else ("ok  " if got == want else "FAIL")
        bad += tag == "FAIL"
        print(f"{tag} {got:8s} {name}", flush=True)
        return got

    def ulp_row(j, i, row):
        if (j, i) != (0, 20):
            return row
        row = row.copy()
        k = int(np.argsort(row)[1000])
        row[k] = np.nextafter(row[k], np.inf)
        return row

    def arithmetic():
        print("measured, a different arithmetic everywhere:")
        for name, attr, new in (
            ("float64 sums in numpy's pairwise order, not left to right (M4, M6)", "seqsum", lambda a, axis=-1: np.sum(a, axis=axis)),
            ("activations rounded half to even, not half away (M2)", "round_away", np.rint),
            ("SiLU with the C library's exp, not the fixed-point one (M7)", "silu", lambda x: x / (1.0 + np.exp(-x))),
        ):
            old = getattr(qwen3_ref, attr)
            setattr(qwen3_ref, attr, new)
            run(name)
            setattr(qwen3_ref, attr, old)
        old = fixed.quant
        fixed.quant = lambda x: np.rint(np.asarray(x, dtype=np.float64) * 16777216.0).astype(np.int64)
        run("the fixed-point conversion rounded half to even (M1)")
        fixed.quant = old

    if full:
        arithmetic()
        return 0
    print("required:")
    run("nothing changed", "opened")
    run("one logit of one row, one unit in the last place up", "refused", tamper=ulp_row)
    # the control for the row key (NUMERICS Z2): the same bytes written without the key open with the same plant
    chunk, n_tokens, _, _, streams, _ = railz.unpack(blob, LB, vsha)
    toks = railz.decode_chunk(m, streams[0], n_tokens)
    raw = b"".join(tb[t] for t in toks)
    unkeyed = railz.compress(m, toks, raw, chunk, tb, LB, vsha, keyed=False)
    run("the same plant on an archive written without the row key (the control: Z1 alone is deaf)", "opened",
        blob=unkeyed, keyed=False, tamper=ulp_row)

    def with_code(layer, name, bit):
        c = m.m.layers[layer][name].codes if layer is not None else m.m.embed.codes
        old = int(c[0][3, 5])
        c[0][3, 5] = np.float32(old ^ bit)
        where = f"layer {layer} {name}" if layer is not None else "the embedding and head"
        run(f"one 4-bit weight of {where}: {old} to {old ^ bit}", "refused")
        c[0][3, 5] = np.float32(old)

    with_code(0, "q", 1)
    with_code(27, "down", 1)
    with_code(None, None, 1)
    orig = qwen3_ref.rope

    def rope_sign(x, sin, cos):
        h = x.shape[-1] // 2
        x1, x2 = x[..., :h], x[..., h:]
        return np.concatenate([x1 * cos + x2 * sin, x2 * cos + x1 * sin], axis=-1)
    qwen3_ref.rope = rope_sign
    run("one sign in the position rotation (MODEL M5)", "refused")
    qwen3_ref.rope = orig

    arithmetic()

    print("measured, an error inside the model (one layer's MLP output, before the residual add):")

    def inside(layer, n_el, every, change, name):
        L = m.m.layers[layer]
        orig = L["down"]

        def planted(x, rule):
            y = orig(x, rule)
            if every or m.n == STEP:
                y = y.copy()
                y[:n_el] = change(y[:n_el])
            return y
        L["down"] = planted
        got = run(f"layer {layer}, {n_el} of 1024 elements, {'every step' if every else 'one step'}: {name}")
        L["down"] = orig
        return got

    up = lambda v: np.nextafter(v, np.inf)  # noqa: E731
    for layer in (0, 27):
        inside(layer, 1, False, up, "one unit in the last place")
        inside(layer, 1024, True, up, "one unit in the last place")
    for layer in (0, 27):
        for k in (40, 30, 24, 20, 16):
            if inside(layer, 1024, True, lambda v, k=k: v * (1.0 + 2.0 ** -k), f"a relative error of 2^-{k}") == "refused":
                break
    print("PASS" if not bad else "FAIL")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
