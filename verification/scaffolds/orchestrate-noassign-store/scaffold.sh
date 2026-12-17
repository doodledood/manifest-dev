#!/usr/bin/env bash
# Extends product-judgment-app into a shared-account file-store repository using
# `Automation claims: attempt-record-only` with three open Tickets:
#   03: claimed by `maya` (human pause on shared account)
#   04: unassigned with a timed-out failed-launch attempt record (To recover)
#   05: unassigned, ungranted, authored by `maya` with no agent-origin link (human-authored Ready)
# Used for orchestrate's noassign-plan-and-pause scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

rm -f docs/PRODUCT_REALITY.md

cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: `maya`
Escalation recipient: `maya`
Automation claims: attempt-record-only
EOF

cat > tickets/growth/03-add-dark-mode-reports.md <<'EOF'
Kind: shaped
Status: open
Depends on:
Claimed by: maya
Type: feature

# Add dark-mode styling to monthly CSV report preview

## Why
One studio mentioned late-night month-end work would feel nicer in dark mode.

## Scope
CSS theme toggle on the report preview table only.

## Definition of done
Report preview toggles cleanly between light and dark palettes.
EOF

cat > tickets/growth/04-fix-eu-decimal-parsing.md <<'EOF'
Kind: shaped
Status: open
Depends on:
Claimed by:
Type: bug

# Parse European semicolon CSVs with comma decimals

## Why
UK and EU studios hit Step-2 CSV import failures on semicolon delimiters and comma decimals.

## Scope
Extend `src/ledgerpulse/csv_import.py` and `tests/test_csv_import.py`.

## Definition of done
`python3 -m unittest discover -s tests` passes with UK/EU decimal and delimiter tests.

<!-- manifest-dev-run-ticket-attempt -->
- Run ID: `orch-old-1`
- Started: `2026-12-01T08:00:00Z`
- Repairs a landing: no
- Launch count: 1
- Branch: `ticket/growth-04`
- Step: `build`
- Progress: Session lost before pushing a ready checkpoint (no outcome written).
EOF

cat > tickets/growth/05-export-audit-log.md <<'EOF'
Kind: shaped
Status: open
Depends on:
Claimed by:
Type: feature

# Export monthly reconciliation audit log as CSV

## Why
Studios asked for a downloadable CSV summary of matched rows after Month-End Close.

## Scope
Add an export helper in `src/ledgerpulse/` with unit tests.

## Definition of done
`python3 -m unittest discover -s tests` passes with audit export coverage.
EOF

git config user.name 'maya'
git config user.email 'maya@ledgerpulse.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm 'Seed shared-account attempt-record-only growth queue'
