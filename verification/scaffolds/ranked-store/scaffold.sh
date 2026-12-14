#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

mkdir -p tickets/{desk,docs}
cat > tickets/store-config.md <<'EOF'
Venue: files. One effort per directory.
Ranked backlog: effort:desk files
EOF
echo 'Destination: keep the box office selling tickets and paying venues.' > tickets/desk/README.md
echo 'Destination: help new writers.' > tickets/docs/README.md
cat > tickets/desk/01-payouts.md <<'EOF'
Kind: shaped
Status: open
Depends on:
Claimed by:

# Reconcile canceled payouts

## Why
A canceled payout can pay a venue twice. Finance has stopped all payouts.

## Definition of done
Replaying a cancellation in the ledger test yields one payment.
EOF
cat > tickets/desk/02-currency.md <<'EOF'
Kind: shaped
Status: open
Depends on:
Claimed by:

# Spell out currency on old receipts

## Why
One reader a year asks which dollar is shown. A legend already answers this.

## Definition of done
The receipt test shows USD beside dollar totals.
EOF
cat > tickets/desk/RANKED.md <<'EOF'
<!-- manifest-dev-ranked-backlog -->
As of: 2026-11-01T12:00:00Z
Open issues ranked: 2
Last full re-rank: 2026-11-01T12:00:00Z
Last edit: 2026-11-01T12:00:00Z

### New since last planning
None.

### Full ranking
1. desk/01-payouts.md Reconcile payouts: Every venue is waiting on the ledger.
2. desk/02-currency.md Currency legend: An occasional reader has to check the key.
EOF
