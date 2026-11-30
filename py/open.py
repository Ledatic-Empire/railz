#!/usr/bin/env python3
"""open.py: open an archive with the Python reference, on any machine with Python and numpy.

    python3 py/open.py <snapshot dir> --quick     archive/quick.rz, 256 bytes: about a minute
    python3 py/open.py <snapshot dir>             archive/enwik4.rz, 10,000 bytes: 15 to 35 minutes

<snapshot dir> holds config.json, tokenizer.json and model.safetensors of
mlx-community/Qwen3-0.6B-4bit at revision 73e3e38d981303bc594367cd910ea6eb48349da8, fetched from
Hugging Face. Nothing else is needed beyond this repository.

Two checks, exit 0 and a last line PASS only when both hold:
  1. the archive opens to the bytes whose SHA-256 is pinned below (enwik8's first 10,000, or 256)
  2. with one logit raised one unit in the last place at one step, it must not open
"""
import hashlib
import platform
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import railz  # noqa: E402
from qwen3_ref import Qwen3  # noqa: E402
from tok_table import load  # noqa: E402

ARCHIVES = {  # name: (sha256 of the bytes it must open to, sha256 of the archive)
    "enwik4": ("321868b6f37a7bc0b1253c7fa04c3823de4a6f4a61f939cd514720d2aef38284", "becc8747478da3628a8db67524cf0ff5768b9d3cffd115c7fa3efa6fee02c7a1"),
    "quick": ("c01d16caf761b685b54ccab240e835d1e5186037b5677237df3a6f6fb0927130", "c735f7be1fd9b9659fecd5a40df174bbeac397fd4525fe3064f87e67704beb9f"),
}
WEIGHTS = "392e8d466d56100ada00eb82031fb854297fc9e389b7d303eba3af114e87bce2"   # model.safetensors
TABLE = "278e0fdb735241ca03ccedaac9c81520abcd9c5a86d750ebb0adfd6ae3707d35"     # the token table, built here (Unicode 14.0.0 ranges from py/unicode14.txt)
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


class Model:
    def __init__(self, snap):
        self.m = Qwen3(snap, "blk8")

    def reset(self):
        self.m.reset()

    def step(self, t):
        return self.m.step(int(t))


def main():
    a = sys.argv[1:]
    name = "enwik4"
    if "--quick" in a:
        a.remove("--quick")
        name = "quick"
    if len(a) != 1:
        print(__doc__)
        return 2
    snap = a[0]
    WANT, ARCH = ARCHIVES[name]
    print(f"machine: {platform.system()} {platform.machine()}; {platform.processor() or 'cpu unnamed'}; "
          f"python {platform.python_version()}; numpy {np.__version__}", flush=True)
    for f in ("config.json", "tokenizer.json", "model.safetensors"):
        if not (Path(snap) / f).is_file():
            print(f"FAIL: {snap}/{f} is missing (the README's three downloads)")
            return 1
    if sha(Path(snap) / "model.safetensors") != WEIGHTS:
        print("FAIL: model.safetensors is not the pinned checkpoint")
        return 1
    print(f"archive: archive/{name}.rz", flush=True)
    blob = (HERE.parent / "archive" / f"{name}.rz").read_bytes()
    if hashlib.sha256(blob).hexdigest() != ARCH:
        print(f"FAIL: archive/{name}.rz is not the published archive")
        return 1
    with tempfile.TemporaryDirectory() as d:
        tok = Path(d) / "table.tok"
        built = subprocess.run([sys.executable, "-I", str(HERE / "tok_table.py"), snap, str(tok)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        if built.returncode != 0 or not tok.exists():
            print("FAIL: the token table did not build (py/unicode14.txt is not Unicode 14.0.0's ranges, or tokenizer.json is not the checkpoint's)")
            return 1
        vsha = sha(tok)
        if vsha != TABLE:
            print(f"FAIL: the token table built here is {vsha}, not the archive's")
            return 1
        tb = load(str(tok))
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
