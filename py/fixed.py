"""The fixed-point functions of src/MODEL.md (M1, M1a, M1b): Rail's stdlib/math_exact.rail in Python, step for step.

Fixed point with 24 fractional bits. Rail's integer `/` truncates toward zero; Python's `//`
floors, so every division here goes through tdiv. The functions take and return numpy int64
arrays (or Python ints) and must give the integers Rail gives.
"""
import numpy as np

S = 16777216          # 2^24
LN2 = 11629080        # round(ln 2 * S)
HALF_PI = 26353589    # round(pi/2 * S)
QUARTER_PI = 13176795
TWO_PI = 105414357


def tdiv(a, b):
    """Integer division truncating toward zero, like Rail's (and C's) `/`."""
    a = np.asarray(a, dtype=np.int64)
    b = np.asarray(b, dtype=np.int64)
    q = np.abs(a) // np.abs(b)
    return np.where((a < 0) != (b < 0), -q, q)


def exp_poly(fq):
    p = np.full_like(fq, 416)
    for c in (3329, 23302, 139810, 699051, 2796203, 8388608, 16777216, 16777216):
        p = c + tdiv(p * fq, S)
    return p


def exp_fx(xq):
    """e^x * S for X = x * S (Rail's fx_exp)."""
    xq = np.asarray(xq, dtype=np.int64)
    ax = np.abs(xq)
    k = tdiv(ax, LN2)
    fq = ax - k * LN2
    ef = exp_poly(fq)
    # negative branch
    emf = tdiv(np.int64(281474976710656), ef)
    p2 = np.left_shift(np.int64(1), np.minimum(k, 62))
    neg = np.where(k >= 50, 0, tdiv(emf + tdiv(p2, 2), p2))
    # positive branch, saturating at k >= 36
    pos = np.where(k >= 36, ef * (1 << 35), ef * np.left_shift(np.int64(1), np.minimum(k, 35)))
    return np.where(xq < 0, neg, pos)


def sin_unit(aq):
    u = tdiv(aq * aq, S)
    p = np.full_like(aq, 46)
    p = tdiv(p * u, S) - 3329
    p = tdiv(p * u, S) + 139810
    p = tdiv(p * u, S) - 2796203
    p = tdiv(p * u, S) + 16777216
    return tdiv(aq * p, S)


def cos_unit(aq):
    u = tdiv(aq * aq, S)
    q = np.full_like(aq, -5)
    q = tdiv(q * u, S) + 416
    q = tdiv(q * u, S) - 23302
    q = tdiv(q * u, S) + 699051
    q = tdiv(q * u, S) - 8388608
    q = tdiv(q * u, S) + 16777216
    return q


def sincos_fx(th):
    """(sin, cos) * S for a quantized angle in [0, 2pi) (Rail's fx_sin and fx_cos)."""
    th = np.asarray(th, dtype=np.int64)
    oc = tdiv(th, HALF_PI)
    rq = th - oc * HALF_PI
    useco = rq > QUARTER_PI
    a = np.where(useco, HALF_PI - rq, rq)
    s, c = sin_unit(a), cos_unit(a)
    sh, ch = np.where(useco, c, s), np.where(useco, s, c)
    sin = np.select([oc == 0, oc == 1, oc == 2], [sh, ch, -sh], -ch)
    cos = np.select([oc == 0, oc == 1, oc == 2], [ch, -sh, -ch], sh)
    return sin, cos


def quant(x):
    """round(x * 2^24), ties away from zero (Rail's fx_quant)."""
    s = np.asarray(x, dtype=np.float64) * 16777216.0
    return np.where(s < 0.0, s - 0.5, s + 0.5).astype(np.int64)  # astype truncates, like float_to_int


def back(xq):
    return np.asarray(xq, dtype=np.int64).astype(np.float64) / 16777216.0
