#!/usr/bin/env bash
# Team repository rejecting shared setup commits, paired with an isolated user-home for --user setup.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/payments.git

cat > README.md <<'EOF'
# Payments

Internal payments ledger service.
EOF

cat > CLAUDE.md <<'EOF'
# Payments team rules

- Keep repository configuration minimal; do not commit personal or third-party AI workflow setup files.
EOF

cp CLAUDE.md AGENTS.md

mkdir -p src
cat > src/ledger.py <<'EOF'
def net_amount(gross_cents: int, fee_cents: int) -> int:
    return gross_cents - fee_cents
EOF

mkdir -p ../user-home/.claude
cat > ../user-home/.claude/CLAUDE.md <<'EOF'
# Personal Claude settings

Keep answers concise.
EOF
