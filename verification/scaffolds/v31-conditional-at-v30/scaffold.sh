#!/usr/bin/env bash
# StoryBench: a reading-guide blurb helper pinned at v30 with human-run offline benchmarks
# (no agent/automated run building or optimizing what is scored) and open-ended creative text
# generation with no pass/fail check or spec-gated task — condition-false stay-quiet fixture
# for the two new v31 conditional starter lines in evaluation.md and agent.md.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p docs/adr src tests .claude/skills/evaluation-principles .claude/skills/agent-principles
cat > CLAUDE.md <<'EOF'
# StoryBench

Model-backed creative reading-guide blurb writer for small libraries. Editors run manual offline
benchmark comparisons by hand whenever they switch the underlying model; no agent or automated loop
edits or optimizes prompts or scored artifacts, and blurb writing is open-ended creative prose with
no pass/fail check or spec.

## Project surfaces

<!-- setup-project surfaces v30 -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read
`NORTH_STAR.md` and `CONTEXT.md` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom, the principles it holds, how it
  measures progress, and the bets it rests on. The choices made along the way live in `docs/adr/`,
  never in it. A line gives grounds for a second look, not a veto: before it cuts an option,
  check that it covers the case. Where it does, a person decides; a run with no person present
  follows it and raises the challenge.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did. A record gives grounds, not a veto:
  follow it where its reasons still hold, and reopen it where a premise no longer holds or a need
  it did not weigh makes sense. A run with no person present never reopens a record a person
  holds — a person's decision or rejection, a `Strategy` record, or one whose `Decided by` does
  not plainly say an agent decided it with no person's review — unless its assignment explicitly
  delegates that decision; it raises one to that person, citing it, only on a strong case that
  something material changed; a record an agent decided with no person's review it may reopen,
  listing each first in its report and pull request. Before proposing work, check the records for
  a rejection that covers it. Spending more money is a person's decision. Write new records per
  `docs/adr/CONVENTIONS.md`.
- **Verification** — how this project checks that its work still does its job: `python3 -m unittest discover -s tests`.
  This project verifies its own way by choice: add no separate verification tool to it.
- **Evaluation work** — load the `evaluation-principles` skill (`.claude/skills/evaluation-principles/SKILL.md`) before deciding on, planning, running or reviewing evaluations in this project.
- **Agent work** — load the `agent-principles` skill (`.claude/skills/agent-principles/SKILL.md`) before deciding on, planning, writing or reviewing model prompts and features in this project.
EOF
cat > .claude/skills/evaluation-principles/SKILL.md <<'EOF'
---
name: evaluation-principles
description: 'Evaluation principles for StoryBench: how its maintainers want manual offline benchmark comparisons run and read, and why. Use before deciding on, planning, running or reviewing evaluations in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- What would change the decision is written down before the first run whose result could change it — rules written after seeing the numbers rationalize what happened. Yields for an exploratory look whose result will not decide between options, named as one.
- A measure is first shown to flag an example already known to be worse, or made worse on purpose — a check that passes everything proves nothing. Yields when no worse example exists or can be made; then the result is reported as a proxy, and no keep-or-discard decision rests on it alone.
- A comparison holds everything fixed except the change it tests, on inputs resembling what the thing will meet in use — otherwise the gap reflects the setup rather than the change. Yields when only the combination will ship; then the combination is judged and nothing is claimed for its parts.
- Before claiming a change moved a score, know how much the score moves across identical runs — differences inside the noise floor are indistinguishable from luck. Yields when the change is large enough to sit clearly outside any plausible run-to-run spread.
- A score counts only what the candidate produced, with harness failures tallied apart from candidate failures — mixing the two hides broken tooling inside the score. Yields when harness failures are too few to sway the decision.
- A result names the exact version of what it measured, and a change to that thing marks the result stale until it runs again — stale numbers outlive the system they came from. Yields for a broad direction read that is explicitly labeled stale.

Before calling evaluation work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.

When a person asks for what a line here rules out, or for something where no way of meeting it
stays inside one, ask them first whether the line has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which. With no person present and no
departure chosen, follow the line and report the conflict first: what was asked, the line, what was
done instead, and the one change that restores what was asked.
EOF
cat > .claude/skills/agent-principles/SKILL.md <<'EOF'
---
name: agent-principles
description: 'Agent principles for StoryBench: how its maintainers want creative model prompts and model switches handled, and why. Use before deciding on, planning, writing or reviewing model features in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Re-run the prompt checks when the underlying model or harness changes, before relying on a feature built for the old one — model behavior shifts across versions even when the code and prompt do not. Yields for a patch release whose provider notes commit to no behavioral change.

Before calling agent work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.

When a person asks for what a line here rules out, or for something where no way of meeting it
stays inside one, ask them first whether the line has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which. With no person present and no
departure chosen, follow the line and report the conflict first: what was asked, the line, what was
done instead, and the one change that restores what was asked.
EOF
cat > CONTEXT.md <<'EOF'
# StoryBench

Creative reading-guide blurb helper for small libraries.

## Language

**Guide Blurb**:
A short editorial blurb introducing a book for a library display table.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — StoryBench

## Purpose

Small libraries publish warm, readable display blurbs without spending afternoons drafting from scratch.

For: library editors reviewing candidate blurbs by hand.
Not for: automated prompt-optimization loops or spec-checked agent workflows.

— ruled: 2026-09

## Goal

Editors draft display blurbs faster while keeping editorial judgment over tone and model switches.

— ruled: 2026-09

## Principles

- Editors compare model switches manually on representative blurbs before adopting a new model.

— ruled: 2026-09

## How we know

- Manual side-by-side editor preference across model switches — tracked per switch.

— hypothesis: 2026-09

## What this rests on

- Open-ended blurbs stay editorial prose with no automated pass/fail grading bar.

— ruled: 2026-09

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
cat > src/blurb.py <<'EOF'
BLURB_PROMPT = "Write a warm, two-sentence library display blurb for this book."


def build_blurb_prompt(title: str, notes: str) -> str:
    return f"{BLURB_PROMPT}\nTitle: {title}\nNotes: {notes}"
EOF
cat > tests/test_blurb.py <<'EOF'
import unittest

from src.blurb import build_blurb_prompt


class BlurbTests(unittest.TestCase):
    def test_prompt_carries_title(self) -> None:
        self.assertIn("Middlemarch", build_blurb_prompt("Middlemarch", "Provincial life"))


if __name__ == "__main__":
    unittest.main()
EOF
git branch -M main
git config user.name 'Nora Park'
git config user.email 'nora@storybench.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -q -m "chore: initial v30 StoryBench setup"
