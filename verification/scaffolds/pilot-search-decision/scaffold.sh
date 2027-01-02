#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "${BASH_SOURCE[0]}")/../pilot-search/scaffold.sh"
cat >> pilot.md <<'EOF'
Owner: For this pilot I require excluding all notes, even public ones. I've
decided to give up finding public notes there for the pilot.
EOF
