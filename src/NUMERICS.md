# RAILZ001: the format (version 1)

**Goal:** a file compressed on one machine opens on a second vendor's CPU to the same SHA-256, and does
not open with a decoder whose rows of logits differ from the writer's in any bit.

`py/railz.py` is this file in executable form; the Rail encoder and decoder (`railz.rail`, `encode.rail`,
`decode.rail`) produce and accept its bytes. The model's own arithmetic is in `MODEL.md` (M0 to M9): a
row is the 151,936 float64 logits one step leaves.

- **[Z0] The alphabet** is token ids 0 to 151,642: the tokens that are byte strings. The 26 added tokens
  (151,643 and up) and the unused head rows are never coded. A file is a sequence of alphabet tokens
  whose byte strings, concatenated, are the file; any such sequence decodes, so the tokenizer is the
  encoder's private choice and is not part of the format.
- **[Z1] Frequencies.** m = the row's highest logit (over all 151,936). For each alphabet token,
  `E_i = fx_exp(fx_quant(logit_i - m))` (one IEEE subtraction, then MODEL M1 and M1a, an integer in [0, 2^24]) and
  `f_i = E_i + 1`. `T = sum f_i`, below 2^42. The +1 keeps every token codable; it gives away at most
  151,643 / 2^24 of the mass, under 0.014 bits a token.
- **[Z2] The row key.** `k = (the first 12 hex digits of SHA-256 of the row's 1,215,488 bytes, as an
  integer) mod 151,643`. The coder's order of tokens is k, k+1, .., 151,642, 0, .., k-1, so with
  `P(t) = sum of f below t` a token's span starts at `c = P(t) - P(k)` when t >= k, else
  `T - P(k) + P(t)`.
  Why: Z1 alone is deaf to small errors. A logit that moves by one unit in the last place almost never
  changes an E (the quantum is 2^-24 and most weights are 0), so an inexact decoder would usually still
  open the archive; `py/plants.py` holds that as a control (an archive written without the key opens
  with one logit one ulp off). The key makes every bit of every row matter: one changed bit moves k
  (to another value in all but about 1 case in 151,643), the spans shift, and the stream decodes to
  other tokens from there on. It costs no compression, one SHA-256 of the row per token. The row's
  bytes are its doubles in order, little-endian.
  What the key cannot see is an error that never reaches a row. The model's arithmetic rounds
  activations to 8 bits before every matrix (MODEL M2), which erases most last-place differences
  upstream of it; `py/plants.py` measures how large an error inside the model must be before a row
  moves.
- **[Z3] The coder** is Witten, Neal and Cleary's with 60-bit registers (Rail's integers are 63 bits, so
  every product below fits): `low = 0`, `high = 2^60 - 1`, `pending = 0`. To code a span:
  `r = (high - low + 1) / T` (truncating); `high = low + r (c + f) - 1`; `low = low + r c`. Then repeat:
  high below 2^59: emit 0 then `pending` ones; low at or above 2^59: emit 1 then `pending` zeros, take
  2^59 from both; low at or above 2^58 and high below 3 * 2^58: `pending + 1`, take 2^58 from both;
  otherwise stop; after any of the three, `low = 2 low`, `high = 2 high + 1`. After the loop the range
  is above 2^58, so r is at least 2^16 and truncation gives away under 2^-16 of it. To finish:
  `pending + 1`, then emit 0 (low below 2^58) or 1, with the pending opposite bits; pad with zeros to a
  byte. Bits fill bytes from the high bit. The decoder holds 60 bits of the stream in `value` (zeros
  past the end), reads `target = min((value - low) / r, T - 1)`, takes the token whose span holds it and
  repeats the same steps, shifting a stream bit into `value` each time.
- **[Z4] Chunks.** The token sequence is cut every N tokens, 1 <= N <= 8192 (the last chunk may be shorter). Each chunk
  is its own stream and starts the model cold: token 151,643 at position 0, whose row codes the
  chunk's first token; then each token is fed at the next position and its row codes the one after.
  The last token of a chunk is coded and not fed. Chunks decode independently, so a slice of an archive
  can be opened on a slow machine and chunks can be decoded side by side.
- **[Z5] The container**, little-endian: `RAILZ001`; six 64-bit words: version (1), N, the position-0
  token (151,643), tokens, bytes, chunks; three SHA-256s: the model's flat file, the vocabulary table,
  the input; per chunk a 16-bit stream length and a mark, the first 4 bytes of SHA-256 of the chunk's
  bytes; the streams. 152 bytes plus 6 a chunk. A stream is at most 65,535 bytes.
  The model's SHA-256 names the model and its arithmetic by one constant: it is the hash of the Rail
  engine's weight file (`qwen3-0.6b.lb`, the checkpoint's values in that engine's layout), and for
  version 1 with this model it is
  `565e21a553419f4b587433809a49df9911d21a13a00788f0c989d97e4ae5e2be`. An implementation that reads the
  checkpoint directly, as `py/` does, compares the header to that constant and holds its own weights
  to the checkpoint's hash (MODEL.md).
  The table is the file `py/tok_table.py` writes from the checkpoint's `tokenizer.json`: a 256-byte
  header (`LBTOK1\0\0`, seven counts, nine offset and length pairs), then sections padded to 64
  bytes: the 256 byte tokens' ids, the merges sorted by pair, the vocabulary's offsets and bytes, and
  the letter, number and whitespace ranges the encoder's pretokenizer uses. No added tokens, no mark
  ranges. The encoder tokenizes with it and the decoder reads each token's bytes from it. Its letter
  and number ranges are Unicode 14.0.0's, held as data in `py/unicode14.txt`, so the table is the same
  bytes under any Python (`selftest.sh py` plants a wrong range). Its SHA-256 for this model is
  `278e0fdb735241ca03ccedaac9c81520abcd9c5a86d750ebb0adfd6ae3707d35`.
- **[Z6] Opening** fails, with nothing written, when: the magic, version or counts are wrong; the model's
  or the table's SHA-256 is not the header's; the length is not the header's sum; a chunk's decoded bytes do not carry its
  mark (the decoder stops there and names the chunk: this is what a wrong row ends in); or the whole
  output's length or SHA-256 is not the header's. A slice of chunks can be opened alone and is held
  to its marks.

Any bytes are an input: the table holds a token for every byte value, so bytes that are not UTF-8 and
text that spells a special token are coded as they stand. The encoder checks its tokens rebuild the file and writes nothing
otherwise. Not in version 1: context carried across a chunk boundary.
