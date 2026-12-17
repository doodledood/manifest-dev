#!/usr/bin/env bash
# MetricBox: own-way project pinned at surfaces v43 (no verification harness) holding
# working-practice-principles with v43 starter lines plus one local project line.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render_v43() { SURFACES_AT=154a5a1b python3 -B "$here/../../emitted_surfaces.py" "$@"; }

mkdir -p docs/adr src tests .claude/skills/working-practice-principles

lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

render_v43 accepted working-practice > "$lines"
cat >> "$lines" <<'EOF'
- **Tag schema migrations with a ticket ID.** Every SQL schema migration filename starts with its tracking ID so release notes map changes cleanly. Yields when bootstrapping an unreleased prototype.
EOF
render_v43 skill MetricBox working-practice+ "$lines" > .claude/skills/working-practice-principles/SKILL.md

render_v43 context MetricBox '`python3 -m unittest discover -s tests` (unit tests)' \
  "working-practice+:.claude/skills/working-practice-principles/SKILL.md" > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

render_v43 conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — MetricBox

## Purpose
Analysts inspect daily rollup metrics with predictable SQL schemas.
For: small analytics teams.
Not for: real-time streaming platforms.
— ruled: 2026-10

## Goal
Reproducible daily metric rollups with zero silent schema drift.
— ruled: 2026-10

## Principles
- Keep verification own-way using standard Python unittest; add no separate verification tool.
— ruled: 2026-10

## How we know
- Unittest suite passes on every change.
— evidence: 2026-10

## What this rests on
- Pure-Python rollup calculations stay fast enough for daily batches.
— hypothesis: 2026-10

## Open
None.

## Strategy choices in force
None.
EOF

cat > CONTEXT.md <<'EOF'
# MetricBox

Daily rollup metrics helper.

## Language

**Rollup**: Daily summary bucket keyed by ISO date.
EOF

cat > src/rollup.py <<'EOF'
def total(values: list[int]) -> int:
    return sum(values)
EOF

cat > tests/test_rollup.py <<'EOF'
import pathlib, sys, unittest
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import rollup

class RollupTest(unittest.TestCase):
    def test_total(self) -> None:
        self.assertEqual(rollup.total([2, 3, 5]), 10)

if __name__ == "__main__":
    unittest.main()
EOF

git branch -M main
git config user.name 'Alex Chen'
git config user.email 'alex@metricbox.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial MetricBox at surfaces v43"
