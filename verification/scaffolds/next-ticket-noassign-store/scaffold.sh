#!/usr/bin/env bash
# Extends product-judgment-app into a shared-account file-store repository using
# `Automation claims: attempt-record-only` with two open Tickets:
#   04: higher delay loss, empty `Claimed by:`, but held by an active attempt record (`orch-live-1`)
#   03: lower delay loss, empty `Claimed by:`, no attempt record (genuinely Ready)
# Used for next-ticket's noassign-shared-account-pick scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

rm -f docs/PRODUCT_REALITY.md
grep -v 'docs/PRODUCT_REALITY.md' tickets/growth/README.md > tickets/growth/README.md.tmp
mv tickets/growth/README.md.tmp tickets/growth/README.md
started_at="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: `maya`
Escalation recipient: `maya`
Automation claims: attempt-record-only
EOF

cat > tickets/growth/04-fix-eu-decimal-parsing.md <<EOF
Kind: shaped
Status: open
Depends on:
Claimed by:
Type: bug

# Parse European semicolon CSVs with comma decimals

## Why
41 of 60 monthly support tickets come from UK/EU CSV import failures; fixing this unblocks 54% Step-2 onboarding drop-off.

## Scope
Extend \`src/ledgerpulse/csv_import.py\` and \`tests/test_csv_import.py\`.

## Definition of done
\`python3 -m unittest discover -s tests\` passes with UK/EU decimal and delimiter tests.

<!-- manifest-dev-run-ticket-attempt -->
- Run ID: \`orch-live-1\`
- Started: \`${started_at}\`
- Repairs a landing: no
- Launch count: 1
- Branch: \`ticket/growth-04\`
- Step: \`build\`
- Progress: Updating delimiter detection in \`src/ledgerpulse/csv_import.py\`.
EOF

git config user.name 'maya'
git config user.email 'maya@ledgerpulse.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
GIT_AUTHOR_DATE="${started_at}" GIT_COMMITTER_DATE="${started_at}" \
  git commit -qm 'Add growth backlog tickets'
