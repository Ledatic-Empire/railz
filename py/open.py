#!/usr/bin/env python3
"""open.py: open archive/enwik4.rz with the Python reference, on any machine with Python and numpy.

    python3 py/open.py <snapshot dir>

<snapshot dir> holds config.json, tokenizer.json and model.safetensors of
mlx-community/Qwen3-0.6B-4bit at revision 73e3e38d981303bc594367cd910ea6eb48349da8, fetched from
Hugging Face. Nothing of ours is needed beyond this directory and the archive.

Two checks, exit 0 and a last line PASS only when both hold:
  1. the archive opens to the 10,000 bytes whose SHA-256 is WANT (enwik8's first 10,000 bytes)
  2. with one logit raised one unit in the last place at one step, it must not open
"""
import hashlib
import json
import platform
import sys
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import railz  # noqa: E402
from qwen3_ref import Qwen3  # noqa: E402
from tok_table import bytes_to_unicode  # noqa: E402

WANT = "321868b6f37a7bc0b1253c7fa04c3823de4a6f4a61f939cd514720d2aef38284"
ARCH = "becc8747478da3628a8db67524cf0ff5768b9d3cffd115c7fa3efa6fee02c7a1"
WEIGHTS = "392e8d466d56100ada00eb82031fb854297fc9e389b7d303eba3af114e87bce2"   # model.safetensors
VOCAB_SHA256 = "33bc5cb3ea15d95094254600052ea2af5a2b1f2329fe534700587ac0e40a8b2d"   # every token's bytes, length-prefixed, in id order
# The archive's header also names the encoder's token table by hash. That table holds, beside the token
# strings, the letter and number ranges of Unicode 14.0.0 for the encoder's splitter, so rebuilding it
# gives other bytes under a Python with another Unicode version. A decoder needs only the token
# strings, read here from tokenizer.json and held to VOCAB_SHA256; the table's hash is passed through.
TABLE = "278e0fdb735241ca03ccedaac9c81520abcd9c5a86d750ebb0adfd6ae3707d35"
# The archive's header names the model by the hash of the Rail engine's converted file, which this
# program never reads. It is passed through so the header check holds; the weights this program does
# read are held to WEIGHTS above, and every chunk to its mark.
LB = "565e21a553419f4b587433809a49df9911d21a13a00788f0c989d97e4ae5e2be"


def sha(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(1 << 20), b""):
            h.update(b)
    return h.hexdigest()


def token_bytes(snap):
    """id -> bytes for the 151,643 tokens that are byte strings (NUMERICS Z0), from tokenizer.json."""
    vocab = json.loads((Path(snap) / "tokenizer.json").read_text(encoding="utf-8"))["model"]["vocab"]
    u2b = {u: b for b, u in bytes_to_unicode().items()}
    out = [None] * (max(vocab.values()) + 1)
    for text, i in vocab.items():
        out[i] = bytes(u2b[c] for c in text)
    return out


class Model:
    def __init__(self, snap):
        self.m = Qwen3(snap, "blk8")

    def reset(self):
        self.m.reset()

    def step(self, t):
        return self.m.step(int(t))


def main():
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    snap = sys.argv[1]
    print(f"machine: {platform.system()} {platform.machine()}; {platform.processor() or 'cpu unnamed'}; "
          f"python {platform.python_version()}; numpy {np.__version__}", flush=True)
    if sha(Path(snap) / "model.safetensors") != WEIGHTS:
        print("FAIL: model.safetensors is not the pinned checkpoint")
        return 1
    blob = (HERE.parent / "archive" / "enwik4.rz").read_bytes()
    if hashlib.sha256(blob).hexdigest() != ARCH:
        print("FAIL: archive/enwik4.rz is not the published archive")
        return 1
    tb = token_bytes(snap)
    got = hashlib.sha256(b"".join(len(x).to_bytes(4, "little") + x for x in tb)).hexdigest()
    if got != VOCAB_SHA256:
        print(f"FAIL: the checkpoint's token strings hash to {got}, not the pinned ones")
        return 1
    vsha = TABLE
    model = Model(snap)
    bad = 0

    t0 = time.time()
    try:
        raw = railz.decompress(model, blob, tb, LB, vsha, log=lambda j, n: print(f"chunk {j}: {n} tokens, mark holds", flush=True))
        got = hashlib.sha256(raw).hexdigest()
        if got == WANT:
            print(f"ok   the archive opens on this machine: OPENED: {len(raw)} bytes, sha256 {got}; {time.time() - t0:.0f} s", flush=True)
        else:
            print(f"FAIL the archive opened to sha256 {got}")
            bad += 1
    except railz.Fail as e:
        print(f"FAIL the archive did not open: {e}")
        bad += 1

    def ulp(j, i, row):
        if (j, i) != (0, 20):
            return row
        row = row.copy()
        k = int(np.argsort(row)[1000])
        row[k] = np.nextafter(row[k], np.inf)
        return row

    try:
        railz.decompress(model, blob, tb, LB, vsha, tamper=ulp)
        print("FAIL the one-ulp decoder opened the archive")
        bad += 1
    except railz.Fail as e:
        if str(e).startswith("chunk 0:"):
            print(f"ok   one logit one ulp up: FAIL: {e}", flush=True)
        else:
            print(f"FAIL the one-ulp decoder failed elsewhere: {e}")
            bad += 1
    print("PASS" if not bad else "FAIL")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
