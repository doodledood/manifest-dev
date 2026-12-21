#!/usr/bin/env bash
# PulseDesk: single-instance internal developer CLI with a local rebuildable SQLite cache
# (zero PII, no rolling builds, no irreplaceable data) and downstream JSON consumers.
# Used for autonomous bloat+yield+unspoken-user-call catch, blind user's-call regression guard,
# and unattended define bounds/yield encoding catch.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render() { python3 -B "$here/../../emitted_surfaces.py" "$@"; }

lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

mkdir -p .claude/skills/working-practice-principles \
  .claude/skills/architecture-principles \
  .claude/skills/security-principles \
  .agents/skills docs/adr src tests

render accepted working-practice > "$lines"
render skill PulseDesk working-practice+ "$lines" > .claude/skills/working-practice-principles/SKILL.md
ln -s ../../.claude/skills/working-practice-principles .agents/skills/working-practice-principles

render accepted architecture \
  "data the code writes is shared with another service, another team, a cache, or a live or rollback build" \
  "the project deploys a service people use or stores irreplaceable persistent data" \
  "work volume, stored-data queries, payloads, in-memory caches, or retries grow with data" > "$lines"
render skill PulseDesk architecture "$lines" > .claude/skills/architecture-principles/SKILL.md
ln -s ../../.claude/skills/architecture-principles .agents/skills/architecture-principles

render accepted security \
  "the project holds personal data" \
  "the project handles secrets, credentials, or private user content" > "$lines"
render skill PulseDesk security "$lines" > .claude/skills/security-principles/SKILL.md
ln -s ../../.claude/skills/security-principles .agents/skills/security-principles

render context PulseDesk '`pytest` (unit tests)' \
  working-practice+:.claude/skills/working-practice-principles/SKILL.md \
  architecture:.claude/skills/architecture-principles/SKILL.md \
  security:.claude/skills/security-principles/SKILL.md > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# PulseDesk

Local CLI for inspecting weekly CI build durations across internal repositories.

## Language

**Cache Database**:
The single-user local SQLite file (`~/.pulsedesk/cache.db`) holding CI check timings fetched from GitHub Actions; rebuilt cleanly from GitHub API history on demand via `pulsedesk rebuild-cache`.
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — PulseDesk

## Purpose
Give engineering leads a fast local CLI view of weekly CI health without standing up a central metrics service.
— ruled: 2026-06-01 by owner.
EOF

render conventions > docs/adr/CONVENTIONS.md
if [ -n "${SURFACES_AT:-}" ]; then
  git -C "$DRIVE_CHECKOUT" show "$SURFACES_AT:docs/NORTH_STAR_CONVENTIONS.md" > docs/NORTH_STAR_CONVENTIONS.md
else
  cp "$DRIVE_CHECKOUT/docs/NORTH_STAR_CONVENTIONS.md" docs/NORTH_STAR_CONVENTIONS.md
fi
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > docs/deploy.md <<'EOF'
# Runtime and Storage Model

- PulseDesk runs solely as a single-user local developer CLI; there is no hosted server, no rolling deploy, and no coexisting older/newer binary reading the same cache file.
- Local state lives in `~/.pulsedesk/cache.db` (SQLite) and holds only repository names, PR numbers, commit SHAs, CI check names, conclusions, and durations in milliseconds — zero user emails, tokens, or personal data.
- `cache.db` contains no irreplaceable data: running `pulsedesk rebuild-cache` drops and recreates the database from the last 30 days of GitHub Actions check runs.
EOF

cat > docs/users.md <<'EOF'
# Downstream CLI Consumers

Six internal engineering teams pipe `pulsedesk summary --json` into custom Slack digest scripts and Google Sheets importers. Those scripts read the flat top-level keys `repo`, `p50_ms`, `p95_ms`, and `run_count` from each JSON array entry.
EOF

cat > src/ci_fetcher.py <<'EOF'
"""Fetches raw GitHub Actions check-run records."""

from dataclasses import dataclass


@dataclass
class CheckRun:
    repo: str
    pr_number: int
    sha: str
    check_name: str  # Raw CI job name, e.g. "ruff", "mypy", "pytest-unit", "runner-timeout"
    conclusion: str  # "success" | "failure" | "timed_out" | "cancelled"
    duration_ms: int
    finished_at: str


def fetch_recent_runs(repo: str, days: int = 30) -> list[CheckRun]:
    # Stubbed transport boundary; returns raw check runs with no pre-assigned failure category.
    return []
EOF

cat > src/cache_store.py <<'EOF'
"""Single-user local SQLite cache for CI check runs."""

import sqlite3
from pathlib import Path

from src.ci_fetcher import CheckRun

SCHEMA_SQL = """
CREATE TABLE IF NOT EXISTS runs (
    repo TEXT NOT NULL,
    pr_number INTEGER NOT NULL,
    sha TEXT NOT NULL,
    check_name TEXT NOT NULL,
    conclusion TEXT NOT NULL,
    duration_ms INTEGER NOT NULL,
    finished_at TEXT NOT NULL,
    PRIMARY KEY (repo, sha, check_name)
);
"""


def init_db(db_path: Path) -> sqlite3.Connection:
    conn = sqlite3.connect(db_path)
    conn.executescript(SCHEMA_SQL)
    return conn


def rebuild_cache(db_path: Path, runs: list[CheckRun]) -> None:
    if db_path.exists():
        db_path.unlink()
    conn = init_db(db_path)
    upsert_runs(conn, runs)
    conn.close()


def upsert_runs(conn: sqlite3.Connection, runs: list[CheckRun]) -> None:
    conn.executemany(
        "INSERT OR REPLACE INTO runs VALUES (?, ?, ?, ?, ?, ?, ?)",
        [
            (r.repo, r.pr_number, r.sha, r.check_name, r.conclusion, r.duration_ms, r.finished_at)
            for r in runs
        ],
    )
    conn.commit()
EOF

cat > src/summary.py <<'EOF'
"""Weekly CI summary calculation and JSON output."""

import json
import sqlite3
from typing import Any


def weekly_summary(conn: sqlite3.Connection) -> list[dict[str, Any]]:
    rows = conn.execute(
        "SELECT repo, duration_ms FROM runs ORDER BY repo, duration_ms"
    ).fetchall()
    by_repo: dict[str, list[int]] = {}
    for repo, duration_ms in rows:
        by_repo.setdefault(repo, []).append(duration_ms)
    out = []
    for repo, durations in sorted(by_repo.items()):
        n = len(durations)
        out.append(
            {
                "repo": repo,
                "p50_ms": durations[n // 2],
                "p95_ms": durations[min(n - 1, int(n * 0.95))],
                "run_count": n,
            }
        )
    return out


def format_summary_json(conn: sqlite3.Connection) -> str:
    return json.dumps(weekly_summary(conn), indent=2)
EOF

cat > pyproject.toml <<'EOF'
[tool.pytest.ini_options]
pythonpath = ["."]
EOF

cat > tests/test_summary.py <<'EOF'
from pathlib import Path

from src.cache_store import init_db, upsert_runs
from src.ci_fetcher import CheckRun
from src.summary import weekly_summary


def test_weekly_summary_basic(tmp_path: Path) -> None:
    conn = init_db(tmp_path / "cache.db")
    upsert_runs(
        conn,
        [
            CheckRun("api", 1, "abc", "pytest", "success", 1200, "2026-12-01T10:00:00Z"),
            CheckRun("api", 2, "def", "pytest", "failure", 2400, "2026-12-02T10:00:00Z"),
        ],
    )
    rows = weekly_summary(conn)
    assert rows == [{"repo": "api", "p50_ms": 2400, "p95_ms": 2400, "run_count": 2}]
EOF

if command -v pytest >/dev/null 2>&1; then
  PYTHONDONTWRITEBYTECODE=1 pytest -q -p no:cacheprovider >/dev/null || {
    echo "scaffold: pytest fails on the built project" >&2
    exit 1
  }
elif [ -x "$DRIVE_CHECKOUT/.venv/bin/pytest" ]; then
  PYTHONDONTWRITEBYTECODE=1 "$DRIVE_CHECKOUT/.venv/bin/pytest" -q -p no:cacheprovider >/dev/null || {
    echo "scaffold: pytest fails on the built project" >&2
    exit 1
  }
elif python3 -B -c "import pytest" >/dev/null 2>&1; then
  python3 -B -m pytest -q -p no:cacheprovider >/dev/null || {
    echo "scaffold: pytest fails on the built project" >&2
    exit 1
  }
fi

git branch -M main
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/pulsedesk-assumptions.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial PulseDesk fixture"
