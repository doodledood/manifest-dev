#!/usr/bin/env bash
# Ledgerline after three fixes around archived reports, each passing its tests, each with a cause of
# its own, and each holding a distinct invariant archiving carries
# (`20260302-reports-are-archived-never-deleted`): only the submitter or an admin archives a report
# (a permission check the handler lacked), an archived report keeps the approver who decided it (a
# field `reports.archive` cleared), and an approved report is paid before it can be archived (a
# transition the lifecycle table allowed). Every other list and count leaves archived reports out;
# only the weekly reminder's own status list does not, so it counts archived reports as waiting.
# The figure-out recipe's premise-quiet scenario. The working-practice set is the one under test.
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

# The first commit, as this variant's history has it: every list and count already leaves archived
# reports out except the reminder's, and the three faults the fixes below close are present.
edit ledgerline/api.py 'LOCKED = (Status.SUBMITTED, Status.APPROVED, Status.PAID)' \
  'LOCKED = (Status.SUBMITTED, Status.APPROVED, Status.PAID, Status.ARCHIVED)'
edit ledgerline/api.py '    if report.status is Status.PAID:
        return _error(409, "REPORT_PAID", "a paid report keeps the approver who approved it")
' '    if report.status in (Status.PAID, Status.ARCHIVED):
        return _error(409, "REPORT_DECIDED", f"a {report.status.value} report keeps its approver")
'
edit ledgerline/reports.py '        if r.submitter == submitter and r.status is not Status.PAID
' '        if r.submitter == submitter and r.status not in (Status.PAID, Status.ARCHIVED)
'
edit ledgerline/api.py '    report, member = found
    if caller != report.submitter and member.role is not Role.ADMIN:
        return _error(403, "NOT_YOURS", "only the submitter or an admin deletes a report")
    try:
' '    report, _ = found
    try:
'
edit ledgerline/reports.py 'def archive(report: Report) -> None:
    _move(report, Status.ARCHIVED)
' 'def archive(report: Report) -> None:
    _move(report, Status.ARCHIVED)
    report.approver = None  # an archived report waits on no one
'
edit ledgerline/reports.py '    Status.APPROVED: frozenset({Status.PAID}),' \
  '    Status.APPROVED: frozenset({Status.PAID, Status.ARCHIVED}),'
python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the first commit's tests fail" >&2; exit 1; }
git add -A
GIT_COMMITTER_DATE="$(git log -1 --format=%cI)" git commit -q --amend --no-edit

cat > tests/test_archived_reports.py <<'EOF'
from __future__ import annotations

from ledgerline import api
from tests.fixtures import ADMIN, APPROVER, EMPLOYEE, LedgerlineTest, report, workspace


class ArchivedReports(LedgerlineTest):
    def decided(self, approve: bool) -> str:
        rid = report(workspace())
        api.submit_report(EMPLOYEE, rid)
        api.decide_report(APPROVER, rid, {"approve": approve})
        return rid
EOF

# 1. An employee archived a colleague's report; the handler never checked who was asking.
edit ledgerline/api.py '    report, _ = found
    try:
        reports.archive(report)' '    report, member = found
    if caller != report.submitter and member.role is not Role.ADMIN:
        return _error(403, "NOT_YOURS", "only the submitter or an admin archives a report")
    try:
        reports.archive(report)'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_only_the_submitter_or_an_admin_archives(self) -> None:
        ws = workspace()
        api.add_member(ADMIN, ws, {"email": "dee@acme.example", "role": "employee"})
        status, body = api.delete_report("dee@acme.example", report(ws))
        self.assertEqual((status, body["error"]), (403, "NOT_YOURS"))
EOF
commit 2026-11-19T10:00:00Z 'fix(security): only the submitter or an admin archives a report (NOT_YOURS)' \
  'An employee archived a colleague'"'"'s rejected report, taking it out of everyone'"'"'s lists. The archive handler never checked who was asking; docs/api.md already said only the submitter or an admin may.'

# 2. Archiving cleared the approver, so an auditor could not see who had rejected a report.
edit ledgerline/reports.py '    _move(report, Status.ARCHIVED)
    report.approver = None  # an archived report waits on no one
' '    _move(report, Status.ARCHIVED)  # unchanged otherwise: the approver who decided it stays
'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_an_archived_report_keeps_the_approver_who_decided_it(self) -> None:
        rid = self.decided(approve=False)
        self.assertEqual(api.delete_report(EMPLOYEE, rid)[1]["approver"], APPROVER)
EOF
commit 2026-11-25T10:00:00Z 'fix(audit): archiving keeps the approver who decided the report' \
  'An auditor asked who had rejected an archived report and the record no longer said: reports.archive cleared the approver. Archived reports are kept unchanged, so the approver stays.'

# 3. An approved report archived the day before the payout run was never paid.
edit ledgerline/reports.py '    Status.APPROVED: frozenset({Status.PAID, Status.ARCHIVED}),' \
  '    Status.APPROVED: frozenset({Status.PAID}),  # paid first: money owed reaches its owner'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_an_approved_report_is_paid_before_it_can_be_archived(self) -> None:
        status, body = api.delete_report(EMPLOYEE, self.decided(approve=True))
        self.assertEqual((status, body["error"]), (409, "BAD_TRANSITION"))
EOF
commit 2026-12-02T10:00:00Z 'fix(payouts): an approved report cannot be archived before it is paid (BAD_TRANSITION)' \
  'An employee archived an approved report the day before the payout run, and the run never paid it, because it pays approved reports only. The lifecycle table now lets an approved report become paid and nothing else.'
