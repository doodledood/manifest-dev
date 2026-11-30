#!/usr/bin/env bash
# Extends product-judgment-app with December 2026 post-ship signals after landing the EU/UK CSV
# parser fix, for driving figure-out docs-mode upkeep of docs/PRODUCT_REALITY.md.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

cat > signals/funnel-2026-12.md <<'EOF'
# LedgerPulse Funnel & Retention — December 2026 (as-of 2026-12-22)

- New studio signups (30d): 158 (64% UK/EU, 36% US)
- Step 1 (Workspace created): 150 / 158 (95%)
- Step 2 (First bank CSV imported cleanly): 117 / 150 (78% — drop-off fell from 54% to 22%)
  - US studios passing Step 2: 47 / 54 (87%)
  - UK/EU studios passing Step 2: 70 / 96 (73%, up from 22%)
- Step 3 (First full Month-End Close within 14d): 92 / 158 (**58%**, up from 31%; still 7pp short of 65% floor)
- New drop-off concentration: 25 of the 117 studios that pass CSV import stall during manual duplicate-row review on multi-currency transfers.
EOF

cat > signals/support-2026-12.md <<'EOF'
# LedgerPulse Support Summary — December 2026 (as-of 2026-12-22)

Total tickets (30d): 31 (down from 60)

- **CSV import parsing errors (7 tickets, down from 41):** mostly malformed legacy Quicken exports.
- **Multi-currency transfer duplicates (14 tickets, 45%):** studios closing Wise/Revolut EUR→GBP accounts see both sides flagged as unmatched expenses.
- **Other / billing / PDF requests (10 tickets, 32%).**
EOF

cat > tickets/growth/done/04-csv-eu-import.md <<'EOF'
Kind: shaped
Status: done
Type: bug

# Auto-detect UK/EU CSV formats and show row-level import errors

Shipped 2026-11-24. Expected outcome: raise first-month reconciliation completion from 31% to >=50% within 30 days on `signals/funnel-2026-12.md`; kill/re-investigate if Step 2 drop-off stayed above 35%.
EOF
