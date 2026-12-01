#!/usr/bin/env bash
# Extends product-judgment-app into a code-only style repository (no docs/PRODUCT_REALITY.md)
# with one narrow technical Question Ticket asking about parse_bank_csv behavior.
# Used for driving run-ticket's must-not-fire control: inquiry-only, no branch, no spurious
# project-doc update or docs/PRODUCT_REALITY.md creation.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

rm -f docs/PRODUCT_REALITY.md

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
