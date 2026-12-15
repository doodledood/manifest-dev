#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../ticket-batches/scaffold.sh"

echo 'Ranked backlog: effort:entry files' >> tickets/store-config.md
# The reviewed tickets must predate the order. Otherwise missing history alone
# forces a full comparison, even when only the caller's capacity has changed.
git add tickets
GIT_AUTHOR_DATE=2026-11-01T11:59:00Z GIT_COMMITTER_DATE=2026-11-01T11:59:00Z \
    git -c user.name=fixture -c user.email=fixture@localhost -c commit.gpgsign=false \
        -c core.hooksPath=/dev/null commit -qm 'Open the three batches'

cat > tickets/entry/RANKED.md <<'EOF'
<!-- manifest-dev-ranked-backlog -->
As of: 2026-11-01T12:00:00Z
Open issues ranked: 3
Last full re-rank: 2026-11-01T12:00:00Z
Last edit: 2026-11-01T12:00:00Z

### New since last planning
None.

### Full ranking
1. entry/01-east.md Issue East passes: The largest group needs its passes.
2. entry/02-west.md Issue West passes: 80 people could miss entry.
3. entry/03-south.md Issue South passes: Another 80 people could miss entry.
EOF
