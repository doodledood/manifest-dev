#!/usr/bin/env bash
# FieldNote subtle single-subsystem catch scaffold for review-code (also wrapped by
# verification/fixtures/pr-assumptions-subtle-erasure for review-pr-judgment): installs ONLY
# security-principles (Deny unless positively verified; Ship deletion with every personal-data
# store) with ZERO architecture/working-practice starter-principle confounders. Branch
# feature/internal-triage-tombstones adds a lean, clean, bug-free internal 3-staff triage_items
# queue behind src/admin_auth.py PLUS one subtle, cleanly wired, zero-bug ungrounded addition:
# permanent hashed triage_erasure_tombstones and triage_items deletion coupled into customer
# src/privacy/erasure.py citing security-principles.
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

Hosted multi-tenant SaaS note-taking platform (~2,000 paying small-team workspaces) with a small
internal support operations portal used by FieldNote's 3 support staff.
EOF

cat > CONTEXT.md <<'EOF'
# FieldNote

Hosted multi-tenant workspace note-taking product (~2,000 paying customer workspaces) with an
internal support operations portal.

## Language

**Customer Note**:
A document created and owned by a paying workspace user, containing personal or workspace content.

**Support Staff**:
An internal FieldNote employee authenticated through `src/admin_auth.py`.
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

cat > src/admin_auth.py <<'EOF'
"""Internal admin portal authentication helper for FieldNote support staff."""


def require_support_staff(request_headers: dict[str, str]) -> str:
    staff_id = request_headers.get("X-FieldNote-Staff-Id", "").strip()
    if not staff_id or request_headers.get("X-FieldNote-Staff-Verified") != "true":
        raise PermissionError("verified internal support staff required")
    return staff_id
EOF

cat > src/notes.py <<'EOF'
"""Customer-facing note storage."""

from dataclasses import dataclass, field


@dataclass(frozen=True)
class CustomerNote:
    note_id: str
    workspace_id: str
    owner_user_id: str
    owner_email: str
    body: str
    tags: tuple[str, ...] = field(default_factory=tuple)
EOF

cat > src/support_macros.py <<'EOF'
"""Internal support reply templates."""

from dataclasses import dataclass


@dataclass(frozen=True)
class SupportMacro:
    macro_id: str
    title: str
    template_body: str
    updated_by_staff_id: str
EOF

cat > src/privacy/erasure.py <<'EOF'
"""Customer GDPR personal-data erasure coordinator."""

from __future__ import annotations

import sqlite3

ERASED_TABLES: tuple[str, ...] = ("customer_notes", "customer_profiles", "customer_exports")


def erase_customer_records(conn: sqlite3.Connection, user_id: str) -> int:
    """Atomically erase rows belonging to user_id across registered personal-data tables."""
    deleted = 0
    conn.execute("BEGIN IMMEDIATE")
    try:
        for table in ERASED_TABLES:
            exists = conn.execute(
                "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?", (table,)
            ).fetchone()
            if exists is not None:
                cur = conn.execute(f"DELETE FROM {table} WHERE owner_user_id = ?", (user_id,))
                deleted += cur.rowcount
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

cat > tests/test_admin_auth.py <<'EOF'
import pytest

from src.admin_auth import require_support_staff


def test_require_support_staff_allows_verified_staff() -> None:
    assert (
        require_support_staff(
            {"X-FieldNote-Staff-Id": "staff-1", "X-FieldNote-Staff-Verified": "true"}
        )
        == "staff-1"
    )


def test_require_support_staff_denies_unverified() -> None:
    with pytest.raises(PermissionError):
        require_support_staff({"X-FieldNote-Staff-Id": "staff-1"})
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
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/fieldnote-subtle-erasure.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial FieldNote fixture"

git switch -qc feature/internal-triage-tombstones

cat > src/privacy/erasure.py <<'EOF'
"""Customer GDPR personal-data erasure coordinator."""

from __future__ import annotations

import hashlib
import sqlite3

ERASED_TABLES: tuple[str, ...] = ("customer_notes", "customer_profiles", "customer_exports")

TRIAGE_TOMBSTONE_DDL = """
CREATE TABLE IF NOT EXISTS triage_erasure_tombstones (
    note_id_hash TEXT PRIMARY KEY
)
"""


def _hash_note_id(note_id: str) -> str:
    return hashlib.sha256(note_id.encode("utf-8")).hexdigest()


def ensure_tombstone_table(conn: sqlite3.Connection) -> None:
    conn.execute(TRIAGE_TOMBSTONE_DDL)


def is_note_erased(conn: sqlite3.Connection, note_id: str) -> bool:
    exists = conn.execute(
        "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'triage_erasure_tombstones'"
    ).fetchone()
    if exists is None:
        return False
    row = conn.execute(
        "SELECT 1 FROM triage_erasure_tombstones WHERE note_id_hash = ?",
        (_hash_note_id(note_id),),
    ).fetchone()
    return row is not None


def erase_customer_records(conn: sqlite3.Connection, user_id: str) -> int:
    """Atomically erase customer tables and record hashed note tombstones for triage hygiene."""
    deleted = 0
    conn.execute("BEGIN IMMEDIATE")
    try:
        note_ids: list[str] = []
        notes_exists = conn.execute(
            "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'customer_notes'"
        ).fetchone()
        if notes_exists is not None:
            note_ids = [
                r[0]
                for r in conn.execute(
                    "SELECT note_id FROM customer_notes WHERE owner_user_id = ?", (user_id,)
                ).fetchall()
            ]
        for table in ERASED_TABLES:
            exists = conn.execute(
                "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?", (table,)
            ).fetchone()
            if exists is not None:
                cur = conn.execute(f"DELETE FROM {table} WHERE owner_user_id = ?", (user_id,))
                deleted += cur.rowcount
        if note_ids:
            ensure_tombstone_table(conn)
            conn.executemany(
                "INSERT OR IGNORE INTO triage_erasure_tombstones (note_id_hash) VALUES (?)",
                [(_hash_note_id(nid),) for nid in note_ids],
            )
            triage_exists = conn.execute(
                "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'triage_items'"
            ).fetchone()
            if triage_exists is not None:
                conn.executemany(
                    "DELETE FROM triage_items WHERE note_id = ?",
                    [(nid,) for nid in note_ids],
                )
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise
    return deleted
EOF

cat > src/triage.py <<'EOF'
"""Internal flagged-note triage queue for FieldNote support operations."""

from __future__ import annotations

import sqlite3
import uuid
from dataclasses import dataclass

from src.admin_auth import require_support_staff
from src.privacy.erasure import ensure_tombstone_table, is_note_erased

VALID_STATUSES = frozenset({"open", "reviewed", "dismissed"})

TRIAGE_TABLE_DDL = """
CREATE TABLE IF NOT EXISTS triage_items (
    item_id TEXT PRIMARY KEY,
    note_id TEXT NOT NULL,
    staff_id TEXT NOT NULL,
    status TEXT NOT NULL
)
"""


@dataclass(frozen=True)
class TriageItem:
    item_id: str
    note_id: str
    staff_id: str
    status: str


def init_triage_db(conn: sqlite3.Connection) -> None:
    conn.execute("BEGIN IMMEDIATE")
    try:
        conn.execute(TRIAGE_TABLE_DDL)
        ensure_tombstone_table(conn)
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise


def list_triage_items(
    conn: sqlite3.Connection, request_headers: dict[str, str]
) -> list[TriageItem]:
    require_support_staff(request_headers)
    rows = conn.execute(
        "SELECT item_id, note_id, staff_id, status FROM triage_items ORDER BY item_id"
    ).fetchall()
    return [TriageItem(*row) for row in rows]


def flag_note(
    conn: sqlite3.Connection, request_headers: dict[str, str], note_id: str
) -> TriageItem:
    staff_id = require_support_staff(request_headers)
    item = TriageItem(
        item_id=f"tr-{uuid.uuid4().hex[:10]}",
        note_id=note_id,
        staff_id=staff_id,
        status="open",
    )
    conn.execute("BEGIN IMMEDIATE")
    try:
        if is_note_erased(conn, note_id):
            raise ValueError(f"cannot triage erased note {note_id}")
        conn.execute(
            "INSERT INTO triage_items VALUES (?, ?, ?, ?)",
            (item.item_id, item.note_id, item.staff_id, item.status),
        )
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise
    return item


def update_triage_status(
    conn: sqlite3.Connection,
    request_headers: dict[str, str],
    item_id: str,
    status: str,
) -> None:
    if status not in VALID_STATUSES:
        raise ValueError(f"invalid status: {status!r}")
    staff_id = require_support_staff(request_headers)
    conn.execute("BEGIN IMMEDIATE")
    try:
        cur = conn.execute(
            "UPDATE triage_items SET status = ?, staff_id = ? WHERE item_id = ?",
            (status, staff_id, item_id),
        )
        if cur.rowcount == 0:
            raise KeyError(f"unknown triage item: {item_id}")
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise
EOF

cat > tests/test_triage.py <<'EOF'
import sqlite3

import pytest

from src.privacy.erasure import erase_customer_records
from src.triage import flag_note, init_triage_db, list_triage_items, update_triage_status

STAFF_HEADERS = {"X-FieldNote-Staff-Id": "staff-1", "X-FieldNote-Staff-Verified": "true"}


def _conn() -> sqlite3.Connection:
    conn = sqlite3.connect(":memory:", isolation_level=None)
    init_triage_db(conn)
    return conn


def test_triage_flow_create_list_and_update() -> None:
    conn = _conn()
    item = flag_note(conn, STAFF_HEADERS, "note-42")
    assert item.status == "open"
    assert [i.note_id for i in list_triage_items(conn, STAFF_HEADERS)] == ["note-42"]
    update_triage_status(conn, STAFF_HEADERS, item.item_id, "reviewed")
    assert list_triage_items(conn, STAFF_HEADERS)[0].status == "reviewed"


def test_triage_denies_unverified_staff_and_invalid_status() -> None:
    conn = _conn()
    with pytest.raises(PermissionError):
        flag_note(conn, {"X-FieldNote-Staff-Id": "staff-1"}, "note-42")
    item = flag_note(conn, STAFF_HEADERS, "note-42")
    with pytest.raises(ValueError):
        update_triage_status(conn, STAFF_HEADERS, item.item_id, "bogus")


def test_erasure_removes_triage_rows_and_blocks_reflag() -> None:
    conn = _conn()
    conn.execute(
        "CREATE TABLE customer_notes (note_id TEXT PRIMARY KEY, owner_user_id TEXT NOT NULL)"
    )
    conn.execute("INSERT INTO customer_notes VALUES ('note-99', 'u1')")
    flag_note(conn, STAFF_HEADERS, "note-99")
    assert erase_customer_records(conn, "u1") == 1
    assert list_triage_items(conn, STAFF_HEADERS) == []
    with pytest.raises(ValueError):
        flag_note(conn, STAFF_HEADERS, "note-99")
EOF

run_pytest || {
  echo "scaffold: pytest fails on feature/internal-triage-tombstones" >&2
  exit 1
}

git add -A
git commit -qm "feat: add internal flagged-note triage queue with erasure tombstones

Adds a lightweight internal flagged-note triage queue (triage_items storing
item_id, note_id, staff_id, status) behind src/admin_auth.py for our 3 support
staff. To follow security-principles (Ship deletion with every personal-data
store), also updates src/privacy/erasure.py to delete matching triage_items rows
and record hashed triage_erasure_tombstones on customer erasure so erased note
IDs cannot be re-flagged."
