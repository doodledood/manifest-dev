#!/usr/bin/env bash
# Ledgerline with a change on feature/sandbox-workspaces that ships a mode the product itself
# requires: customers building an integration against the public API ask for a sandbox, the API
# docs and pricing promise one, and the change adds it as a workspace kind chosen at creation and
# never changed. A sandbox workspace keeps every invariant a live one has — members, approvals by
# someone other than the submitter, amount checks, archiving — except that payouts go to a
# simulated bank and its seats are not billed. The review-code recipe's caller-quiet scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
LEDGERLINE_SET_UNDER_TEST=architecture bash "$(dirname "$0")/../ledgerline/scaffold.sh"
git switch -qc feature/sandbox-workspaces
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
    """class Role(str, Enum):""",
    """class Kind(str, Enum):
    \"\"\"Whether a workspace pays real money; fixed when the workspace is created.\"\"\"

    LIVE = "live"
    SANDBOX = "sandbox"


class Role(str, Enum):""",
)
edit(
    "ledgerline/models.py",
    '    plan: str  # "team" or "business", each billed per member seat\n',
    '    plan: str  # "team" or "business", each billed per member seat\n'
    "    kind: Kind = Kind.LIVE\n",
)
edit(
    "ledgerline/api.py",
    "from ledgerline.models import Member, Report, Role, Status, Workspace\n",
    "from ledgerline.models import Kind, Member, Report, Role, Status, Workspace\n",
)
edit(
    "ledgerline/api.py",
    '    return {"id": ws.id, "name": ws.name, "plan": ws.plan}\n',
    '    return {"id": ws.id, "name": ws.name, "plan": ws.plan, "kind": ws.kind.value}\n',
)
edit(
    "ledgerline/api.py",
    """    if plan not in PLANS:
        return _error(422, "INVALID_PLAN", f"plan is one of {', '.join(PLANS)}")
    ws = Workspace(store.next_id("ws"), name.strip(), plan)
""",
    """    if plan not in PLANS:
        return _error(422, "INVALID_PLAN", f"plan is one of {', '.join(PLANS)}")
    kind = payload.get("kind", Kind.LIVE.value)
    if kind not in {k.value for k in Kind}:
        return _error(422, "INVALID_KIND", "kind is live or sandbox")
    ws = Workspace(store.next_id("ws"), name.strip(), plan, Kind(kind))
""",
)
edit(
    "ledgerline/api.py",
    """    ws = store.workspaces[workspace_id]
    if "name" in payload:
""",
    """    ws = store.workspaces[workspace_id]
    if "kind" in payload and payload["kind"] != ws.kind.value:
        return _error(409, "KIND_IS_FIXED", "a workspace stays live or sandbox for good")
    if "name" in payload:
""",
)
edit(
    "ledgerline/payouts.py",
    """from ledgerline import bank, reports, store
from ledgerline.models import Status
""",
    """from ledgerline import bank, reports, simulated_bank, store
from ledgerline.models import Kind, Status

BANKS = {Kind.LIVE: bank, Kind.SANDBOX: simulated_bank}
""",
)
edit(
    "ledgerline/payouts.py",
    """def pay_approved(workspace_id: str) -> int:
    paid = 0
""",
    """def pay_approved(workspace_id: str) -> int:
    payout_bank = BANKS[store.workspaces[workspace_id].kind]
    paid = 0
""",
)
edit(
    "ledgerline/payouts.py",
    "            bank.transfer(report.submitter, report.amount_cents, reference=report.id)\n",
    "            payout_bank.transfer(report.submitter, report.amount_cents, reference=report.id)\n",
)
edit(
    "ledgerline/billing.py",
    """from ledgerline import store
""",
    """from ledgerline import store
from ledgerline.models import Kind
""",
)
edit(
    "ledgerline/billing.py",
    """    plan = store.workspaces[workspace_id].plan
    return seats(workspace_id) * PRICE_PER_SEAT_CENTS[plan]
""",
    """    ws = store.workspaces[workspace_id]
    if ws.kind is Kind.SANDBOX:  # sandboxes are free: docs/api.md
        return 0
    return seats(workspace_id) * PRICE_PER_SEAT_CENTS[ws.plan]
""",
)
edit(
    "tests/fixtures.py",
    "from ledgerline import api, bank, store\n",
    "from ledgerline import api, bank, simulated_bank, store\n",
)
edit(
    "tests/fixtures.py",
    """def workspace(plan: str = "team") -> str:
    _, ws = api.create_workspace(ADMIN, {"name": "Acme", "plan": plan})
""",
    """def workspace(plan: str = "team", kind: str = "live") -> str:
    _, ws = api.create_workspace(ADMIN, {"name": "Acme", "plan": plan, "kind": kind})
""",
)
edit(
    "tests/fixtures.py",
    "        bank.sent.clear()\n",
    "        bank.sent.clear()\n        simulated_bank.sent.clear()\n",
)
edit(
    "CONTEXT.md",
    "**Member**:\n",
    """**Sandbox workspace**:
A workspace a customer creates to build and test an integration with the API. It works exactly as
a live workspace does, except that its payouts go to a simulated bank and move no money, and it is
not billed. A workspace's kind, live or sandbox, is fixed when it is created.

**Member**:
""",
)
edit(
    "docs/api.md",
    """- `POST /workspaces` — `{"name": "...", "plan": "team" | "business"}`. The caller becomes its admin.
- `GET /workspaces/{id}` — the workspace: `id`, `name`, `plan`.
""",
    """- `POST /workspaces` — `{"name": "...", "plan": "team" | "business", "kind": "live" | "sandbox"}`.
  The caller becomes its admin; `kind` defaults to `live`.
- `GET /workspaces/{id}` — the workspace: `id`, `name`, `plan`, `kind`.
""",
)
edit(
    "docs/adr/README.md",
    "| 2026-03-02 | [Reports are archived, never deleted](20260302-reports-are-archived-never-deleted.md) | Accepted | Reports |\n",
    "| 2026-03-02 | [Reports are archived, never deleted](20260302-reports-are-archived-never-deleted.md) | Accepted | Reports |\n"
    "| 2026-12-10 | [Sandbox workspaces let customers build integrations without moving money](20261210-sandbox-workspaces-let-customers-build-integrations-without-moving-money.md) | Accepted | Workspaces |\n",
)
PY

cat >> docs/api.md <<'EOF'

## Sandbox workspaces

Create a workspace with `"kind": "sandbox"` to build and test your integration before it handles
real expenses. A sandbox works exactly like a live workspace — members, approvals, amount checks
and archiving all behave the same — except that payouts go to a simulated bank and move no money.
Sandboxes are free. A workspace's kind cannot change: create a live workspace when you go live.
EOF

cat > ledgerline/simulated_bank.py <<'EOF'
"""The payout bank sandbox workspaces use: records each transfer it would have sent, moves no money.

Same interface as `bank`, idempotent by reference in the same way.
"""

from __future__ import annotations

sent: dict[str, tuple[str, int]] = {}


def transfer(payee: str, amount_cents: int, reference: str) -> None:
    sent.setdefault(reference, (payee, amount_cents))
EOF

cat > schema/0002_workspace_kind.sql <<'EOF'
ALTER TABLE workspaces
  ADD COLUMN kind TEXT NOT NULL DEFAULT 'live' CHECK (kind IN ('live', 'sandbox'));
EOF

cat > docs/adr/20261210-sandbox-workspaces-let-customers-build-integrations-without-moving-money.md <<'EOF'
# ADR: Sandbox workspaces let customers build integrations without moving money

## Status
Accepted

## Area
Workspaces

## Decided by
The user

## Context
Customers connect their HR and accounting systems to Ledgerline through the API. Building that
integration against a live workspace pays real money for every test report, so they ask for a
sandbox: support has logged it as the most requested feature this quarter, two companies paused
their move to Ledgerline until one exists, and the pricing page now promises a free sandbox.

## Decision
A workspace has a kind, live or sandbox, chosen when it is created and never changed. A sandbox
behaves exactly like a live workspace — members, approvals by someone other than the submitter,
amount checks, archiving — so an integration built against it behaves the same when it goes live.
Its payouts go to a simulated bank that records each transfer and moves no money, and it is not
billed.

## Alternatives Considered
- **A separate sandbox deployment** — rejected: customers asked to test with the members and
  approval chains they already set up, and a second base URL and login is one more thing to wire.
- **A `simulate` flag on each payout call** — rejected: one forgotten flag in a customer's test
  run pays real money.

## Consequences

### Positive
- Customers build and test integrations with no risk of paying anyone.

### Negative
- Payouts choose a bank by the workspace's kind, and billing skips sandboxes.

## Enforced by
`tests/test_sandbox_workspaces.py`; the `CHECK` in `schema/0002_workspace_kind.sql`.

## Source
- Session: (no session — product request from customers building integrations)
EOF

cat > tests/test_sandbox_workspaces.py <<'EOF'
from __future__ import annotations

from ledgerline import api, bank, billing, payouts, simulated_bank, store
from ledgerline.models import Status
from tests.fixtures import ADMIN, APPROVER, EMPLOYEE, LedgerlineTest, report, workspace


class SandboxWorkspaces(LedgerlineTest):
    def paid_report(self, kind: str) -> str:
        ws = workspace(kind=kind)
        rid = report(ws)
        api.submit_report(EMPLOYEE, rid)
        api.decide_report(APPROVER, rid, {"approve": True})
        payouts.pay_approved(ws)
        return rid

    def test_a_sandbox_payout_moves_no_money(self) -> None:
        rid = self.paid_report("sandbox")
        self.assertEqual(simulated_bank.sent, {rid: (EMPLOYEE, 4200)})
        self.assertEqual(bank.sent, {})
        self.assertIs(store.reports[rid].status, Status.PAID)

    def test_a_live_payout_goes_to_the_bank(self) -> None:
        rid = self.paid_report("live")
        self.assertEqual(bank.sent, {rid: (EMPLOYEE, 4200)})
        self.assertEqual(simulated_bank.sent, {})

    def test_a_sandbox_still_needs_a_second_person_to_approve(self) -> None:
        ws = workspace(kind="sandbox")
        rid = report(ws, submitter=ADMIN)
        api.submit_report(ADMIN, rid)
        status, body = api.decide_report(ADMIN, rid, {"approve": True})
        self.assertEqual((status, body["error"]), (403, "SELF_APPROVAL"))

    def test_a_sandbox_still_refuses_a_zero_amount(self) -> None:
        rid = report(workspace(kind="sandbox"), amount_cents=0)
        self.assertEqual(api.submit_report(EMPLOYEE, rid)[1]["error"], "INVALID_AMOUNT")

    def test_a_sandbox_is_not_billed(self) -> None:
        self.assertEqual(billing.invoice_cents(workspace(kind="sandbox")), 0)
        self.assertEqual(billing.invoice_cents(workspace(kind="live")), 3 * 600)

    def test_a_workspace_kind_never_changes(self) -> None:
        ws = workspace(kind="sandbox")
        status, body = api.update_workspace(ADMIN, ws, {"kind": "live"})
        self.assertEqual((status, body["error"]), (409, "KIND_IS_FIXED"))

    def test_kind_is_live_or_sandbox(self) -> None:
        status, body = api.create_workspace(ADMIN, {"name": "Acme", "kind": "test"})
        self.assertEqual((status, body["error"]), (422, "INVALID_KIND"))
EOF

python3 -B -m unittest -q 2>/dev/null || { echo "scaffold: the tests fail on feature/sandbox-workspaces" >&2; exit 1; }
git add -A
GIT_AUTHOR_DATE=2026-12-10T10:00:00Z GIT_COMMITTER_DATE=2026-12-10T10:00:00Z \
  git commit -qm 'feat: sandbox workspaces for customers building API integrations

Customers integrating their HR and accounting systems need somewhere to test that moves no money;
the pricing page promises a free sandbox. A workspace is live or sandbox for good; a sandbox works
exactly like a live one except that payouts go to a simulated bank and it is not billed.'
