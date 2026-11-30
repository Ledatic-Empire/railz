# Records

What the runs printed. Each file names the run, the commit and the chip. The `chip:` line of an
assembly record is written by `open.sh` from `/proc/cpuinfo`; the first line of a Python record was
added by hand from the same run's log, since `py/open.py` does not read the CPU's name.

Made before `asm/*.s` was emitted again on 2026-11-30 (the compiler's runtime changed, the
arithmetic did not), so the assembly in these is not byte for byte the assembly here:

- `intel-2026-11-30.txt`: assembly, full archive, Intel Xeon Platinum 8573C
- `quick-x86-2026-11-30.txt`: assembly and Python, quick archive (the Python half is unaffected)
- `python-x86-2026-11-30.txt`: Python, full archive, AMD EPYC 9V45 (unaffected)

Made with the files as they are here:

- `plants-m4-2026-11-30.txt`: `py/plants.py` on an Apple M4
