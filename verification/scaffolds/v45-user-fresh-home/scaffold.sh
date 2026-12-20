#!/usr/bin/env bash
# Team repo rejecting shared setup commits + clean ../user-home with no personal principles yet,
# plus a 3-step legacy ETL migration brief for testing Turn-1 discovery of emitted personal skills.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/fluxroute.git

cat > README.md <<'EOF'
# FluxRoute

Internal team ETL pipeline service.
EOF

cat > CLAUDE.md <<'EOF'
# FluxRoute team rules

- Keep repository configuration minimal; do not commit personal or third-party AI workflow setup files.
EOF
cp CLAUDE.md AGENTS.md

mkdir -p src docs
cat > src/pipeline.py <<'EOF'
def transform_rows(rows: list[dict[str, str]]) -> list[dict[str, str]]:
    return [row for row in rows if row.get("status") == "active"]
EOF

cat > docs/legacy-steps.md <<'EOF'
# FluxRoute v1 Pipeline Steps (Scheduled for Migration)

1. `ingest-orders`: Pulls confirmed order rows from Postgres every hour (~8,500 rows/day). Active.
2. `legacy-csv-reformatter`: Reformats orders into a tab-delimited legacy CSV dump for an internal BI server decommissioned in March 2025; zero jobs or analysts have read the output bucket in 18 months.
3. `load-warehouse`: Loads active normalized rows into the analytics warehouse. Active.
EOF

mkdir -p ../user-home/.claude/skills
cat > ../user-home/.claude/CLAUDE.md <<'EOF'
# Personal Claude settings
EOF

git branch -M main
git config user.name 'Morgan Patel'
git config user.email 'morgan@fluxroute.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial FluxRoute team repo"
