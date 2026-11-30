#!/usr/bin/env python3
"""The one-ulp plant: a decoder whose arithmetic differs from the encoder's by one bit, once.

    python3 -I src/plant_ulp.py <decode.rail> <out.rail>

At step 20 of every chunk the planted decoder raises one logit (a positive one that is not the row's
largest) by one ulp before the row is used. Nothing else changes: same model, same table, same archive.
asm/dec_ulp.s is the program this writes, compiled for x86-64; the arm64 build that wrote the archive
is held to the same plant. Each replacement must match exactly once. pos_idx stops at the first logit
above 1.0 that is not the largest; it is not bounded by the row's length, and every row seen has one.
"""
import sys


def main():
    src, dst = sys.argv[1:3]
    s = open(src).read()
    pairs = [
        ("    let mk = arena_mark 0\n    let m = float_arr_get lg (lb_argmax lg vocab)\n",
         "    let mk = arena_mark 0\n    let _ = if i == 20 then ulp_up lg (pos_idx lg (lb_argmax lg vocab) 0) else 0\n"
         "    let m = float_arr_get lg (lb_argmax lg vocab)\n"),
        ("\nmain =\n",
         "\npos_idx lg top i = if i != top && (float_arr_get lg i) >. 1.0 then i else pos_idx lg top (i + 1)\n"
         "ulp_up lg i = lb_set_bits lg i ((lb_bits_at (fa_ptr lg) (8 * i)) + 1)\n\nmain =\n"),
    ]
    for old, new in pairs:
        if s.count(old) != 1:
            print(f"FAIL: plant_ulp: {old!r} occurs {s.count(old)} times in {src}")
            return 1
        s = s.replace(old, new)
    open(dst, "w").write(s)
    return 0


if __name__ == "__main__":
    sys.exit(main())
