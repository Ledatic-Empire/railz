# railz: an archive that only opens on bit-exact inference

A 10,000-byte file was compressed on an Apple M4 into the 1,329 bytes in `archive/enwik4.rz`, by a
language model driving an arithmetic coder. This repository lets you open that archive on another
vendor's CPU and see two things:

1. it opens to the same SHA-256 the file had on the machine that wrote it, and
2. it does not open if a single logit, in a single row, is off by one unit in the last place.

Every token is coded from the model's full row of 151,936 float64 logits, and the coder's token
order is rotated by the SHA-256 of that row. A decoder whose rows are not the writer's, bit for bit,
decodes noise and fails the chunk's mark.

## What makes that possible, and what it is not

Ordinary inference is not reproducible to the bit across machines: the order of a BLAS sum, fused
multiply-add, the C library's `exp`, the vector width and the thread count all move last bits. This
repository does not make MLX or PyTorch exact. The rows come from a separate arithmetic written for
the purpose (we call it lowbit, `src/MODEL.md`): the published 4-bit weights of Qwen3-0.6B, with
activations rounded to 8 bits before every matrix so those sums are exact integers, `exp`, `sin` and
`cos` as integer algorithms, and every remaining float64 operation in a written order with no fused
multiply-add. Its logits are its own, not MLX's.

Under those rules IEEE 754 already promises the same bits on every conforming CPU. So a run on a new
machine does not test the silicon so much as the whole stack on it: this implementation, the
assembler, the C library and the chip together. The archive is a test vector that fails loudly when
any of them breaks a rule in a way that reaches a logit.

The idea that learned compression needs exact arithmetic on both sides is not new; see
[Related work](#related-work).

## Run it

On x86-64 Linux with gcc, curl and OpenSSL 3:

    git clone https://github.com/Ledatic-Empire/railz && cd railz
    ./open.sh quick      # a 256-byte archive: about two minutes after the download
    ./open.sh            # the 10,000-byte archive: about an hour

It fetches the model (335 MB) and the token table from this repository's release, checks their
hashes, assembles the decoder with gcc and runs three checks. The model runs on one thread, at about
half a second a token. `quick` runs the same three checks on `archive/quick.rz` (the first 256 bytes
of the same file: 91 tokens, 185 bytes). The last lines of the full run should read:

    ok   the archive opens on this chip: OPENED: 10000 bytes, sha256 321868b6f37a7bc0b1253c7fa04c3823de4a6f4a61f939cd514720d2aef38284; ...
    ok   one logit one ulp up: FAIL: chunk 0: the decoded bytes are not the archive's (mark differs) (rc 1, no file)
    ok   this chip's archive is the published one, byte for byte: ...
    PASS

No Linux machine: fork the repository and run the `open the archive` workflow. The chip it ran on
and the same lines land in the log.

The hash to expect is not ours to choose: it is the SHA-256 of the first 10,000 bytes of
[enwik8](https://mattmahoney.net/dc/textdata.html), which you can compute yourself.

## Or with Python

The format has a second implementation, about 600 lines of Python with numpy for the model and the coder (`py/`). It reads the
upstream checkpoint from Hugging Face, not our converted file, and runs anywhere numpy does.

    python3 -m venv venv && venv/bin/pip install numpy
    mkdir snap && for f in config.json tokenizer.json model.safetensors; do
      curl -fL -o snap/$f https://huggingface.co/mlx-community/Qwen3-0.6B-4bit/resolve/73e3e38d981303bc594367cd910ea6eb48349da8/$f || break
    done
    venv/bin/python py/open.py snap --quick     # the 256-byte archive
    venv/bin/python py/open.py snap             # the 10,000-byte archive

It checks the checkpoint's hash, builds the token table and holds it to the hash in the archive's
header, opens the archive, then raises one logit by one unit in the last place, which must fail. It
needs about 4.2 GB of memory. The two implementations share no code: one is Rail compiled to
assembly with hand-written kernels, the other numpy. That they open the same archive is the
evidence that `src/MODEL.md` and `src/NUMERICS.md` describe one arithmetic and not one program.

## What the three checks are

| | Check | What a failure would mean |
|---|---|---|
| 1 | `asm/decode.s` opens the archive to the expected SHA-256 | on this machine, some row of logits is not the writer's |
| 2 | `asm/dec_ulp.s`, the same decoder with one logit raised one unit in the last place once a chunk, exits 1 at chunk 0 and writes no file | the archive would open with inexact rows, so opening would prove nothing |
| 3 | `asm/encode.s` compresses the opened bytes back to the archive, byte for byte | this machine writes a different archive |

`src/plant_ulp.py` is the script that made the planted decoder's source from `src/decode.rail`.
`./selftest.sh` plants a defect behind each of these checks (a flipped archive bit, a plant that
plants nothing, a wrong chunk size, a flipped weight bit, a decoder that is stopped early) and
requires the opener to end in the matching FAIL.

## What the archive notices, and what it does not

Check 2 changes a finished row. It shows the row key is wired in: no error in a row survives. It
does not show that every error inside the model reaches a row, and many do not, because the 8-bit
rounding before each matrix erases most last-place differences upstream of it. `py/plants.py`
measures this on the quick archive (91 tokens) by changing one thing in the Python reference at a
time:

| Change | Quick archive |
|---|---|
| one logit of one row, one unit in the last place | refused |
| the same, on an archive written without the row key (the control) | opens |
| one 4-bit weight changed by one, in the first layer, the last layer or the head | refused |
| one sign wrong in the position rotation | refused |
| SiLU with the C library's `exp` in place of the integer one | refused |
| float64 sums in numpy's pairwise order instead of left to right | opens |
| activations rounded half to even instead of half away from zero | opens |
| the fixed-point conversion rounded half to even | opens |
| every element of a layer's output one unit in the last place off, at every step | opens |
| every element of the last layer's output off by a relative 2^-24, at every step | opens |
| the same by 2^-20 (2^-24 in the first layer) | refused |

So the precise claim is about rows, not about every operation: **the archive opens only if every
row of logits is the writer's, bit for bit.** A deviation the arithmetic absorbs before it reaches a
row is, as far as this format can tell, not a deviation. A longer archive gives a small error more
chances to cross a rounding boundary, so "opens" on 91 tokens is not a promise for every file. On
the 10,000-byte archive (2,989 tokens) the four whole-arithmetic rows read the same: pairwise sums
and both half-to-even roundings open, the C library's `exp` is refused
(`records/plants-full-m4.txt`).

## Where it has been run

| Machine (GitHub runners, 2026-11-30) | Run | Result | Record |
|---|---|---|---|
| Intel Xeon 6973P-C | assembly, full archive | all three checks pass; the open took 1,315 s | `records/asm-full-xeon-6973p.txt` |
| AMD EPYC 7763 | assembly, quick archive | all three checks pass | `records/asm-quick-epyc-7763.txt` |
| AMD EPYC 9V74 | assembly, quick archive, then `selftest.sh` | all three checks pass; all six plants end in their FAIL | `records/selftest-epyc-9v74.txt` |
| AMD EPYC 7763 | Python 3.14.4, full archive | opens to the same SHA-256 in 2,347 s; the planted ulp fails at chunk 0 | `records/python-full-epyc-7763.txt` |
| AMD EPYC 9V45 | Python 3.14.4, quick archive, `selftest.sh py`, `plants.py` | the same; the plants read as in the table above | `records/python-quick-epyc-9v45.txt` |

All five are at commit 5f8de43, with the archives, assembly, Python and `src/` as they are here.
`records/README.md` lists them with the plant records from the Apple M4.

The archive was written on an Apple M4 by the arm64 build of the same sources, and an Apple M1 wrote
the same 1,329 bytes on 2026-11-20. The arm64 build is not in this repository, so there is no record
of either here; on Apple hardware the check you can run yourself is the Python one.

## What this does not show

- **It is not a compression record.** The decoder needs the 335 MB model, which the 1,329 bytes do
  not include. For scale only, `xz -9e` writes these 10,000 bytes to 3,664.
- **It is slow.** About half a second a token on one x86-64 core. The largest file opened on x86-64
  is this one, 10,000 bytes.
- **Two archives, one model.** The claim is checked for these files and this model, on the machines
  above.
- **It does not check your CPU for faults in general.** It exercises the instructions this decoder
  uses, on these inputs.
- **It says nothing about other runtimes.** MLX, PyTorch or llama.cpp running the same checkpoint
  produce different logits from these and from each other.

## What you are trusting

- **The model file.** `qwen3-0.6b.lb` is our conversion of
  [mlx-community/Qwen3-0.6B-4bit](https://huggingface.co/mlx-community/Qwen3-0.6B-4bit) (Apache-2.0,
  from [Qwen/Qwen3-0.6B](https://huggingface.co/Qwen/Qwen3-0.6B)). `open.sh` pins its SHA-256. The
  converter is not in this repository. The Python path does not use this file: it reads the
  upstream checkpoint and pins that file's hash.
- **The assembly.** `asm/decode.s`, `asm/dec_ulp.s` and `asm/encode.s` were emitted by the
  [Rail](https://github.com/Ledatic-Empire/rail) compiler from `src/*.rail` and the engine's Rail
  source, which is not in this repository; its arithmetic is in the assembly you assemble and in
  `src/MODEL.md`. `asm/MANIFEST.txt` names the compiler commit and each file's hash (its engine line
  names a commit of a private repository). `asm/kernels.s` and `asm/shims.s` are hand-written. The
  emitted files carry the Rail runtime's own comments.
- **Nothing else.** The expected hash is enwik8's, the checks are in `open.sh`, and `SHA256SUMS`
  holds the archives, the assembly, the Python and `src/` to the published bytes.

## Related work

- Ballé, Johnston and Minnen, [Integer Networks for Data Compression with Latent-Variable
  Models](https://research.google/pubs/integer-networks-for-data-compression-with-latent-variable-models/)
  (ICLR 2019), showed that a learned entropy model "can fail catastrophically if the computation of
  the prior differs even slightly" between sender and receiver, and fixed it with integer networks.
  railz is the same problem on a language model.
- Fabrice Bellard's [ts_zip](https://bellard.org/ts_zip/) compresses text with a language model that
  is "evaluated in a deterministic and reproducible way", so its output "does not depend on the
  exact GPU or CPU model nor on the number of configured threads". It is a real compressor, far
  faster than this. What railz adds is narrow: a published format and arithmetic, two independent
  implementations, and a decoder that refuses on a one-bit difference in a row, with the plant that
  shows it.
- [RepDL](https://arxiv.org/abs/2510.09180) (Xie, Zhang and Chen, 2025) makes training and inference
  bit-reproducible across environments for ordinary floating-point models, by correct rounding and
  fixed order. That is the general tool; this is one model and one test vector.

## If it fails on your machine

That is the interesting result. Open an issue with `out/records/open.txt` (or the Python output) and
the CPU model. `open.sh` says when a run crashed or timed out, which is a different thing from
opening to the wrong bytes.

## Files

    open.sh             the one command
    selftest.sh         a planted defect behind each check: ./selftest.sh, or ./selftest.sh py <snap>
    archive/            enwik4.rz (10,000 bytes in 1,329) and quick.rz (256 bytes in 185)
    asm/                the decoder, the planted decoder and the encoder as x86-64 assembly, with the
                        kernels and the shims that stand in for the macOS names
    py/                 the Python implementation: the model (qwen3_ref.py), the coder (railz.py),
                        open.py and plants.py
    src/                the format (NUMERICS.md), the model's arithmetic (MODEL.md), the Rail sources
                        the coder's assembly was emitted from, and the plant script
    records/            what the runs printed

Apache-2.0 (`LICENSE`; third-party material in `NOTICE`). The archives encode text from Wikipedia
(enwik8), which is under CC BY-SA.
