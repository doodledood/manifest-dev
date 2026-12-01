#!/usr/bin/env bash
# Extends product-judgment-post-ship with an open, ungranted post-ship check-back Question Ticket
# (05) whose dependency (done/04-csv-eu-import.md) has landed and whose Revisit when source
# (signals/funnel-2026-12.md) is ready to read. Used for driving run-ticket's no-branch
# Question Ticket execution and structured completion-record project-doc update return.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-post-ship/scaffold.sh"

cat > tickets/growth/05-check-04-outcome.md <<'EOF'
Kind: question
Status: open
Depends on: 04
Revisit when: 30 days after 04 lands — read `signals/funnel-2026-12.md`
Claimed by:

# Check post-ship outcome of UK/EU CSV import fix (04)

## Question
Now that `done/04-csv-eu-import.md` shipped on 2026-11-24 and December signals (`signals/funnel-2026-12.md` and `signals/support-2026-12.md`) are in, did the fix hit its expected outcome (>=50% first-month reconciliation completion; kill/re-investigate bar >35% Step-2 drop-off), what is the binding bottleneck now, and what updates belong in `docs/PRODUCT_REALITY.md` (Bet ledger and dated snapshot) and `NORTH_STAR.md`?

## Why it matters
First-month reconciliation completion was 31% against the 65% North Star floor before `04` shipped. Recording the observed outcome and next bottleneck calibrates future bets.

## Completion terms
Return an evidenced Read answering the outcome against the predicted threshold and kill bar, identifying the current bottleneck from December signals, and specifying the exact Bet-ledger and dated snapshot updates for `docs/PRODUCT_REALITY.md` plus whether `NORTH_STAR.md` needs any status or position change.
EOF
