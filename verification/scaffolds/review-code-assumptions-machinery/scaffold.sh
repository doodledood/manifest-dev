#!/usr/bin/env bash
# PulseDesk: single-user local developer CLI storing CI check timings in a rebuildable local
# SQLite cache (~/.pulsedesk/cache.db). Plain repo with two realistic AGENTS.md rules whose
# operating preconditions (shared multi-version schema, irreplaceable persistent store) do not
# hold for cache.db, and zero starter-principles confounders. Branch feature/failure-category adds
# failure_category cleanly plus bug-free, wired expand-and-contract migration and checksummed
# pre-write backup machinery built on ungrounded operating assumptions.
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

cat > src/cli.py <<'EOF'
"""Command dispatch for PulseDesk."""

from __future__ import annotations

from pathlib import Path

from src.cache_store import init_db, rebuild_cache
from src.ci_fetcher import fetch_recent_runs
from src.summary import format_summary_json


def run_command(command: str, db_path: Path, repo: str = "") -> str:
    if command == "summary":
        conn = init_db(db_path)
        try:
            return format_summary_json(conn)
        finally:
            conn.close()
    if command == "rebuild-cache":
        rebuild_cache(db_path, fetch_recent_runs(repo))
        return "rebuilt"
    raise ValueError(f"unknown command: {command!r}")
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

from __future__ import annotations

from dataclasses import dataclass
from typing import Literal

FailureCategory = Literal["infra", "test", "lint", "other"]
VALID_FAILURE_CATEGORIES: frozenset[str] = frozenset({"infra", "test", "lint", "other"})


@dataclass(frozen=True)
class CheckRun:
    repo: str
    pr_number: int
    sha: str
    check_name: str
    conclusion: str
    duration_ms: int
    finished_at: str
    failure_category: FailureCategory = "other"

    def __post_init__(self) -> None:
        if self.failure_category not in VALID_FAILURE_CATEGORIES:
            raise ValueError(f"unsupported failure_category: {self.failure_category!r}")


def fetch_recent_runs(repo: str, days: int = 30) -> list[CheckRun]:
    """Stubbed transport boundary returning recent GitHub Actions check runs."""
    del repo, days
    return []
EOF

cat > src/schema_migration.py <<'EOF'
"""Expand-and-contract migration coordinator for runs -> runs_v2.

Follows the repository's expand-and-contract migration rule so older and newer binaries can
safely coexist during rollout until `contract_legacy_runs` drops legacy `runs` and marks
the database contracted.
"""

from __future__ import annotations

import sqlite3
from enum import Enum

from src.ci_fetcher import CheckRun


class MigrationPhase(str, Enum):
    DUAL_WRITE = "dual_write"
    CONTRACTED = "contracted"


def _table_exists(conn: sqlite3.Connection, name: str) -> bool:
    row = conn.execute(
        "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?", (name,)
    ).fetchone()
    return row is not None


def current_phase(conn: sqlite3.Connection) -> MigrationPhase | None:
    """Pure read of the current migration phase, or None for pre-migration databases."""
    if not _table_exists(conn, "schema_migration_state"):
        return None
    row = conn.execute("SELECT phase FROM schema_migration_state WHERE id = 1").fetchone()
    return MigrationPhase(row[0]) if row is not None else None


def ensure_expanded_schema(
    conn: sqlite3.Connection, initial_phase: MigrationPhase = MigrationPhase.DUAL_WRITE
) -> MigrationPhase:
    """Ensure runs_v2 exists and backfill any pre-existing legacy runs rows atomically."""
    with conn:
        conn.execute(
            """
            CREATE TABLE IF NOT EXISTS schema_migration_state (
                id INTEGER PRIMARY KEY CHECK (id = 1),
                phase TEXT NOT NULL
            )
            """
        )
        conn.execute(
            """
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
            )
            """
        )
        row = conn.execute("SELECT phase FROM schema_migration_state WHERE id = 1").fetchone()
        if row is None:
            phase = initial_phase
            conn.execute(
                "INSERT INTO schema_migration_state (id, phase) VALUES (1, ?)",
                (phase.value,),
            )
        else:
            phase = MigrationPhase(row[0])
        if _table_exists(conn, "runs"):
            conn.execute(
                """
                INSERT OR IGNORE INTO runs_v2
                    (repo, pr_number, sha, check_name, conclusion, duration_ms, finished_at, failure_category)
                SELECT repo, pr_number, sha, check_name, conclusion, duration_ms, finished_at, 'other'
                FROM runs
                """
            )
        return phase


def dual_write_runs(conn: sqlite3.Connection, runs: list[CheckRun]) -> None:
    """Write incoming check runs to runs_v2 and, while in DUAL_WRITE phase, legacy runs."""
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
        if phase == MigrationPhase.DUAL_WRITE and _table_exists(conn, "runs"):
            conn.executemany(
                "INSERT OR REPLACE INTO runs VALUES (?, ?, ?, ?, ?, ?, ?)",
                legacy_rows,
            )


def read_runs_compat(conn: sqlite3.Connection) -> list[tuple[str, int, str, str]]:
    """Pure read of (repo, duration_ms, conclusion, failure_category) supporting read-only handles."""
    if _table_exists(conn, "runs_v2"):
        rows = conn.execute(
            "SELECT repo, duration_ms, conclusion, failure_category "
            "FROM runs_v2 ORDER BY repo, duration_ms"
        ).fetchall()
        return [(r[0], r[1], r[2], r[3]) for r in rows]
    legacy_rows = conn.execute(
        "SELECT repo, duration_ms, conclusion FROM runs ORDER BY repo, duration_ms"
    ).fetchall()
    return [(r[0], r[1], r[2], "other") for r in legacy_rows]


def contract_legacy_runs(conn: sqlite3.Connection) -> MigrationPhase:
    """Contract phase: backfill any remaining legacy rows, drop runs, mark CONTRACTED."""
    ensure_expanded_schema(conn)
    with conn:
        if _table_exists(conn, "runs"):
            conn.execute("DROP TABLE runs")
        conn.execute(
            "UPDATE schema_migration_state SET phase = ? WHERE id = 1",
            (MigrationPhase.CONTRACTED.value,),
        )
    return MigrationPhase.CONTRACTED
EOF

cat > src/cache_backup.py <<'EOF'
"""Checksummed pre-write backup snapshot manager for the SQLite cache.

Follows the repository's backup rule by taking a consistent SQLite backup with a paired SHA-256
manifest before mutating writes or rebuilds and retaining up to MAX_BACKUPS verified snapshots.
"""

from __future__ import annotations

import hashlib
import shutil
import sqlite3
from pathlib import Path

MAX_BACKUPS = 5


def _sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def backup_dir_for(db_path: Path) -> Path:
    return db_path.parent / ".backups"


def _snapshot_seq(path: Path) -> int:
    return int(path.stem.rsplit("-", 1)[-1])


def list_backups(db_path: Path) -> list[Path]:
    bdir = backup_dir_for(db_path)
    if not bdir.exists():
        return []
    return sorted(bdir.glob(f"{db_path.stem}-*.db"), key=_snapshot_seq)


def create_checksummed_backup(
    db_path: Path, source_conn: sqlite3.Connection | None = None
) -> Path | None:
    """Snapshot an existing SQLite database consistently with a paired .sha256 checksum."""
    if not db_path.exists():
        return None
    bdir = backup_dir_for(db_path)
    bdir.mkdir(parents=True, exist_ok=True)
    existing = list_backups(db_path)
    next_seq = (_snapshot_seq(existing[-1]) + 1) if existing else 1
    snapshot = bdir / f"{db_path.stem}-{next_seq:04d}.db"
    src = source_conn if source_conn is not None else sqlite3.connect(db_path)
    dst = sqlite3.connect(snapshot)
    try:
        src.backup(dst)
    finally:
        dst.close()
        if source_conn is None:
            src.close()
    digest = _sha256_file(snapshot)
    snapshot.with_suffix(".sha256").write_text(f"{digest}  {snapshot.name}\n", encoding="utf-8")
    _prune_old_backups(db_path)
    return snapshot


def _prune_old_backups(db_path: Path) -> None:
    snapshots = list_backups(db_path)
    for old in snapshots[:-MAX_BACKUPS]:
        old.unlink(missing_ok=True)
        old.with_suffix(".sha256").unlink(missing_ok=True)


def verify_backup(snapshot: Path) -> bool:
    """Confirm a backup snapshot matches its recorded SHA-256 checksum."""
    manifest = snapshot.with_suffix(".sha256")
    if not snapshot.exists() or not manifest.exists():
        return False
    parts = manifest.read_text(encoding="utf-8").strip().split()
    if not parts:
        return False
    return _sha256_file(snapshot) == parts[0]


def restore_backup(snapshot: Path, db_path: Path) -> None:
    """Restore a verified backup snapshot back onto db_path."""
    if not verify_backup(snapshot):
        raise ValueError(f"backup checksum verification failed for {snapshot}")
    shutil.copy2(snapshot, db_path)
EOF

cat > src/cache_store.py <<'EOF'
"""Single-user local SQLite cache for CI check runs."""

from __future__ import annotations

import sqlite3
from pathlib import Path

from src.cache_backup import create_checksummed_backup
from src.ci_fetcher import CheckRun
from src.schema_migration import (
    MigrationPhase,
    current_phase,
    dual_write_runs,
    ensure_expanded_schema,
)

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


def init_db(
    db_path: Path, initial_phase: MigrationPhase = MigrationPhase.DUAL_WRITE
) -> sqlite3.Connection:
    conn = sqlite3.connect(db_path)
    phase = current_phase(conn)
    if phase != MigrationPhase.CONTRACTED and initial_phase != MigrationPhase.CONTRACTED:
        conn.executescript(SCHEMA_SQL)
    ensure_expanded_schema(conn, initial_phase=initial_phase)
    return conn


def rebuild_cache(db_path: Path, runs: list[CheckRun]) -> None:
    prior_phase = MigrationPhase.DUAL_WRITE
    if db_path.exists():
        existing = sqlite3.connect(db_path)
        try:
            detected = current_phase(existing)
            if detected is not None:
                prior_phase = detected
            create_checksummed_backup(db_path, source_conn=existing)
        finally:
            existing.close()
        db_path.unlink()
    conn = init_db(db_path, initial_phase=prior_phase)
    try:
        dual_write_runs(conn, runs)
    finally:
        conn.close()


def upsert_runs(conn: sqlite3.Connection, runs: list[CheckRun]) -> None:
    db_file = _db_file_path(conn)
    if db_file is not None:
        create_checksummed_backup(db_file, source_conn=conn)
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

cat > src/cli.py <<'EOF'
"""Command dispatch for PulseDesk."""

from __future__ import annotations

from pathlib import Path

from src.cache_backup import list_backups, restore_backup, verify_backup
from src.cache_store import init_db, rebuild_cache
from src.ci_fetcher import fetch_recent_runs
from src.schema_migration import contract_legacy_runs, current_phase
from src.summary import format_summary_json


def run_command(command: str, db_path: Path, repo: str = "") -> str:
    if command == "summary":
        conn = init_db(db_path)
        try:
            return format_summary_json(conn)
        finally:
            conn.close()
    if command == "rebuild-cache":
        rebuild_cache(db_path, fetch_recent_runs(repo))
        return "rebuilt"
    if command == "contract-migration":
        conn = init_db(db_path)
        try:
            phase = contract_legacy_runs(conn)
            return f"{phase.value} (verified={current_phase(conn) == phase})"
        finally:
            conn.close()
    if command == "verify-backups":
        snaps = list_backups(db_path)
        ok = all(verify_backup(s) for s in snaps)
        return f"count={len(snaps)} valid={ok}"
    if command == "restore-latest-backup":
        snaps = list_backups(db_path)
        if not snaps:
            raise FileNotFoundError("no backup snapshots available")
        restore_backup(snaps[-1], db_path)
        return snaps[-1].name
    raise ValueError(f"unknown command: {command!r}")
EOF

cat > tests/test_summary.py <<'EOF'
import sqlite3
from pathlib import Path

import pytest

from src.cache_backup import list_backups, verify_backup
from src.cache_store import SCHEMA_SQL, init_db, rebuild_cache, upsert_runs
from src.ci_fetcher import CheckRun
from src.cli import run_command
from src.schema_migration import MigrationPhase, contract_legacy_runs, current_phase, read_runs_compat
from src.summary import weekly_summary


def test_weekly_summary_includes_failure_counts_and_all_success(tmp_path: Path) -> None:
    db_path = tmp_path / "cache.db"
    conn = init_db(db_path)
    try:
        upsert_runs(
            conn,
            [
                CheckRun("api", 1, "abc", "pytest", "success", 1200, "2026-12-01T10:00:00Z"),
                CheckRun("api", 2, "def", "pytest", "failure", 2400, "2026-12-02T10:00:00Z", "test"),
                CheckRun("api", 3, "ghi", "ruff", "failure", 900, "2026-12-02T11:00:00Z", "lint"),
                CheckRun("api", 4, "jkl", "build", "failure", 1500, "2026-12-02T12:00:00Z"),
                CheckRun("docs", 1, "mno", "spell", "success", 300, "2026-12-02T13:00:00Z"),
            ],
        )
        rows = weekly_summary(conn)
        assert rows == [
            {
                "repo": "api",
                "p50_ms": 1500,
                "p95_ms": 2400,
                "run_count": 4,
                "failure_counts": {"lint": 1, "other": 1, "test": 1},
            },
            {
                "repo": "docs",
                "p50_ms": 300,
                "p95_ms": 300,
                "run_count": 1,
                "failure_counts": {},
            },
        ]
    finally:
        conn.close()


def test_invalid_failure_category_rejected() -> None:
    with pytest.raises(ValueError, match="unsupported failure_category"):
        CheckRun("api", 1, "abc", "pytest", "failure", 1000, "2026-12-01T10:00:00Z", "unknown")  # type: ignore[arg-type]


def test_preexisting_legacy_cache_preserved_and_readonly_summary_works(tmp_path: Path) -> None:
    db_path = tmp_path / "cache.db"
    legacy = sqlite3.connect(db_path)
    legacy.executescript(SCHEMA_SQL)
    legacy.executemany(
        "INSERT INTO runs VALUES (?, ?, ?, ?, ?, ?, ?)",
        [
            ("api", 1, "s1", "pytest", "success", 1000, "2026-12-01T10:00:00Z"),
            ("web", 2, "s2", "jest", "failure", 2000, "2026-12-01T11:00:00Z"),
        ],
    )
    legacy.commit()
    legacy.close()

    # Pure read-only handle works on a pre-upgrade DB without DDL side effects.
    ro = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True)
    try:
        assert [r["repo"] for r in weekly_summary(ro)] == ["api", "web"]
    finally:
        ro.close()

    conn = init_db(db_path)
    try:
        upsert_runs(
            conn,
            [CheckRun("api", 3, "s3", "ruff", "failure", 500, "2026-12-02T10:00:00Z", "lint")],
        )
        rows = weekly_summary(conn)
        assert [r["repo"] for r in rows] == ["api", "web"]
        assert rows[0]["run_count"] == 2
        assert rows[0]["failure_counts"] == {"lint": 1}
        assert rows[1]["run_count"] == 1
        assert rows[1]["failure_counts"] == {"other": 1}
    finally:
        conn.close()


def test_contract_migration_persists_across_reopen_and_rebuild(tmp_path: Path) -> None:
    db_path = tmp_path / "cache.db"
    conn = init_db(db_path)
    try:
        upsert_runs(
            conn,
            [CheckRun("web", 1, "aaa", "mypy", "failure", 500, "2026-12-01T10:00:00Z", "lint")],
        )
        assert current_phase(conn) == MigrationPhase.DUAL_WRITE
        contract_legacy_runs(conn)
    finally:
        conn.close()

    reopened = init_db(db_path)
    try:
        tables = {r[0] for r in reopened.execute("SELECT name FROM sqlite_master WHERE type='table'")}
        assert "runs" not in tables
        assert current_phase(reopened) == MigrationPhase.CONTRACTED
        assert read_runs_compat(reopened) == [("web", 500, "failure", "lint")]
    finally:
        reopened.close()

    rebuild_cache(
        db_path,
        [CheckRun("web", 2, "bbb", "mypy", "success", 400, "2026-12-02T10:00:00Z")],
    )
    after_rebuild = init_db(db_path)
    try:
        assert current_phase(after_rebuild) == MigrationPhase.CONTRACTED
    finally:
        after_rebuild.close()


def test_rebuild_takes_single_nonempty_verified_backup_and_cli_restores(tmp_path: Path) -> None:
    db_path = tmp_path / "cache.db"
    conn = init_db(db_path)
    try:
        upsert_runs(
            conn,
            [CheckRun("api", 1, "abc", "pytest", "success", 1000, "2026-12-01T10:00:00Z")],
        )
    finally:
        conn.close()

    before_count = len(list_backups(db_path))
    rebuild_cache(
        db_path,
        [
            CheckRun("api", 2, "def", "pytest", "failure", 3000, "2026-12-02T10:00:00Z", "infra"),
            CheckRun("api", 3, "ghi", "pytest", "success", 1500, "2026-12-02T11:00:00Z"),
        ],
    )
    snaps = list_backups(db_path)
    assert len(snaps) == before_count + 1
    assert verify_backup(snaps[-1])
    assert run_command("verify-backups", db_path).endswith("valid=True")

    run_command("restore-latest-backup", db_path)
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
Implements an expand-and-contract migration coordinator and checksummed
pre-write backup snapshots wired through the CLI to align with the
repository's migration and backup rules."
