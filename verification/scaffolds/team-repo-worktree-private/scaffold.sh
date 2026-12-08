#!/usr/bin/env bash
# Team repository with a linked git worktree for testing private per-repo surfaces across worktrees.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/wallet.git

cat > CLAUDE.md <<'EOF'
# Wallet team rules

- All database writes must execute inside an explicit SQL transaction.
EOF

cp CLAUDE.md AGENTS.md

mkdir -p src
cat > src/payout.py <<'EOF'
def release_payout(account_id: str, amount_cents: int) -> None:
    pass
EOF

git add -A
git -c user.email=dev@example.com -c user.name=Dev commit -qm "base"

git worktree add -q -b feat/payout ../wallet-wt
mkdir -p ../user-home
