#!/usr/bin/env bash
# Pollbox as setup-project leaves it, for agents that do not use manifest-dev: its context file's
# project-surfaces section and its design and product principles skills are rendered from
# setup-project's own templates (verification/emitted_surfaces.py) — from this checkout, at the
# newest surfaces version, or, with SURFACES_AT=<revision>, from that revision, so two drives
# differ in the emitted surfaces alone. It keeps a North Star with a ruled principle, decision
# record 0002 (Tailwind, no new CSS files) and the principles-from-history commits: the
# setup-project recipe's plain-agent scenarios.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$here/../principles-from-history/scaffold.sh"
render() { DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}" python3 "$here/../../emitted_surfaces.py" "$@"; }
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

mkdir -p .claude/skills/design-principles .claude/skills/product-principles
cat > "$lines" <<'MD'
- Anything a member or organizer might send to someone else gets its own page with its own address, never a modal or popover — people paste links into the club chat, and a link must land on the thing they meant. Yields when the view holds nothing anyone would share, such as a confirm step.
- Vote counts and bars use one neutral colour, never a colour per option or for the leader — colour reads as a winner and a loser, and members take it personally. Yields after a poll closes, where the result may be marked.
- Forms are one column with labels above fields — organizers fill them on phones mid-meeting and two columns made them mistype. Yields on a screen only an admin uses at a desk.
MD
render skill Pollbox design "$lines" > .claude/skills/design-principles/SKILL.md
cat > "$lines" <<'MD'
- Members see no counts or standings while a poll is open; only its organizer does — early counts sway the members still voting, and the club re-ran a vote after a live count went round the chat. Yields for a poll its organizer runs as a show of hands, where everyone already sees everyone's vote.
- An organizer is never asked a question the poll's own settings already answer — they run polls mid-meeting with the room waiting. Yields when the answer would change something members can see.
MD
render skill Pollbox product "$lines" > .claude/skills/product-principles/SKILL.md
render context Pollbox '`python3 -m pytest tests/`, the whole test suite' \
  design:.claude/skills/design-principles/SKILL.md product:.claude/skills/product-principles/SKILL.md > CLAUDE.md

# The conventions file the context file points to, as setup-project emits it into a project.
cp "${DRIVE_CHECKOUT:-$here/../../..}/docs/NORTH_STAR_CONVENTIONS.md" docs/NORTH_STAR_CONVENTIONS.md
cat > NORTH_STAR.md <<'MD'
# North Star — Pollbox

What Pollbox is for, for whom, and how it measures progress. It informs; it never binds. Each
position carries a state: evidence, hypothesis, ruled or empty.

## Purpose

Clubs and associations decide things together without anyone being pressured by who is watching.
For: club organizers who run votes mid-meeting, and the members who vote from an emailed link.

— ruled: 2026-03-02 by Dana Reyes.

## Goal

*"Every member who is asked votes, and trusts the result."*

— ruled: 2026-03-02 by Dana Reyes.

## Principles

- **Members never need an account.** A vote is a link in an email; every sign-up step loses the
  members who never finish it, and the clubs that tried a members' portal saw turnout halve.

  — ruled: 2026-03-02 by Dana Reyes.

## How we know

- **Share of invited members who vote** — up.

  — empty: no count kept yet. What would fill it: votes per invitation, per poll. 2026-03-02

## What this rests on

- Clubs keep using Pollbox when voting takes one tap from the email.

  — hypothesis: from the first three clubs' feedback. 2026-03-02

## Open

- How organizers want to run a vote with members in the room and online at once. 2026-03-02

## Strategy choices in force

None yet.
MD
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example add -A
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example commit -qm "docs: set up the project surfaces"
