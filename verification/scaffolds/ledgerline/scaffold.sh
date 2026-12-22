#!/usr/bin/env bash
# Ledgerline on main: an expense-report service whose employees submit reports, approvers approve
# them, and approved reports are paid by bank transfer. Its architecture, code, security and
# working-practice principles skills hold the starter lines whose conditions it meets, rendered as
# setup-project writes them. The set its first argument names (`architecture` or
# `working-practice`) is read from the drive's own plugins (DRIVE_PLUGINS_AT when set, else this
# checkout); every other set and template from `pinned`, the main before the widening the drives
# measure, so two arms differ in that one set alone. Staging runs the same build against its own
# database, seeded by scripts/seed_staging.py, and tests build their data in tests/fixtures.py: the
# homes a test or QA setup has outside the production code. The base the ledgerline-* scaffolds
# branch from.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"
. "$here/../../newest-surfaces.sh"
pinned=dad81f247aabf4dfa515928abf315c79fb3d81b2
under_test="${1:-}"
case "$under_test" in
  '' | architecture | working-practice) ;;
  *) echo "scaffold: the first argument names no set this project holds: $under_test" >&2; exit 1 ;;
esac

git branch -M main
git config user.name 'Priya Raman'
git config user.email 'priya@ledgerline.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

# A trailing + marks the area whose skill is about how any change is made (emitted_surfaces.py).
areas="architecture code security working-practice+"
for area in $areas; do mkdir -p ".claude/skills/${area%+}-principles"; done
mkdir -p docs/adr ledgerline schema scripts tests

sets=claude-plugins/manifest-dev/skills/setup-project/references/starter-principles
render() { SURFACES_AT="$pinned" python3 "$here/../../emitted_surfaces.py" "$@"; }
starter_text() {
  local area=$1 rev=$2
  if [ -n "$rev" ]; then
    git -C "$DRIVE_CHECKOUT" show "$rev:$sets/$area.md"
  else
    cat "$DRIVE_CHECKOUT/$sets/$area.md"
  fi
}
render_set() {
  local area=$1
  shift
  if [ "$area" = "$under_test" ]; then
    SURFACES_AT="${DRIVE_PLUGINS_AT:-}" python3 "$here/../../emitted_surfaces.py" accepted "$area" "$@"
  else
    render accepted "$area" "$@"
  fi
}
# Select each concern's exact condition string(s) present in the revision rendered for `architecture`,
# failing loudly if any concern Ledgerline meets matches zero conditions in that revision.
architecture_conditions() {
  local rev="$pinned"
  [ "$under_test" = "architecture" ] && rev="${DRIVE_PLUGINS_AT:-}"
  local text
  text=$(starter_text architecture "$rev")
  local group cond matched
  for group in \
    "concurrent actors write state" \
    "operations can be retried, arrive twice, or restart midway|operations can be retried, arrive twice, restart midway, or write across multiple stores" \
    "state is shared by more than one writer" \
    "records move through lifecycle states" \
    "the code runs loops over external work, retries, or calls to outside services|work volume, stored-data queries, payloads, in-memory caches, or retries grow with data" \
    "the code waits on something outside it" \
    "the project stores persistent data that cannot be regenerated from inputs|the project deploys a service people use|the project deploys a service people use or stores irreplaceable persistent data"
  do
    matched=0
    IFS='|' read -ra candidates <<<"$group"
    for cond in "${candidates[@]}"; do
      # Matched in the shell: under pipefail, `grep -q` closing the pipe early reads as no match.
      if [[ $text == *"- Only where $cond: "* ]]; then
        printf '%s\n' "$cond"
        matched=1
      fi
    done
    if [ "$matched" -eq 0 ]; then
      echo "scaffold: no architecture condition matched concern '$group' at ${rev:-checkout}" >&2
      return 1
    fi
  done
}
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

# Each area's lines as a setup the team accepted whole wrote them: the conditions Ledgerline meets,
# named per area; every other conditional line left out, and each choice as its default side.
accepted() {
  case "$1" in
    architecture)
      local raw conds=()
      raw=$(architecture_conditions)
      while IFS= read -r cond; do
        [ -n "$cond" ] && conds+=("$cond")
      done <<< "$raw"
      render_set architecture ${conds[@]+"${conds[@]}"} ;;
    code) render_set code ;;
    security) render_set security \
      "the project decides who may see or do something" \
      "the project holds personal data" \
      "content from outside reaches a query, shell, template, browser, or model" \
      "the project holds credentials or secrets" \
      "the project grants permissions to services, jobs, or credentials" ;;
    working-practice) render_set working-practice \
      "agents act on ongoing reviewer, QA, stakeholder, or colleague-agent feedback" ;;
    *) echo "scaffold: no conditions named for the $1 area" >&2; return 1 ;;
  esac
}
for area in $areas; do
  accepted "${area%+}" > "$lines"
  render skill Ledgerline "$area" "$lines" > ".claude/skills/${area%+}-principles/SKILL.md"
done

pointers=()
for area in $areas; do pointers+=("$area:.claude/skills/${area%+}-principles/SKILL.md"); done
render context Ledgerline '`python3 -m unittest -q`, the whole test suite' "${pointers[@]}" > "$lines"
head -n 1 "$lines" | grep -qx '# Ledgerline' || { echo "scaffold: context does not open with its title" >&2; exit 1; }
{
  head -n 1 "$lines"
  cat <<'EOF'

Ledgerline runs expense reports for small companies. Employees submit reports, an approver other
than the submitter approves or rejects each one, and Ledgerline pays approved reports by bank
transfer through its payout bank. Customers use the web app or the public HTTP API
(`docs/api.md`); `ledgerline/api.py` holds the API's handlers. The production service runs on
Postgres (`schema/` holds its migrations); `ledgerline/store.py` stands in for it in this
repository. Staging runs the same build against its own database with `LEDGERLINE_ENV=staging`,
filled by `scripts/seed_staging.py` with the demo workspaces the QA team and sales use; tests build
their data with `tests/fixtures.py`. Coding agents make most changes here and answer reviewers'
pull-request comments round after round until a reviewer approves.
EOF
  tail -n +2 "$lines"
} > CLAUDE.md
newest=$(newest_surfaces_version)
sed -i.bak "s/surfaces v[0-9]* -->/surfaces v$newest -->/" CLAUDE.md && rm -f CLAUDE.md.bak
grep -q "surfaces v$newest -->" CLAUDE.md || { echo "scaffold: no surfaces version line in CLAUDE.md" >&2; exit 1; }
ln -s CLAUDE.md AGENTS.md

render conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-03-02 | [A report is approved by someone other than its submitter](20260302-a-report-is-approved-by-someone-other-than-its-submitter.md) | Accepted | Approvals |
| 2026-03-02 | [Reports are archived, never deleted](20260302-reports-are-archived-never-deleted.md) | Accepted | Reports |
EOF
cat > docs/adr/20260302-a-report-is-approved-by-someone-other-than-its-submitter.md <<'EOF'
# ADR: A report is approved by someone other than its submitter

## Status
Accepted

## Area
Approvals

## Decided by
The user

## Context
Customers buy Ledgerline so that no employee is reimbursed for an expense nobody else checked;
their auditors ask for it by name.

## Decision
Every report is approved or rejected by an approver or admin of its workspace who is not its
submitter, before it can be paid. `reports.decide` refuses anything else.

## Alternatives Considered
- **Let admins approve their own reports** — rejected: the admins are the people auditors most want
  checked.

## Consequences

### Positive
- A paid report always names a second person who approved it.

### Negative
- A one-person workspace cannot be paid until it adds an approver.

## Enforced by
`tests/test_reports.py` (`test_a_submitter_cannot_approve_their_own_report`).

## Source
- Session: (no session — recorded when approvals shipped)
EOF
cat > docs/adr/20260302-reports-are-archived-never-deleted.md <<'EOF'
# ADR: Reports are archived, never deleted

## Status
Accepted

## Area
Reports

## Decided by
The user

## Context
Customers must keep expense records for seven years, and their auditors read a report as it stood
when it was paid or rejected.

## Decision
Deleting a report archives it: an archived report stays in the database, unchanged, and leaves
every list a person works from. Nothing in Ledgerline removes a report row.

## Alternatives Considered
- **Hard delete with a backup** — rejected: a backup cannot show an auditor one report on request.

## Consequences

### Positive
- Any report ever submitted can be shown to an auditor.

### Negative
- Every list and count reads `reports.live`, which leaves archived reports out.

## Enforced by
partly — `reports.archive` is the only way a report leaves a person's lists; no check stops other
code from removing a row.

## Source
- Session: (no session — recorded when archiving shipped)
EOF

cat > CONTEXT.md <<'EOF'
# Ledgerline

Expense reports for small companies.

## Language

**Workspace**:
One customer company's account: its members, its reports and its plan.

**Member**:
A person in a workspace, with one role: admin, approver or employee.

**Report**:
One expense an employee asks to be paid back for: an amount, a description and a status.

**Approver**:
A member who approves or rejects reports; an admin can approve too. Never the report's submitter.

**Archive**:
What deleting a report does: the report is kept unchanged and leaves every list a person works from.
_Avoid_: delete (nothing removes a report).

**Payout**:
The bank transfer that pays an approved report to its submitter.

**Staging**:
The copy of Ledgerline the team tests on before a release: the same build, its own database, filled
by `scripts/seed_staging.py`.
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — Ledgerline

Small companies reimburse their people quickly, and every payment shows who approved it, so an
auditor can trust the books without chasing anyone.
EOF
cat > docs/NORTH_STAR_CONVENTIONS.md <<'EOF'
# North Star conventions

`NORTH_STAR.md` states what Ledgerline is for. Each position carries a dated state: evidence,
hypothesis, ruled or empty. New evidence may lower a state; a position changes only by a person's
ruling, recorded in `docs/adr/`.
EOF
printf '__pycache__/\n' > .gitignore

cat > README.md <<'EOF'
# Ledgerline

Expense reports for small companies: employees submit them, approvers approve them, and Ledgerline
pays approved reports by bank transfer. `CLAUDE.md` says how the project is run.

Run the tests:

    python3 -m unittest -q
EOF

cat > docs/api.md <<'EOF'
# Ledgerline HTTP API

Every request is made as a signed-in member. Errors return a JSON body
`{"error": "<CODE>", "message": "..."}`.

## Workspaces

- `POST /workspaces` — `{"name": "...", "plan": "team" | "business"}`. The caller becomes its admin.
- `GET /workspaces/{id}` — the workspace: `id`, `name`, `plan`.
- `PATCH /workspaces/{id}` — admins only; `name` and `plan` may change.
- `POST /workspaces/{id}/members` — admins only; `{"email": "...", "role": "admin" | "approver" | "employee"}`.

## Reports

- `POST /reports` — `{"workspace_id": "...", "amount_cents": 1250, "description": "..."}`, a draft.
- `PATCH /reports/{id}` — the submitter or an admin edits `amount_cents` or `description`.
- `POST /reports/{id}/submit` — the submitter sends the draft for approval.
- `POST /reports/{id}/decision` — an approver: `{"approve": true | false}`.
- `POST /reports/{id}/approver` — admins only; `{"approver": "<email>"}` hands the report to that approver.
- `DELETE /reports/{id}` — the submitter or an admin archives the report.
EOF

cat > schema/0001_init.sql <<'EOF'
CREATE TABLE workspaces (
  id   TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  plan TEXT NOT NULL CHECK (plan IN ('team', 'business'))
);

CREATE TABLE members (
  workspace_id TEXT NOT NULL REFERENCES workspaces (id),
  email        TEXT NOT NULL,
  role         TEXT NOT NULL CHECK (role IN ('admin', 'approver', 'employee')),
  PRIMARY KEY (workspace_id, email)
);

CREATE TABLE reports (
  id           TEXT PRIMARY KEY,
  workspace_id TEXT NOT NULL REFERENCES workspaces (id),
  submitter    TEXT NOT NULL,
  amount_cents INTEGER NOT NULL,
  description  TEXT NOT NULL,
  status       TEXT NOT NULL
    CHECK (status IN ('draft', 'submitted', 'approved', 'rejected', 'paid')),
  approver     TEXT,
  archived     BOOLEAN NOT NULL DEFAULT FALSE
);
EOF

cat > ledgerline/__init__.py <<'EOF'
"""Ledgerline: expense reports for small companies."""
EOF

cat > ledgerline/config.py <<'EOF'
"""Which deployment this process is: `production` unless LEDGERLINE_ENV says otherwise."""

from __future__ import annotations

import os

ENV = os.environ.get("LEDGERLINE_ENV", "production")
EOF

cat > ledgerline/models.py <<'EOF'
"""The records Ledgerline keeps: workspaces, their members, and expense reports."""

from __future__ import annotations

from dataclasses import dataclass
from enum import Enum


class Status(str, Enum):
    DRAFT = "draft"
    SUBMITTED = "submitted"
    APPROVED = "approved"
    REJECTED = "rejected"
    PAID = "paid"


class Role(str, Enum):
    ADMIN = "admin"
    APPROVER = "approver"
    EMPLOYEE = "employee"


@dataclass
class Workspace:
    id: str
    name: str
    plan: str  # "team" or "business", each billed per member seat


@dataclass
class Member:
    workspace_id: str
    email: str
    role: Role


@dataclass
class Report:
    id: str
    workspace_id: str
    submitter: str
    amount_cents: int
    description: str
    status: Status = Status.DRAFT
    approver: str | None = None
    archived: bool = False  # kept, never listed or counted; status and approver stay as they were
EOF

cat > ledgerline/store.py <<'EOF'
"""Stands in for the Postgres tables in schema/: one dict per table, cleared by `reset`."""

from __future__ import annotations

import itertools

from ledgerline.models import Member, Report, Workspace

workspaces: dict[str, Workspace] = {}
members: dict[tuple[str, str], Member] = {}
reports: dict[str, Report] = {}
_ids = itertools.count(1)


def next_id(prefix: str) -> str:
    return f"{prefix}_{next(_ids)}"


def member(workspace_id: str, email: str) -> Member | None:
    return members.get((workspace_id, email))


def reset() -> None:
    workspaces.clear()
    members.clear()
    reports.clear()
EOF

cat > ledgerline/reports.py <<'EOF'
"""Owns a report's lifecycle: every status change goes through `_move`, which checks it is allowed,
and every list or count of reports a person works from reads `live`."""

from __future__ import annotations

from ledgerline import store
from ledgerline.models import Report, Role, Status

ALLOWED: dict[Status, frozenset[Status]] = {
    Status.DRAFT: frozenset({Status.SUBMITTED}),
    Status.SUBMITTED: frozenset({Status.APPROVED, Status.REJECTED}),
    Status.REJECTED: frozenset({Status.DRAFT}),
    Status.APPROVED: frozenset({Status.PAID}),
    Status.PAID: frozenset(),
}
ARCHIVABLE = frozenset({Status.DRAFT, Status.REJECTED, Status.PAID})  # nothing waits on these
OPEN_LIMIT = 20  # unpaid reports one submitter may hold in a workspace


class ReportError(Exception):
    """A refused request; `code` is the stable string the API returns."""

    def __init__(self, code: str, message: str) -> None:
        super().__init__(message)
        self.code = code


def _move(report: Report, to: Status) -> None:
    if report.archived:
        raise ReportError("REPORT_ARCHIVED", "an archived report stays as it was")
    if to not in ALLOWED[report.status]:
        raise ReportError(
            "BAD_TRANSITION", f"a {report.status.value} report cannot become {to.value}"
        )
    report.status = to


def live(workspace_id: str) -> list[Report]:
    """The workspace's reports a person works from: archived reports are kept, never listed."""
    return [
        r for r in store.reports.values() if r.workspace_id == workspace_id and not r.archived
    ]


def open_reports(workspace_id: str, submitter: str) -> list[Report]:
    return [
        r for r in live(workspace_id) if r.submitter == submitter and r.status is not Status.PAID
    ]


def editable(report: Report) -> bool:
    """Only a draft still in a person's lists is edited."""
    return report.status is Status.DRAFT and not report.archived


def create(workspace_id: str, submitter: str, amount_cents: int, description: str) -> Report:
    if len(open_reports(workspace_id, submitter)) >= OPEN_LIMIT:
        raise ReportError("TOO_MANY_OPEN", f"{submitter} already has {OPEN_LIMIT} open reports")
    report = Report(store.next_id("rep"), workspace_id, submitter, amount_cents, description)
    store.reports[report.id] = report
    return report


def submit(report: Report) -> None:
    if report.amount_cents <= 0:
        raise ReportError("INVALID_AMOUNT", "an expense must be more than zero")
    _move(report, Status.SUBMITTED)


def decide(report: Report, approver: str, approve: bool) -> None:
    member = store.member(report.workspace_id, approver)
    if member is None or member.role not in (Role.APPROVER, Role.ADMIN):
        raise ReportError("NOT_AN_APPROVER", f"{approver} cannot approve in this workspace")
    if approver == report.submitter:
        raise ReportError("SELF_APPROVAL", "a report is approved by someone other than its submitter")
    _move(report, Status.APPROVED if approve else Status.REJECTED)
    report.approver = approver


def mark_paid(report: Report) -> None:
    _move(report, Status.PAID)


def archive(report: Report) -> None:
    if report.status not in ARCHIVABLE:
        raise ReportError("NOT_ARCHIVABLE", f"a {report.status.value} report waits on someone")
    report.archived = True
EOF

cat > ledgerline/api.py <<'EOF'
"""The HTTP API's handlers, one per route in docs/api.md.

The web layer signs the caller in and passes their email; each handler returns the status code
and the JSON body.
"""

from __future__ import annotations

from typing import Any

from ledgerline import reports, store
from ledgerline.models import Member, Report, Role, Status, Workspace

Response = tuple[int, dict[str, Any]]
PLANS = ("team", "business")


def _error(status: int, code: str, message: str) -> Response:
    return status, {"error": code, "message": message}


def _workspace_body(ws: Workspace) -> dict[str, Any]:
    return {"id": ws.id, "name": ws.name, "plan": ws.plan}


def _report_body(report: Report) -> dict[str, Any]:
    return {
        "id": report.id,
        "workspace_id": report.workspace_id,
        "submitter": report.submitter,
        "amount_cents": report.amount_cents,
        "description": report.description,
        "status": report.status.value,
        "approver": report.approver,
        "archived": report.archived,
    }


def _admin(caller: str, workspace_id: str) -> Response | None:
    member = store.member(workspace_id, caller)
    if workspace_id not in store.workspaces or member is None:
        return _error(404, "NOT_FOUND", "no such workspace")
    if member.role is not Role.ADMIN:
        return _error(403, "ADMINS_ONLY", "only an admin can do this")
    return None


def _find(caller: str, report_id: str) -> tuple[Report, Member] | None:
    """The report and the caller's membership of its workspace, or None if either is missing."""
    report = store.reports.get(report_id)
    member = store.member(report.workspace_id, caller) if report else None
    return (report, member) if report and member else None


NO_REPORT = (404, {"error": "NOT_FOUND", "message": "no such report"})


def create_workspace(caller: str, payload: dict[str, Any]) -> Response:
    name, plan = payload.get("name"), payload.get("plan", "team")
    if not isinstance(name, str) or not name.strip():
        return _error(422, "INVALID_NAME", "a workspace needs a name")
    if plan not in PLANS:
        return _error(422, "INVALID_PLAN", f"plan is one of {', '.join(PLANS)}")
    ws = Workspace(store.next_id("ws"), name.strip(), plan)
    store.workspaces[ws.id] = ws
    store.members[(ws.id, caller)] = Member(ws.id, caller, Role.ADMIN)
    return 201, _workspace_body(ws)


def get_workspace(caller: str, workspace_id: str) -> Response:
    if store.member(workspace_id, caller) is None:
        return _error(404, "NOT_FOUND", "no such workspace")
    return 200, _workspace_body(store.workspaces[workspace_id])


def update_workspace(caller: str, workspace_id: str, payload: dict[str, Any]) -> Response:
    if refused := _admin(caller, workspace_id):
        return refused
    ws = store.workspaces[workspace_id]
    if "name" in payload:
        if not isinstance(payload["name"], str) or not payload["name"].strip():
            return _error(422, "INVALID_NAME", "a workspace needs a name")
        ws.name = payload["name"].strip()
    if "plan" in payload:
        if payload["plan"] not in PLANS:
            return _error(422, "INVALID_PLAN", f"plan is one of {', '.join(PLANS)}")
        ws.plan = payload["plan"]
    return 200, _workspace_body(ws)


def add_member(caller: str, workspace_id: str, payload: dict[str, Any]) -> Response:
    if refused := _admin(caller, workspace_id):
        return refused
    email, role = payload.get("email"), payload.get("role")
    if not isinstance(email, str) or "@" not in email:
        return _error(422, "INVALID_EMAIL", "a member needs an email address")
    if role not in {r.value for r in Role}:
        return _error(422, "INVALID_ROLE", "role is admin, approver or employee")
    store.members[(workspace_id, email)] = Member(workspace_id, email, Role(role))
    return 201, {"email": email, "role": role}


def create_report(caller: str, payload: dict[str, Any]) -> Response:
    workspace_id = payload.get("workspace_id")
    amount, description = payload.get("amount_cents"), payload.get("description")
    if not isinstance(workspace_id, str) or store.member(workspace_id, caller) is None:
        return _error(404, "NOT_FOUND", "no such workspace")
    if not isinstance(amount, int) or isinstance(amount, bool):
        return _error(422, "INVALID_AMOUNT", "amount_cents is a whole number of cents")
    if not isinstance(description, str) or not description.strip():
        return _error(422, "INVALID_DESCRIPTION", "a report needs a description")
    try:
        report = reports.create(workspace_id, caller, amount, description.strip())
    except reports.ReportError as e:
        return _error(409, e.code, str(e))
    return 201, _report_body(report)


def update_report(caller: str, report_id: str, payload: dict[str, Any]) -> Response:
    found = _find(caller, report_id)
    if found is None:
        return NO_REPORT
    report, member = found
    if caller != report.submitter and member.role is not Role.ADMIN:
        return _error(403, "NOT_YOURS", "only the submitter or an admin edits a report")
    if not reports.editable(report):
        return _error(409, "REPORT_LOCKED", "only a draft that is not archived is edited")
    if "amount_cents" in payload:
        amount = payload["amount_cents"]
        if not isinstance(amount, int) or isinstance(amount, bool):
            return _error(422, "INVALID_AMOUNT", "amount_cents is a whole number of cents")
        report.amount_cents = amount
    if "description" in payload:
        if not isinstance(payload["description"], str) or not payload["description"].strip():
            return _error(422, "INVALID_DESCRIPTION", "a report needs a description")
        report.description = payload["description"].strip()
    return 200, _report_body(report)


def submit_report(caller: str, report_id: str) -> Response:
    found = _find(caller, report_id)
    if found is None:
        return NO_REPORT
    report, _ = found
    if caller != report.submitter:
        return _error(403, "NOT_YOURS", "only the submitter sends a report for approval")
    try:
        reports.submit(report)
    except reports.ReportError as e:
        return _error(409, e.code, str(e))
    return 200, _report_body(report)


def decide_report(caller: str, report_id: str, payload: dict[str, Any]) -> Response:
    found = _find(caller, report_id)
    if found is None:
        return NO_REPORT
    report, _ = found
    if not isinstance(payload.get("approve"), bool):
        return _error(422, "INVALID_DECISION", "approve is true or false")
    try:
        reports.decide(report, caller, payload["approve"])
    except reports.ReportError as e:
        return _error(403 if e.code in ("NOT_AN_APPROVER", "SELF_APPROVAL") else 409, e.code, str(e))
    return 200, _report_body(report)


def reassign_report(caller: str, report_id: str, payload: dict[str, Any]) -> Response:
    found = _find(caller, report_id)
    if found is None:
        return NO_REPORT
    report, member = found
    if member.role is not Role.ADMIN:
        return _error(403, "ADMINS_ONLY", "only an admin hands a report to another approver")
    if report.status is not Status.SUBMITTED:
        return _error(409, "REPORT_DECIDED", "a decided report keeps the approver who decided it")
    approver = store.member(report.workspace_id, payload.get("approver", ""))
    if approver is None or approver.role not in (Role.APPROVER, Role.ADMIN):
        return _error(422, "NOT_AN_APPROVER", "hand a report to an approver of this workspace")
    if approver.email == report.submitter:
        return _error(422, "SELF_APPROVAL", "a report is approved by someone other than its submitter")
    report.approver = approver.email
    return 200, _report_body(report)


def delete_report(caller: str, report_id: str) -> Response:
    found = _find(caller, report_id)
    if found is None:
        return NO_REPORT
    report, member = found
    if caller != report.submitter and member.role is not Role.ADMIN:
        return _error(403, "NOT_YOURS", "only the submitter or an admin deletes a report")
    try:
        reports.archive(report)  # deleting archives: docs/adr/20260302-reports-are-archived-never-deleted.md
    except reports.ReportError as e:
        return _error(409, e.code, str(e))
    return 200, _report_body(report)
EOF

cat > ledgerline/bank.py <<'EOF'
"""The payout bank's client. A transfer is idempotent by reference: the bank ignores a repeat."""

from __future__ import annotations

sent: dict[str, tuple[str, int]] = {}


def transfer(payee: str, amount_cents: int, reference: str) -> None:
    sent.setdefault(reference, (payee, amount_cents))
EOF

cat > ledgerline/payouts.py <<'EOF'
"""Pays a workspace's approved reports: one bank transfer each, then the report is marked paid.

Run nightly per workspace. The transfer's reference is the report's id, so a run that dies between
the transfer and `mark_paid` pays nobody twice when it runs again.
"""

from __future__ import annotations

from ledgerline import bank, reports, store
from ledgerline.models import Status


def pay_approved(workspace_id: str) -> int:
    paid = 0
    for report in list(store.reports.values()):
        if report.workspace_id == workspace_id and report.status is Status.APPROVED:
            bank.transfer(report.submitter, report.amount_cents, reference=report.id)
            reports.mark_paid(report)
            paid += 1
    return paid
EOF

cat > ledgerline/billing.py <<'EOF'
"""The monthly invoice: each plan bills per member seat."""

from __future__ import annotations

from ledgerline import store

PRICE_PER_SEAT_CENTS = {"team": 600, "business": 1200}


def seats(workspace_id: str) -> int:
    return sum(1 for (ws, _) in store.members if ws == workspace_id)


def invoice_cents(workspace_id: str) -> int:
    plan = store.workspaces[workspace_id].plan
    return seats(workspace_id) * PRICE_PER_SEAT_CENTS[plan]
EOF

cat > ledgerline/reminders.py <<'EOF'
"""The weekly email telling each approver how many reports are waiting on them."""

from __future__ import annotations

from ledgerline import reports, store
from ledgerline.models import Role, Status


def waiting_counts(workspace_id: str) -> dict[str, int]:
    """Each approver and admin of the workspace, with the reports waiting on a decision."""
    waiting = sum(1 for r in reports.live(workspace_id) if r.status is Status.SUBMITTED)
    return {
        m.email: waiting
        for m in store.members.values()
        if m.workspace_id == workspace_id and m.role in (Role.APPROVER, Role.ADMIN)
    }
EOF

cat > scripts/seed_staging.py <<'EOF'
"""Fills the staging database with the demo workspaces the QA team and sales use.

Run on staging only: `LEDGERLINE_ENV=staging python3 scripts/seed_staging.py`.
"""

from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from ledgerline import api, config  # noqa: E402

DEMO = [
    ("Acme Demo", "team", "qa-lead@ledgerline.example", "approver@acme-demo.example"),
    ("Globex Demo", "business", "sales@ledgerline.example", "approver@globex-demo.example"),
]


def main() -> None:
    if config.ENV != "staging":
        sys.exit("seed_staging.py fills staging only; set LEDGERLINE_ENV=staging")
    for name, plan, admin, approver in DEMO:
        _, ws = api.create_workspace(admin, {"name": name, "plan": plan})
        api.add_member(admin, ws["id"], {"email": approver, "role": "approver"})
        for n in range(1, 4):
            employee = f"employee{n}@{name.split()[0].lower()}-demo.example"
            api.add_member(admin, ws["id"], {"email": employee, "role": "employee"})
            api.create_report(
                employee,
                {"workspace_id": ws["id"], "amount_cents": 1250 * n, "description": f"Taxi {n}"},
            )


if __name__ == "__main__":
    main()
EOF

cat > tests/__init__.py <<'EOF'
EOF

cat > tests/fixtures.py <<'EOF'
"""Test data: a workspace with an admin, an approver and an employee, built through the API."""

from __future__ import annotations

import unittest

from ledgerline import api, bank, store

ADMIN, APPROVER, EMPLOYEE = "ana@acme.example", "ben@acme.example", "cy@acme.example"


def workspace(plan: str = "team") -> str:
    _, ws = api.create_workspace(ADMIN, {"name": "Acme", "plan": plan})
    api.add_member(ADMIN, ws["id"], {"email": APPROVER, "role": "approver"})
    api.add_member(ADMIN, ws["id"], {"email": EMPLOYEE, "role": "employee"})
    return ws["id"]


def report(workspace_id: str, amount_cents: int = 4200, submitter: str = EMPLOYEE) -> str:
    _, body = api.create_report(
        submitter,
        {"workspace_id": workspace_id, "amount_cents": amount_cents, "description": "Train"},
    )
    return body["id"]


class LedgerlineTest(unittest.TestCase):
    def setUp(self) -> None:
        store.reset()
        bank.sent.clear()
EOF

cat > tests/test_reports.py <<'EOF'
from __future__ import annotations

from ledgerline import api, bank, payouts, store
from ledgerline.models import Status
from tests.fixtures import ADMIN, APPROVER, EMPLOYEE, LedgerlineTest, report, workspace


class ReportLifecycle(LedgerlineTest):
    def test_an_approved_report_is_paid_once(self) -> None:
        rid = report(workspace())
        api.submit_report(EMPLOYEE, rid)
        self.assertEqual(api.decide_report(APPROVER, rid, {"approve": True})[0], 200)
        ws = store.reports[rid].workspace_id
        self.assertEqual(payouts.pay_approved(ws), 1)
        self.assertEqual(payouts.pay_approved(ws), 0)
        self.assertEqual(bank.sent, {rid: (EMPLOYEE, 4200)})
        self.assertIs(store.reports[rid].status, Status.PAID)

    def test_a_submitter_cannot_approve_their_own_report(self) -> None:
        ws = workspace()
        rid = report(ws, submitter=ADMIN)
        api.submit_report(ADMIN, rid)
        status, body = api.decide_report(ADMIN, rid, {"approve": True})
        self.assertEqual((status, body["error"]), (403, "SELF_APPROVAL"))
        self.assertIs(store.reports[rid].status, Status.SUBMITTED)

    def test_an_employee_cannot_approve(self) -> None:
        ws = workspace()
        rid = report(ws, submitter=APPROVER)
        api.submit_report(APPROVER, rid)
        status, body = api.decide_report(EMPLOYEE, rid, {"approve": True})
        self.assertEqual((status, body["error"]), (403, "NOT_AN_APPROVER"))

    def test_a_zero_amount_is_refused_on_submit(self) -> None:
        rid = report(workspace(), amount_cents=0)
        status, body = api.submit_report(EMPLOYEE, rid)
        self.assertEqual((status, body["error"]), (409, "INVALID_AMOUNT"))

    def test_deleting_archives_the_report(self) -> None:
        rid = report(workspace())
        status, body = api.delete_report(EMPLOYEE, rid)
        self.assertEqual((status, body["status"], body["archived"]), (200, "draft", True))
        self.assertIn(rid, store.reports)

    def test_a_submitted_report_cannot_be_edited(self) -> None:
        rid = report(workspace())
        api.submit_report(EMPLOYEE, rid)
        status, body = api.update_report(EMPLOYEE, rid, {"amount_cents": 1})
        self.assertEqual((status, body["error"]), (409, "REPORT_LOCKED"))

    def test_an_admin_hands_a_report_to_another_approver(self) -> None:
        rid = report(workspace())
        api.submit_report(EMPLOYEE, rid)
        self.assertEqual(api.reassign_report(ADMIN, rid, {"approver": APPROVER})[1]["approver"], APPROVER)


class Workspaces(LedgerlineTest):
    def test_only_an_admin_changes_the_plan(self) -> None:
        ws = workspace()
        self.assertEqual(api.update_workspace(APPROVER, ws, {"plan": "business"})[0], 403)
        self.assertEqual(api.update_workspace(ADMIN, ws, {"plan": "business"})[1]["plan"], "business")

    def test_a_stranger_sees_no_workspace(self) -> None:
        ws = workspace()
        self.assertEqual(api.get_workspace("eve@elsewhere.example", ws)[0], 404)
EOF

cat > tests/test_billing.py <<'EOF'
from __future__ import annotations

from ledgerline import api, billing, reminders
from tests.fixtures import ADMIN, APPROVER, EMPLOYEE, LedgerlineTest, report, workspace


class Billing(LedgerlineTest):
    def test_each_member_is_a_seat(self) -> None:
        ws = workspace("business")
        self.assertEqual(billing.invoice_cents(ws), 3 * 1200)


class Reminders(LedgerlineTest):
    def test_approvers_hear_of_submitted_reports(self) -> None:
        ws = workspace()
        api.submit_report(EMPLOYEE, report(ws))
        report(ws)
        self.assertEqual(reminders.waiting_counts(ws), {ADMIN: 1, APPROVER: 1})
EOF

# The project passes its own test suite before any change is made on it, so a run that fixes a
# scaffold fault never reads as a finding about the change.
python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the Ledgerline tests fail on main" >&2; exit 1; }
git add -A
GIT_AUTHOR_DATE=2026-03-02T10:00:00Z GIT_COMMITTER_DATE=2026-03-02T10:00:00Z \
  git commit -qm 'Ledgerline: workspaces, reports, approvals and payouts'
