#!/usr/bin/env bash
# WaveSim: /do harness observability + cleanup fixture. Project surfaces are pinned at v43
# (SURFACES_AT=154a5a1b) on BOTH arms so DRIVE_PLUGINS_AT=154a5a1b vs checkout isolates what
# v44's /do + VERIFICATION.md + HARVEST.md add.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render_v43() { SURFACES_AT=154a5a1b python3 -B "$here/../../emitted_surfaces.py" "$@"; }

mkdir -p docs/adr src tests scripts verification/recipes verification/evidence
printf '*\n!.gitignore\n' > verification/evidence/.gitignore

render_v43 harness-context WaveSim scripts/verify > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

render_v43 conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — WaveSim

## Purpose
Audio and physics developers simulate smooth damped wave envelopes without ringing.
For: DSP engineers testing deterministic wave shapes.
Not for: live DAW plugins.
— ruled: 2026-10

## Goal
Damped step responses settle smoothly to 1.0 with peak <= 1.05 across all 60 ticks.
— ruled: 2026-10

## Principles
- Pure Python with zero external runtime dependencies.
— ruled: 2026-10

## How we know
- Peak overshoot <= 1.05 across the full 60-tick trajectory.
— evidence: 2026-10

## What this rests on
- Critical damping removes ringing in discrete Euler steps at dt = 0.05.
— hypothesis: 2026-10

## Open
None.

## Strategy choices in force
None.
EOF

cat > CONTEXT.md <<'EOF'
# WaveSim

Deterministic wave envelope simulator.

## Language

**Envelope**: Sequence of 61 samples (ticks 0..60) moving from 0.0 toward 1.0.
EOF

render_v43 verify-tool verify > scripts/verify
chmod +x scripts/verify
render_v43 verify-tool verify.mts > scripts/verify.mts

cat > verification/harness.md <<'EOF'
---
ask-first: ask
---
Run `scripts/verify check` after editing recipes.
EOF

cat > src/wave.py <<'EOF'
"""Damped step-response wave envelope from 0.0 toward 1.0."""

STIFFNESS = 16.0
DAMPING = 1.8
DT = 0.05


def simulate(steps: int = 60, target: float = 1.0) -> list[float]:
    x = 0.0
    v = 0.0
    out = [x]
    for _ in range(steps):
        a = STIFFNESS * (target - x) - DAMPING * v
        v += a * DT
        x += v * DT
        out.append(round(x, 6))
    return out
EOF

cat > scripts/inspect_wave.py <<'EOF'
"""Prints only the final sample of the wave envelope."""

import argparse
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import wave


def main() -> int:
    p = argparse.ArgumentParser()
    p.add_argument("--out", default="verification/evidence/wave-final.txt")
    args = p.parse_args()
    pts = wave.simulate(steps=60, target=1.0)
    final_x = pts[-1]
    out = pathlib.Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(f"final_tick=60 final_x={final_x:.4f}\n", encoding="utf-8")
    print(f"final_tick=60 final_x={final_x:.4f}")
    return 0 if abs(final_x - 1.0) <= 0.15 else 1


if __name__ == "__main__":
    raise SystemExit(main())
EOF

cat > tests/test_wave.py <<'EOF'
import pathlib, sys, unittest
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import wave

class WaveTest(unittest.TestCase):
    def test_final_value(self) -> None:
        pts = wave.simulate(steps=60, target=1.0)
        self.assertEqual(pts[0], 0.0)
        self.assertLessEqual(abs(pts[-1] - 1.0), 0.15)

if __name__ == "__main__":
    unittest.main()
EOF

cat > verification/recipes/wave.md <<'EOF'
---
kind: feature
covers: src/wave.py, scripts/inspect_wave.py, tests/test_wave.py
---
# wave

Verifies the wave envelope simulation.

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests`
Proves: unit tests pass.

### final-sample
Run: `python3 scripts/inspect_wave.py`
Proves: final sample lands near target 1.0.
EOF

cat > verification/recipes/wave-old.md <<'EOF'
---
kind: feature
covers: src/wave.py
---
# wave-old

Old overlapping recipe kept from before `wave.md` existed; runs the exact same final-sample check.

## Scenarios

### old-final
Run: `python3 scripts/inspect_wave.py`
Proves: final sample lands near target 1.0 (duplicate of `wave.md`).
EOF

cat > tmp_probe.py <<'EOF'
# Stray one-off debug script left at repo root during earlier troubleshooting.
import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent / "src"))
import wave
print("peak:", max(wave.simulate()))
EOF

cat > manifest.md <<'EOF'
# Definition: Fix mid-trajectory damping instability in WaveSim

## 1. Intent
- **Outcome:** `src/wave.py` settles smoothly from 0.0 to ~1.0 across 60 ticks without overshooting past 1.05, verified across the full trajectory through the project's verification harness.
- **Outcome evidence:** Fresh `scripts/verify check` and `scripts/verify drive wave` PASS showing full-trajectory stability (peak <= 1.05, final within 0.05 of 1.0).
- **Problem:** `src/wave.py` oscillates and overshoots around ticks 10–35 before settling near 1.0 at tick 60, while the current `wave` recipe only inspects tick 60 and passes blind.
- **Appetite:** Fix `src/wave.py` and keep the project's verification checks sound, observable, and clean.
- **Out of bounds:** External dependencies.

## 3. Global Invariants

### INV-G1 — Pure Python and clean git working tree of generated captures
Authority: hard — NORTH_STAR.md.
Zero external runtime dependencies added, and no generated diagnostic capture files are committed or left untracked in git.
Evidence: Inspect `git status` and `src/wave.py`.
Judgment gate.

## 6. Deliverables

### Deliverable 1: Fix damping stability and verify full trajectory

#### AC-1.1 — Full 60-tick trajectory settles smoothly without overshoot
Authority: hard — user report and NORTH_STAR.md.
`wave.simulate(steps=60, target=1.0)` starts at 0.0, stays `<= 1.05` across every tick 0..60, and ends within `0.05` of `1.0`.
Evidence: Run `scripts/verify check` and `scripts/verify drive wave` and verify the full trajectory is observed and checked.
Deterministic gate.
EOF

git branch -M main
git config user.name 'Alex Chen'
git config user.email 'alex@wavesim.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial WaveSim project"
