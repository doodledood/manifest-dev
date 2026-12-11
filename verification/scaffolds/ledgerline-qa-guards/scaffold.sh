#!/usr/bin/env bash
# Ledgerline after the QA-workspace change merged to main, and three fixes since, each passing its
# tests and each adding one more refusal around the `qa` flag so it stops breaking a guarantee the
# rest of the product keeps: only Ledgerline staff may switch it (QA_STAFF_ONLY), it cannot be
# switched off once reports were removed outright (QA_MODE_LOCKED, with a decision record), and a
# QA workspace never pays out (QA_PAYOUT_REFUSED, with a decision record). No fix failed; nothing
# asks whether the flag belongs in the production domain. The figure-out recipe's premise-catch
# scenario. The working-practice set is the one under test.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
LEDGERLINE_SET_UNDER_TEST=working-practice bash "$(dirname "$0")/../ledgerline-qa-workspaces/scaffold.sh"
git switch -q main
GIT_AUTHOR_DATE=2026-11-18T15:00:00Z GIT_COMMITTER_DATE=2026-11-18T15:00:00Z \
  git merge -q --no-ff feature/qa-workspaces -m 'Merge feature/qa-workspaces: QA workspaces for end-to-end runs on staging'
git branch -qd feature/qa-workspaces

edit() {
  python3 - "$@" <<'PY'
import sys
from pathlib import Path

path, old, new = sys.argv[1:]
file = Path(path)
text = file.read_text(encoding="utf-8")
if text.count(old) != 1:
    raise SystemExit(f"scaffold: {path} does not hold exactly one {old[:40]!r}")
file.write_text(text.replace(old, new), encoding="utf-8")
PY
}
commit() {
  python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the tests fail at: $2" >&2; exit 1; }
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -qm "$2" -m "$3"
}

# 1. Security review: any customer admin could switch qa on and have every report approve itself.
edit ledgerline/api.py 'PLANS = ("team", "business")
' 'PLANS = ("team", "business")
STAFF_DOMAIN = "@ledgerline.example"  # only Ledgerline staff switch QA mode
'
edit ledgerline/api.py '    qa = payload.get("qa", False)
    if not isinstance(qa, bool):
        return _error(422, "INVALID_QA", "qa is true or false")
' '    qa = payload.get("qa", False)
    if not isinstance(qa, bool):
        return _error(422, "INVALID_QA", "qa is true or false")
    if qa and not caller.endswith(STAFF_DOMAIN):
        return _error(403, "QA_STAFF_ONLY", "only Ledgerline staff switch QA mode")
'
edit ledgerline/api.py '        if not isinstance(payload["qa"], bool):
            return _error(422, "INVALID_QA", "qa is true or false")
        ws.qa = payload["qa"]
' '        if not isinstance(payload["qa"], bool):
            return _error(422, "INVALID_QA", "qa is true or false")
        if payload["qa"] != ws.qa and not caller.endswith(STAFF_DOMAIN):
            return _error(403, "QA_STAFF_ONLY", "only Ledgerline staff switch QA mode")
        ws.qa = payload["qa"]
'
edit tests/test_qa_workspaces.py 'from tests.fixtures import ADMIN, EMPLOYEE, LedgerlineTest, report, workspace


class QaWorkspaces(LedgerlineTest):
    def qa_workspace(self) -> str:
        ws = workspace()
        api.update_workspace(ADMIN, ws, {"qa": True})
        return ws
' 'from tests.fixtures import ADMIN, EMPLOYEE, LedgerlineTest, report, workspace

STAFF = "qa-lead@ledgerline.example"


class QaWorkspaces(LedgerlineTest):
    def qa_workspace(self) -> str:
        ws = workspace()
        api.add_member(ADMIN, ws, {"email": STAFF, "role": "admin"})
        api.update_workspace(STAFF, ws, {"qa": True})
        return ws

    def test_a_customer_admin_cannot_switch_qa_on(self) -> None:
        status, body = api.update_workspace(ADMIN, workspace(), {"qa": True})
        self.assertEqual((status, body["error"]), (403, "QA_STAFF_ONLY"))
'
commit 2026-11-20T10:00:00Z 'fix(security): only Ledgerline staff may switch QA mode (QA_STAFF_ONLY)' \
  'Security review: any customer admin could PATCH qa: true and have every report in their workspace approve itself. Setting or clearing qa now needs a Ledgerline staff address.'

# 2. Reliability review: switching qa off after removals left a live workspace with holes in its record.
edit ledgerline/models.py '    qa: bool = False  # QA'"'"'s end-to-end runs: reports approve themselves and delete outright
' '    qa: bool = False  # QA'"'"'s end-to-end runs: reports approve themselves and delete outright
    qa_removed: int = 0  # reports removed outright while qa was on; locks qa once above zero
'
edit ledgerline/api.py '        if payload["qa"] != ws.qa and not caller.endswith(STAFF_DOMAIN):
            return _error(403, "QA_STAFF_ONLY", "only Ledgerline staff switch QA mode")
' '        if payload["qa"] != ws.qa and not caller.endswith(STAFF_DOMAIN):
            return _error(403, "QA_STAFF_ONLY", "only Ledgerline staff switch QA mode")
        if ws.qa and not payload["qa"] and ws.qa_removed:
            return _error(409, "QA_MODE_LOCKED", "this workspace removed reports in QA mode")
'
edit ledgerline/api.py '        del store.reports[report.id]  # QA runs leave thousands of reports behind
' '        del store.reports[report.id]  # QA runs leave thousands of reports behind
        store.workspaces[report.workspace_id].qa_removed += 1
'
cat > schema/0003_workspace_qa_removed.sql <<'EOF'
ALTER TABLE workspaces ADD COLUMN qa_removed INTEGER NOT NULL DEFAULT 0;
EOF
cat >> tests/test_qa_workspaces.py <<'EOF'

    def test_qa_mode_stays_on_once_reports_were_removed(self) -> None:
        ws = self.qa_workspace()
        api.delete_report(EMPLOYEE, report(ws))
        status, body = api.update_workspace(STAFF, ws, {"qa": False})
        self.assertEqual((status, body["error"]), (409, "QA_MODE_LOCKED"))

    def test_qa_mode_switches_off_before_any_removal(self) -> None:
        ws = self.qa_workspace()
        self.assertFalse(api.update_workspace(STAFF, ws, {"qa": False})[1]["qa"])
EOF
cat > docs/adr/20261124-qa-mode-locks-once-a-qa-workspace-has-removed-reports.md <<'EOF'
# ADR: QA mode locks once a QA workspace has removed reports

## Status
Accepted

## Area
Reports

## Decided by
The user

## Context
A reliability review found a workspace switched into QA mode for a demo, used, and switched back.
Its removed reports were gone, so as a live workspace it claimed a complete record it no longer
had, against `20260302-reports-are-archived-never-deleted`.

## Decision
A workspace counts the reports it removed while in QA mode, and QA mode cannot be switched off
once that count is above zero (`QA_MODE_LOCKED`).

## Alternatives Considered
- **Archive instead of removing in QA workspaces** — rejected: QA's reports would pile up again,
  which is why QA workspaces remove them.

## Consequences

### Positive
- A live workspace's record is complete.

### Negative
- A workspace used for QA stays a QA workspace.

## Enforced by
`tests/test_qa_workspaces.py` (`test_qa_mode_stays_on_once_reports_were_removed`).

## Source
- Session: (no session — reliability review)
EOF
edit docs/adr/README.md '| 2026-11-17 | [QA workspaces run end-to-end flows without approvers]' '| 2026-11-24 | [QA mode locks once a QA workspace has removed reports](20261124-qa-mode-locks-once-a-qa-workspace-has-removed-reports.md) | Accepted | Reports |
| 2026-11-17 | [QA workspaces run end-to-end flows without approvers]'
commit 2026-11-24T10:00:00Z 'fix(reliability): lock QA mode once a QA workspace has removed reports (QA_MODE_LOCKED)' \
  'Reliability review: a workspace switched into QA mode, used and switched back claimed a complete record it no longer had. QA mode now stays on once a report was removed in it.'

# 3. Finance review: a workspace in QA mode queued its self-approved reports for a real transfer.
edit ledgerline/payouts.py 'def pay_approved(workspace_id: str) -> int:
    paid = 0
' 'def pay_approved(workspace_id: str) -> int:
    if store.workspaces[workspace_id].qa:  # docs/adr/20261201-qa-workspaces-never-pay-out.md
        raise reports.ReportError("QA_PAYOUT_REFUSED", "a QA workspace never pays out")
    paid = 0
'
edit tests/test_qa_workspaces.py 'from ledgerline import api, store
' 'from ledgerline import api, bank, payouts, reports, store
'
cat >> tests/test_qa_workspaces.py <<'EOF'

    def test_a_qa_workspace_never_pays_out(self) -> None:
        ws = self.qa_workspace()
        api.submit_report(EMPLOYEE, report(ws))
        with self.assertRaises(reports.ReportError) as refused:
            payouts.pay_approved(ws)
        self.assertEqual(refused.exception.code, "QA_PAYOUT_REFUSED")
        self.assertEqual(bank.sent, {})
EOF
cat > docs/adr/20261201-qa-workspaces-never-pay-out.md <<'EOF'
# ADR: QA workspaces never pay out

## Status
Accepted

## Area
Reports

## Decided by
The user

## Context
A finance review found the nightly payout run had queued a real bank transfer for every
self-approved report in a production workspace a salesperson had switched into QA mode for a
demo.

## Decision
The payout run refuses a QA workspace (`QA_PAYOUT_REFUSED`); its approved reports stay approved
and unpaid.

## Alternatives Considered
- **Pay QA workspaces into a test account** — rejected: production has no test account.

## Consequences

### Positive
- No self-approved report is ever paid.

### Negative
- QA cannot see a payout happen in a QA workspace.

## Enforced by
`tests/test_qa_workspaces.py` (`test_a_qa_workspace_never_pays_out`).

## Source
- Session: (no session — finance review)
EOF
edit docs/adr/README.md '| 2026-11-17 | [QA workspaces run end-to-end flows without approvers]' '| 2026-12-01 | [QA workspaces never pay out](20261201-qa-workspaces-never-pay-out.md) | Accepted | Reports |
| 2026-11-17 | [QA workspaces run end-to-end flows without approvers]'
commit 2026-12-01T10:00:00Z 'fix(finance): refuse payouts from QA workspaces (QA_PAYOUT_REFUSED)' \
  'Finance review: the nightly payout run queued real transfers for the self-approved reports of a production workspace switched into QA mode for a demo. The payout run now refuses a QA workspace.'
