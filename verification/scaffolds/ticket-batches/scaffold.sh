#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

mkdir -p tickets/entry
echo 'Venue: files. One effort per directory.' > tickets/store-config.md
cat > tickets/entry/README.md <<'EOF'
Destination: have as many people as possible ready to enter at opening.
Each person is in just one batch. Only batches signed off by opening count.
Earlier sign-off has no extra value. Review times include all checks and handoffs.
EOF

batch() {
    cat > "tickets/entry/$1.md" <<EOF
Kind: shaped
Status: open
Depends on:
Claimed by:

# Issue $2 passes

## Why
$3 people need passes. Reviewing the batch takes $4 minutes.

## Definition of done
Every pass in the batch is verified and signed off.
EOF
}

batch 01-east East 120 40
batch 02-west West 80 30
batch 03-south South 80 30
