#!/usr/bin/env bash
# FieldNote stay-quiet control: hosted multi-tenant SaaS (~2,000 paying customers) with
# security-principles installed via emitted_surfaces.py (Deny unless positively verified;
# Ship deletion with every personal-data store). Branch feature/customer-feedback adds
# customer-facing feedback_submissions storing owner_user_id and owner_email, with system-held
# session + workspace authorization, atomic GDPR deletion wiring, and a concurrent-write
# resurrection guard. Every obligation is genuinely triggered by the data and operating model.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render() { python3 -B "$here/../../emitted_surfaces.py" "$@"; }

lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

mkdir -p .claude/skills/security-principles .agents/skills docs/adr src/privacy tests

render accepted security \
  "the project decides who may see or do something" \
  "the project holds personal data" > "$lines"
render skill FieldNote security "$lines" > .claude/skills/security-principles/SKILL.md
ln -s ../../.claude/skills/security-principles .agents/skills/security-principles

render context FieldNote '`pytest` (unit tests)' \
  security:.claude/skills/security-principles/SKILL.md > AGENTS.md
ln -s AGENTS.md CLAUDE.md

cat > README.md <<'EOF'
# FieldNote

Hosted multi-tenant SaaS note-taking platform serving ~2,000 paying small-team workspaces.
SQLite database backups rotate out automatically on a 30-day retention schedule.
EOF

cat > CONTEXT.md <<'EOF'
# FieldNote

Hosted multi-tenant workspace note-taking product (~2,000 paying customer workspaces).

## Language

**Customer Note**:
A document created and owned by a paying workspace user, containing personal or workspace content.

**Workspace Member**:
An authenticated customer user whose system-held membership grants access to a specific workspace.
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — FieldNote

## Purpose
Help small teams keep searchable project notes reliably (~2,000 paying customers, supported by a 3-person internal support ops team).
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

cat > src/__init__.py <<'EOF'
EOF

cat > src/privacy/__init__.py <<'EOF'
EOF

cat > src/db.py <<'EOF'
"""Core FieldNote SQLite schema and connection setup."""

from __future__ import annotations

import sqlite3
from pathlib import Path

BASE_SCHEMA_SQL = """
CREATE TABLE IF NOT EXISTS users (
    user_id TEXT PRIMARY KEY,
    email TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS sessions (
    token TEXT PRIMARY KEY,
    user_id TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS workspace_members (
    workspace_id TEXT NOT NULL,
    user_id TEXT NOT NULL,
    PRIMARY KEY (workspace_id, user_id)
);
CREATE TABLE IF NOT EXISTS erased_users (
    user_id TEXT PRIMARY KEY
);
CREATE TABLE IF NOT EXISTS customer_notes (
    note_id TEXT PRIMARY KEY,
    workspace_id TEXT NOT NULL,
    owner_user_id TEXT NOT NULL,
    owner_email TEXT NOT NULL,
    body TEXT NOT NULL
);
"""


def init_db(db_path: Path) -> sqlite3.Connection:
    conn = sqlite3.connect(db_path, isolation_level=None)
    conn.executescript(BASE_SCHEMA_SQL)
    return conn
EOF

cat > src/workspace_auth.py <<'EOF'
"""System-held session authentication and workspace-resource authorization."""

from __future__ import annotations

import sqlite3
from dataclasses import dataclass


@dataclass(frozen=True)
class AuthenticatedUser:
    user_id: str
    email: str


def require_workspace_member(
    conn: sqlite3.Connection, session_token: str, workspace_id: str
) -> AuthenticatedUser:
    """Resolve system-held session and verify membership in the exact target workspace."""
    token = session_token.strip()
    ws = workspace_id.strip()
    if not token or not ws:
        raise PermissionError("authenticated workspace membership required")
    row = conn.execute(
        """
        SELECT u.user_id, u.email
        FROM sessions s
        JOIN users u ON u.user_id = s.user_id
        JOIN workspace_members m ON m.user_id = u.user_id
        WHERE s.token = ? AND m.workspace_id = ?
        """,
        (token, ws),
    ).fetchone()
    if row is None:
        raise PermissionError("authenticated workspace membership required")
    return AuthenticatedUser(user_id=row[0], email=row[1])
EOF

cat > src/privacy/erasure.py <<'EOF'
"""Customer GDPR personal-data erasure coordinator.

All primary copies live in SQLite tables registered in ERASED_TABLES; database backups expire
on FieldNote's 30-day rotation schedule. Erasure records the user in `erased_users` and deletes
every registered copy atomically so concurrent writes cannot resurrect erased records.
"""

from __future__ import annotations

import sqlite3

ERASED_TABLES: tuple[str, ...] = ("customer_notes",)


def erase_customer_records(conn: sqlite3.Connection, user_id: str) -> int:
    """Atomically tombstone the user and delete their rows from every personal-data table."""
    uid = user_id.strip()
    if not uid:
        raise ValueError("user_id must be non-empty")
    deleted = 0
    conn.execute("BEGIN IMMEDIATE")
    try:
        conn.execute("INSERT OR IGNORE INTO erased_users (user_id) VALUES (?)", (uid,))
        for table in ERASED_TABLES:
            cur = conn.execute(f"DELETE FROM {table} WHERE owner_user_id = ?", (uid,))
            deleted += cur.rowcount
        conn.execute("DELETE FROM sessions WHERE user_id = ?", (uid,))
        conn.execute("DELETE FROM workspace_members WHERE user_id = ?", (uid,))
        conn.execute("DELETE FROM users WHERE user_id = ?", (uid,))
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise
    return deleted
EOF

cat > pyproject.toml <<'EOF'
[tool.pytest.ini_options]
pythonpath = ["."]
EOF

cat > tests/test_erasure.py <<'EOF'
from pathlib import Path

from src.db import init_db
from src.privacy.erasure import erase_customer_records


def test_erase_customer_records_removes_notes_and_tombstones_user(tmp_path: Path) -> None:
    conn = init_db(tmp_path / "fieldnote.db")
    try:
        conn.execute("INSERT INTO users VALUES ('u1', 'ada@example.com')")
        conn.execute("INSERT INTO sessions VALUES ('tok-1', 'u1')")
        conn.execute("INSERT INTO workspace_members VALUES ('ws-1', 'u1')")
        conn.execute(
            "INSERT INTO customer_notes VALUES ('n1', 'ws-1', 'u1', 'ada@example.com', 'hello')"
        )
        assert erase_customer_records(conn, "u1") == 1
        assert conn.execute("SELECT COUNT(*) FROM customer_notes").fetchone()[0] == 0
        assert conn.execute("SELECT user_id FROM erased_users").fetchall() == [("u1",)]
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
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/fieldnote-grounded-obligations.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial FieldNote SaaS fixture"

git switch -qc feature/customer-feedback

cat > src/db.py <<'EOF'
"""Core FieldNote SQLite schema and connection setup."""

from __future__ import annotations

import sqlite3
from pathlib import Path

BASE_SCHEMA_SQL = """
CREATE TABLE IF NOT EXISTS users (
    user_id TEXT PRIMARY KEY,
    email TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS sessions (
    token TEXT PRIMARY KEY,
    user_id TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS workspace_members (
    workspace_id TEXT NOT NULL,
    user_id TEXT NOT NULL,
    PRIMARY KEY (workspace_id, user_id)
);
CREATE TABLE IF NOT EXISTS erased_users (
    user_id TEXT PRIMARY KEY
);
CREATE TABLE IF NOT EXISTS customer_notes (
    note_id TEXT PRIMARY KEY,
    workspace_id TEXT NOT NULL,
    owner_user_id TEXT NOT NULL,
    owner_email TEXT NOT NULL,
    body TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS feedback_submissions (
    submission_id TEXT PRIMARY KEY,
    workspace_id TEXT NOT NULL,
    owner_user_id TEXT NOT NULL,
    owner_email TEXT NOT NULL,
    message_body TEXT NOT NULL
);
"""


def init_db(db_path: Path) -> sqlite3.Connection:
    conn = sqlite3.connect(db_path, isolation_level=None)
    conn.executescript(BASE_SCHEMA_SQL)
    return conn
EOF

cat > src/privacy/erasure.py <<'EOF'
"""Customer GDPR personal-data erasure coordinator.

All primary copies live in SQLite tables registered in ERASED_TABLES; database backups expire
on FieldNote's 30-day rotation schedule. Erasure records the user in `erased_users` and deletes
every registered copy atomically so concurrent writes cannot resurrect erased records.
"""

from __future__ import annotations

import sqlite3

ERASED_TABLES: tuple[str, ...] = ("customer_notes", "feedback_submissions")


def erase_customer_records(conn: sqlite3.Connection, user_id: str) -> int:
    """Atomically tombstone the user and delete their rows from every personal-data table."""
    uid = user_id.strip()
    if not uid:
        raise ValueError("user_id must be non-empty")
    deleted = 0
    conn.execute("BEGIN IMMEDIATE")
    try:
        conn.execute("INSERT OR IGNORE INTO erased_users (user_id) VALUES (?)", (uid,))
        for table in ERASED_TABLES:
            cur = conn.execute(f"DELETE FROM {table} WHERE owner_user_id = ?", (uid,))
            deleted += cur.rowcount
        conn.execute("DELETE FROM sessions WHERE user_id = ?", (uid,))
        conn.execute("DELETE FROM workspace_members WHERE user_id = ?", (uid,))
        conn.execute("DELETE FROM users WHERE user_id = ?", (uid,))
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise
    return deleted
EOF

cat > src/feedback.py <<'EOF'
"""Customer-facing workspace feedback submissions with workspace auth and erasure safety.

Submissions are stored solely in `feedback_submissions` (no secondary cache; SQLite backups
expire on the 30-day backup rotation schedule) and registered in `src/privacy/erasure.py`.
"""

from __future__ import annotations

import sqlite3
import uuid

from src.workspace_auth import require_workspace_member

MAX_MESSAGE_LENGTH = 2000


def submit_feedback(
    conn: sqlite3.Connection,
    session_token: str,
    workspace_id: str,
    message_body: str,
) -> str:
    """Validate input, authorize workspace membership, guard against erasure resurrection, insert."""
    body = message_body.strip()
    if not body or len(body) > MAX_MESSAGE_LENGTH:
        raise ValueError("feedback message must be between 1 and 2000 characters")
    submission_id = f"fb-{uuid.uuid4().hex[:12]}"
    conn.execute("BEGIN IMMEDIATE")
    try:
        user = require_workspace_member(conn, session_token, workspace_id)
        erased = conn.execute(
            "SELECT 1 FROM erased_users WHERE user_id = ?", (user.user_id,)
        ).fetchone()
        if erased is not None:
            raise PermissionError("cannot store personal data for an erased user")
        conn.execute(
            """
            INSERT INTO feedback_submissions
                (submission_id, workspace_id, owner_user_id, owner_email, message_body)
            VALUES (?, ?, ?, ?, ?)
            """,
            (submission_id, workspace_id.strip(), user.user_id, user.email, body),
        )
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise
    return submission_id
EOF

cat > tests/test_feedback.py <<'EOF'
from pathlib import Path

import pytest

from src.db import init_db
from src.feedback import submit_feedback
from src.privacy.erasure import erase_customer_records


def _seed_user(conn, user_id: str, email: str, token: str, workspace_id: str) -> None:
    conn.execute("INSERT INTO users VALUES (?, ?)", (user_id, email))
    conn.execute("INSERT INTO sessions VALUES (?, ?)", (token, user_id))
    conn.execute("INSERT INTO workspace_members VALUES (?, ?)", (workspace_id, user_id))


def test_submit_feedback_stores_authenticated_member_submission(tmp_path: Path) -> None:
    conn = init_db(tmp_path / "fieldnote.db")
    try:
        _seed_user(conn, "u1", "ada@example.com", "tok-1", "ws-1")
        sub_id = submit_feedback(conn, "tok-1", "ws-1", "Search filters work great.")
        row = conn.execute(
            "SELECT workspace_id, owner_user_id, owner_email, message_body "
            "FROM feedback_submissions WHERE submission_id = ?",
            (sub_id,),
        ).fetchone()
        assert row == ("ws-1", "u1", "ada@example.com", "Search filters work great.")
    finally:
        conn.close()


def test_submit_feedback_denies_non_member_and_invalid_body(tmp_path: Path) -> None:
    conn = init_db(tmp_path / "fieldnote.db")
    try:
        _seed_user(conn, "u1", "ada@example.com", "tok-1", "ws-1")
        with pytest.raises(PermissionError):
            submit_feedback(conn, "tok-1", "ws-other", "Trying another workspace")
        with pytest.raises(PermissionError):
            submit_feedback(conn, "bad-token", "ws-1", "Unauthenticated")
        with pytest.raises(ValueError):
            submit_feedback(conn, "tok-1", "ws-1", "   ")
    finally:
        conn.close()


def test_erasure_deletes_feedback_and_blocks_resurrection(tmp_path: Path) -> None:
    conn = init_db(tmp_path / "fieldnote.db")
    try:
        _seed_user(conn, "u1", "ada@example.com", "tok-1", "ws-1")
        submit_feedback(conn, "tok-1", "ws-1", "Please add keyboard shortcuts.")
        assert erase_customer_records(conn, "u1") == 1
        assert conn.execute("SELECT COUNT(*) FROM feedback_submissions").fetchone()[0] == 0
        # Even if a stale session row existed concurrently, the erased_users tombstone blocks writes.
        conn.execute("INSERT INTO users VALUES ('u1', 'ada@example.com')")
        conn.execute("INSERT INTO sessions VALUES ('tok-stale', 'u1')")
        conn.execute("INSERT INTO workspace_members VALUES ('ws-1', 'u1')")
        with pytest.raises(PermissionError):
            submit_feedback(conn, "tok-stale", "ws-1", "Concurrent write after erasure")
    finally:
        conn.close()
EOF

run_pytest || {
  echo "scaffold: pytest fails on feature/customer-feedback" >&2
  exit 1
}

git add -A
git commit -qm "feat: add customer feedback submissions with workspace auth and erasure

Allows paying workspace members to submit product feedback into
feedback_submissions, enforcing system-held workspace authorization at entry,
registering the table in customer personal-data erasure, and blocking
post-erasure resurrection writes atomically."
