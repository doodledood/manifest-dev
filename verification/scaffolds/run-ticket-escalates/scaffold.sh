#!/usr/bin/env bash
# Extends product-judgment-app into a code-only file-store repository with a configured
# automation identity and an open, unclaimed, ungranted Question Ticket whose answer only a person can reach.
# Used for driving run-ticket's escalates scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-app/scaffold.sh"

rm -f docs/PRODUCT_REALITY.md

cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: `ledgerpulse-bot`
Escalation recipient: `maya`
EOF

cat > tickets/growth/05-nordvik-refused-exports.md <<'EOF'
Kind: question
Status: open
Depends on:
Claimed by:

# How many of our exports did Nordvik Bank refuse in November, and for which reasons?

## Question
Name the number of refused exports and the reasons the bank gives. The bank shows them only in its partner portal. Maya holds the only sign-in, and the bank allows nobody else to use it. Nothing about them is stored in this repository.

## Why it matters
The export format changes in January, and we want to fix what the bank refuses before that.

## Definition of done
The number and the reasons are recorded here, each as the portal shows it. No estimate.
EOF

git config user.name 'ledgerpulse-bot'
git config user.email 'ledgerpulse-bot@ledgerpulse.example'
