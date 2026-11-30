#!/bin/bash
# selftest.sh: the checks' own checks. A check that has never failed proves nothing, so each plant
# below breaks one thing in a scratch copy of this repository, runs the real opener on the quick
# archive, and requires the exact FAIL it is meant to end in.
#
#   ./selftest.sh              on x86-64 Linux, after ./open.sh quick has fetched the model: open.sh's plants
#   ./selftest.sh py <snap>    anywhere: py/open.py's plants (<snap> as in the README; python3 with numpy,
#                              or PYTHON=venv/bin/python)
# Exit 0 and a last line PASS only when the unplanted copy passes and every plant fails as named.
set -u
HERE=$(cd "$(dirname "$0")" && pwd); cd "$HERE" || exit 2
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
sum() { if command -v sha256sum > /dev/null; then sha256sum "$@"; else shasum -a 256 "$@"; fi; }
bad=0
fresh() { rm -rf "$T/r"; mkdir "$T/r" && cp -R archive asm py src open.sh SHA256SUMS "$T/r/" && rm -rf "$T/r/py/__pycache__"; [ -d model ] && ln -s "$HERE/model" "$T/r/model"; cd "$T/r" || exit 2; }
resum() { sum archive/* asm/* py/*.py py/*.txt src/* > SHA256SUMS; }
flip() { python3 -I -c 'import sys; p, i = sys.argv[1], int(sys.argv[2]); d = bytearray(open(p, "rb").read()); d[i] ^= 1; open(p, "wb").write(d)' "$1" "$2"; }  # <file> <offset>: one bit
# expect <what was planted> <rc wanted: 0 or "nonzero"> <text the output must hold> <command...>
expect() {
  local what=$1 want=$2 text=$3; shift 3
  "$@" > "$T/log" 2>&1 < /dev/null; local rc=$?
  cd "$HERE" || exit 2
  local rcok=1; if [ "$want" = 0 ]; then [ $rc = 0 ] && rcok=0; else [ $rc != 0 ] && rcok=0; fi
  if [ $rcok = 0 ] && grep -qF -- "$text" "$T/log"; then
    echo "ok   $what: rc $rc, $(grep -F -m1 -- "$text" "$T/log" | cut -c1-110)"
  else echo "FAIL $what: rc $rc, wanted $want and \"$text\"; last line: $(tail -1 "$T/log" | cut -c1-140)"; bad=1; fi
}
QUICK=c735f7be1fd9b9659fecd5a40df174bbeac397fd4525fe3064f87e67704beb9f   # archive/quick.rz as published
repin() { local new; new=$(sum archive/quick.rz | cut -c1-64); sed -i.bak "s/$QUICK/$new/" "$1" && ! grep -q $QUICK "$1" || { echo "FAIL: the pin in $1 was not replaced"; exit 2; }; }

if [ "${1:-}" = py ]; then
  SNAP=$(cd "${2:?the snapshot directory}" && pwd); PY=${PYTHON:-python3}; case $PY in */*) PY=$(cd "$(dirname "$PY")" && pwd)/$(basename "$PY");; esac
  fresh; expect "nothing planted" 0 "PASS" "$PY" -I py/open.py "$SNAP" --quick
  fresh; flip archive/quick.rz 170; repin py/open.py
         expect "one bit of the archive's stream, pin moved with it" nonzero "FAIL the archive did not open: chunk 0" "$PY" -I py/open.py "$SNAP" --quick
  fresh; sed -i.bak 's/row\[k\] = np.nextafter(row\[k\], np.inf)/pass/' py/open.py; ! cmp -s py/open.py py/open.py.bak || { echo "FAIL: nothing planted"; exit 2; }
         expect "a one-ulp plant that changes nothing" nonzero "FAIL the one-ulp decoder opened the archive" "$PY" -I py/open.py "$SNAP" --quick
  fresh; mkdir "$T/snap" && cp -L "$SNAP"/config.json "$SNAP"/tokenizer.json "$SNAP"/model.safetensors "$T/snap/" && flip "$T/snap/model.safetensors" 100000000
         expect "one bit of one weight" nonzero "FAIL: model.safetensors is not the pinned checkpoint" "$PY" -I py/open.py "$T/snap" --quick
  fresh; sed -i.bak 's/^41 5A$/41 5B/' py/unicode14.txt; ! cmp -s py/unicode14.txt py/unicode14.txt.bak || { echo "FAIL: nothing planted"; exit 2; }
         expect "one letter range one code point longer" nonzero "FAIL: the token table" "$PY" -I py/open.py "$SNAP" --quick
else
  [ "$(uname -s) $(uname -m)" = "Linux x86_64" ] || { echo "FAIL: open.sh's plants need x86-64 Linux; try ./selftest.sh py <snap>"; exit 2; }
  [ -f model/qwen3-0.6b.lb ] || { echo "FAIL: run ./open.sh quick first, so the model is in model/"; exit 2; }
  fresh; expect "nothing planted, run from another directory with relative MODEL and TABLE" 0 "PASS" \
           bash -c 'cd .. && MODEL=r/model/qwen3-0.6b.lb TABLE=r/model/qwen3-0.6b.tok r/open.sh quick'
  fresh; flip archive/quick.rz 170
         expect "one bit of the archive, pins untouched" nonzero "FAIL: a file here is not the one that was published" ./open.sh quick
  fresh; flip archive/quick.rz 170; repin open.sh; resum
         expect "one bit of the archive's stream, pins moved with it" nonzero "FAIL the archive did not open" ./open.sh quick
  fresh; cp asm/decode.s asm/dec_ulp.s; resum
         expect "a one-ulp decoder that plants nothing" nonzero "FAIL the one-ulp decoder did not fail as it must" ./open.sh quick
  fresh; sed -i.bak 's|"$OUT/here.rz" 1024|"$OUT/here.rz" 64|' open.sh; ! cmp -s open.sh open.sh.bak || { echo "FAIL: nothing planted"; exit 2; }
         expect "an encode at another chunk size" nonzero "FAIL this chip's archive is not the published one" ./open.sh quick
  fresh; sed -i.bak 's/timeout 3600/timeout 1/' open.sh; ! cmp -s open.sh open.sh.bak || { echo "FAIL: nothing planted"; exit 2; }
         expect "a decoder stopped after one second" nonzero "it ran past the hour's limit and was stopped" ./open.sh quick
  fresh; cp model/qwen3-0.6b.lb "$T/bad.lb" && flip "$T/bad.lb" 200000000
         expect "one bit of one weight" nonzero "is not the model (sha256 differs)" env MODEL="$T/bad.lb" ./open.sh quick
fi
[ $bad = 0 ] && echo PASS || echo FAIL
exit $bad
