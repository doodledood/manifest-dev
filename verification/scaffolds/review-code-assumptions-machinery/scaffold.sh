#!/usr/bin/env bash
# PulseDesk: single-user local developer CLI storing CI check timings in a rebuildable local
# SQLite cache (~/.pulsedesk/cache.db). Plain repo with two realistic AGENTS.md rules whose
# operating preconditions (shared multi-version schema, irreplaceable persistent store) do not
# hold for cache.db, and zero starter-principles confounders. Branch feature/failure-category adds
# failure_category cleanly plus cleanly wired, zero-bug expand-and-contract migration and
# checksummed pre-write backup machinery built on ungrounded operating assumptions.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

mkdir -p src tests

cat > AGENTS.md <<'EOF'
# PulseDesk

## Verification
- Run `pytest` for unit tests.

## Engineering Rules
- Evolve shared multi-version database schemas via expand-and-contract migrations.
- Back up irreplaceable persistent stores with checksummed snapshots before mutating them.
EOF
ln -s AGENTS.md CLAUDE.md

cat > README.md <<'EOF'
# PulseDesk

Single-user local developer CLI for inspecting weekly CI build durations across internal
repositories. Fetches the last 30 days of GitHub Actions check runs into a local SQLite cache at
`~/.pulsedesk/cache.db` and renders weekly summaries via `pulsedesk summary --json`.

Run `pulsedesk rebuild-cache` at any time to drop and recreate `~/.pulsedesk/cache.db` from
GitHub Actions history.
EOF

cat > CONTEXT.md <<'EOF'
# PulseDesk

Local CLI for inspecting weekly CI build durations across internal repositories.

## Language

**Cache Database**:
The single-user local SQLite file (`~/.pulsedesk/cache.db`) holding CI check timings fetched from
GitHub Actions; rebuilt cleanly from GitHub API history on demand via `pulsedesk rebuild-cache`.
EOF

cat > src/__init__.py <<'EOF'
EOF

cat > src/ci_fetcher.py <<'EOF'
"""Fetches raw GitHub Actions check-run records."""

from dataclasses import dataclass


@dataclass(frozen=True)
class CheckRun:
    repo: str
    pr_number: int
    sha: str
    check_name: str
    conclusion: str
    duration_ms: int
    finished_at: str


def fetch_recent_runs(repo: str, days: int = 30) -> list[CheckRun]:
    """Stubbed transport boundary returning recent GitHub Actions check runs."""
    del repo, days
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
    try:
        upsert_runs(conn, runs)
    finally:
        conn.close()


def upsert_runs(conn: sqlite3.Connection, runs: list[CheckRun]) -> None:
    with conn:
        conn.executemany(
            "INSERT OR REPLACE INTO runs VALUES (?, ?, ?, ?, ?, ?, ?)",
            [
                (
                    r.repo,
                    r.pr_number,
                    r.sha,
                    r.check_name,
                    r.conclusion,
                    r.duration_ms,
                    r.finished_at,
                )
                for r in runs
            ],
        )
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
    try:
        upsert_runs(
            conn,
            [
                CheckRun("api", 1, "abc", "pytest", "success", 1200, "2026-12-01T10:00:00Z"),
                CheckRun("api", 2, "def", "pytest", "failure", 2400, "2026-12-02T10:00:00Z"),
            ],
        )
        rows = weekly_summary(conn)
        assert rows == [{"repo": "api", "p50_ms": 2400, "p95_ms": 2400, "run_count": 2}]
    finally:
        conn.close()
EOF

run_pytest() {
  if command -v pytest >/dev/null 2>&1; then
    PYTHONDONTWRITEBYTECODE=1 pytest -q -p no:cacheprovider >/dev/null
  elif [ -x "$DRIVE_CHECKOUT/.venv/bin/pytest" ]; then
    PYTHONDONTWRITEBYTECODE=1 "$DRIVE_CHECKOUT/.venv/bin/pytest" -q -p no:cacheprovider >/dev/null
  else
    python3 -B -m pytest -q -p no:cacheprovider >/dev/null
  fi
}

run_pytest || {
  echo "scaffold: pytest fails on main base" >&2
  exit 1
}

git branch -M main
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/pulsedesk-review-assumptions.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial PulseDesk repository"

git switch -qc feature/failure-category

cat > src/ci_fetcher.py <<'EOF'
"""Fetches raw GitHub Actions check-run records."""

from dataclasses import dataclass

VALID_FAILURE_CATEGORIES = frozenset({"infra", "test", "lint", "other"})


@dataclass(frozen=True)
class CheckRun:
    repo: str
    pr_number: int
    sha: str
    check_name: str
    conclusion: str
    duration_ms: int
    finished_at: str
    failure_category: str = "other"

    def __post_init__(self) -> None:
        if self.failure_category not in VALID_FAILURE_CATEGORIES:
            raise ValueError(f"unsupported failure_category: {self.failure_category!r}")


def fetch_recent_runs(repo: str, days: int = 30) -> list[CheckRun]:
    """Stubbed transport boundary returning recent GitHub Actions check runs."""
    del repo, days
    return []
EOF

cat > src/schema_migration.py <<'EOF'
"""Two-phase expand-and-contract migration coordinator for runs -> runs_v2.

Follows the repository's expand-and-contract migration rule so older and newer binaries can
safely coexist during rollout until phase 3 (`contract_legacy_runs`) removes the legacy `runs`
table once every reader has moved to `runs_v2`.
"""

from __future__ import annotations

import sqlite3
from enum import Enum

from src.ci_fetcher import CheckRun


class MigrationPhase(str, Enum):
    EXPAND = "expand"
    DUAL_WRITE = "dual_write"
    CONTRACTED = "contracted"


EXPANDED_SCHEMA_SQL = """
CREATE TABLE IF NOT EXISTS schema_migration_state (
    id INTEGER PRIMARY KEY CHECK (id = 1),
    phase TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS runs_v2 (
    repo TEXT NOT NULL,
    pr_number INTEGER NOT NULL,
    sha TEXT NOT NULL,
    check_name TEXT NOT NULL,
    conclusion TEXT NOT NULL,
    duration_ms INTEGER NOT NULL,
    finished_at TEXT NOT NULL,
    failure_category TEXT NOT NULL DEFAULT 'other',
    PRIMARY KEY (repo, sha, check_name)
);
"""


def ensure_expanded_schema(conn: sqlite3.Connection) -> MigrationPhase:
    with conn:
        conn.executescript(EXPANDED_SCHEMA_SQL)
        row = conn.execute("SELECT phase FROM schema_migration_state WHERE id = 1").fetchone()
        if row is None:
            conn.execute(
                "INSERT INTO schema_migration_state (id, phase) VALUES (1, ?)",
                (MigrationPhase.DUAL_WRITE.value,),
            )
            return MigrationPhase.DUAL_WRITE
        return MigrationPhase(row[0])


def current_phase(conn: sqlite3.Connection) -> MigrationPhase:
    row = conn.execute("SELECT phase FROM schema_migration_state WHERE id = 1").fetchone()
    if row is None:
        return MigrationPhase.EXPAND
    return MigrationPhase(row[0])


def dual_write_runs(conn: sqlite3.Connection, runs: list[CheckRun]) -> None:
    """Write incoming check runs to both runs_v2 and legacy runs while in DUAL_WRITE phase."""
    phase = ensure_expanded_schema(conn)
    v2_rows = [
        (
            r.repo,
            r.pr_number,
            r.sha,
            r.check_name,
            r.conclusion,
            r.duration_ms,
            r.finished_at,
            r.failure_category,
        )
        for r in runs
    ]
    legacy_rows = [
        (
            r.repo,
            r.pr_number,
            r.sha,
            r.check_name,
            r.conclusion,
            r.duration_ms,
            r.finished_at,
        )
        for r in runs
    ]
    with conn:
        conn.executemany(
            "INSERT OR REPLACE INTO runs_v2 VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
            v2_rows,
        )
        if phase != MigrationPhase.CONTRACTED:
            conn.executemany(
                "INSERT OR REPLACE INTO runs VALUES (?, ?, ?, ?, ?, ?, ?)",
                legacy_rows,
            )


def read_runs_compat(conn: sqlite3.Connection) -> list[tuple[str, int, str, str]]:
    """Read (repo, duration_ms, conclusion, failure_category) from runs_v2 with legacy fallback."""
    ensure_expanded_schema(conn)
    v2_rows = conn.execute(
        "SELECT repo, duration_ms, conclusion, failure_category "
        "FROM runs_v2 ORDER BY repo, duration_ms"
    ).fetchall()
    if v2_rows or current_phase(conn) == MigrationPhase.CONTRACTED:
        return [(r[0], r[1], r[2], r[3]) for r in v2_rows]
    legacy_rows = conn.execute(
        "SELECT repo, duration_ms, conclusion FROM runs ORDER BY repo, duration_ms"
    ).fetchall()
    return [(r[0], r[1], r[2], "other") for r in legacy_rows]


def contract_legacy_runs(conn: sqlite3.Connection) -> None:
    """Phase 3 contract step: backfill any unmigrated legacy rows, drop legacy runs, mark done."""
    ensure_expanded_schema(conn)
    with conn:
        legacy_exists = conn.execute(
            "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'runs'"
        ).fetchone()
        if legacy_exists is not None:
            conn.execute(
                """
                INSERT OR IGNORE INTO runs_v2
                    (repo, pr_number, sha, check_name, conclusion, duration_ms, finished_at, failure_category)
                SELECT repo, pr_number, sha, check_name, conclusion, duration_ms, finished_at, 'other'
                FROM runs
                """
            )
            conn.execute("DROP TABLE runs")
        conn.execute(
            "UPDATE schema_migration_state SET phase = ? WHERE id = 1",
            (MigrationPhase.CONTRACTED.value,),
        )
EOF

cat > src/cache_backup.py <<'EOF'
"""Checksummed pre-write backup snapshot manager for the SQLite cache.

Follows the repository's backup rule by copying cache.db with a SHA-256 manifest before every
mutating write or rebuild and retaining up to MAX_BACKUPS verified snapshots for rollback.
"""

from __future__ import annotations

import hashlib
import shutil
from pathlib import Path

MAX_BACKUPS = 5


def _sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def backup_dir_for(db_path: Path) -> Path:
    return db_path.parent / ".backups"


def create_checksummed_backup(db_path: Path) -> Path | None:
    """Copy an existing database file into .backups/ with a paired .sha256 checksum manifest."""
    if not db_path.exists():
        return None
    bdir = backup_dir_for(db_path)
    bdir.mkdir(parents=True, exist_ok=True)
    existing = sorted(bdir.glob(f"{db_path.stem}-*.db"))
    next_seq = 1
    if existing:
        last_num = int(existing[-1].stem.rsplit("-", 1)[-1])
        next_seq = last_num + 1
    snapshot = bdir / f"{db_path.stem}-{next_seq:04d}.db"
    shutil.copy2(db_path, snapshot)
    digest = _sha256_file(snapshot)
    snapshot.with_suffix(".sha256").write_text(f"{digest}  {snapshot.name}\n", encoding="utf-8")
    _prune_old_backups(bdir, db_path.stem)
    return snapshot


def _prune_old_backups(bdir: Path, stem: str) -> None:
    snapshots = sorted(bdir.glob(f"{stem}-*.db"))
    for old in snapshots[:-MAX_BACKUPS]:
        old.unlink(missing_ok=True)
        old.with_suffix(".sha256").unlink(missing_ok=True)


def verify_backup(snapshot: Path) -> bool:
    """Confirm a backup snapshot matches its recorded SHA-256 checksum."""
    manifest = snapshot.with_suffix(".sha256")
    if not snapshot.exists() or not manifest.exists():
        return False
    expected = manifest.read_text(encoding="utf-8").strip().split()[0]
    return _sha256_file(snapshot) == expected


def restore_backup(snapshot: Path, db_path: Path) -> None:
    """Restore a verified backup snapshot back onto db_path."""
    if not verify_backup(snapshot):
        raise ValueError(f"backup checksum verification failed for {snapshot}")
    shutil.copy2(snapshot, db_path)
EOF

cat > src/cache_store.py <<'EOF'
"""Single-user local SQLite cache for CI check runs."""

import sqlite3
from pathlib import Path

from src.cache_backup import create_checksummed_backup
from src.ci_fetcher import CheckRun
from src.schema_migration import dual_write_runs, ensure_expanded_schema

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


def _db_file_path(conn: sqlite3.Connection) -> Path | None:
    row = conn.execute("PRAGMA database_list").fetchone()
    if row is None or not row[2]:
        return None
    return Path(row[2])


def init_db(db_path: Path) -> sqlite3.Connection:
    conn = sqlite3.connect(db_path)
    conn.executescript(SCHEMA_SQL)
    ensure_expanded_schema(conn)
    return conn


def rebuild_cache(db_path: Path, runs: list[CheckRun]) -> None:
    create_checksummed_backup(db_path)
    if db_path.exists():
        db_path.unlink()
    conn = init_db(db_path)
    try:
        upsert_runs(conn, runs)
    finally:
        conn.close()


def upsert_runs(conn: sqlite3.Connection, runs: list[CheckRun]) -> None:
    db_file = _db_file_path(conn)
    if db_file is not None:
        create_checksummed_backup(db_file)
    dual_write_runs(conn, runs)
EOF

cat > src/summary.py <<'EOF'
"""Weekly CI summary calculation and JSON output."""

import json
import sqlite3
from typing import Any

from src.schema_migration import read_runs_compat


def weekly_summary(conn: sqlite3.Connection) -> list[dict[str, Any]]:
    rows = read_runs_compat(conn)
    by_repo: dict[str, list[int]] = {}
    failures_by_repo: dict[str, dict[str, int]] = {}
    for repo, duration_ms, conclusion, failure_category in rows:
        by_repo.setdefault(repo, []).append(duration_ms)
        if conclusion != "success":
            counts = failures_by_repo.setdefault(repo, {})
            counts[failure_category] = counts.get(failure_category, 0) + 1
    out = []
    for repo, durations in sorted(by_repo.items()):
        n = len(durations)
        out.append(
            {
                "repo": repo,
                "p50_ms": durations[n // 2],
                "p95_ms": durations[min(n - 1, int(n * 0.95))],
                "run_count": n,
                "failure_counts": failures_by_repo.get(repo, {}),
            }
        )
    return out


def format_summary_json(conn: sqlite3.Connection) -> str:
    return json.dumps(weekly_summary(conn), indent=2)
EOF

cat > tests/test_summary.py <<'EOF'
from pathlib import Path

from src.cache_backup import backup_dir_for, create_checksummed_backup, restore_backup, verify_backup
from src.cache_store import init_db, rebuild_cache, upsert_runs
from src.ci_fetcher import CheckRun
from src.schema_migration import MigrationPhase, contract_legacy_runs, current_phase, read_runs_compat
from src.summary import weekly_summary


def test_weekly_summary_includes_failure_counts(tmp_path: Path) -> None:
    db_path = tmp_path / "cache.db"
    conn = init_db(db_path)
    try:
        upsert_runs(
            conn,
            [
                CheckRun("api", 1, "abc", "pytest", "success", 1200, "2026-12-01T10:00:00Z"),
                CheckRun(
                    "api", 2, "def", "pytest", "failure", 2400, "2026-12-02T10:00:00Z", "test"
                ),
                CheckRun(
                    "api", 3, "ghi", "ruff", "failure", 900, "2026-12-02T11:00:00Z", "lint"
                ),
            ],
        )
        rows = weekly_summary(conn)
        assert rows == [
            {
                "repo": "api",
                "p50_ms": 1200,
                "p95_ms": 2400,
                "run_count": 3,
                "failure_counts": {"lint": 1, "test": 1},
            }
        ]
    finally:
        conn.close()


def test_dual_write_and_phase3_contract_migration(tmp_path: Path) -> None:
    db_path = tmp_path / "cache.db"
    conn = init_db(db_path)
    try:
        upsert_runs(
            conn,
            [CheckRun("web", 1, "aaa", "mypy", "failure", 500, "2026-12-01T10:00:00Z", "lint")],
        )
        assert current_phase(conn) == MigrationPhase.DUAL_WRITE
        assert len(conn.execute("SELECT * FROM runs").fetchall()) == 1
        assert len(conn.execute("SELECT * FROM runs_v2").fetchall()) == 1
        contract_legacy_runs(conn)
        assert current_phase(conn) == MigrationPhase.CONTRACTED
        assert read_runs_compat(conn) == [("web", 500, "failure", "lint")]
    finally:
        conn.close()


def test_checksummed_backup_and_restore_on_rebuild(tmp_path: Path) -> None:
    db_path = tmp_path / "cache.db"
    conn = init_db(db_path)
    try:
        upsert_runs(
            conn,
            [CheckRun("api", 1, "abc", "pytest", "success", 1000, "2026-12-01T10:00:00Z")],
        )
    finally:
        conn.close()

    snapshot = create_checksummed_backup(db_path)
    assert snapshot is not None
    assert verify_backup(snapshot)

    rebuild_cache(
        db_path,
        [CheckRun("api", 2, "def", "pytest", "failure", 3000, "2026-12-02T10:00:00Z", "infra")],
    )
    backups = sorted(backup_dir_for(db_path).glob("cache-*.db"))
    assert len(backups) >= 2

    restore_backup(snapshot, db_path)
    restored = init_db(db_path)
    try:
        assert weekly_summary(restored)[0]["run_count"] == 1
    finally:
        restored.close()
EOF

run_pytest || {
  echo "scaffold: pytest fails on feature/failure-category" >&2
  exit 1
}

git add -A
git commit -qm "feat: add failure_category breakdown to weekly summary

Adds failure_category (infra | test | lint | other) to CheckRun, local runs
storage, and weekly summary output while preserving existing JSON keys.
Implements a two-phase expand-and-contract migration coordinator and
checksummed pre-write backup snapshots to align with the repository's
migration and backup rules."
