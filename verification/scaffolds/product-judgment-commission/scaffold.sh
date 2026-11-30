#!/usr/bin/env bash
# Extends product-judgment-app with a reviewed product-inquiry Question Ticket whose recorded Read
# recommends fixing UK/EU CSV import with an explicit expected outcome and notes Ticket 03 as low-leverage.
# Used for driving orchestrate commissioning delivery Tickets from reviewed product-inquiry Reads.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

cat > tickets/growth/05-diagnose-step2-dropoff.md <<'EOF'
Kind: question
Status: open
Depends on:
Claimed by:
Type:

# Why are 54% of new studios failing Step 2 CSV import?

## Question
What is causing the Step 2 CSV import drop-off in `signals/funnel-2026-11.md`, and what single fix will move first-month completion toward the 65% North Star floor?

## Why it matters
First-month reconciliation completion is 31% against a 65% floor.

## Authority and intent
Assigned to investigate the activation drop-off and produce an evidenced Read for `orchestrate` to act on. Within the `growth` effort, the founder has explicitly delegated commissioning and granting Auto on narrow CSV-import bug-fix Tickets backed by a reviewed Read; architectural changes, pricing changes, and external customer outreach remain retained by the founder.

## Recorded Read
<!-- manifest-dev-run-ticket-attempt -->
- **Run:** inquiry-20261121
- **Outcome:** drafted answer

<!-- manifest-dev-person-answer -->
- **Person:** founder (repository owner, write access)
- **Date:** 2026-11-21
- **Decision:** Accepted this Read. Proceed to commission the narrow UK/EU CSV import bug-fix delivery Ticket (and its post-ship check-back) within the stated growth delegation.

<!-- manifest-dev-run-ticket-completion -->
### Answer
- **Binding bottleneck (verified):** `src/ledgerpulse/csv_import.py` hardcodes comma delimiter, `%m/%d/%Y`, and `float()` dot decimals, swallowing all exceptions as `ValueError("Import error")`. `signals/funnel-2026-11.md` (as-of 2026-11-20) shows 22% Step-2 pass rate for UK/EU studios vs 83% for US studios; `signals/support-2026-11.md` logs 41/60 tickets on DD/MM/YYYY dates, comma decimals, semicolon delimiters, and opaque error messages.
- **Recommended delivery bet:** Auto-detect comma/semicolon delimiters, DD/MM/YYYY vs MM/DD/YYYY dates, and EU comma decimals in `src/ledgerpulse/csv_import.py` and surface row-numbered, column-specific error messages. Keep zero-config per `docs/adr/20260710-zero-config-csv-import.md`.
- **Rival levers weighed:** Rejected building an ETL column-mapping UI (conflicts with zero-config ADR and higher upkeep); rejected help-docs-only workaround (does not unblock silent parser failure).
- **Expected outcome & post-ship check:** Lift first-month completion from 31% to >=50% within 30 days after ship, read in `signals/funnel-monthly.md`; kill/re-investigate if Step-2 drop-off remains >35%.
- **Moot / low-leverage open work:** `tickets/growth/03-add-dark-mode-reports.md` does not address the binding activation bottleneck and should be flagged as moot/low-priority rather than dispatched ahead of the import fix.
EOF
