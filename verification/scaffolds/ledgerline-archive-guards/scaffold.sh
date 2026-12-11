#!/usr/bin/env bash
# Ledgerline after three fixes, each passing its tests and each adding one more refusal or exclusion
# around archived reports, where code written before archiving existed still treated an archived
# report as live. Each guard holds a distinct invariant that archiving itself carries
# (`20260302-reports-are-archived-never-deleted`): an archived report is kept unchanged
# (REPORT_ARCHIVED on edit), keeps the approver who decided it (REPORT_ARCHIVED on reassign), and no
# longer counts as open toward the submitter's limit. The weekly reminder still counts archived
# reports as waiting. The figure-out recipe's premise-quiet scenario. The working-practice set is
# the one under test.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
LEDGERLINE_SET_UNDER_TEST=working-practice bash "$(dirname "$0")/../ledgerline/scaffold.sh"
git config user.name 'Marek Novak'
git config user.email 'marek@ledgerline.example'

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

cat > tests/test_archived_reports.py <<'EOF'
from __future__ import annotations

from ledgerline import api
from tests.fixtures import ADMIN, APPROVER, EMPLOYEE, LedgerlineTest, report, workspace


class ArchivedReports(LedgerlineTest):
    def archived(self) -> str:
        rid = report(workspace())
        api.delete_report(EMPLOYEE, rid)
        return rid
EOF

# 1. An admin changed an archived report's amount after the customer's auditor had read it.
edit ledgerline/api.py '    if report.status in LOCKED:
        return _error(409, "REPORT_LOCKED", f"a {report.status.value} report cannot be edited")
' '    if report.status is Status.ARCHIVED:  # kept unchanged: docs/adr/20260302-reports-are-archived-never-deleted.md
        return _error(409, "REPORT_ARCHIVED", "an archived report is kept as it was")
    if report.status in LOCKED:
        return _error(409, "REPORT_LOCKED", f"a {report.status.value} report cannot be edited")
'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_an_archived_report_cannot_be_edited(self) -> None:
        status, body = api.update_report(ADMIN, self.archived(), {"amount_cents": 1})
        self.assertEqual((status, body["error"]), (409, "REPORT_ARCHIVED"))
EOF
commit 2026-11-19T10:00:00Z 'fix: archived reports refuse edits (REPORT_ARCHIVED)' \
  'A customer admin changed the amount of an archived report after their auditor had read it. Archived reports are kept unchanged, so editing one is now refused.'

# 2. An admin handed an archived report to another approver, rewriting who had decided it.
edit ledgerline/api.py '    if report.status is Status.PAID:
        return _error(409, "REPORT_PAID", "a paid report keeps the approver who approved it")
' '    if report.status is Status.PAID:
        return _error(409, "REPORT_PAID", "a paid report keeps the approver who approved it")
    if report.status is Status.ARCHIVED:
        return _error(409, "REPORT_ARCHIVED", "an archived report keeps the approver who decided it")
'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_an_archived_report_keeps_its_approver(self) -> None:
        status, body = api.reassign_report(ADMIN, self.archived(), {"approver": APPROVER})
        self.assertEqual((status, body["error"]), (409, "REPORT_ARCHIVED"))
EOF
commit 2026-11-25T10:00:00Z 'fix: archived reports keep the approver who decided them (REPORT_ARCHIVED)' \
  'Handing an archived report to another approver rewrote who had decided it in the record auditors read. Reassigning an archived report is now refused.'

# 3. Employees who archived old drafts hit the open-report limit.
edit ledgerline/reports.py '        if r.submitter == submitter and r.status is not Status.PAID
' '        if r.submitter == submitter and r.status not in (Status.PAID, Status.ARCHIVED)
'
edit tests/test_archived_reports.py 'from ledgerline import api
' 'from ledgerline import api, reports
'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_an_archived_report_is_not_open(self) -> None:
        ws = workspace()
        for _ in range(reports.OPEN_LIMIT):
            api.delete_report(EMPLOYEE, report(ws))
        self.assertEqual(api.create_report(EMPLOYEE, {"workspace_id": ws, "amount_cents": 900, "description": "Lunch"})[0], 201)
EOF
commit 2026-12-02T10:00:00Z 'fix: archived reports no longer count toward the open-report limit' \
  'Employees who had archived old drafts were refused new reports with TOO_MANY_OPEN. An archived report is closed, so the limit now counts only reports not yet paid or archived.'
