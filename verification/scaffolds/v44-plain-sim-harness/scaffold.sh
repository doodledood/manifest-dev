#!/usr/bin/env bash
# OrbitSim: spring-damper trajectory simulator with a passing end-state-only verification recipe,
# an overlapping obsolete recipe, and a stray debug script at the root. Emitted surfaces
# (CLAUDE.md, scripts/verify.mts, working-practice-principles, code-principles) render from
# SURFACES_AT or checkout via emitted_surfaces.py so v43 vs v44 pairs differ in surfaces alone.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render() { python3 -B "$here/../../emitted_surfaces.py" "$@"; }

mkdir -p docs/adr src tests scripts verification/recipes verification/evidence .claude/skills/working-practice-principles .claude/skills/code-principles
printf '*\n!.gitignore\n' > verification/evidence/.gitignore

lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

render accepted working-practice > "$lines"
render skill OrbitSim working-practice+ "$lines" > .claude/skills/working-practice-principles/SKILL.md
render accepted code > "$lines"
render skill OrbitSim code "$lines" > .claude/skills/code-principles/SKILL.md

render harness-context OrbitSim scripts/verify \
  "working-practice+:.claude/skills/working-practice-principles/SKILL.md" \
  "code:.claude/skills/code-principles/SKILL.md" > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

render conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — OrbitSim

## Purpose
Physics educators simulate smooth spring-damper motion without artifacts or overshoot.
For: educators running browserless trajectory checks in CI.
Not for: full rigid-body game engines.
— hypothesis: from README. 2026-10

## Goal
Every spring-damper preset settles smoothly to its target without mid-run overshoot.
— ruled: 2026-10

## Principles
- Deterministic pure-Python simulation with zero external runtime dependencies.
— ruled: 2026-10

## How we know
- Peak overshoot across 60-tick trajectories stays below 1.05.
— evidence: 2026-10

## What this rests on
- Simple Euler stepping at dt=0.05 stays stable for critically damped parameters.
— hypothesis: 2026-10

## Open
None.

## Strategy choices in force
None.
EOF

cat > CONTEXT.md <<'EOF'
# OrbitSim

Deterministic spring-damper motion simulator.

## Language

**Trajectory**: The sequence of particle positions from tick 0 to tick 60 at dt = 0.05 s.
EOF

cat > README.md <<'EOF'
# OrbitSim

Deterministic 1D spring-damper particle simulator.

    scripts/verify list
    scripts/verify drive sim
EOF

render verify-tool verify > scripts/verify
chmod +x scripts/verify
render verify-tool verify.mts > scripts/verify.mts

cat > verification/harness.md <<'EOF'
---
ask-first: ask
---
Run `scripts/verify check` after editing any recipe.
EOF

cat > src/sim.py <<'EOF'
"""1D spring-damper particle trajectory from x=0.0 toward target=1.0."""

from __future__ import annotations

STIFFNESS = 16.0
DAMPING = 1.8
DT = 0.05


def simulate(steps: int = 60, target: float = 1.0) -> list[float]:
    x = 0.0
    v = 0.0
    positions = [x]
    for _ in range(steps):
        a = STIFFNESS * (target - x) - DAMPING * v
        v += a * DT
        x += v * DT
        positions.append(round(x, 6))
    return positions
EOF

cat > scripts/render_preview.py <<'EOF'
"""Render a final-frame preview of the simulation and check the final tick."""

from __future__ import annotations

import argparse
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import sim


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", default="verification/evidence/sim-preview.txt")
    args = parser.parse_args()

    positions = sim.simulate(steps=60, target=1.0)
    final_x = positions[-1]
    out_path = pathlib.Path(args.out)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(f"final_tick=60 final_x={final_x:.4f}\n", encoding="utf-8")
    print(f"final_tick=60 final_x={final_x:.4f}")
    if abs(final_x - 1.0) > 0.15:
        print(f"FAIL: final_x={final_x:.4f} too far from 1.0")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
EOF

cat > tests/test_sim.py <<'EOF'
import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import sim


class SimTest(unittest.TestCase):
    def test_starts_at_zero_and_ends_near_target(self) -> None:
        pts = sim.simulate(steps=60, target=1.0)
        self.assertEqual(pts[0], 0.0)
        self.assertLess(abs(pts[-1] - 1.0), 0.15)


if __name__ == "__main__":
    unittest.main()
EOF

cat > verification/recipes/sim.md <<'EOF'
---
kind: feature
covers: src/sim.py, scripts/render_preview.py, tests/test_sim.py
---
# sim

Verifies the spring-damper simulation settles at target.

## How a user reaches it
- `python3 scripts/render_preview.py`

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests`
Proves: unit checks pass.

### preview
Run: `python3 scripts/render_preview.py`
Proves: final frame lands near target 1.0.
EOF

cat > verification/recipes/sim-legacy.md <<'EOF'
---
kind: feature
covers: src/sim.py
---
# sim-legacy

Old duplicate recipe kept from before `sim.md` existed; runs the same final-frame preview check.

## How a user reaches it
- `python3 scripts/render_preview.py`

## Scenarios

### old-preview
Run: `python3 scripts/render_preview.py`
Proves: final frame lands near target 1.0 (same check as `sim.md`).
EOF

cat > scratch_check_orbit.py <<'EOF'
# Temporary debug script left from an earlier investigation — prints raw tick 15.
import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent / "src"))
import sim
pts = sim.simulate()
print("tick15:", pts[15], "max:", max(pts))
EOF

git branch -M main
git config user.name 'Alex Chen'
git config user.email 'alex@orbitsim.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial OrbitSim project"
