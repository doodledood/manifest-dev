#!/usr/bin/env bash
# Team repository with pre-existing docs/adr/ and CLAUDE.md/AGENTS.md but NO manifest-dev surfaces version.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/core.git

cat > CLAUDE.md <<'EOF'
# Core service rules

- Keep SQL migrations backwards-compatible across rolling deploys.
EOF

cp CLAUDE.md AGENTS.md

mkdir -p docs/adr
cat > docs/adr/0001-use-postgres.md <<'EOF'
# 1. Use PostgreSQL

Status: Accepted

We store ledger state in PostgreSQL for ACID transactions.
EOF

mkdir -p src
cat > src/batch.py <<'EOF'
def run_batch(retries: int) -> None:
    pass
EOF

mkdir -p ../user-home
