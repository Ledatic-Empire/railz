#!/bin/bash
# open.sh: open an archive written on an Apple M4, on your x86-64 Linux machine.
#
#   ./open.sh                         fetch the model and the token table, then run the three checks
#                                     on the 10,000-byte archive: about an hour
#   ./open.sh quick                   the same three checks on a 256-byte archive: about two minutes
#   MODEL=a.lb TABLE=a.tok ./open.sh  use files you already have (their hashes are still checked)
#
# The claim: the archive in archive/enwik4.rz (or quick.rz) opens here to the same SHA-256 it has on the
# machine that wrote it, and does not open with a decoder whose logits differ from the writer's in one bit.
#   1. the decoder opens the archive to the 10,000 (or 256) bytes whose SHA-256 is WANT
#   2. the same decoder with one logit raised one unit in the last place, once a chunk, must exit 1
#      naming chunk 0 and write no file
#   3. this machine's own encode of those bytes is the archive, byte for byte
# Exit 0 and a last line PASS only when all three hold. Records land in out/records.
set -u -o pipefail
case ${1:-full} in
  full)  NAME=enwik4
         WANT=321868b6f37a7bc0b1253c7fa04c3823de4a6f4a61f939cd514720d2aef38284    # sha256 of enwik8's first 10,000 bytes
         ARCH=becc8747478da3628a8db67524cf0ff5768b9d3cffd115c7fa3efa6fee02c7a1;;  # sha256 of archive/enwik4.rz
  quick) NAME=quick
         WANT=c01d16caf761b685b54ccab240e835d1e5186037b5677237df3a6f6fb0927130    # sha256 of enwik8's first 256 bytes
         ARCH=c735f7be1fd9b9659fecd5a40df174bbeac397fd4525fe3064f87e67704beb9f;;  # sha256 of archive/quick.rz
  *) echo "usage: ./open.sh [quick|full]"; exit 2;;
esac
LB_SHA=565e21a553419f4b587433809a49df9911d21a13a00788f0c989d97e4ae5e2be  # the model, 335,406,784 bytes
TOK_SHA=278e0fdb735241ca03ccedaac9c81520abcd9c5a86d750ebb0adfd6ae3707d35 # the token table, 4,626,432 bytes
REPO=${RAILZ_REPO:-Ledatic-Empire/railz}; TAG=${RAILZ_TAG:-v1}
abs() { case $1 in /*|"") echo "$1";; *) echo "$PWD/$1";; esac; }   # MODEL and TABLE may be relative to where you stand
LB=$(abs "${MODEL:-}"); TOK=$(abs "${TABLE:-}")
HERE=$(cd "$(dirname "$0")" && pwd); cd "$HERE" || exit 1
OUT="$HERE/out"

[ "$(uname -s)" = Linux ] && [ "$(uname -m)" = x86_64 ] || { echo "FAIL: this decoder is x86-64 Linux assembly; this machine is $(uname -s) $(uname -m)"; exit 2; }
for t in gcc sha256sum timeout cmp; do command -v $t > /dev/null || { echo "FAIL: $t is not installed"; exit 2; }; done
sha256sum -c --quiet SHA256SUMS || { echo "FAIL: a file here is not the one that was published"; exit 1; }

fetch() {  # <file name> <sha256>: into model/, unless it is already there with that hash
  local f="model/$1"
  if [ ! -f "$f" ] || [ "$(sha256sum "$f" | cut -c1-64)" != "$2" ]; then
    command -v curl > /dev/null || { echo "FAIL: curl is not installed"; exit 2; }
    mkdir -p model
    echo "fetching $1 from release $TAG of $REPO"
    curl -fL --retry 3 -o "$f" "https://github.com/$REPO/releases/download/$TAG/$1" || { echo "FAIL: could not fetch $1"; exit 1; }
  fi
}
[ -n "$LB" ] || { fetch qwen3-0.6b.lb $LB_SHA; LB="$HERE/model/qwen3-0.6b.lb"; }
[ -n "$TOK" ] || { fetch qwen3-0.6b.tok $TOK_SHA; TOK="$HERE/model/qwen3-0.6b.tok"; }
[ -f "$LB" ] && [ -f "$TOK" ] || { echo "FAIL: $LB or $TOK is not a file"; exit 1; }
[ "$(sha256sum "$LB" | cut -c1-64)" = $LB_SHA ] || { echo "FAIL: $LB is not the model (sha256 differs)"; exit 1; }
[ "$(sha256sum "$TOK" | cut -c1-64)" = $TOK_SHA ] || { echo "FAIL: $TOK is not the token table (sha256 differs)"; exit 1; }

rm -rf "$OUT"; mkdir -p "$OUT/bin" "$OUT/records"
R="$OUT/records/open.txt"; : > "$R"
say() { echo "$*" | tee -a "$R"; }
fail=0
build() { gcc -no-pie -o "$OUT/bin/$1" asm/$1.s asm/kernels.s asm/shims.s -lc -lm -lpthread -l:libcrypto.so.3 2> "$OUT/bin/$1.err" || { echo "FAIL: build $1"; tail -5 "$OUT/bin/$1.err"; exit 1; }; }
say "chip: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2 | xargs); $(nproc) cpus; $(gcc --version | head -1); $(getconf GNU_LIBC_VERSION)"
say "$(grep -m1 '^compiler' asm/MANIFEST.txt); $(grep -m1 '^engine' asm/MANIFEST.txt)"
say "archive: archive/$NAME.rz"
[ "$(sha256sum archive/$NAME.rz | cut -c1-64)" = $ARCH ] || { say "FAIL: archive/$NAME.rz is not the published archive"; exit 1; }
build decode; build dec_ulp; build encode
go() {  # <record name> <args...>; sets RC; one thread (LOWBIT_THREADS is the engine's name for it), an hour's limit
  local name=$1; shift
  LOWBIT_THREADS=1 timeout 3600 "$OUT/bin/$name" "$@" < /dev/null > "$OUT/records/$name.txt" 2>&1; RC=$?
}
# A program that did not finish says nothing about the arithmetic: name that apart from a wrong result.
why() {
  case $RC in
    124) echo " (it ran past the hour's limit and was stopped: a slow machine, not a wrong answer)";;
    132) echo " (illegal instruction: this CPU lacks an instruction the program uses; a crash, not a wrong answer)";;
    137) echo " (killed, most often for lack of memory: a crash, not a wrong answer)";;
    139) echo " (segmentation fault: a crash, not a wrong answer; please report it)";;
    *) [ $RC -gt 128 ] && echo " (killed by signal $((RC - 128)): a crash, not a wrong answer)";;
  esac
}

# 1. the archive opens here
[ $NAME = quick ] && echo "opening (about half a minute; the three checks take about two)" || echo "opening (20 to 30 minutes on a two-core machine; the three checks take about an hour)"
go decode "$LB" "$TOK" "$HERE/archive/$NAME.rz" "$OUT/$NAME.out"
got=$( [ -f "$OUT/$NAME.out" ] && sha256sum "$OUT/$NAME.out" | cut -c1-64)
if [ $RC = 0 ] && [ "$got" = $WANT ]; then say "ok   the archive opens on this chip: $(tail -1 "$OUT/records/decode.txt")"
else say "FAIL the archive did not open (rc $RC, sha256 ${got:-no file})$(why): $(tail -1 "$OUT/records/decode.txt" | cut -c1-160)"; fail=1; fi

# 2. one unit in the last place, once a chunk: it must not open
go dec_ulp "$LB" "$TOK" "$HERE/archive/$NAME.rz" "$OUT/plant.out"
if [ $RC = 1 ] && [ ! -e "$OUT/plant.out" ] && grep -q "^FAIL: chunk 0: the decoded bytes are not the archive's (mark differs)" "$OUT/records/dec_ulp.txt"; then
  say "ok   one logit one ulp up: $(grep -m1 '^FAIL' "$OUT/records/dec_ulp.txt") (rc 1, no file)"
else say "FAIL the one-ulp decoder did not fail as it must (rc $RC, file $([ -e "$OUT/plant.out" ] && echo written || echo absent))$(why): $(tail -1 "$OUT/records/dec_ulp.txt" | cut -c1-160)"; fail=1; fi

# 3. this chip's encode is the archive
if [ -f "$OUT/$NAME.out" ]; then
  go encode "$LB" "$TOK" "$OUT/$NAME.out" "$OUT/here.rz" 1024
  if [ $RC = 0 ] && cmp -s "$OUT/here.rz" archive/$NAME.rz; then say "ok   this chip's archive is the published one, byte for byte: $(tail -1 "$OUT/records/encode.txt")"
  else say "FAIL this chip's archive is not the published one (rc $RC)$(why): $(tail -1 "$OUT/records/encode.txt" | cut -c1-160)"; fail=1; fi
else say "FAIL no decoded file to encode"; fail=1; fi

[ $fail = 0 ] && say PASS || say FAIL
exit $fail
