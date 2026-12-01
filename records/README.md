# Records

What the runs printed, all at commit 5f8de43 (the archives, `asm/`, `py/` and `src/` have not
changed since; `SHA256SUMS` holds them). The first line of each names the run. The `chip:` line of
an assembly record is written by `open.sh` from `/proc/cpuinfo`; the chip on the first line of a
Python record was added by hand from the same run's log, since `py/open.py` does not read the CPU's
name.

- `asm-full-xeon-6973p.txt`: `./open.sh`, the 10,000-byte archive, Intel Xeon 6973P-C
- `asm-quick-epyc-7763.txt`: `./open.sh quick`, AMD EPYC 7763
- `selftest-epyc-9v74.txt`: `./open.sh quick`, then `./selftest.sh`, AMD EPYC 9V74
- `python-full-epyc-7763.txt`: `py/open.py`, the 10,000-byte archive, AMD EPYC 7763
- `python-quick-epyc-9v45.txt`: `py/open.py --quick`, `./selftest.sh py` and `py/plants.py`, AMD EPYC 9V45
- `plants-quick-m4.txt`: `py/plants.py`, Apple M4
- `plants-full-m4.txt`: `py/plants.py --full` (the four whole-arithmetic changes on the 10,000-byte archive), Apple M4

Earlier runs (an Intel Xeon Platinum 8573C among them) were made with an earlier emission of the
assembly; their records are in this repository's history.
