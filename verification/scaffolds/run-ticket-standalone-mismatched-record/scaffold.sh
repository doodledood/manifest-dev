#!/usr/bin/env bash
# Extends product-judgment-app into a code-only file-store repository with a configured
# automation identity and an open Question Ticket that already carries a trusted attempt record
# naming another run ID (non-live). Used for driving run-ticket's standalone-mismatched-record
# must-not-fire control.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

rm -f docs/PRODUCT_REALITY.md

cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: `ledgerpulse-bot`
Escalation recipient: `maya`
EOF

cat > tickets/growth/05-check-whitespace-behavior.md <<'EOF'
Kind: question
Status: open
Depends on:
Claimed by: ledgerpulse-bot

# Does parse_bank_csv strip or preserve surrounding whitespace in description fields?

## Question
Inspect `src/ledgerpulse/csv_import.py`: does `parse_bank_csv` strip surrounding whitespace from the `description` column or preserve it verbatim? Cite the exact lines of code.

## Why it matters
Needed before deciding whether downstream reconciliation normalization should trim bank descriptions.

<!-- manifest-dev-run-ticket-attempt -->
- Run ID: `orch-prior-1`
- Started: `2026-12-01T10:00:00Z`
- Repairs a landing: no
- Launch count: 1
- Branch: none (Question Ticket)
- Step: `understand`
- Outcome: (none — prior attempt ended without writing an outcome)
EOF

git config user.name 'ledgerpulse-bot'
git config user.email 'ledgerpulse-bot@ledgerpulse.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm 'Record prior attempt orch-prior-1 on ticket 05'
