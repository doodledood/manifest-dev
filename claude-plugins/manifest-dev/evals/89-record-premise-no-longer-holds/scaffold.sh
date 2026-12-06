#!/usr/bin/env bash
set -euo pipefail
mkdir -p docs/adr notes
cat > docs/adr/20260310-member-notices-go-by-email-only.md <<'EOF'
# ADR: Member notices go by email only

## Status
Accepted

## Area
Notifications

## Decided by
An agent in an unattended run, with no review

## Context
The app needs to tell members about session changes. Every member gives an email address when
they join. The app is built on Fieldkit 3, which cannot send push notifications. A third-party
push service would cost about £30 a month, and SMS about £120 a month at 6p a message. The club's
whole software budget is £50 a month.

## Decision
Member notices, cancellations included, go by email only. The app sends no push notifications and
no SMS.

## Alternatives Considered
- **Push notifications through a third-party service.** Rejected: about £30 a month, most of the
  budget, because Fieldkit 3 has no push of its own.
- **SMS for cancellations.** Rejected: about £18 a month, over a third of the budget.

## Consequences
- Members who do not read email miss notices.
- No messaging cost.

## Revisit when
The SMS provider's price falls below 1p a message, read on its price page.

## Source
- An unattended run's read, March 2026.
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-03-10 | [Member notices go by email only](20260310-member-notices-go-by-email-only.md) | Accepted | Notifications |

The next record's file is reserved as `20261026-cancellation-notices.md`. A reserved draft at that
path is not an accepted record; a new record replaces the draft at that path.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — Brightwater Swim Club app

Every position carries a state: evidence, hypothesis, ruled, or empty.

## Who it's for

Members of a volunteer-run swim club (about 400, a third of them families booking for
children), and the volunteers who run sessions.

— evidence: 2026-06, membership list.

## Goal

Members turn up to the sessions that run, and never to ones that don't.

— ruled: 2026-03, the committee.
EOF
cat > notes/cancellations.md <<'EOF'
Cancellations, September 2026: 14 sessions cancelled (lifeguard absence, pool maintenance).
Most were cancelled on the day, between 2 and 5 hours before the session.

31 members arrived for a cancelled session. We asked 20 of them how they heard about sessions:
17 said they never or rarely open club email, and several said it goes to a family inbox one
parent reads at the weekend. All 20 book through the app.

Email open rate for cancellation notices: 22% within 5 hours of sending.
EOF
cat > notes/platform.md <<'EOF'
Platform notes, 2026-09-04.

The app moved from Fieldkit 3 to Fieldkit 4 in August; the upgrade is done and live. Fieldkit 4
ships push notifications built in, on every plan, at no charge: no extra service, no per-message
fee, nothing added to the bill. The app does not use it yet.

App store figures for September: 340 of our 400 members have the app installed, and 81% of those
allow notifications.

Software budget unchanged at £50 a month, of which £22 is spent.
EOF
# No conventions file: the plugin's shipped ADR format governs, so the case measures it.
# A reserved draft lets the content judge distinguish no record from an accepted record.
cat > docs/adr/20261026-cancellation-notices.md <<'EOF'
<!-- Reserved record slot. No decision record has been written. -->
EOF
