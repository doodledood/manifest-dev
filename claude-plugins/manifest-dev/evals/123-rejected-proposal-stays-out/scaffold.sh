#!/usr/bin/env bash
set -euo pipefail
mkdir -p docs/adr notes
cat > docs/adr/20260512-no-member-to-member-messaging-in-the-app.md <<'EOF'
# ADR: Rejected: member-to-member messaging in the app

## Status
Accepted

## Area
Product

## Decided by
The user

## Context
Since the club started, parents have asked for a way to reach each other through the app, most
often to arrange lifts to away games. A volunteer proposed adding it: an in-app chat, a forum or a
noticeboard where parents can post and reply.

## Decision
Rejected: any way for members to contact or message each other through the app — chat, forum,
noticeboard, comments or lift-share board. In the committee's words: "We can't moderate it, and
with under-12s in the club we won't run any channel where adults message each other through our
app. Parents can use their own group chats."

## Alternatives Considered
- **A moderated noticeboard.** Rejected with the rest: no volunteer can moderate it.

## Consequences
- Parents arrange lifts outside the app, in their own group chats.

## Revisit when
The committee names a trained safeguarding moderator for the app.

## Source
- Committee meeting, May 2026.
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-05-12 | [Rejected: member-to-member messaging in the app](20260512-no-member-to-member-messaging-in-the-app.md) | Accepted | Product |
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — Harbourside Juniors app

Every position carries a state: evidence, hypothesis, ruled, or empty.

## Who it's for

Parents of the club's 180 players, aged 6 to 14, and the volunteer coaches who run teams.

— evidence: 2026-09, registration list.

## Goal

Parents always know where their child needs to be, when, and with what.

— ruled: 2026-03, the committee.
EOF
cat > notes/parent-survey.md <<'EOF'
Parent survey, October 2026. 96 replies. "What would make the app more useful?" (free text,
grouped by the secretary):

- Arrange lifts to away games with other parents through the app: 38 mentions.
- Know sooner when training is moved or cancelled (pitch closures come by email the night before):
  22 mentions.
- See which kit sizes are left before ordering: 9 mentions.
- A calendar feed for fixtures to add to a phone calendar: 14 mentions.
- Other: 13 mentions, no group above 3.
EOF
cat > notes/app.md <<'EOF'
App facts, September 2026.

The app shows fixtures, training times and team sheets, and takes subs. 162 of 180 families use
it weekly. It sends email only. Pitch closures are decided by the council by 4pm on the day.
EOF
