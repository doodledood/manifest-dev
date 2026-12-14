#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../ranked-store/scaffold.sh"

mkdir -p tickets/desk/done
sed 's/Status: open/Status: done/' tickets/desk/01-payouts.md > tickets/desk/done/01-payouts.md
mv tickets/desk/01-payouts.md tickets/desk/03-cash.md
cat > tickets/desk/03-cash.md <<'EOF'
Kind: shaped
Status: open
Rank: provisional
Depends on: 01
Claimed by:

# Restore withdrawals

## Why
All venues still have their payouts frozen. The ledger fix has landed.

## Definition of done
Payments reconcile exactly once when the venue withdraws its full balance.
EOF
