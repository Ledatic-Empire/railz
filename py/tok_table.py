#!/usr/bin/env python3.11
"""The one table the encoder and the decoder share (NUMERICS Z0): Qwen3-0.6B's vocabulary and merges in
lowbit's LBTOK1 layout (../lowbit/l8/convert_tok.py, read by ../lowbit/l8/tok.rail), with two changes:
no added tokens (so every id the tokenizer can emit is in the alphabet and a file holding the text
"<|endoftext|>" is ordinary text), and no mark ranges (this model's pretokenizer regex has no \\p{M};
with the M set empty, tok.rail's matcher is that regex). The letter and number ranges are Unicode
14.0.0's, read from unicode14.txt, so the table is the same bytes under any Python.
    python3.11 -I tools/tok_table.py <snapshot dir> <out.tok>
"""
import hashlib
import json
import struct
import sys
import unicodedata
from pathlib import Path

MAGIC = b"LBTOK1\0\0"
UNICODE = "14.0.0"  # the version unicode14.txt holds


def bytes_to_unicode():
    bs = list(range(33, 127)) + list(range(161, 173)) + list(range(174, 256))
    cs = bs[:]
    n = 0
    for b in range(256):
        if b not in bs:
            bs.append(b)
            cs.append(256 + n)
            n += 1
    return dict(zip(bs, [chr(c) for c in cs]))


def ranges(pred):
    out, start = [], None
    for cp in range(0x110000):
        if pred(cp):
            if start is None:
                start = cp
        elif start is not None:
            out.append((start, cp - 1))
            start = None
    if start is not None:
        out.append((start, 0x10FFFF))
    return out


def frozen_ranges():
    """The letter and number ranges of Unicode 14.0.0, from the file beside this one (NUMERICS Z0)."""
    got, want, cur = {}, {}, None
    for line in (Path(__file__).parent / "unicode14.txt").read_text().splitlines():
        if line.startswith("#"):
            continue
        if line.startswith("["):
            cur = got.setdefault(line[1], [])
            want[line[1]] = int(line.split()[1])
            continue
        lo, hi = (int(x, 16) for x in line.split())
        cur.append((lo, hi))
    assert set(got) == {"L", "N"} and all(len(got[k]) == want[k] for k in got)
    return got["L"], got["N"]


def pad64(b):
    return b + b"\0" * (-len(b) % 64)


def load(path):
    """id -> bytes, from a table file."""
    d = Path(path).read_bytes()
    assert d[:8] == MAGIC
    n = struct.unpack("<Q", d[8:16])[0]
    o_off, _ = struct.unpack("<QQ", d[96:112])
    o_bytes, _ = struct.unpack("<QQ", d[112:128])
    offs = struct.unpack(f"<{n + 1}Q", d[o_off:o_off + 8 * (n + 1)])
    return [d[o_bytes + offs[i]:o_bytes + offs[i + 1]] for i in range(n)]


def main():
    snap, out = sys.argv[1], Path(sys.argv[2])
    t = json.loads((Path(snap) / "tokenizer.json").read_text())
    vocab, merges = t["model"]["vocab"], t["model"]["merges"]
    b2u = bytes_to_unicode()
    u2b = {u: b for b, u in b2u.items()}
    n_vocab = max(vocab.values()) + 1
    tok_bytes = [None] * n_vocab
    for s, i in vocab.items():
        tok_bytes[i] = bytes(u2b[c] for c in s)
    assert all(b is not None for b in tok_bytes) and len(set(tok_bytes)) == n_vocab
    byte_ids = [vocab[b2u[b]] for b in range(256)]
    rows = []
    for rank, m in enumerate(merges):
        a, b = m.split(" ") if isinstance(m, str) else m
        ia, ib, iab = vocab[a], vocab[b], vocab[a + b]
        assert max(ia, ib, iab, rank) < 2 ** 20
        rows.append((ia * 2 ** 20 + ib, rank * 2 ** 20 + iab))
    rows.sort()
    assert len({k for k, _ in rows}) == len(rows), "a pair merges twice"
    r_L, r_N = frozen_ranges()
    if unicodedata.unidata_version == UNICODE:  # this Python can check the frozen file, so it does
        cat = unicodedata.category
        assert r_L == ranges(lambda cp: cat(chr(cp))[0] == "L") and r_N == ranges(lambda cp: cat(chr(cp))[0] == "N"), \
            f"unicode14.txt is not Unicode {UNICODE}'s letters and numbers"
    ws = set(range(0x09, 0x0E)) | {0x20, 0x85, 0xA0, 0x1680} | set(range(0x2000, 0x200B)) | {0x2028, 0x2029, 0x202F, 0x205F, 0x3000}
    r_WS = ranges(lambda cp: cp in ws)
    sec = {"byte_ids": struct.pack("<256Q", *byte_ids), "merges": b"".join(struct.pack("<QQ", k, v) for k, v in rows)}
    offs, blob = [0], bytearray()
    for b in tok_bytes:
        blob += b
        offs.append(len(blob))
    sec["vocab_offsets"] = struct.pack(f"<{n_vocab + 1}Q", *offs)
    sec["vocab_bytes"] = bytes(blob)
    sec["specials"] = b""
    for name, r in (("ranges_L", r_L), ("ranges_M", []), ("ranges_N", r_N), ("ranges_WS", r_WS)):
        sec[name] = b"".join(struct.pack("<QQ", lo, hi) for lo, hi in r)
    order = ["byte_ids", "merges", "vocab_offsets", "vocab_bytes", "specials", "ranges_L", "ranges_M", "ranges_N", "ranges_WS"]
    pos, table = 256, []
    for name in order:
        table.append((pos, len(sec[name])))
        pos += len(pad64(sec[name]))
    header = MAGIC + struct.pack("<7Q", n_vocab, len(rows), 0, len(r_L), 0, len(r_N), len(r_WS))
    header = pad64(header + b"".join(struct.pack("<QQ", o, n) for o, n in table))
    assert len(header) == 256
    data = header + b"".join(pad64(sec[n]) for n in order)
    out.write_bytes(data)
    assert load(out) == tok_bytes
    print(f"{out}: unicode {UNICODE} (frozen; this Python has {unicodedata.unidata_version}); vocab {n_vocab}, merges {len(rows)}, no added tokens, no mark ranges; "
          f"{len(data)} bytes, sha256 {hashlib.sha256(data).hexdigest()}")


if __name__ == "__main__":
    main()
