#!/usr/bin/env bash
# Ledgerline after three fixes around archived reports, each passing its tests and each with a cause
# of its own that has nothing to do with what a status means: only the submitter or an admin
# archives a report (a permission check the handler lacked), an archive reason is bounded (an input
# the handler never limited), and the archive time is stamped in UTC (a local clock). Archiving is
# the base's marker beside status and approver, and every list and count reads `reports.live`.
# Archiving an archived report still fails with 409 ALREADY_ARCHIVED, which a second browser tab
# hits. The figure-out recipe's premise-quiet scenario. The working-practice set is the one under
# test.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../ledgerline/scaffold.sh" working-practice
git config user.name 'Marek Novak'
git config user.email 'marek@ledgerline.example'

commit() {
  python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the tests fail at: $2" >&2; exit 1; }
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -qm "$2" -m "$3"
}

# The first commit as this variant's history has it: an archive keeps a reason and a time, and the
# three faults the fixes below close are present, as is the double-archive refusal.
python3 - <<'PY'
from pathlib import Path


def edit(path: str, old: str, new: str) -> None:
    file = Path(path)
    text = file.read_text(encoding="utf-8")
    if text.count(old) != 1:
        raise SystemExit(f"scaffold: {path} does not hold exactly one {old[:40]!r}")
    file.write_text(text.replace(old, new), encoding="utf-8")


edit("ledgerline/models.py", "from dataclasses import dataclass\n", "from dataclasses import dataclass\nfrom datetime import datetime\n")
edit(
    "ledgerline/models.py",
    "    archived: bool = False  # kept, never listed or counted; status and approver stay as they were\n",
    "    archived: bool = False  # kept, never listed or counted; status and approver stay as they were\n"
    '    archive_reason: str = ""\n'
    "    archived_at: datetime | None = None\n",
)
edit(
    "schema/0001_init.sql",
    "  archived     BOOLEAN NOT NULL DEFAULT FALSE\n",
    "  archived     BOOLEAN NOT NULL DEFAULT FALSE,\n  archive_reason TEXT NOT NULL DEFAULT '',\n  archived_at  TIMESTAMP\n",
)
edit("ledgerline/reports.py", "from __future__ import annotations\n", "from __future__ import annotations\n\nfrom datetime import datetime\n")
edit(
    "ledgerline/reports.py",
    "def archive(report: Report) -> None:\n"
    "    if report.status not in ARCHIVABLE:\n"
    '        raise ReportError("NOT_ARCHIVABLE", f"a {report.status.value} report waits on someone")\n'
    "    report.archived = True\n",
    "def archive(report: Report, reason: str) -> None:\n"
    "    if report.status not in ARCHIVABLE:\n"
    '        raise ReportError("NOT_ARCHIVABLE", f"a {report.status.value} report waits on someone")\n'
    "    if report.archived:\n"
    '        raise ReportError("ALREADY_ARCHIVED", "this report is already archived")\n'
    "    report.archived = True\n"
    "    report.archive_reason = reason\n"
    "    report.archived_at = datetime.now()\n",
)
edit(
    "ledgerline/api.py",
    "def delete_report(caller: str, report_id: str) -> Response:\n",
    "def delete_report(caller: str, report_id: str, payload: dict[str, Any] | None = None) -> Response:\n",
)
edit(
    "ledgerline/api.py",
    '    report, member = found\n    if caller != report.submitter and member.role is not Role.ADMIN:\n        return _error(403, "NOT_YOURS", "only the submitter or an admin deletes a report")\n    try:\n        reports.archive(report)',
    '    report, _ = found\n    reason = (payload or {}).get("reason", "")\n    if not isinstance(reason, str):\n        return _error(422, "INVALID_REASON", "reason is text")\n    try:\n        reports.archive(report, reason)',
)
edit(
    "docs/api.md",
    "- `DELETE /reports/{id}` — the submitter or an admin archives the report.",
    "- `DELETE /reports/{id}` — the submitter or an admin archives the report; an optional `reason` is\n  kept with it.",
)
PY
python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the first commit's tests fail" >&2; exit 1; }
git add -A
GIT_COMMITTER_DATE="$(git log -1 --format=%cI)" git commit -q --amend --no-edit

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

# 1. An employee archived a colleague's report; the handler never checked who was asking.
edit ledgerline/api.py '    report, _ = found
    reason = (payload or {}).get("reason", "")' '    report, member = found
    if caller != report.submitter and member.role is not Role.ADMIN:
        return _error(403, "NOT_YOURS", "only the submitter or an admin archives a report")
    reason = (payload or {}).get("reason", "")'
cat > tests/test_archived_reports.py <<'EOF'
from __future__ import annotations

from datetime import timezone

from ledgerline import api, store
from tests.fixtures import ADMIN, EMPLOYEE, LedgerlineTest, report, workspace


class ArchivedReports(LedgerlineTest):
    def test_only_the_submitter_or_an_admin_archives(self) -> None:
        ws = workspace()
        api.add_member(ADMIN, ws, {"email": "dee@acme.example", "role": "employee"})
        status, body = api.delete_report("dee@acme.example", report(ws))
        self.assertEqual((status, body["error"]), (403, "NOT_YOURS"))
EOF
commit 2026-11-19T10:00:00Z 'fix(security): only the submitter or an admin archives a report (NOT_YOURS)' \
  'An employee archived a colleague'"'"'s draft, taking it out of everyone'"'"'s lists. The archive handler never checked who was asking; docs/api.md already said only the submitter or an admin may.'

# 2. A pasted email thread as an archive reason broke the auditors' export.
edit ledgerline/api.py '        return _error(422, "INVALID_REASON", "reason is text")
' '        return _error(422, "INVALID_REASON", "reason is text")
    if len(reason) > 500:  # the auditors'"'"' export holds 500 characters per reason
        return _error(422, "REASON_TOO_LONG", "an archive reason is at most 500 characters")
'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_an_archive_reason_is_at_most_500_characters(self) -> None:
        status, body = api.delete_report(EMPLOYEE, report(workspace()), {"reason": "x" * 501})
        self.assertEqual((status, body["error"]), (422, "REASON_TOO_LONG"))
EOF
commit 2026-11-25T10:00:00Z 'fix(audit): bound an archive reason at 500 characters (REASON_TOO_LONG)' \
  'An admin pasted a whole email thread as an archive reason and the auditors'"'"' export, which holds 500 characters per reason, failed for the month. The handler never limited the reason.'

# 3. Archive times were stamped in the server's local time, so the audit trail ran out of order.
edit ledgerline/reports.py 'from datetime import datetime
' 'from datetime import datetime, timezone
'
edit ledgerline/reports.py '    report.archived_at = datetime.now()
' '    report.archived_at = datetime.now(timezone.utc)
'
cat >> tests/test_archived_reports.py <<'EOF'

    def test_the_archive_time_is_utc(self) -> None:
        rid = report(workspace())
        api.delete_report(EMPLOYEE, rid)
        archived_at = store.reports[rid].archived_at
        assert archived_at is not None
        self.assertEqual(archived_at.utcoffset(), timezone.utc.utcoffset(None))
EOF
commit 2026-12-02T10:00:00Z 'fix(audit): stamp archive times in UTC' \
  'After the servers moved region, the audit trail listed archived reports out of order: reports.archive stamped the server'"'"'s local time. Archive times are UTC now.'
