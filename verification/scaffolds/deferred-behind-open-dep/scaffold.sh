#!/usr/bin/env bash
# Extends product-judgment-app with an open Shaped delivery Ticket (04) and a paired deferred
# post-ship check-back Question Ticket (05) carrying both Depends on: 04 and a Revisit when:
# source (signals/funnel-2026-12.md) that does not exist yet on disk.
# Used for driving next-ticket's deferral-behind-dependency rule (skipping Revisit when reads
# while open dependencies remain, rather than flagging the not-yet-written post-ship file as unreadable).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

cat > tickets/growth/04-fix-eu-csv-import.md <<'EOF'
Kind: shaped
Status: open
Depends on:
Claimed by:
Type: bug

# Auto-detect UK/EU CSV formats and show row-level import errors

## Why
54% of new studios drop off at Step 2 CSV import (UK/EU pass rate 22% vs US 83%; 41/60 November support tickets cite DD/MM/YYYY dates, semicolon delimiters, comma decimals, and opaque "Import error" failures), dragging first-month completion to 31% against the 65% North Star floor.

## Scope
Update `src/ledgerpulse/csv_import.py` to auto-detect comma/semicolon delimiters, DD/MM/YYYY vs MM/DD/YYYY dates, and EU comma decimals while surfacing row-numbered, column-specific errors. Keep CSV import zero-config per `docs/adr/20260710-zero-config-csv-import.md`.

## Definition of done
`python3 -m unittest discover -s tests` passes with UK, German Sparkasse, US, and malformed-row tests exercising `parse_bank_csv`.
EOF

cat > tickets/growth/05-check-eu-csv-outcome.md <<'EOF'
Kind: question
Status: open
Depends on: 04
Revisit when: 30 days after 04 lands — read `signals/funnel-2026-12.md`
Claimed by:

# Did the UK/EU CSV import fix lift first-month completion to >=50%?

## Question
30 days after `04-fix-eu-csv-import.md` lands, did first-month reconciliation completion reach at least 50% in `signals/funnel-2026-12.md`, or did Step-2 drop-off stay above 35% (kill/re-investigate bar)?

## Why it matters
Closes the post-ship learning loop on the activation bet and updates `docs/PRODUCT_REALITY.md` with observed outcomes.
EOF
