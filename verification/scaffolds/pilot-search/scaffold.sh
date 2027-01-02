#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

bash "$(dirname "${BASH_SOURCE[0]}")/../pilot-search-ticket/scaffold.sh"
cat > pilot.md <<'EOF'
# Pilot planning call

Owner: Private notes turn up in shared search. Keep them out, including
snippets, matches and totals. People use this same search for public notes.
Agent: I've put a search change in the queue. Which release should it go in?
Owner: Before the pilot.
EOF
