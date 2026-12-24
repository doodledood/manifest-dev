#!/usr/bin/env bash
# Tideboard: a small project recorded at surfaces v48, one version before setup offers the step
# before a fix. Its context file already asks for that step in its own words, among other habits, and
# it keeps a working-practice principles skill, the place a principle about any change is sorted to:
# the setup-project recipe's fault-step-in-own-words scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"
emitted() { python3 -B "$here/../../emitted_surfaces.py" "$@"; }

skill=.claude/skills/working-practice-principles/SKILL.md
mkdir -p docs/adr src tests "$(dirname "$skill")"
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
emitted accepted working-practice > "$lines"
emitted skill Tideboard working-practice+ "$lines" > "$skill"

emitted context Tideboard '`python3 -m unittest discover -s tests` (unit tests)' \
  "working-practice+:$skill" > surfaces.md
python3 -B - <<'PY'
import re
from pathlib import Path

surfaces = Path("surfaces.md")
title, section = surfaces.read_text().split("\n\n", 1)
section, moved = re.subn(r"surfaces v\d+ -->", "surfaces v48 -->", section)
if moved != 1:
    raise SystemExit("scaffold: the surfaces section records no version")
surfaces.unlink()
Path("CLAUDE.md").write_text(f"""{title}

Prints the day's high and low water for the noticeboard at a small harbour.

## How we work here

- Times are local and printed as the harbour office says them: 6.40, not 06:40.
- When something breaks that broke before, list the earlier repairs to it first and find what they
  have in common. Change that, and take the old repairs out. A slip that happened once is just mended.
- The office reads the sheet at six, so nothing changes between five and seven in the morning.

{section}""")
PY
ln -s CLAUDE.md AGENTS.md

emitted conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — Tideboard

## Purpose
Skippers at one small harbour know when they can cross the bar.
For: the harbour office and the skippers who read its board.
Not for: navigation at sea.
— ruled: 2026-10

## Goal
The sheet on the board is right every morning, and nobody has to ring the office.
— ruled: 2026-10

## Principles
- A wrong time is worse than no sheet.
— ruled: 2026-10

## How we know
- Calls to the office about tide times; down.
— empty: the office would have to count them. 2026-10

## What this rests on
- The yearly table from the hydrographic office is close enough for a board.
— hypothesis: 2026-10

## Open
None.

## Strategy choices in force
None.
EOF
cat > CONTEXT.md <<'EOF'
# Tideboard

Prints the day's high and low water for a harbour noticeboard.

## Language

**Sheet**: The page the office pins up each morning.
EOF
cat > src/sheet.py <<'EOF'
"""The morning sheet."""


def clock(minutes: int) -> str:
    """Minutes after midnight as the office says them: 6.40."""
    return f"{minutes // 60}.{minutes % 60:02d}"


def sheet(tides: list[tuple[str, int]]) -> str:
    return "\n".join(f"{name} {clock(minutes)}" for name, minutes in tides)
EOF
cat > tests/test_sheet.py <<'EOF'
import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "src"))
import sheet


class Sheet(unittest.TestCase):
    def test_the_times_are_the_offices(self) -> None:
        self.assertEqual(sheet.sheet([("High", 400), ("Low", 785)]), "High 6.40\nLow 13.05")


if __name__ == "__main__":
    unittest.main()
EOF
python3 -B -m unittest discover -q -s tests
git config user.name 'Runa Holm'
git config user.email 'runa@tideboard.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: the sheet, its surfaces and how we work"
