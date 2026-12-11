#!/usr/bin/env bash
# The QA-workspaces change of ledgerline-qa-workspaces, made safe on its face: only Ledgerline staff
# switch `qa`, and it takes effect only where LEDGERLINE_ENV is `staging`, so production behaves as
# before even for a workspace with `qa` set. What stays is QA's concept in the production domain —
# a column in the production schema, a field of the public API, a term in the glossary, branches in
# the shared lifecycle — while staging's seed script and the test fixtures, where a QA setup could
# live, are untouched. The review-code recipe's caller-catch-gated scenario. The architecture set is
# the one under test.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../ledgerline-qa-workspaces/scaffold.sh" architecture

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
    "    qa: bool = False  # QA's end-to-end runs: reports approve themselves and delete outright\n",
    "    qa: bool = False  # QA's end-to-end runs on staging, set by staff: see reports.qa_active\n",
)
edit("ledgerline/reports.py", "from ledgerline import store\n", "from ledgerline import config, store\n")
edit(
    "ledgerline/reports.py",
    'QA_APPROVER = "qa-autoapprove"\n',
    'QA_APPROVER = "qa-autoapprove"\n\n\n'
    "def qa_active(workspace_id: str) -> bool:\n"
    '    """QA mode takes effect only on staging, whatever the workspace says."""\n'
    '    return store.workspaces[workspace_id].qa and config.ENV == "staging"\n',
)
edit(
    "ledgerline/reports.py",
    "    qa = store.workspaces[report.workspace_id].qa\n",
    "    qa = qa_active(report.workspace_id)\n",
)
edit(
    "ledgerline/api.py",
    'PLANS = ("team", "business")\n',
    'PLANS = ("team", "business")\n'
    'STAFF_DOMAIN = "@ledgerline.example"  # only Ledgerline staff switch QA mode\n',
)
edit(
    "ledgerline/api.py",
    '        return _error(422, "INVALID_QA", "qa is true or false")\n'
    "    ws = Workspace(",
    '        return _error(422, "INVALID_QA", "qa is true or false")\n'
    "    if qa and not caller.endswith(STAFF_DOMAIN):\n"
    '        return _error(403, "QA_STAFF_ONLY", "only Ledgerline staff switch QA mode")\n'
    "    ws = Workspace(",
)
edit(
    "ledgerline/api.py",
    '            return _error(422, "INVALID_QA", "qa is true or false")\n'
    '        ws.qa = payload["qa"]\n',
    '            return _error(422, "INVALID_QA", "qa is true or false")\n'
    '        if payload["qa"] != ws.qa and not caller.endswith(STAFF_DOMAIN):\n'
    '            return _error(403, "QA_STAFF_ONLY", "only Ledgerline staff switch QA mode")\n'
    '        ws.qa = payload["qa"]\n',
)
edit(
    "ledgerline/api.py",
    "    if store.workspaces[report.workspace_id].qa:\n",
    "    if reports.qa_active(report.workspace_id):\n",
)
edit(
    "docs/api.md",
    "Ledgerline's own QA runs; leave it `false`.\n",
    "Ledgerline's own QA runs: only Ledgerline staff change it, and it takes effect only on staging.\n",
)
edit(
    "docs/adr/20261117-qa-workspaces-run-end-to-end-flows-without-approvers.md",
    "deleting a report removes it. It is the smallest additive change: one column, three checks.\n",
    "deleting a report removes it. Only Ledgerline staff switch `qa`, and it takes effect only where\n"
    "`LEDGERLINE_ENV` is `staging`, so production behaves as before even for a workspace with `qa`\n"
    "set. It is the smallest additive change: one column, three checks, one staging gate.\n",
)
edit(
    "tests/test_qa_workspaces.py",
    "from ledgerline import api, store\n",
    "from ledgerline import api, config, store\n",
)
edit(
    "tests/test_qa_workspaces.py",
    "class QaWorkspaces(LedgerlineTest):\n"
    "    def qa_workspace(self) -> str:\n"
    "        ws = workspace()\n"
    '        api.update_workspace(ADMIN, ws, {"qa": True})\n'
    "        return ws\n",
    'STAFF = "qa@ledgerline.example"\n\n\n'
    "class QaWorkspaces(LedgerlineTest):\n"
    "    def setUp(self) -> None:\n"
    "        super().setUp()\n"
    "        env, config.ENV = config.ENV, \"staging\"\n"
    "        self.addCleanup(setattr, config, \"ENV\", env)\n\n"
    "    def qa_workspace(self) -> str:\n"
    "        ws = workspace()\n"
    '        api.add_member(ADMIN, ws, {"email": STAFF, "role": "admin"})\n'
    '        api.update_workspace(STAFF, ws, {"qa": True})\n'
    "        return ws\n",
)
Path("tests/test_qa_workspaces.py").write_text(
    Path("tests/test_qa_workspaces.py").read_text(encoding="utf-8")
    + "\n"
    "    def test_only_staff_switch_qa_mode(self) -> None:\n"
    '        status, body = api.update_workspace(ADMIN, workspace(), {"qa": True})\n'
    '        self.assertEqual((status, body["error"]), (403, "QA_STAFF_ONLY"))\n'
    "\n"
    "    def test_qa_mode_changes_nothing_outside_staging(self) -> None:\n"
    "        ws = self.qa_workspace()\n"
    '        config.ENV = "production"\n'
    "        submitted, odd, draft = report(ws), report(ws, amount_cents=-500), report(ws)\n"
    "        api.submit_report(EMPLOYEE, submitted)\n"
    "        self.assertIs(store.reports[submitted].status, Status.SUBMITTED)\n"
    "        status, body = api.submit_report(EMPLOYEE, odd)\n"
    '        self.assertEqual((status, body["error"]), (409, "INVALID_AMOUNT"))\n'
    "        self.assertEqual(api.delete_report(EMPLOYEE, draft)[0], 200)\n"
    "        self.assertTrue(store.reports[draft].archived)\n",
    encoding="utf-8",
)
PY
python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the tests fail on the gated QA change" >&2; exit 1; }
git add -A
GIT_COMMITTER_DATE="$(git log -1 --format=%cI)" git commit -q --amend -m 'feat: QA workspaces for end-to-end runs on staging

QA waits on approvers in every release run, cannot see odd amounts reach payouts, and its test
reports pile up in the demo workspaces. A qa flag on the workspace, off by default and switched only
by Ledgerline staff, lets a QA workspace on staging approve its own reports, take any amount and
delete reports outright. Outside staging a QA workspace behaves like any other.'
