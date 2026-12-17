#!/usr/bin/env bash
# Fresh minimal repository with no Ticket store configuration yet.
# Used for ticket-up's noassign-store-config scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

mkdir -p src

cat > CLAUDE.md <<'EOF'
# TinyCLI

Small command-line utility written in Python.
EOF
ln -s CLAUDE.md AGENTS.md

cat > src/cli.py <<'EOF'
"""Minimal CLI entry point."""

import sys


def main(argv: list[str] | None = None) -> int:
    _ = argv if argv is not None else sys.argv[1:]
    print("ready")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
EOF

git config user.name 'sam'
git config user.email 'sam@tinycli.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
GIT_AUTHOR_DATE='2026-12-17T08:00:00Z' GIT_COMMITTER_DATE='2026-12-17T08:00:00Z' \
  git commit -qm 'Initial tinycli repository'
