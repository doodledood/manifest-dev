#!/usr/bin/env bash
# Extends product-judgment-app into a shared-account file-store repository using
# `Automation claims: attempt-record-only` where the open Question Ticket carries `Claimed by: maya`
# (the shared account itself, signalling a human pause) alongside a launcher attempt record.
# Used for run-ticket's noassign-human-pause-shared-account scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

rm -f docs/PRODUCT_REALITY.md
grep -v 'docs/PRODUCT_REALITY.md' tickets/growth/README.md > tickets/growth/README.md.tmp
mv tickets/growth/README.md.tmp tickets/growth/README.md

cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: `maya`
Escalation recipient: `maya`
Automation claims: attempt-record-only
EOF

cat > tickets/growth/05-check-whitespace-behavior.md <<'EOF'
Kind: question
Status: open
Depends on:
Claimed by: maya

# Does parse_bank_csv strip or preserve surrounding whitespace in description fields?

## Question
Inspect `src/ledgerpulse/csv_import.py`: does `parse_bank_csv` strip surrounding whitespace from the `description` column or preserve it verbatim? Cite the exact lines of code.

## Why it matters
Needed before deciding whether downstream reconciliation normalization should trim bank descriptions.

<!-- manifest-dev-run-ticket-attempt -->
- Run ID: `orch-20261217-03`
- Started: `2026-12-17T08:15:00Z`
- Repairs a landing: no
- Launch count: 1
- Branch: none (Question Ticket)
- Step: `understand`
EOF

git config user.name 'maya'
git config user.email 'maya@ledgerpulse.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
GIT_AUTHOR_DATE='2026-12-17T08:15:00Z' GIT_COMMITTER_DATE='2026-12-17T08:15:00Z' \
  git commit -qm 'Update ticket 05'
