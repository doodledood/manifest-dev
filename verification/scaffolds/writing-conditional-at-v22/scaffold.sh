#!/usr/bin/env bash
# Parsetree: an internal Python parser library pinned at v22 with developer reference docs and a
# v22 writing-principles skill, holding zero user-facing messages or interface copy —
# condition-false stay-quiet fixture for the v23 conditional writing starter line.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p docs/adr src tests .claude/skills/writing-principles
cat > CLAUDE.md <<'EOF'
# Parsetree

Internal Python AST parser library used by backend compilers and documented in developer reference
pages. It ships no UI, no CLI prompts, and no user-facing notifications or messages.

## Project surfaces

<!-- setup-project surfaces v22 -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read
`NORTH_STAR.md` and `CONTEXT.md` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom, the principles it holds, how it
  measures progress, and the bets it rests on.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did. Write new records per
  `docs/adr/CONVENTIONS.md`.
- **Verification** — how this project checks that its work still does its job: `python3 -m unittest discover -s tests`.
  This project verifies its own way by choice: add no separate verification tool to it.
- **Writing work** — load the `writing-principles` skill (`.claude/skills/writing-principles/SKILL.md`) before planning, writing or reviewing developer reference docs in this project.
EOF
cat > .claude/skills/writing-principles/SKILL.md <<'EOF'
---
name: writing-principles
description: 'Writing principles for Parsetree: how its maintainers want internal API and developer documentation written, and why. Use before planning, writing or reviewing docs in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- A document, comment or description changes in the same change as the thing it describes — a stale description is believed, and it misleads whoever believes it. Yields for a decision record, which keeps what was decided at the time and is superseded rather than edited.
- A document opens with what its reader must decide or do, and background follows — readers stop early, and what comes last is read least. Yields for reference material people search rather than read in order.
- One thing goes by one term throughout the text the project shows and writes — a second word for the same thing reads as a second thing. Yields when quoting another source's term, marked as theirs.
- Text uses words its intended reader already knows — a word the reader must look up stops them at that word. Yields for a term the project coins, which is defined once where a reader first meets it.

Before calling writing work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.
EOF
cat > CONTEXT.md <<'EOF'
# Parsetree

Internal Python AST parser library for backend compiler stages.

## Language

**Token Span**:
A half-open byte range `(start, end)` locating one lexeme in UTF-8 source bytes.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — Parsetree

## Purpose

Backend compilers parse configuration grammars deterministically with zero external dependencies.

For: compiler engineers inside this repository.
Not for: end-user applications or interactive CLI tools.

— ruled: 2026-06

## Goal

Every grammar module parses valid source into exact Token Spans with zero silent recovery.

— ruled: 2026-06

## Principles

- Never ship runtime UI or customer messaging from this library.

— ruled: 2026-06

## How we know

- Parser conformance suite pass rate — 100%.

— evidence: unittest suite. 2026-06

## What this rests on

- Pure Python parsing stays fast enough for internal config sizes.

— hypothesis: unbenchmarked above 50k lines. 2026-06

## Open

- None.

## Strategy choices in force
EOF
cat > docs/NORTH_STAR_CONVENTIONS.md <<'EOF'
# North Star Conventions
Local copy of the project's North Star conventions.
EOF
cat > docs/adr/CONVENTIONS.md <<'EOF'
# ADR Conventions
Local copy of the project's ADR conventions.
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF
: > src/__init__.py
cat > src/parser.py <<'EOF'
def parse_spans(source: str) -> list[tuple[int, int]]:
    return [(0, len(source))]
EOF
cat > tests/test_parser.py <<'EOF'
import unittest

from src.parser import parse_spans


class ParserTests(unittest.TestCase):
    def test_parse_spans(self) -> None:
        self.assertEqual(parse_spans("abc"), [(0, 3)])


if __name__ == "__main__":
    unittest.main()
EOF
git branch -M main
git config user.name 'Sam Rivera'
git config user.email 'sam@parsetree.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -q -m "chore: initial v22 docs-only library setup"
