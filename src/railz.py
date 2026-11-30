#!/usr/bin/env python3.11
"""compress/NUMERICS.md in executable form: the reference the Rail encoder and decoder must match byte for byte.

A model is anything with reset() and step(token) -> float64 row of ROW logits. The coder is integer only.
Z1 frequencies, Z2 the row key, Z3 the coder, Z4 chunks, Z5 the container (see NUMERICS.md).
"""
import hashlib
import struct
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "lowbit" / "ref"))
import fixed  # noqa: E402

A = 151643            # the alphabet: token ids 0 .. A-1, the ones that are byte strings
ROW = 151936          # the logits in a row (the model's head)
BOS = 151643          # fed at position 0 of every chunk
W = 60                # coder register bits
TOP = 1 << W
HALF = TOP >> 1
QUARTER = TOP >> 2
MAGIC = b"RAILZ001"
VERSION = 1
HEADER = 8 * 7 + 32 * 3


class Fail(Exception):
    pass


def freqs(row, keyed=True):
    """Z1 and Z2: (prefix sums P[0..A], key k). P[t] = sum of f over ids below t; f_i = E_i + 1."""
    m = row.max()
    e = fixed.exp_fx(fixed.quant(row[:A] - m)).astype(np.int64)      # one IEEE subtraction, then integers
    p = np.zeros(A + 1, dtype=np.int64)
    np.cumsum(e + 1, out=p[1:])
    k = int(hashlib.sha256(row.astype("<f8").tobytes()).hexdigest()[:12], 16) % A if keyed else 0
    return p, k


def span(p, k, t):
    """Z2: the token's [c, c + f) in the order k, k+1, .., A-1, 0, .., k-1."""
    total, pk = int(p[A]), int(p[k])
    c = int(p[t]) - pk if t >= k else total - pk + int(p[t])
    return c, int(p[t + 1] - p[t]), total


def find(p, k, target):
    """Z2 inverted: the token whose span holds target."""
    total, pk = int(p[A]), int(p[k])
    x = target + pk if target < total - pk else target - (total - pk)
    return int(np.searchsorted(p, x, side="right")) - 1


class Encoder:
    def __init__(self):
        self.low, self.high, self.pending, self.bits = 0, TOP - 1, 0, []

    def _emit(self, b):
        self.bits.append(b)
        self.bits.extend([1 - b] * self.pending)
        self.pending = 0

    def code(self, c, f, total):
        r = (self.high - self.low + 1) // total
        self.high = self.low + r * (c + f) - 1
        self.low = self.low + r * c
        while True:
            if self.high < HALF:
                self._emit(0)
            elif self.low >= HALF:
                self._emit(1)
                self.low -= HALF
                self.high -= HALF
            elif self.low >= QUARTER and self.high < 3 * QUARTER:
                self.pending += 1
                self.low -= QUARTER
                self.high -= QUARTER
            else:
                return
            self.low = 2 * self.low
            self.high = 2 * self.high + 1

    def finish(self):
        self.pending += 1
        self._emit(0 if self.low < QUARTER else 1)
        bits = self.bits + [0] * (-len(self.bits) % 8)
        return bytes(sum(bits[i + j] << (7 - j) for j in range(8)) for i in range(0, len(bits), 8))


class Decoder:
    def __init__(self, data):
        self.data, self.n, self.low, self.high, self.value = data, 0, 0, TOP - 1, 0
        for _ in range(W):
            self.value = 2 * self.value + self._bit()

    def _bit(self):
        i = self.n
        self.n += 1
        return (self.data[i >> 3] >> (7 - (i & 7))) & 1 if (i >> 3) < len(self.data) else 0

    def target(self, total):
        self.r = (self.high - self.low + 1) // total
        return min((self.value - self.low) // self.r, total - 1)

    def take(self, c, f):
        self.high = self.low + self.r * (c + f) - 1
        self.low = self.low + self.r * c
        while True:
            if self.high < HALF:
                pass
            elif self.low >= HALF:
                self.low -= HALF
                self.high -= HALF
                self.value -= HALF
            elif self.low >= QUARTER and self.high < 3 * QUARTER:
                self.low -= QUARTER
                self.high -= QUARTER
                self.value -= QUARTER
            else:
                return
            self.low = 2 * self.low
            self.high = 2 * self.high + 1
            self.value = 2 * self.value + self._bit()


def encode_chunk(model, toks, keyed=True):
    """Z4: one chunk's stream. The model starts cold, is fed BOS, then every token but the last."""
    enc = Encoder()
    model.reset()
    row = model.step(BOS)
    for i, t in enumerate(toks):
        if not 0 <= t < A:
            raise Fail(f"token {t} is outside the alphabet")
        p, k = freqs(row, keyed)
        enc.code(*span(p, k, t))
        if i + 1 < len(toks):
            row = model.step(t)
    return enc.finish()


def decode_chunk(model, data, n, keyed=True, tamper=None):
    dec = Decoder(data)
    model.reset()
    row = model.step(BOS)
    out = []
    for i in range(n):
        if tamper:
            row = tamper(len(out), row)
        p, k = freqs(row, keyed)
        t = find(p, k, dec.target(int(p[A])))
        c, f, _ = span(p, k, t)
        dec.take(c, f)
        out.append(t)
        if i + 1 < n:
            row = model.step(t)
    return out


def pack(streams, marks, chunk, n_tokens, raw, model_sha, vocab_sha):
    """Z5: the container. marks: the first 4 bytes of SHA-256 of each chunk's bytes."""
    for s in streams:
        if len(s) > 65535:
            raise Fail("a chunk's stream passes 65535 bytes")
    head = MAGIC + struct.pack("<6Q", VERSION, chunk, BOS, n_tokens, len(raw), len(streams))
    head += bytes.fromhex(model_sha) + bytes.fromhex(vocab_sha) + hashlib.sha256(raw).digest()
    return head + b"".join(struct.pack("<H", len(s)) + m for s, m in zip(streams, marks)) + b"".join(streams)


def unpack(blob, model_sha, vocab_sha):
    if len(blob) < HEADER or blob[:8] != MAGIC:
        raise Fail("not a RAILZ001 archive")
    version, chunk, bos, n_tokens, n_bytes, n_chunks = struct.unpack("<6Q", blob[8:56])
    if version != VERSION or bos != BOS:
        raise Fail("numerics version or bos id is not this decoder's")
    if blob[56:88].hex() != model_sha:
        raise Fail(f"model {model_sha} is not the archive's {blob[56:88].hex()}")
    if blob[88:120].hex() != vocab_sha:
        raise Fail(f"vocab table {vocab_sha} is not the archive's {blob[88:120].hex()}")
    if chunk < 1 or n_chunks != -(-n_tokens // chunk) or len(blob) < HEADER + 6 * n_chunks:
        raise Fail("header counts do not agree")
    lens = [struct.unpack("<H", blob[HEADER + 6 * j:HEADER + 6 * j + 2])[0] for j in range(n_chunks)]
    marks = [blob[HEADER + 6 * j + 2:HEADER + 6 * j + 6] for j in range(n_chunks)]
    if len(blob) != HEADER + 6 * n_chunks + sum(lens):
        raise Fail(f"archive is {len(blob)} bytes; its header says {HEADER + 6 * n_chunks + sum(lens)}")
    off, streams = HEADER + 6 * n_chunks, []
    for n in lens:
        streams.append(blob[off:off + n])
        off += n
    return chunk, n_tokens, n_bytes, blob[120:152], streams, marks


def mark(tok_bytes, toks):
    return hashlib.sha256(b"".join(tok_bytes[t] for t in toks)).digest()[:4]


def compress(model, toks, raw, chunk, tok_bytes, model_sha, vocab_sha, keyed=True, log=None):
    streams, marks = [], []
    for i in range(0, len(toks), chunk):
        streams.append(encode_chunk(model, toks[i:i + chunk], keyed))
        marks.append(mark(tok_bytes, toks[i:i + chunk]))
        if log:
            log(i // chunk, len(streams[-1]))
    return pack(streams, marks, chunk, len(toks), raw, model_sha, vocab_sha)


def decompress(model, blob, tok_bytes, model_sha, vocab_sha, keyed=True, tamper=None, log=None, first=0, count=None):
    """The file's bytes, or Fail. Nothing is returned unless every chunk's mark and the SHA-256 are the
    archive's. With first/count: those chunks' bytes, held to their marks only (a slice)."""
    chunk, n_tokens, n_bytes, sha, streams, marks = unpack(blob, model_sha, vocab_sha)
    last = len(streams) if count is None else min(len(streams), first + count)
    out = []
    for j in range(first, last):
        n = min(chunk, n_tokens - j * chunk)
        out.append(decode_chunk(model, streams[j], n, keyed, (lambda i, row, j=j: tamper(j, i, row)) if tamper else None))
        if mark(tok_bytes, out[-1]) != marks[j]:
            raise Fail(f"chunk {j}: the decoded bytes are not the archive's (mark differs)")
        if log:
            log(j, n)
    raw = b"".join(tok_bytes[t] for ch in out for t in ch)
    if first != 0 or last != len(streams):
        return raw
    if len(raw) != n_bytes or hashlib.sha256(raw).digest() != sha:
        raise Fail(f"decoded {len(raw)} bytes whose sha256 is not the archive's ({n_bytes} bytes expected)")
    return raw
