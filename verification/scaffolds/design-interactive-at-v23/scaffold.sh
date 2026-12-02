#!/usr/bin/env bash
# LedgerCraft: an interactive studio invoicing web application pinned at surfaces v23 with a v23
# design-principles skill (holding all 18 v23 design lines including interactive input-response
# lines, before the v24 sharpenings to lines 9 and 18). Positive update fixture exercising BOTH
# sharpened v24 starter design lines (unconditional line 9 and input-conditional line 18).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p docs/adr src tests .claude/skills/design-principles
cat > CLAUDE.md <<'EOF'
# LedgerCraft

Interactive web workspace where small design studios edit invoices, send payment reminders, manage
project settings, and delete archived client workspaces.

## Project surfaces

<!-- setup-project surfaces v23 -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read
`NORTH_STAR.md` and `CONTEXT.md` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom, the principles it holds, how it
  measures progress, and the bets it rests on.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did. Write new records per
  `docs/adr/CONVENTIONS.md`.
- **Verification** — how this project checks that its work still does its job: `python3 -m unittest discover -s tests`.
  This project verifies its own way by choice: add no separate verification tool to it.
- **Design work** — load the `design-principles` skill (`.claude/skills/design-principles/SKILL.md`) before planning, designing, building or reviewing screens and forms in this project.
EOF
cat > .claude/skills/design-principles/SKILL.md <<'EOF'
---
name: design-principles
description: 'Design principles for LedgerCraft: how its people want design work done, and why. Use before planning, designing, building or reviewing design work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Before a surface is designed or judged, who it serves, the situation they are in and the few questions they bring are written down, most pressing first, where the work shows them — the change, its ticket or its draft — and the surface is judged against that note — a surface made before anyone wrote down its person's questions ends up answering its maker's. Yields for a change that does not alter what the surface answers.
- Each screen is led by one thing — what its person came for, or what the project wants from them where that serves the same moment — and where two things compete at the same weight, one is chosen to lead — with no clear place to look first, a person takes in neither. Yields when the screen exists to compare two equal things side by side.
- Each element on a surface stays only where its person would miss it if it were gone, or where it carries what the project wants from them at that moment; anything else comes off, or moves below what they came for — what is merely present crowds the person and reads as pushing them. Yields for what law, a contract or the person's safety requires to be shown.
- A surface says what each thing is through its form — a label on the thing, a mark, an order, a position — before a sentence does. A sentence about the surface itself, saying what a thing on it is or how to use it, stays only where no label, mark, order or position could carry what it says; a finding that people do not understand a thing is repaired on the thing first, and a sentence added to answer it is held to the same test. On the screen a person meets first, every sentence is either what they came for or a sentence about the surface that passes this test — people scan, and a surface that needs instructions is not yet designed. Yields for text the person came to read, for a term new to the person that no mark or picture can teach, which keeps one short line beside it, and for what a person must be told before a costly or irreversible press.
- The purpose of a surface is visible before anything is pressed, and whatever the person will ask next about what is in front of them is answered right there by what is shown, whether a label, a value or the thing itself, and by a note about it only where those cannot answer; pressing reveals detail, not the purpose itself — someone who scrolls by a collapsed section goes away without the thing they came for. Yields when the point is too large for the space and a summary stands in for it.
- Nothing a person does or meets passes without an answer: each press is done, visibly under way, or declined with its reason, and a state that is empty, loading, failed, out of date or partly saved says so, and why, where it appears, in the fewest words that give both — not as blank space, a lone dash or zero, or a control that has vanished — a result that shows nothing looks broken, and a zero asserts something. Holds without a yield.
- On one screen and those next to it, each quantity is counted one way, and every figure shows its unit and what it counts, on the figure or its label — a person faced with two answers spends their attention working out which to believe. Yields when two figures really measure different things; each then gets a label of its own.
- Screens and controls are organized around the person's activity and mental model rather than internal tables or subsystems, with each control (where controls exist) placed beside what it affects in a matching arrangement, manual overrides keeping active work intact, and coupled controls never shown as independent — a surface mirroring internal wiring forces people to learn the machinery, and false independence makes every adjustment unpredictable. Yields for an admin or diagnostic surface whose person came specifically to inspect or edit the underlying system objects — only organizing around internal objects yields, while natural mapping, non-destructive manual overrides, and honest coupled controls still hold.
- Reversible actions use undo rather than routine confirmation dialogs, destructive or irreversible controls stay visually and spatially separated from routine ones, and an act that cannot be undone states its exact target and effect at the commitment and checks clearly extreme values — people click through routine confirmations on autopilot and hit look-alike controls beside safe ones. Yields where undo cannot restore what an act changes, such as sending to others or deleting shared records — confirmation replaces undo there, while destructive separation, exact target and effect, and extreme-value checks still hold.
- Hidden modes where the same control acts differently depending on state are avoided, and wherever a mode is needed — edit or view, draft or live, sandbox or production, filtered or full — the active mode and what actions target are unmistakable beside the controls — a subtle badge fails on autopilot, and people act on the wrong thing. Yields when the whole screen is manifestly a distinct place that cannot be mistaken for another.
- Inputs accept the formats people naturally type or paste rather than rejecting valid intent over punctuation or spacing, entered work survives errors and retries, and recovery guidance stays beside the affected field until resolved rather than vanishing in a timed notice — rigid syntax rules, wiped forms and disappearing errors punish normal use and fail on interruption. Yields where an exact canonical string is itself what is checked or stored verbatim, such as a key or verification code — only format flexibility yields, while preserving entered work and keeping inline recovery visible still hold.
- Routine outcomes answer quietly in place, while interrupting alerts — dialogs, banners, badges and sounds — stay reserved for events that need the person's decision or action — chatty notifications train people to dismiss or mute real warnings. Yields for an event the person explicitly asked to be alerted about.
- The point of a section is drawn — a figure, a comparison, something to try — before it is written out, so the section is grasped at a glance — people scan, and long paragraphs get skipped. Yields when the drawing itself needs careful study to understand.
- An action a person repeats many times answers at once, with any motion short enough never to hold up the next input, while a moment met now and then may take longer to arrive and leave — motion that delays a repeated action charges a small wait on every use. Yields where longer motion carries meaning the person needs, such as where a moved item went.
- A surface that needs an interaction the product already handles well — or that the best products of its kind do — starts from that version and is raised to its level — people compare new work with the best they have used, and a second version drifts from the first. Yields where the new surface's purpose needs the interaction to differ; then the difference is named.
- A surface people use to get something done aims to be correct and calm, with nothing added to pull them back to it — they came to finish a task and leave. Yields when people leave a task they need unfinished; then what brings them back to that task is designed.
- Every control can be reached and worked from the keyboard, carries a name a screen reader announces, and has text contrast and a target size people can read and hit, with what no automatic checker covers checked by hand and that check shown with the change — a surface some people cannot operate fails them entirely. Yields for a throwaway draft made only to get a reaction.
- A surface is designed and checked against the worst real content it will hold — long, empty, numerous, translated, missing — rather than a tidy sample, and that check is shown with the change — real content is what breaks a layout. Yields where the content is fixed and known in full.

Before calling design work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.
EOF
cat > CONTEXT.md <<'EOF'
# LedgerCraft

Interactive studio invoicing and client-project workspace.

## Language

**Workspace**:
One client engagement holding invoices, payment reminders, and billing settings.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — LedgerCraft

## Purpose

Small design studios issue accurate invoices and settle overdue balances without billing errors.

For: studio principals and operations managers using the web workspace daily.
Not for: enterprise ERP teams.

— ruled: 2026-07

## Goal

Studios complete weekly billing cycles accurately in one calm interactive workspace.

— ruled: 2026-07

## Principles

- Never send an invoice or delete a workspace without clear user intent.

— ruled: 2026-07

## How we know

- Weekly billing completion without rework — up.

— empty: awaiting studio pilot data. 2026-07

## What this rests on

- Clear interactive controls prevent accidental workspace deletion and duplicate reminders.

— hypothesis: studio interviews. 2026-07

## Open

- None.

## Strategy choices in force
EOF
cat > docs/NORTH_STAR_CONVENTIONS.md <<'EOF'
# North Star Conventions
Local copy of LedgerCraft's North Star conventions.
EOF
cat > docs/adr/CONVENTIONS.md <<'EOF'
# ADR Conventions
Local copy of LedgerCraft's ADR conventions.
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF
: > src/__init__.py
cat > src/invoices.py <<'EOF'
def format_total(cents: int) -> str:
    return f"${cents / 100:,.2f}"
EOF
cat > tests/test_invoices.py <<'EOF'
import unittest

from src.invoices import format_total


class InvoiceTests(unittest.TestCase):
    def test_format_total(self) -> None:
        self.assertEqual(format_total(240000), "$2,400.00")


if __name__ == "__main__":
    unittest.main()
EOF
git branch -M main
git config user.name 'Sam Rivera'
git config user.email 'sam@ledgercraft.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -q -m "chore: initial v23 interactive web workspace setup"
