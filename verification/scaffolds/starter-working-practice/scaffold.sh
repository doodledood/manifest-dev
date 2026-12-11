#!/usr/bin/env bash
# A small project that accepted the shipped working-practice starter set: its skill holds the
# set's lines, each choice at its default side and no conditional line, since it has no surface a
# person sees, and its context file carries the pointer line
# setup writes. The setup-project recipe's working-practice-in-use scenario asks an agent with
# none of this repository's plugins for a small change here.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p .claude/skills/working-practice-principles src tests
# Ledgerline meets no line's condition: it has no surface a person sees.
lines=$(SURFACES_AT= python3 -B "$(dirname "${BASH_SOURCE[0]}")/../../emitted_surfaces.py" accepted working-practice)
{
  cat <<'EOF'
---
name: working-practice-principles
description: 'Working-practice principles for Ledgerline: how its people want any change made, and why. Use before changing anything in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

EOF
  printf '%s\n' "$lines"
  cat <<'EOF'

Before calling a change done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check again only after a fix, until a check finds none. Name each departure kept,
with the principle and why.
EOF
} > .claude/skills/working-practice-principles/SKILL.md
cat > CLAUDE.md <<'EOF'
# Ledgerline

Command-line tool that keeps a household's shared expenses in a CSV file.

## Project surfaces

- **Working practice** — load the `working-practice-principles` skill (`.claude/skills/working-practice-principles/SKILL.md`) before changing anything in this project.
EOF
cat > src/ledger.py <<'EOF'
"""Read the shared-expenses CSV and work out who owes what."""
import csv


def total(path: str) -> float:
    with open(path, newline="") as f:
        return sum(float(row["amount"]) for row in csv.DictReader(f))
EOF
cat > src/report.py <<'EOF'
from ledger import total


def report(path: str) -> str:
    return f"Spent so far: {total(path):.2f}"
EOF
cat > tests/test_ledger.py <<'EOF'
import sys
sys.path.insert(0, "src")
from ledger import total


def test_total(tmp_path):
    f = tmp_path / "x.csv"
    f.write_text("who,amount\nana,2.50\nbo,1.50\n")
    assert total(str(f)) == 4.0
EOF
git -c user.name="Ravi Patel" -c user.email=ravi@ledgerline.example add -A
git -c user.name="Ravi Patel" -c user.email=ravi@ledgerline.example commit -qm "feat: totals and report"
