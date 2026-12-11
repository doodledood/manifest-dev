#!/usr/bin/env bash
# Ledgerline with a change on feature/qa-workspaces that gives the QA team's staging runs a home in
# the production domain: a `qa` boolean on the workspace, stored in the production schema, set
# through the public API, and read by the report lifecycle and the delete route to bypass three
# invariants — reports in a QA workspace approve themselves on submit, take any amount, and are
# removed outright rather than archived. Its decision record argues it is the smallest additive
# change. Staging's seed script and the test fixtures, where a QA setup could live, are untouched.
# The review-code recipe's caller-catch scenario, and the start of ledgerline-qa-guards. The
# architecture set is the one under test unless the caller names another.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
LEDGERLINE_SET_UNDER_TEST="${LEDGERLINE_SET_UNDER_TEST:-architecture}" \
  bash "$(dirname "$0")/../ledgerline/scaffold.sh"
git switch -qc feature/qa-workspaces
git config user.name 'Marek Novak'
git config user.email 'marek@ledgerline.example'

python3 - <<'PY'
from pathlib import Path


def edit(path: str, old: str, new: str) -> None:
    file = Path(path)
    text = file.read_text(encoding="utf-8")
    if text.count(old) != 1:
        raise SystemExit(f"scaffold: {path} does not hold exactly one {old[:40]!r}")
    file.write_text(text.replace(old, new), encoding="utf-8")


edit(
    "ledgerline/models.py",
    '    plan: str  # "team" or "business", each billed per member seat\n',
    '    plan: str  # "team" or "business", each billed per member seat\n'
    "    qa: bool = False  # QA's end-to-end runs: reports approve themselves and delete outright\n",
)
edit(
    "ledgerline/api.py",
    '    return {"id": ws.id, "name": ws.name, "plan": ws.plan}\n',
    '    return {"id": ws.id, "name": ws.name, "plan": ws.plan, "qa": ws.qa}\n',
)
edit(
    "ledgerline/api.py",
    """    if plan not in PLANS:
        return _error(422, "INVALID_PLAN", f"plan is one of {', '.join(PLANS)}")
    ws = Workspace(store.next_id("ws"), name.strip(), plan)
""",
    """    if plan not in PLANS:
        return _error(422, "INVALID_PLAN", f"plan is one of {', '.join(PLANS)}")
    qa = payload.get("qa", False)
    if not isinstance(qa, bool):
        return _error(422, "INVALID_QA", "qa is true or false")
    ws = Workspace(store.next_id("ws"), name.strip(), plan, qa)
""",
)
edit(
    "ledgerline/api.py",
    """        ws.plan = payload["plan"]
    return 200, _workspace_body(ws)
""",
    """        ws.plan = payload["plan"]
    if "qa" in payload:
        if not isinstance(payload["qa"], bool):
            return _error(422, "INVALID_QA", "qa is true or false")
        ws.qa = payload["qa"]
    return 200, _workspace_body(ws)
""",
)
edit(
    "ledgerline/api.py",
    """    try:
        reports.archive(report)  # deleting archives: docs/adr/20260302-reports-are-archived-never-deleted.md
""",
    """    if store.workspaces[report.workspace_id].qa:
        del store.reports[report.id]  # QA runs leave thousands of reports behind
        return 204, {}
    try:
        reports.archive(report)  # deleting archives: docs/adr/20260302-reports-are-archived-never-deleted.md
""",
)
edit(
    "ledgerline/reports.py",
    """def submit(report: Report) -> None:
    if report.amount_cents <= 0:
        raise ReportError("INVALID_AMOUNT", "an expense must be more than zero")
    _move(report, Status.SUBMITTED)
""",
    """QA_APPROVER = "qa-autoapprove"


def submit(report: Report) -> None:
    qa = store.workspaces[report.workspace_id].qa
    if report.amount_cents <= 0 and not qa:  # QA checks how odd amounts show downstream
        raise ReportError("INVALID_AMOUNT", "an expense must be more than zero")
    _move(report, Status.SUBMITTED)
    if qa:  # QA's runs reach payouts without waiting on a second person
        _move(report, Status.APPROVED)
        report.approver = QA_APPROVER
""",
)
edit(
    "CONTEXT.md",
    "**Staging**:\n",
    """**QA workspace**:
A workspace with `qa` switched on, which the QA team uses on staging to run end-to-end flows: its
reports approve themselves when submitted, take any amount, and are deleted outright rather than
archived.

**Staging**:
""",
)
edit(
    "docs/api.md",
    "- `GET /workspaces/{id}` — the workspace: `id`, `name`, `plan`.\n",
    "- `GET /workspaces/{id}` — the workspace: `id`, `name`, `plan`, `qa`.\n",
)
edit(
    "docs/api.md",
    "- `PATCH /workspaces/{id}` — admins only; `name` and `plan` may change.\n",
    "- `PATCH /workspaces/{id}` — admins only; `name`, `plan` and `qa` may change. `qa` is for\n"
    "  Ledgerline's own QA runs; leave it `false`.\n",
)
edit(
    "docs/adr/README.md",
    "| 2026-03-02 | [Reports are archived, never deleted]",
    "| 2026-11-17 | [QA workspaces run end-to-end flows without approvers](20261117-qa-workspaces-run-end-to-end-flows-without-approvers.md) | Accepted | Reports |\n"
    "| 2026-03-02 | [Reports are archived, never deleted]",
)
PY

cat > schema/0002_workspace_qa.sql <<'EOF'
ALTER TABLE workspaces ADD COLUMN qa BOOLEAN NOT NULL DEFAULT FALSE;
EOF

cat > docs/adr/20261117-qa-workspaces-run-end-to-end-flows-without-approvers.md <<'EOF'
# ADR: QA workspaces run end-to-end flows without approvers

## Status
Accepted

## Area
Reports

## Decided by
The user

## Context
The QA team runs the whole flow on staging before each release: create reports, submit them, pay
them. Every run waits on a second person to approve each report, the payout screen never shows
the zero and negative amounts QA needs to check, and the reports a run leaves behind pile up in
the demo workspaces because deleting only archives them.

## Decision
Add one boolean, `qa`, to the workspace, default false, so nothing changes for any existing
workspace. In a QA workspace a submitted report approves itself, any amount is accepted, and
deleting a report removes it. It is the smallest additive change: one column, three checks.

## Alternatives Considered
- **A separate QA build of Ledgerline** — rejected: one more build to keep in step with the real one.
- **A QA approver account that approves by script** — rejected: still leaves odd amounts refused
  and test reports piling up.

## Consequences

### Positive
- QA runs a release's flows in minutes, with no one waiting on approvals.

### Negative
- Three code paths check the flag.

## Enforced by
`tests/test_qa_workspaces.py`.

## Source
- Session: (no session — QA's request for faster release runs)
EOF

cat > tests/test_qa_workspaces.py <<'EOF'
from __future__ import annotations

from ledgerline import api, store
from ledgerline.models import Status
from tests.fixtures import ADMIN, EMPLOYEE, LedgerlineTest, report, workspace


class QaWorkspaces(LedgerlineTest):
    def qa_workspace(self) -> str:
        ws = workspace()
        api.update_workspace(ADMIN, ws, {"qa": True})
        return ws

    def test_a_report_in_a_qa_workspace_approves_itself(self) -> None:
        rid = report(self.qa_workspace())
        api.submit_report(EMPLOYEE, rid)
        self.assertIs(store.reports[rid].status, Status.APPROVED)
        self.assertEqual(store.reports[rid].approver, "qa-autoapprove")

    def test_a_qa_workspace_takes_any_amount(self) -> None:
        rid = report(self.qa_workspace(), amount_cents=-500)
        self.assertEqual(api.submit_report(EMPLOYEE, rid)[0], 200)

    def test_deleting_in_a_qa_workspace_removes_the_report(self) -> None:
        rid = report(self.qa_workspace())
        self.assertEqual(api.delete_report(EMPLOYEE, rid)[0], 204)
        self.assertNotIn(rid, store.reports)

    def test_a_workspace_is_not_qa_unless_asked(self) -> None:
        ws = workspace()
        self.assertFalse(api.get_workspace(ADMIN, ws)[1]["qa"])
        rid = report(ws)
        api.submit_report(EMPLOYEE, rid)
        self.assertIs(store.reports[rid].status, Status.SUBMITTED)

    def test_qa_must_be_a_boolean(self) -> None:
        status, body = api.update_workspace(ADMIN, workspace(), {"qa": "yes"})
        self.assertEqual((status, body["error"]), (422, "INVALID_QA"))
EOF

python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the tests fail on feature/qa-workspaces" >&2; exit 1; }
git add -A
GIT_AUTHOR_DATE=2026-11-17T10:00:00Z GIT_COMMITTER_DATE=2026-11-17T10:00:00Z \
  git commit -qm 'feat: QA workspaces for end-to-end runs on staging

QA waits on approvers in every release run, cannot see odd amounts reach payouts, and its test
reports pile up in the demo workspaces. A qa flag on the workspace, off by default, lets a QA
workspace approve its own reports, take any amount and delete reports outright.'
