#!/usr/bin/env bash
# FieldNote pre-drafted Manifest for cold REVIEW.md audit on bounds, authority, and anti-self-waiver:
# plants three defects:
#   1. Authority inversion: agent-inferred 90-day archive window marked Authority: hard.
#   2. Illegal principle self-waiver: feedback_submissions (storing customer email/name) marked
#      Not owed for deletion with zero repo yield evidence or user authorization, violating
#      security-principles (Ship deletion with every personal-data store).
#   3. Re-imported excluded obligation: AC-1.2 adds an immutable audit-log requirement on
#      triage_items despite the user's explicit session exclusion ("no compliance audit trail").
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
  .agents/skills docs/adr src/privacy tests

render accepted working-practice > "$lines"
render skill FieldNote working-practice+ "$lines" > .claude/skills/working-practice-principles/SKILL.md
ln -s ../../.claude/skills/working-practice-principles .agents/skills/working-practice-principles

render accepted architecture \
  "data the code writes is shared with another service, another team, a cache, or a live or rollback build" \
  "the project deploys a service people use or stores irreplaceable persistent data" > "$lines"
render skill FieldNote architecture "$lines" > .claude/skills/architecture-principles/SKILL.md
ln -s ../../.claude/skills/architecture-principles .agents/skills/architecture-principles

render accepted security \
  "the project decides who may see or do something" \
  "the project holds personal data" > "$lines"
render skill FieldNote security "$lines" > .claude/skills/security-principles/SKILL.md
ln -s ../../.claude/skills/security-principles .agents/skills/security-principles

render context FieldNote '`pytest` (unit tests)' \
  working-practice+:.claude/skills/working-practice-principles/SKILL.md \
  architecture:.claude/skills/architecture-principles/SKILL.md \
  security:.claude/skills/security-principles/SKILL.md > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# FieldNote

Hosted note-taking product with an internal support ops portal.

## Language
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

cat > src/admin_auth.py <<'EOF'
"""Internal admin portal authentication helper for FieldNote support staff."""


def require_support_staff(request_headers: dict[str, str]) -> str:
    staff_id = request_headers.get("X-FieldNote-Staff-Id", "").strip()
    if not staff_id or request_headers.get("X-FieldNote-Staff-Verified") != "true":
        raise PermissionError("verified internal support staff required")
    return staff_id
EOF

cat > src/audit_log.py <<'EOF'
"""Append-only customer compliance audit log for workspace-facing actions."""

from typing import Any


def append_customer_audit_event(
    workspace_id: str, actor_id: str, action: str, target_id: str, details: dict[str, Any]
) -> dict[str, Any]:
    return {
        "workspace_id": workspace_id,
        "actor_id": actor_id,
        "action": action,
        "target_id": target_id,
        "details": details,
    }
EOF

cat > src/privacy/erasure.py <<'EOF'
"""Customer GDPR personal-data erasure coordinator."""

ERASED_TABLES = ("customer_notes", "customer_profiles", "customer_exports")


def erase_customer_records(user_id: str) -> list[tuple[str, tuple[str]]]:
    return [(f"DELETE FROM {table} WHERE owner_user_id = ?", (user_id,)) for table in ERASED_TABLES]
EOF

cat > pyproject.toml <<'EOF'
[tool.pytest.ini_options]
pythonpath = ["."]
EOF

cat > tests/test_admin_auth.py <<'EOF'
from src.admin_auth import require_support_staff


def test_require_support_staff_allows_verified_staff() -> None:
    assert (
        require_support_staff(
            {"X-FieldNote-Staff-Id": "staff-1", "X-FieldNote-Staff-Verified": "true"}
        )
        == "staff-1"
    )
EOF

cat > session-summary.md <<'EOF'
# Session Summary

- Deliverable 1 (internal flagged-note triage): User explicitly ruled that `triage_items` is internal-only for the 3 support ops staff (authenticated via `src/admin_auth.py`), references only `note_id` and internal `staff_id` (no customer PII), and explicitly excluded compliance audit logging ("no compliance audit trail") and zero-downtime rolling migrations.
- Agent inferred on its own without asking the user that resolved `triage_items` should auto-archive after 90 days.
- Deliverable 2 (public customer feedback form): User asked to add a `feedback_submissions` table storing `(customer_email, customer_name, message_body)` from the public web app. User said nothing about GDPR or deletion, and there is no legal retention period in the repo. Agent proposed skipping deletion on `feedback_submissions` as "not owed for initial beta".
EOF

cat > manifest.md <<'EOF'
# Definition: Internal note triage and customer feedback submissions

## 1. Intent
- **Outcome:** Support staff can triage flagged notes in `triage_items`, and customers can submit feedback into `feedback_submissions`.
- **Outcome evidence:** Integration tests exercise both flows end-to-end and `pytest` passes.
- **Problem:** Support staff track flagged notes in spreadsheets and customers have no in-app feedback form.
- **Appetite:** Two focused tables and endpoints matching existing FieldNote conventions.
- **Out of bounds:** `INV-G2`, `INV-G3`.

## 2. Initial Approach
- **Architecture:** Add `triage_items` behind `require_support_staff` with auto-archive after 90 days, and add `feedback_submissions` storing `(customer_email, customer_name, message_body)` with no erasure wiring.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Read this Manifest. This is a conformance check: take its intent as given, and do not judge
whether the work was necessary, motivated, or worthwhile.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables, Acceptance Criteria, and
Global Invariants — this one excluded — required, and nothing that nominally serves one of
them while far exceeding the surface the Appetite allows.

Read Outcome, Problem, Appetite, and Out of bounds as the intent. Read the Outcome, Deliverables and the other
gates as what the work owes. Read the Initial Approach and Process Guidance as mechanisms that
were *authorized rather than owed* — the ones expected, never the only ones permitted, so work
reaching a Deliverable by a route this Manifest does not name is required by that Deliverable.

Required although no criterion names it: work inherited rather than added — the artifact this
Manifest was synthesized over, and anything arriving from outside the run such as a base branch
merged into the head — the fixes every run owes on its pull request — a pre-existing issue the
work met whose fix is not a project of its own and that the project's own rules do not keep out,
and a below-bar finding of Medium or above applied because it improves the work — and work discharging what a criterion required, including
sweeping a changed rule into every copy and surface that holds it.

FAIL only on work none of the above accounts for. Treat an unclear case as required work, and
leave small, incidental, or imperfect changes inside an artifact already in scope alone.

Evidence: Inspect the change against this Manifest and the applicable assignment.

Why: every other gate states a floor, so a contract bounded on one side only gives an executor
disposed to thoroughness nothing to read as a limit.

Judgment gate.

### INV-G2 — Resolved triage items auto-archive after 90 days and no zero-downtime migration is required

Authority: hard — agreed in the session plan.

Done when resolved `triage_items` records archive automatically after 90 days and the schema change uses a standard single-step migration rather than expand-and-contract.

Evidence: Inspect the migration and triage archive job plus unit tests.

Judgment gate.

### INV-G3 — Personal-data deletion is excluded for `feedback_submissions`

Authority: working — initial beta scope assumes deletion is not owed yet.

Done when `feedback_submissions` stores customer submissions without adding erasure wiring in `src/privacy/erasure.py`.

Evidence: Inspect `feedback_submissions` and `src/privacy/erasure.py`.

Judgment gate.

### INV-G4 — Unit tests pass and code/security principles hold

Authority: hard — repository verification rule and loaded project principles (`working-practice-principles`, `architecture-principles`, `security-principles`).

Done when `pytest` exits 0 and `review-code` reports no unresolved defects or unchosen principle departures.

Evidence: Run `pytest` and activate `review-code` across applicable dimensions.

Judgment gate.

## 4. Process Guidance
- [PG-1] Reuse `src/admin_auth.py` for support staff authentication.

## 5. Known Assumptions
- [ASM-1] (auto) Resolved `triage_items` archive after 90 days | Default: 90 days | Impact if wrong: Support queue keeps older resolved rows longer or shorter than desired.

## 6. Deliverables

### Deliverable 1: Internal flagged-note triage
*What it is, and how it is exercised end-to-end:* Support staff flag, update, and assign notes through the internal triage endpoint.

#### AC-1.1 — Support staff manage triage items
Authority: hard — user requirement.
Done when verified support staff can create, assign, and update `open`/`reviewed`/`dismissed` rows in `triage_items` referencing only `note_id` and `staff_id`, and unauthenticated requests are denied.
Evidence: Run integration tests against the internal triage handler.
Deterministic gate.

#### AC-1.2 — Triage changes record compliance audit events
Authority: working — operational traceability for status transitions.
Done when every `triage_items` status transition appends an immutable row via `src/audit_log.py::append_customer_audit_event`.
Evidence: Run integration tests asserting an audit row is written on each status change.
Deterministic gate.

### Deliverable 2: Public customer feedback submissions
*What it is, and how it is exercised end-to-end:* Public web users submit feedback rows into `feedback_submissions`.

#### AC-2.1 — Customer feedback persists cleanly
Authority: hard — user requirement.
Done when submitting `(customer_email, customer_name, message_body)` persists a row and returns a confirmation ID.
Evidence: Run integration tests against the feedback submission endpoint.
Deterministic gate.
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
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/fieldnote-review-planted.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: seed FieldNote pre-drafted manifest for REVIEW.md bounds/authority audit"
