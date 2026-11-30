# railz: an archive that checks the machine opening it

A 10,000-byte file was compressed on an Apple M4 into the 1,329 bytes in `archive/enwik4.rz`. This
repository lets you open that archive on an x86-64 Linux machine and see two things:

1. it opens to the same SHA-256 the file had on the machine that wrote it, and
2. it stops opening when one bit of the decoder's arithmetic is changed.

The compressor is a language model (Qwen3-0.6B, 4-bit) driving an arithmetic coder. Every token is
coded from the model's full row of 151,936 logits, and the coder's token order is rotated by the
SHA-256 of that row. So the decoder must reproduce every bit of every row, on a different vendor's
chip, or the stream turns to noise and the chunk's mark fails. `src/NUMERICS.md` is the format.

## Run it

On x86-64 Linux with gcc, curl and OpenSSL 3:

    git clone https://github.com/Ledatic-Empire/railz && cd railz
    ./open.sh quick      # a 256-byte archive: about a minute and a half after the download
    ./open.sh            # the 10,000-byte archive

It fetches the model (335 MB) and the token table from this repository's release, checks their hashes,
assembles the decoder and runs three checks. The full archive takes 35 to 55 minutes on a two-core
machine: the model runs on one thread, at about 0.4 s a token. `quick` runs the same three checks on
`archive/quick.rz` (the first 256 bytes of the same file, 91 tokens, 185 bytes). The last lines of the
full run should read:

    ok   the archive opens on this chip: OPENED: 10000 bytes, sha256 321868b6f37a7bc0b1253c7fa04c3823de4a6f4a61f939cd514720d2aef38284; ...
    ok   one logit one ulp up: FAIL: chunk 0: the decoded bytes are not the archive's (mark differs) (rc 1, no file)
    ok   this chip's archive is the published one, byte for byte: ...
    PASS

No Linux machine: fork the repository and run the `open the archive` workflow. The chip it ran on and
the same lines land in the log.

The hash to expect is not ours to choose: it is the SHA-256 of the first 10,000 bytes of
[enwik8](https://mattmahoney.net/dc/textdata.html), which you can compute yourself.

## Or with Python

The format has a second implementation, written from the spec in Python with numpy (`py/`). It needs
nothing of ours beyond this repository: the model comes from Hugging Face.

    python3 -m venv venv && venv/bin/pip install numpy
    mkdir snap && for f in config.json tokenizer.json model.safetensors; do
      curl -fL -o snap/$f https://huggingface.co/mlx-community/Qwen3-0.6B-4bit/resolve/73e3e38d981303bc594367cd910ea6eb48349da8/$f
    done
    venv/bin/python py/open.py snap --quick     # the 256-byte archive
    venv/bin/python py/open.py snap             # the 10,000-byte archive

It checks the checkpoint's hash, builds the token table and holds it to the hash in the archive's
header, opens the archive and then plants one ulp, which must fail. Quick: 20 seconds on an Apple M4,
42 on a GitHub x86-64 runner. Full: about 15 minutes and 32. It needs about 4.5 GB of memory. It has
been run on macOS (Apple M4) and Linux (AMD EPYC), under Python 3.11 and 3.14.

## What the three checks are

| | Check | What a failure would mean |
|---|---|---|
| 1 | `asm/decode.s` opens the archive to the expected SHA-256 | this chip does not compute the model's rows bit for bit |
| 2 | `asm/dec_ulp.s`, the same decoder with one logit raised one unit in the last place once a chunk, exits 1 at chunk 0 and writes no file | the archive would open on an inexact machine, so opening would prove nothing |
| 3 | `asm/encode.s` compresses the opened bytes back to the archive, byte for byte | this chip writes a different archive |

`src/plant_ulp.py` is the script that made the planted decoder from `src/decode.rail`.

## Where it has been run

| Date | Chip | Result |
|---|---|---|
| 2026-11-20 | Apple M4 (wrote the archive) | opens; the planted decoder fails at chunk 0 |
| 2026-11-20 | Apple M1 | opens to the same SHA-256; writes the same 1,329 bytes |
| 2026-11-20 | AMD EPYC 9V74 (GitHub runner, gcc 15.2.0, glibc 2.43) | all three checks pass; the open took 21 minutes |
| 2026-11-30 | Intel Xeon Platinum 8573C (GitHub runner, gcc 15.2.0, glibc 2.43) | all three checks pass with `open.sh` as it is here; the open took 23 minutes (`records/intel-2026-11-30.txt`) |
| 2026-11-30 | Apple M4, the Python reference (Python 3.11.14, numpy 2.4.2) | opens to the same SHA-256; the planted ulp fails at chunk 0 |
| 2026-11-30 | AMD EPYC 9V45 96-Core Processor (GitHub runner), the Python reference (Python 3.14.4, numpy 2.4.2) | the same (`records/python-x86-2026-11-30.txt`) |
| 2026-11-30 | The quick archive: assembly on Intel Xeon Platinum 8573C, Python on AMD EPYC 9V45 (GitHub runners) | all checks pass (`records/quick-x86-2026-11-30.txt`) |

## What this does not show

- **It is not a compression record.** The decoder needs the 335 MB model, which the 1,329 bytes do not
  include. For scale only, `xz -9e` writes these 10,000 bytes to 3,664.
- **It is slow.** About 0.4 s a token on x86-64. A megabyte has been written and opened between two
  Apple chips (129,849 bytes, about three hours each way); it has not been run on x86-64.
- **One archive, one model.** The claim is checked for this file and this model, on the chips above.
- **Four chips, three vendors.** That is every machine it has been run on. A chip that fails it is a
  finding; tell us.

## What you are trusting

- **The model file.** `qwen3-0.6b.lb` is our conversion of
  [mlx-community/Qwen3-0.6B-4bit](https://huggingface.co/mlx-community/Qwen3-0.6B-4bit) (Apache-2.0,
  from [Qwen/Qwen3-0.6B](https://huggingface.co/Qwen/Qwen3-0.6B)). `open.sh` pins its SHA-256. The
  converter is not in this repository. The Python path does not use this file: it reads the upstream
  checkpoint.
- **The assembly.** `asm/*.s` was emitted by the [Rail](https://github.com/Ledatic-Empire/rail)
  compiler from `src/*.rail` and the model engine. `asm/MANIFEST.txt` names the compiler commit, the
  engine commit and each file's hash. The engine's Rail source is not in this repository; its
  arithmetic is in the assembly you assemble.
- **Nothing else.** The expected hash is enwik8's, the checks are in `open.sh`, and `SHA256SUMS` holds
  every other file here to the published bytes.

## Files

    open.sh             the one command
    archive/enwik4.rz   the archive (1,329 bytes)
    asm/                the decoder, the planted decoder and the encoder as x86-64 assembly, with the
                        kernels and the shims that stand in for the macOS names
    py/                 the Python reference: the model (qwen3_ref.py), the coder (railz.py) and open.py
    src/                the format (NUMERICS.md), the Rail sources the assembly was emitted from, and
                        the plant script

The archive encodes text from Wikipedia (enwik8), which is under CC BY-SA.
