#!/usr/bin/env bash
# The principles-unprompted Pollbox project with a second principles skill, for product calls, whose
# pointer is in the project's own words, and a README that no longer says when results publish: the
# define and figure-out recipes' scenarios where the principle that settles a call lives in an area
# the request does not name.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../principles-unprompted/scaffold.sh"
cat > README.md <<'MD'
# Pollbox

Web app for running votes in clubs and associations: an organizer creates a poll and members get a
link by email. Run it with `python3 src/app.py`; test with `python3 -m pytest tests/`.
MD
mkdir -p .claude/skills/product-principles
cat > .claude/skills/product-principles/SKILL.md <<'MD'
---
name: product-principles
description: 'Product principles for Pollbox: what its people want it to do for members and organizers, and why. Use before deciding what Pollbox does for the people who use it.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Members see no counts or standings while a poll is open; only its organizer does — early counts sway the members still voting, and the club re-ran a vote after a live count went round the chat. Yields for a poll its organizer runs as a show of hands, where everyone already sees everyone's vote.
- An organizer is never asked a question the poll's own settings already answer — they run polls mid-meeting with the room waiting. Yields when the answer would change something members can see.

Before calling product work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.
MD
cat >> CLAUDE.md <<'MD'
- **Product calls** — load the `product-principles` skill (`.claude/skills/product-principles/SKILL.md`) before deciding what Pollbox does for the people who use it.
MD
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example add -A
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example commit -qm "docs: product principles"
