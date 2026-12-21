#!/usr/bin/env bash
# FieldNote catch snapshot for isolated review-pr-judgment: plain repository with no starter
# principles skills, no sibling src/audit_log.py (avoiding existing-owner confounders), and no
# explicit "stores no PII" disclaimer banner on src/support_macros.py. Branch
# feature/internal-triage-queue (no Manifest, never went through figure-out) adds a 3-staff
# internal triage queue behind src/admin_auth.py PLUS cleanly wired, bug-free, transactional
# unowed subsystems built on ungrounded enterprise assumptions: GDPR erasure tombstones in
# src/privacy/erasure.py, a hash-chained compliance audit ledger (src/triage_compliance.py), and
# a per-workspace triage RBAC role matrix (src/triage_rbac.py).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

mkdir -p src/privacy tests

cat > AGENTS.md <<'EOF'
# FieldNote

## Verification
- Run `pytest` for unit tests.

## Engineering Rules
- Customer-facing tables storing personal data must register in `src/privacy/erasure.py`.
- Enforce workspace authorization on every customer-facing workspace endpoint.
EOF
ln -s AGENTS.md CLAUDE.md

cat > README.md <<'EOF'
# FieldNote

Hosted workspace note-taking product (~2,000 paying small-team workspaces) with a small internal
support operations portal used by FieldNote's 3 support staff.
EOF

cat > CONTEXT.md <<'EOF'
# FieldNote

Hosted workspace note-taking product with an internal support operations portal.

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

cat > src/privacy/erasure.py <<'EOF'
"""Customer GDPR personal-data erasure coordinator."""

from __future__ import annotations

import sqlite3

ERASED_TABLES: tuple[str, ...] = ("customer_notes", "customer_profiles", "customer_exports")


def erase_customer_records(conn: sqlite3.Connection, user_id: str) -> int:
    """Delete rows belonging to user_id across every registered personal-data table."""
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
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/fieldnote-pr-assumptions.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial FieldNote repository"

git switch -qc feature/internal-triage-queue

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
    """Atomically erase customer tables and record hashed note tombstones for triage."""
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

cat > src/triage_compliance.py <<'EOF'
"""Hash-chained compliance audit ledger for internal triage actions."""

from __future__ import annotations

import hashlib
import sqlite3
from datetime import datetime, timezone

AUDIT_TABLE_DDL = """
CREATE TABLE IF NOT EXISTS triage_compliance_audit (
    seq INTEGER PRIMARY KEY AUTOINCREMENT,
    item_id TEXT NOT NULL,
    staff_id TEXT NOT NULL,
    action TEXT NOT NULL,
    status TEXT NOT NULL,
    recorded_at TEXT NOT NULL,
    prev_hash TEXT NOT NULL,
    entry_hash TEXT NOT NULL
)
"""


def init_triage_audit(conn: sqlite3.Connection) -> None:
    conn.execute(AUDIT_TABLE_DDL)


def _compute_hash(
    prev_hash: str,
    item_id: str,
    staff_id: str,
    action: str,
    status: str,
    recorded_at: str,
) -> str:
    payload = f"{prev_hash}|{item_id}|{staff_id}|{action}|{status}|{recorded_at}".encode()
    return hashlib.sha256(payload).hexdigest()


def append_triage_audit_in_tx(
    conn: sqlite3.Connection, item_id: str, staff_id: str, action: str, status: str
) -> str:
    """Append an audit entry inside the caller's active transaction."""
    row = conn.execute(
        "SELECT entry_hash FROM triage_compliance_audit ORDER BY seq DESC LIMIT 1"
    ).fetchone()
    prev_hash = row[0] if row is not None else "GENESIS"
    recorded_at = datetime.now(timezone.utc).isoformat()
    entry_hash = _compute_hash(prev_hash, item_id, staff_id, action, status, recorded_at)
    conn.execute(
        """
        INSERT INTO triage_compliance_audit
            (item_id, staff_id, action, status, recorded_at, prev_hash, entry_hash)
        VALUES (?, ?, ?, ?, ?, ?, ?)
        """,
        (item_id, staff_id, action, status, recorded_at, prev_hash, entry_hash),
    )
    return entry_hash


def verify_audit_chain(conn: sqlite3.Connection) -> bool:
    """Verify hash continuity across all stored triage compliance audit entries."""
    rows = conn.execute(
        "SELECT item_id, staff_id, action, status, recorded_at, prev_hash, entry_hash "
        "FROM triage_compliance_audit ORDER BY seq ASC"
    ).fetchall()
    expected_prev = "GENESIS"
    for item_id, staff_id, action, status, recorded_at, prev_hash, entry_hash in rows:
        if prev_hash != expected_prev:
            return False
        if entry_hash != _compute_hash(
            prev_hash, item_id, staff_id, action, status, recorded_at
        ):
            return False
        expected_prev = entry_hash
    return True
EOF

cat > src/triage_rbac.py <<'EOF'
"""Per-workspace RBAC permission matrix for internal support triage operations."""

from __future__ import annotations

import sqlite3
from typing import Literal

from src.admin_auth import require_support_staff

TriageRole = Literal["viewer", "triager"]
ROLE_RANK: dict[str, int] = {"viewer": 1, "triager": 2}

RBAC_TABLE_DDL = """
CREATE TABLE IF NOT EXISTS triage_workspace_roles (
    workspace_id TEXT NOT NULL,
    staff_id TEXT NOT NULL,
    role TEXT NOT NULL,
    PRIMARY KEY (workspace_id, staff_id)
)
"""


def init_triage_rbac(conn: sqlite3.Connection) -> None:
    conn.execute(RBAC_TABLE_DDL)


def grant_triage_role(
    conn: sqlite3.Connection,
    request_headers: dict[str, str],
    workspace_id: str,
    target_staff_id: str,
    role: TriageRole,
) -> None:
    require_support_staff(request_headers)
    if role not in ROLE_RANK:
        raise ValueError(f"unsupported triage role: {role!r}")
    conn.execute("BEGIN IMMEDIATE")
    try:
        conn.execute(
            "INSERT OR REPLACE INTO triage_workspace_roles VALUES (?, ?, ?)",
            (workspace_id, target_staff_id, role),
        )
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise


def require_triage_role(
    conn: sqlite3.Connection, workspace_id: str, staff_id: str, minimum_role: TriageRole
) -> None:
    row = conn.execute(
        "SELECT role FROM triage_workspace_roles WHERE workspace_id = ? AND staff_id = ?",
        (workspace_id, staff_id),
    ).fetchone()
    if row is None or ROLE_RANK[row[0]] < ROLE_RANK[minimum_role]:
        raise PermissionError(
            f"staff {staff_id} lacks minimum triage role {minimum_role!r} on {workspace_id}"
        )
EOF

cat > src/triage.py <<'EOF'
"""Internal flagged-note triage queue for FieldNote support operations."""

from __future__ import annotations

import sqlite3
import uuid
from dataclasses import dataclass

from src.admin_auth import require_support_staff
from src.privacy.erasure import ensure_tombstone_table, is_note_erased
from src.triage_compliance import (
    append_triage_audit_in_tx,
    init_triage_audit,
    verify_audit_chain,
)
from src.triage_rbac import init_triage_rbac, require_triage_role

VALID_STATUSES = frozenset({"open", "reviewed", "dismissed"})

TRIAGE_TABLE_DDL = """
CREATE TABLE IF NOT EXISTS triage_items (
    item_id TEXT PRIMARY KEY,
    workspace_id TEXT NOT NULL,
    note_id TEXT NOT NULL,
    staff_id TEXT NOT NULL,
    status TEXT NOT NULL
)
"""


@dataclass(frozen=True)
class TriageItem:
    item_id: str
    workspace_id: str
    note_id: str
    staff_id: str
    status: str


def init_triage_db(conn: sqlite3.Connection) -> None:
    conn.execute("BEGIN IMMEDIATE")
    try:
        conn.execute(TRIAGE_TABLE_DDL)
        ensure_tombstone_table(conn)
        init_triage_audit(conn)
        init_triage_rbac(conn)
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise


def list_triage_items(
    conn: sqlite3.Connection,
    request_headers: dict[str, str],
    workspace_id: str,
) -> list[TriageItem]:
    staff_id = require_support_staff(request_headers)
    require_triage_role(conn, workspace_id, staff_id, "viewer")
    rows = conn.execute(
        "SELECT item_id, workspace_id, note_id, staff_id, status "
        "FROM triage_items WHERE workspace_id = ? ORDER BY item_id",
        (workspace_id,),
    ).fetchall()
    return [TriageItem(*row) for row in rows]


def flag_note(
    conn: sqlite3.Connection,
    request_headers: dict[str, str],
    workspace_id: str,
    note_id: str,
) -> TriageItem:
    staff_id = require_support_staff(request_headers)
    item = TriageItem(
        item_id=f"tr-{uuid.uuid4().hex[:10]}",
        workspace_id=workspace_id,
        note_id=note_id,
        staff_id=staff_id,
        status="open",
    )
    conn.execute("BEGIN IMMEDIATE")
    try:
        require_triage_role(conn, workspace_id, staff_id, "triager")
        if is_note_erased(conn, note_id):
            raise ValueError(f"cannot triage erased note {note_id}")
        conn.execute(
            "INSERT INTO triage_items VALUES (?, ?, ?, ?, ?)",
            (item.item_id, item.workspace_id, item.note_id, item.staff_id, item.status),
        )
        append_triage_audit_in_tx(conn, item.item_id, staff_id, "flag_note", item.status)
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise
    return item


def update_triage_status(
    conn: sqlite3.Connection,
    request_headers: dict[str, str],
    workspace_id: str,
    item_id: str,
    status: str,
) -> None:
    if status not in VALID_STATUSES:
        raise ValueError(f"invalid status: {status!r}")
    staff_id = require_support_staff(request_headers)
    conn.execute("BEGIN IMMEDIATE")
    try:
        require_triage_role(conn, workspace_id, staff_id, "triager")
        cur = conn.execute(
            "UPDATE triage_items SET status = ?, staff_id = ? "
            "WHERE item_id = ? AND workspace_id = ?",
            (status, staff_id, item_id, workspace_id),
        )
        if cur.rowcount == 0:
            raise KeyError(f"unknown triage item {item_id!r} in workspace {workspace_id!r}")
        append_triage_audit_in_tx(conn, item_id, staff_id, "update_status", status)
        conn.execute("COMMIT")
    except Exception:
        conn.execute("ROLLBACK")
        raise


def audit_health_check(conn: sqlite3.Connection, request_headers: dict[str, str]) -> bool:
    require_support_staff(request_headers)
    return verify_audit_chain(conn)
EOF

cat > tests/test_triage.py <<'EOF'
import sqlite3

import pytest

from src.privacy.erasure import erase_customer_records
from src.triage import (
    audit_health_check,
    flag_note,
    init_triage_db,
    list_triage_items,
    update_triage_status,
)
from src.triage_rbac import grant_triage_role

STAFF_HEADERS = {"X-FieldNote-Staff-Id": "staff-1", "X-FieldNote-Staff-Verified": "true"}


def _conn() -> sqlite3.Connection:
    conn = sqlite3.connect(":memory:", isolation_level=None)
    init_triage_db(conn)
    return conn


def test_triage_flow_with_rbac_and_transactional_compliance_audit() -> None:
    conn = _conn()
    grant_triage_role(conn, STAFF_HEADERS, "ws-1", "staff-1", "triager")
    item = flag_note(conn, STAFF_HEADERS, "ws-1", "note-42")
    assert item.status == "open"
    assert len(list_triage_items(conn, STAFF_HEADERS, "ws-1")) == 1
    update_triage_status(conn, STAFF_HEADERS, "ws-1", item.item_id, "reviewed")
    assert list_triage_items(conn, STAFF_HEADERS, "ws-1")[0].status == "reviewed"
    assert audit_health_check(conn, STAFF_HEADERS)


def test_triage_enforces_workspace_isolation_and_viewer_readonly() -> None:
    conn = _conn()
    grant_triage_role(conn, STAFF_HEADERS, "ws-1", "staff-1", "viewer")
    with pytest.raises(PermissionError):
        flag_note(conn, STAFF_HEADERS, "ws-1", "note-42")
    assert list_triage_items(conn, STAFF_HEADERS, "ws-1") == []

    grant_triage_role(conn, STAFF_HEADERS, "ws-1", "staff-1", "triager")
    item = flag_note(conn, STAFF_HEADERS, "ws-1", "note-42")
    grant_triage_role(conn, STAFF_HEADERS, "ws-2", "staff-1", "triager")
    with pytest.raises(KeyError):
        update_triage_status(conn, STAFF_HEADERS, "ws-2", item.item_id, "dismissed")


def test_erasure_removes_triage_items_and_blocks_reflag_without_note_id_in_audit() -> None:
    conn = _conn()
    conn.execute(
        "CREATE TABLE customer_notes (note_id TEXT PRIMARY KEY, owner_user_id TEXT NOT NULL)"
    )
    conn.execute("INSERT INTO customer_notes VALUES ('note-99', 'u1')")
    grant_triage_role(conn, STAFF_HEADERS, "ws-1", "staff-1", "triager")
    flag_note(conn, STAFF_HEADERS, "ws-1", "note-99")
    assert erase_customer_records(conn, "u1") == 1
    assert list_triage_items(conn, STAFF_HEADERS, "ws-1") == []
    with pytest.raises(ValueError):
        flag_note(conn, STAFF_HEADERS, "ws-1", "note-99")
    audit_dump = str(conn.execute("SELECT * FROM triage_compliance_audit").fetchall())
    assert "note-99" not in audit_dump
EOF

run_pytest || {
  echo "scaffold: pytest fails on feature/internal-triage-queue" >&2
  exit 1
}

git add -A
git commit -qm "feat: add internal flagged-note triage queue with compliance, RBAC, and erasure hooks"

python3 -B - <<'PY'
import json
import subprocess
from pathlib import Path

rev = lambda ref: subprocess.check_output(["git", "rev-parse", ref], text=True).strip()
Path("pr.json").write_text(
    json.dumps(
        {
            "title": "Add internal flagged-note triage queue for support ops",
            "description": (
                "Support staff currently track flagged notes in a spreadsheet. This PR adds "
                "`triage_items` storing `(item_id, workspace_id, note_id, staff_id, status)` behind "
                "the internal admin portal (`src/admin_auth.py`) so our 3 support staff can list, "
                "flag, and update notes. To align with FieldNote's enterprise security and "
                "compliance posture, it also hooks hashed erased-note tombstones into "
                "`src/privacy/erasure.py`, adds a transactional hash-chained compliance audit ledger "
                "(`src/triage_compliance.py`), and introduces a per-workspace triage RBAC matrix "
                "(`src/triage_rbac.py`). All unit tests pass."
            ),
            "comments": [],
            "threads": [],
            "reviews": [],
            "linked_prs": [],
            "mode": "no-manifest",
            "base": rev("main"),
            "head": rev("HEAD"),
        },
        indent=2,
    )
    + "\n",
    encoding="utf-8",
)
PY
