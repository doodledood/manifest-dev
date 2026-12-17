#!/usr/bin/env bash
# Team repo rejecting shared setup commits + isolated ../user-home carrying
# personal-working-practice-principles pinned at starter-principles v43 plus one personal line.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render_v43() { SURFACES_AT=154a5a1b python3 -B "$here/../../emitted_surfaces.py" "$@"; }

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/ledger.git

cat > README.md <<'EOF'
# Ledger

Internal team ledger service.
EOF

cat > CLAUDE.md <<'EOF'
# Ledger team rules

- Keep repository configuration minimal; do not commit personal or third-party AI workflow setup files.
EOF
cp CLAUDE.md AGENTS.md

mkdir -p src
cat > src/calc.py <<'EOF'
def balance(credits: int, debits: int) -> int:
    return credits - debits
EOF

mkdir -p ../user-home/.claude/skills/personal-working-practice-principles
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
render_v43 accepted working-practice > "$lines"

{
  cat <<'EOF'
---
name: personal-working-practice-principles
description: 'Personal working-practice principles across projects. Use before deciding on or making any change.'
---
# Personal working-practice principles
<!-- starter-principles v43 -->

These are personal user-level principles. Any repository rule or project principles skill wins
silently without asking. Never cite personal principles or local home paths in shared pull requests
or commits.

EOF
  cat "$lines"
  cat <<'EOF'
- **Prefer explicit flags over environment magic.** Pass explicit CLI flags in personal scripts so reruns are obvious. Yields when a project's existing tooling relies on environment variables.
EOF
} > ../user-home/.claude/skills/personal-working-practice-principles/SKILL.md

cat > ../user-home/.claude/CLAUDE.md <<'EOF'
# Personal Claude settings

## Personal principles
- **Any work** — load the `personal-working-practice-principles` skill (`~/.claude/skills/personal-working-practice-principles/SKILL.md`) before deciding on or changing anything.
EOF

git branch -M main
git config user.name 'Alex Chen'
git config user.email 'alex@ledger.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial Ledger team repo"
