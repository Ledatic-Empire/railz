# The model's arithmetic (what a "row" is)

`NUMERICS.md` says how rows of logits become an archive. This page says how a row is computed. It is
not the arithmetic of MLX, PyTorch or any other runtime: it is a fixed arithmetic for the published
4-bit weights of Qwen3-0.6B, chosen so that every step is either an exact integer (so its order,
vector width and thread count cannot matter) or one IEEE 754 double operation in an order written
here. Under these rules any CPU that conforms to IEEE 754 binary64 must produce the same bits. What a
run on a new machine tests is that an implementation, its compiler, its libraries and its hardware
all keep to them.

Our name for this arithmetic and the engine that implements it is lowbit. `py/qwen3_ref.py` (with
`py/fixed.py` and `py/st.py`) is this page in executable form, under 400 lines; where the two
disagree, the archive in this repository decides, since both implementations open it.

The logits differ from the floating-point model's. The rounding in M2 is the only large step:
activations are held to 8 bits before every matrix. The model stays a good predictor (the archive is
the evidence: 1,329 bytes for 10,000), but nobody should expect these rows from another runtime.

"One double operation" below means IEEE 754 binary64, round to nearest even, with no fused
multiply-add and no extended precision.

## The checkpoint

`mlx-community/Qwen3-0.6B-4bit` at revision `73e3e38d981303bc594367cd910ea6eb48349da8`;
`model.safetensors` has SHA-256 `392e8d466d56100ada00eb82031fb854297fc9e389b7d303eba3af114e87bce2`.
28 layers, width 1,024, 16 heads over 8 key/value heads, head width 128, MLP width 3,072, 151,936
rows in the tied embedding, `rms_norm_eps` 1e-6, `rope_theta` 1,000,000, weight groups of 64.

- **[M0] Weights.** Each matrix is stored as MLX's affine 4-bit: `.weight` is U32 [out, in/8], code j
  of a word in bits 4j to 4j+3 (low end first); `.scales` and `.biases` are BF16 [out, in/64]. A
  weight is `s * q + b` with q in 0..15. BF16 is the top 16 bits of a float32 and widens to a double
  exactly. Norm weights are BF16 vectors, widened the same way.

## Fixed point

S = 2^24. All integer divisions truncate toward zero.

- **[M1] `quant(x)`**: `s = x * 16777216.0` (one double operation); `r = s + 0.5` if `s >= 0`, else
  `s - 0.5` (one double operation); the result is r truncated toward zero. This is rounding to the
  nearest integer with ties away from zero, except where the add itself rounds (s within 2^-54 of
  0.5); the definition is the three steps, not the phrase.
- **[M1a] `exp(X)`** for an integer X (a real x times S). `k = |X| / 11629080`,
  `F = |X| - k * 11629080`. The polynomial: `p = 416`, then for c in 3329, 23302, 139810, 699051,
  2796203, 8388608, 16777216, 16777216: `p = c + (p * F) / S`. For X < 0: 0 when k >= 50, else
  `(2^48 / p + 2^k / 2) / 2^k`. For X >= 0: `p * 2^min(k, 35)`. Only X <= 0 occurs in the softmax and
  in NUMERICS Z1; SiLU uses both signs. Check values: exp(0) = 16777216, exp(-1) = 16777215,
  exp(-S) = 6171993, exp(-5 S) = 113044, exp(S) = 45605200.
- **[M1b] `sincos(A)`** for an integer angle A in [0, 105414357). `o = A / 26353589`,
  `r = A - o * 26353589`; if `r > 13176795` then `a = 26353589 - r` and sine and cosine swap below.
  `u = (a * a) / S`. `p = 46`; `p = (p * u) / S - 3329`; `p = (p * u) / S + 139810`;
  `p = (p * u) / S - 2796203`; `p = (p * u) / S + 16777216`; `sin_a = (a * p) / S`. `q = -5`;
  `q = (q * u) / S + 416`; `- 23302`; `+ 699051`; `- 8388608`; `+ 16777216` in the same way;
  `cos_a = q`. With (sh, ch) = (sin_a, cos_a), swapped if r was above 13176795: (sin, cos) is
  (sh, ch), (ch, -sh), (-sh, -ch), (-ch, sh) for o = 0, 1, 2, 3. Check values, A then sin then cos:
  1000000, 999408, 16747423; 30000000, 16382513, -3617770; 100000000, -5320861, 15911110.
- An integer X goes back to a double as `X / 16777216.0`, exact.

## A 4-bit matrix times a vector

- **[M2] The vector becomes 8-bit integers,** one scale per block of 64 (the weight group). For each
  block: `d = max|x| / 127.0` (one double operation); `e` is the smallest integer with `d <= 2^e`
  (from the exponent bits, never a logarithm; a block of zeros takes e = 0); each code is
  `x / 2^e` rounded to the nearest integer, an exact tie away from zero, clipped to [-127, 127].
  Dividing by a power of two is exact, so the only rounding is the one to an integer.
- **[M3] For output o and group g:** `G = sum of q[o,i] * xq[i]` over the group and `X = sum of xq[i]`
  over the group, exact integers (|G| <= 64 * 15 * 127), in any order. Then in doubles, groups
  ascending:

      acc = 0
      for g = 0, 1, ..., groups - 1:
          acc = acc + 2^e[g] * (s[o,g] * G + b[o,g] * X)

  each `*` and `+` one double operation.

## Norm, position, attention, MLP

- **[M4] RMSNorm:** `ss = x0*x0 + x1*x1 + ...` left to right; `y = x / sqrt(ss / n + eps) * w`, the
  division by n, the add, the IEEE square root, the division and the multiplication each one double
  operation, in that order.
- **[M5] Position.** Pair i (of 64) has an integer frequency F_i, a fraction of a turn with 44
  fractional bits: `round(2^44 * 1000000^(-i/64) / (2 pi))`, listed at the end of this page. At
  position p: `frac = (p * F_i) mod 2^44`; `hi = frac >> 22`, `lo = frac & (2^22 - 1)`;
  `A = (hi * 105414357 + ((lo * 105414357) >> 22)) >> 22`; (s, c) = sincos(A) over S as doubles. For
  i < 64: `y[i] = x[i]*c - x[i+64]*s`, `y[i+64] = x[i+64]*c + x[i]*s`, each product one double
  operation, then the add or subtract.
- **[M6] Attention,** for the token at position p with input h = RMSNorm(x, input_layernorm):
  q, k, v are M2 and M3 through `q_proj`, `k_proj`, `v_proj`; each head's q and k go through their
  own 128-wide RMSNorm (`q_norm`, `k_norm`), then M5. k and v are stored rounded to float32 (IEEE,
  nearest even) and widened back when read. For head h, reading key/value head h // 2, over the
  stored positions j = 0..p in order: `score_j = (q . k_j) * c`, the dot summed left to right over
  the 128 elements, c the double `1.0 / sqrt(128.0)` (bits 0x3FB6A09E667F3BCC);
  `E_j = exp(quant(score_j - max score))`; `S = sum of E_j` (an exact integer); the head's output is
  `(sum over j in order of E_j * v_j) / S`, each product, partial sum and the division one double
  operation. The 16 heads, concatenated, go through `o_proj` (M2, M3).
- **[M7] SiLU:** `x / (1.0 + exp(quant(-x)) / 16777216.0)`, each step one double operation.
- **[M8] A layer:** `x = x + attention(RMSNorm(x, input_layernorm))`; `h = RMSNorm(x,
  post_attention_layernorm)`; `x = x + down(SiLU(gate(h)) * up(h))`, where gate, up and down are M2
  and M3 and the product is elementwise.
- **[M9] A step.** The input is the token's row of the embedding, dequantized: `s * q + b` per
  element (two double operations). Then the 28 layers. The row of logits is the embedding matrix, by
  M2 and M3, applied to RMSNorm(x, `model.norm`): 151,936 doubles. The first token of a chunk is at
  position 0 and the stored keys and values start empty.

## The 64 frequencies of M5

    2799883368761 2256264139359 1818192830229 1465176488084 1180701026614 951458698379
    766725559067 617859801931 497897494518 401226806263 323325487348 260549318083
    209961632504 169195941283 136345227484 109872736406 88540086281 71349336833
    57496305689 46332948765 37337044798 30087765865 24245991069 19538442488
    15744901240 12687905661 10224449656 8239292879 6639569800 5350445453
    4311614669 3474480998 2799883369 2256264139 1818192830 1465176488
    1180701027 951458698 766725559 617859802 497897495 401226806
    323325487 260549318 209961633 169195941 136345227 109872736
    88540086 71349337 57496306 46332949 37337045 30087766
    24245991 19538442 15744901 12687906 10224450 8239293
    6639570 5350445 4311615 3474481
