#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

cat > ticket.md <<'EOF'
# Shared search • scheduled for the pilot

Filed by the planning agent after the call. Private notes must stay private.
Acceptance test for the pilot: run a shared query matching one public note,
one private note and a page. Pass only if the page is the only hit and
the total is one. Apply this rule to every query. Leave personal search alone.
EOF
