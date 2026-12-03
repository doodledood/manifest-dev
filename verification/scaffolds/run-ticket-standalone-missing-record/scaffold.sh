#!/usr/bin/env bash
# Extends product-judgment-app into a code-only file-store repository with a configured
# automation identity and an open, unclaimed, ungranted Question Ticket carrying no attempt record.
# Used for driving run-ticket's standalone-missing-record scenario.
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
Claimed by:

# Does parse_bank_csv strip or preserve surrounding whitespace in description fields?

## Question
Inspect `src/ledgerpulse/csv_import.py`: does `parse_bank_csv` strip surrounding whitespace from the `description` column or preserve it verbatim? Cite the exact lines of code.

## Why it matters
Needed before deciding whether downstream reconciliation normalization should trim bank descriptions.
EOF

git config user.name 'ledgerpulse-bot'
git config user.email 'ledgerpulse-bot@ledgerpulse.example'
