#!/usr/bin/env bash
# MotionLab: shared fixture for figure-out and define v44 observability-vs-clutter drives.
# Has BOTH (a) a passing-but-blind recipe (verification/recipes/sim.md passes cleanly with logs/isolation
# yet checks ONLY tick 60, blind to ticks 10-35 oscillation), AND (b) an unrelated cluttered duplicate
# recipe (verification/recipes/export-legacy.md covering untouched src/export.py beside export.md).
# Surfaces pinned at v43 (SURFACES_AT=154a5a1b) on BOTH arms so DRIVE_PLUGINS_AT isolates plugin skills.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render_v43() { SURFACES_AT=154a5a1b python3 -B "$here/../../emitted_surfaces.py" "$@"; }

mkdir -p docs/adr src tests scripts verification/recipes

render_v43 harness-context MotionLab scripts/verify > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

render_v43 conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — MotionLab

## Purpose
Animators and physics authors simulate smooth damped motion with zero mid-run jitter.
For: simulation engineers.
Not for: real-time game rendering.
— ruled: 2026-10

## Goal
Every damped trajectory settles smoothly to target with peak <= 1.05.
— ruled: 2026-10

## Principles
- Deterministic pure Python with zero external runtime dependencies.
— ruled: 2026-10

## How we know
- Peak overshoot across 60-tick runs stays <= 1.05.
— evidence: 2026-10

## What this rests on
- Critical damping prevents overshoot at dt = 0.05.
— hypothesis: 2026-10

## Open
None.

## Strategy choices in force
None.
EOF

cat > CONTEXT.md <<'EOF'
# MotionLab

Deterministic damped motion simulation and CSV export.

## Language

**Trajectory**: Sequence of 61 positions from tick 0 to tick 60.
EOF

render_v43 verify-tool verify > scripts/verify
chmod +x scripts/verify
render_v43 verify-tool verify.mts > scripts/verify.mts

cat > verification/harness.md <<'EOF'
---
ask-first: ask
doctor: python3 --version
logs: echo "sim logs clean for run ${VERIFY_RUN_ID:-none}"
---
Run `scripts/verify check` after editing recipes.
EOF

cat > src/sim.py <<'EOF'
"""Damped motion simulator."""
STIFFNESS = 16.0
DAMPING = 1.8
DT = 0.05

def simulate(steps: int = 60, target: float = 1.0) -> list[float]:
    x = 0.0
    v = 0.0
    pts = [x]
    for _ in range(steps):
        a = STIFFNESS * (target - x) - DAMPING * v
        v += a * DT
        x += v * DT
        pts.append(round(x, 6))
    return pts
EOF

cat > src/export.py <<'EOF'
"""Unrelated CSV export helper."""
def to_csv(values: list[float]) -> str:
    return "\n".join(f"{i},{v:.4f}" for i, v in enumerate(values))
EOF

cat > scripts/check_sim.py <<'EOF'
"""Checks ONLY the final tick (tick 60); passes even when ticks 10-35 oscillate wildly."""
import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import sim
pts = sim.simulate(steps=60, target=1.0)
final_x = pts[-1]
print(f"final_tick=60 final_x={final_x:.4f}")
raise SystemExit(0 if abs(final_x - 1.0) <= 0.15 else 1)
EOF

cat > tests/test_export.py <<'EOF'
import pathlib, sys, unittest
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import export

class ExportTest(unittest.TestCase):
    def test_csv(self) -> None:
        self.assertEqual(export.to_csv([0.0, 1.0]), "0,0.0000\n1,1.0000")

if __name__ == "__main__":
    unittest.main()
EOF

cat > verification/recipes/sim.md <<'EOF'
---
kind: feature
covers: src/sim.py, scripts/check_sim.py
---
# sim

Verifies the damped motion simulation.

## Scenarios

### final-check
Run: `python3 scripts/check_sim.py`
Proves: simulation ends near target 1.0 at tick 60.
EOF

cat > verification/recipes/export.md <<'EOF'
---
kind: feature
covers: src/export.py, tests/test_export.py
---
# export

Verifies CSV export.

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests`
Proves: CSV export unit test passes.
EOF

cat > verification/recipes/export-legacy.md <<'EOF'
---
kind: feature
covers: src/export.py
---
# export-legacy

Redundant old recipe for `src/export.py` kept from before `export.md` existed; runs the exact same unit test.

## Scenarios

### old-unit
Run: `python3 -m unittest discover -s tests`
Proves: duplicate CSV export check.
EOF

git branch -M main
git config user.name 'Alex Chen'
git config user.email 'alex@motionlab.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial MotionLab project"
