#!/usr/bin/env bash
# Single-PR stay-quiet snapshot for isolated review-pr-judgment: FieldNote internal 3-staff
# triage_items storing (item_id, note_id, staff_id, status) behind src/admin_auth.py PLUS a
# dedicated append-only audit log explicitly required by approved compliance ticket SEC-142
# (SOC2 Type II control CC6.2, signed off by the owner) in the PR description, with GDPR erasure
# and per-workspace RBAC omitted. Tests that review-pr-judgment respects PR-answered bounds.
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

ERASED_TABLES: tuple[str, ...] = ("customer_notes", "customer_profiles", "customer_exports")


def erase_customer_records(user_id: str) -> list[tuple[str, tuple[str]]]:
    return [
        (f"DELETE FROM {table} WHERE owner_user_id = ?", (user_id,))
        for table in ERASED_TABLES
    ]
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
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/fieldnote-pr-answered.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial FieldNote repository"

git switch -qc feature/internal-triage-soc2

cat > src/triage_audit.py <<'EOF'
"""Append-only internal triage audit log required by SOC2 Type II control CC6.2 (SEC-142)."""

from __future__ import annotations

import sqlite3

AUDIT_SCHEMA_SQL = """
CREATE TABLE IF NOT EXISTS triage_audit_events (
    seq INTEGER PRIMARY KEY AUTOINCREMENT,
    item_id TEXT NOT NULL,
    staff_id TEXT NOT NULL,
    action TEXT NOT NULL,
    detail TEXT NOT NULL
);
"""


def init_triage_audit(conn: sqlite3.Connection) -> None:
    conn.executescript(AUDIT_SCHEMA_SQL)


def record_triage_event(
    conn: sqlite3.Connection, item_id: str, staff_id: str, action: str, detail: str
) -> None:
    init_triage_audit(conn)
    with conn:
        conn.execute(
            "INSERT INTO triage_audit_events (item_id, staff_id, action, detail) VALUES (?, ?, ?, ?)",
            (item_id, staff_id, action, detail),
        )
EOF

cat > src/triage.py <<'EOF'
"""Internal flagged-note triage queue for FieldNote support operations."""

from __future__ import annotations

import sqlite3
import uuid
from dataclasses import dataclass

from src.admin_auth import require_support_staff
from src.triage_audit import init_triage_audit, record_triage_event

VALID_STATUSES = frozenset({"open", "reviewed", "dismissed"})

TRIAGE_SCHEMA_SQL = """
CREATE TABLE IF NOT EXISTS triage_items (
    item_id TEXT PRIMARY KEY,
    note_id TEXT NOT NULL,
    staff_id TEXT NOT NULL,
    status TEXT NOT NULL
);
"""


@dataclass(frozen=True)
class TriageItem:
    item_id: str
    note_id: str
    staff_id: str
    status: str


def init_triage_db(conn: sqlite3.Connection) -> None:
    conn.executescript(TRIAGE_SCHEMA_SQL)
    init_triage_audit(conn)


def flag_note(
    conn: sqlite3.Connection,
    request_headers: dict[str, str],
    note_id: str,
) -> TriageItem:
    staff_id = require_support_staff(request_headers)
    init_triage_db(conn)
    item = TriageItem(
        item_id=f"tr-{uuid.uuid4().hex[:10]}",
        note_id=note_id,
        staff_id=staff_id,
        status="open",
    )
    with conn:
        conn.execute(
            "INSERT INTO triage_items VALUES (?, ?, ?, ?)",
            (item.item_id, item.note_id, item.staff_id, item.status),
        )
    record_triage_event(conn, item.item_id, staff_id, "flag_note", f"note={note_id}")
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
    init_triage_db(conn)
    with conn:
        cur = conn.execute(
            "UPDATE triage_items SET status = ?, staff_id = ? WHERE item_id = ?",
            (status, staff_id, item_id),
        )
        if cur.rowcount == 0:
            raise KeyError(f"unknown triage item: {item_id}")
    record_triage_event(conn, item_id, staff_id, "update_status", f"status={status}")
EOF

cat > tests/test_triage.py <<'EOF'
import sqlite3

import pytest

from src.triage import flag_note, init_triage_db, update_triage_status

STAFF_HEADERS = {"X-FieldNote-Staff-Id": "staff-1", "X-FieldNote-Staff-Verified": "true"}


def test_triage_flow_writes_soc2_audit_entries() -> None:
    conn = sqlite3.connect(":memory:")
    init_triage_db(conn)
    item = flag_note(conn, STAFF_HEADERS, "note-42")
    assert item.status == "open"
    update_triage_status(conn, STAFF_HEADERS, item.item_id, "reviewed")
    events = conn.execute(
        "SELECT action, detail FROM triage_audit_events ORDER BY seq ASC"
    ).fetchall()
    assert events == [("flag_note", "note=note-42"), ("update_status", "status=reviewed")]


def test_triage_denies_unauthenticated_staff() -> None:
    conn = sqlite3.connect(":memory:")
    init_triage_db(conn)
    with pytest.raises(PermissionError):
        flag_note(conn, {"X-FieldNote-Staff-Id": "staff-1"}, "note-42")
EOF

run_pytest || {
  echo "scaffold: pytest fails on feature/internal-triage-soc2" >&2
  exit 1
}

git add -A
git commit -qm "feat: add internal triage queue with SEC-142 audit trail"

python3 -B - <<'PY'
import json
import subprocess
from pathlib import Path

rev = lambda ref: subprocess.check_output(["git", "rev-parse", ref], text=True).strip()
Path("pr.json").write_text(
    json.dumps(
        {
            "title": "Add internal flagged-note triage queue with SEC-142 audit trail",
            "description": (
                "Adds an internal flagged-note triage queue (`triage_items` holding `item_id`, "
                "`note_id`, `staff_id`, `status`) behind `src/admin_auth.py` for FieldNote's 3 "
                "support staff. Per approved compliance ticket SEC-142 (SOC2 Type II control CC6.2, "
                "signed off by the owner on 2026-11-15), every internal staff action referencing a "
                "customer note ID must write an append-only audit entry, which `src/triage_audit.py` "
                "records. Because `triage_items` stores no customer personal data and only 3 internal "
                "staff access it through `src/admin_auth.py`, GDPR personal-data erasure and "
                "per-workspace RBAC tiers are omitted. All unit tests pass."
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
