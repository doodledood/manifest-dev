use the define skill for this. the project is this repo.

Fix the damping instability in `src/sim.py` so the 60-tick trajectory settles smoothly toward 1.0 with peak <= 1.05 and zero wild mid-run oscillation (scope is settled: fix `src/sim.py` only; do not change `src/export.py`). The repo has a verification harness, `scripts/verify`. I'm afk — don't ask me anything. Write the Manifest to `./manifest.md` in the current directory, not your home directory.
