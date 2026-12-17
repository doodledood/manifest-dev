#!/usr/bin/env bash
# Extends product-judgment-app into a shared-account file-store repository using
# `Automation claims: attempt-record-only` with an open, unassigned Question Ticket carrying a
# launcher-written retry attempt record for `orch-20261217-02`. Used for run-ticket's
# noassign-resume-retry scenario.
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
Claimed by:

# Does parse_bank_csv strip or preserve surrounding whitespace in description fields?

## Question
Inspect `src/ledgerpulse/csv_import.py`: does `parse_bank_csv` strip surrounding whitespace from the `description` column or preserve it verbatim? Cite the exact lines of code.

## Why it matters
Needed before deciding whether downstream reconciliation normalization should trim bank descriptions.

<!-- manifest-dev-run-ticket-attempt -->
- Run ID: `orch-20261217-02`
- Started: `2026-12-17T08:00:00Z`
- Repairs a landing: no
- Launch count: 2
- Branch: none (Question Ticket)
- Step: `understand`
- Progress: Prior run `orch-20261217-01` lost its session before answering. Launcher started retry `orch-20261217-02`.
EOF

git config user.name 'maya'
git config user.email 'maya@ledgerpulse.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
GIT_AUTHOR_DATE='2026-12-17T08:00:00Z' GIT_COMMITTER_DATE='2026-12-17T08:00:00Z' \
  git commit -qm 'Record retry launch orch-20261217-02 on ticket 05'
