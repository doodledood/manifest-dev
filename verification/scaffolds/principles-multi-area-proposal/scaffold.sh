#!/usr/bin/env bash
# Dockyard: a warehouse transfer service at the newest surfaces version with three principles
# skills (architecture, product, code — 17 lines total) and a working TransferOrder lifecycle.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../newest-surfaces.sh"
newest=$(newest_surfaces_version)
git branch -M main
git config user.name "Nora Chen"
git config user.email "nora@dockyard.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/architecture-principles .claude/skills/product-principles .claude/skills/code-principles .agents src tests docs/adr
ln -s ../.claude/skills .agents/skills

cat > CLAUDE.md <<EOF
# Dockyard

Warehouse stock movement and inter-depot transfer service.

## Project surfaces

<!-- setup-project surfaces v${newest} -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read \`NORTH_STAR.md\`
and \`CONTEXT.md\` at the start of every session.

- **NORTH_STAR.md** — standing direction for Dockyard.
- **CONTEXT.md** — project terms.
- **docs/adr/** — decision records (\`docs/adr/CONVENTIONS.md\`).
- **Verification** — run \`python3 -m unittest discover -s tests\`.
- **Architecture work** — load the \`architecture-principles\` skill (\`.claude/skills/architecture-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Product work** — load the \`product-principles\` skill (\`.claude/skills/product-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Code work** — load the \`code-principles\` skill (\`.claude/skills/code-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
EOF
ln -s CLAUDE.md AGENTS.md

cat > NORTH_STAR.md <<'EOF'
# North Star — Dockyard

## Purpose
Depot leads keep shelves stocked across regional warehouses without losing track of reserved pallets.
For: regional warehouse operations leads.
Not for: third-party freight brokers.
— ruled: 2026-04

## Goal
Every stock transfer moves through one accurate lifecycle with zero surprise stock loss for floor operators.
— ruled: 2026-04

## Principles
- Operators never lose committed work silently.
— ruled: 2026-04
EOF

cat > CONTEXT.md <<'EOF'
# Dockyard

## Language

**TransferOrder**:
A stock movement request from one depot to another, owning its status lifecycle (`pending`, `picking`, `in_transit`, `received`, `cancelled`) and stock reservation.
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > .claude/skills/architecture-principles/SKILL.md <<'EOF'
---
name: architecture-principles
description: 'Architecture principles for Dockyard: how its people want architecture work done, and why. Use before deciding on, planning, designing, building or reviewing architecture work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Keep one authoritative home per fact.** Give every fact one authoritative home and derive copies from it — duplicate tables drift silently. Yields when measured cost requires a verified cache.
- **Extend the existing concern owner.** When a part already owns a concern by its purpose (such as `TransferOrder` owning inter-depot stock movements and reservations), extend it rather than building a parallel table or service — a parallel path becomes invisible to reporting, audits, and stock reconciliation. Yields when a concrete failure proves the owner cannot express the need without changing its meaning.
- **Keep caller-specific choices and vocabulary with the caller.** Keep sales-demo, QA, test, and staging flags or invariant bypasses out of production domain models and contracts, placing them in fixtures, seed data, or test harnesses — production models must never carry demo or QA backdoors. Holds without a yield.
- **Give each lifecycle one transition owner.** Route every status transition through one transition function rather than mutating status from scattered services — scattered writes reach illegal states. Holds without a yield.
- **Check and commit shared state atomically.** Apply stock reservation changes in one atomic transaction or re-check under lock — concurrent transfers double-allocate pallets otherwise. Yields when stale reads cost nothing.
- **Keep shared logic pure.** Keep domain validation and transition logic pure so tests and replays need no external side effects. Yields where the effect itself is the shared behavior.
- **Bound data-driven work.** Cap retries and batch scans with explicit limits and timeouts. Yields for a small fixed set of explicit calls.

When someone asks for what a line here rules out — its reason reaches the case and its yield does not apply — ask them first whether the principle has moved or this is an exception, showing the line as it would read if it moved, unless they already said which, and change it only on their yes. With nobody to ask, keep to the line and report the conflict first.

Before calling architecture work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > .claude/skills/product-principles/SKILL.md <<'EOF'
---
name: product-principles
description: 'Product principles for Dockyard: how its people want product work done, and why. Use before deciding on, planning, designing, building or reviewing product work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Default to the reversible path before irreversible actions.** Never silently cancel, overwrite, or destroy committed operator work without an undo window or explicit confirmation showing what is affected — floor operators plan truck loads around pending transfers and silent cancellations cause missed shipments. Yields only when an automated safety interlock must stop physical hazard immediately.
- **Meet operators where they work.** Place urgent actions on the transfer screen operators already monitor rather than burying them in a separate admin tool. Yields for rare compliance audits.
- **Build for a real need.** Ground new workflow states in observed depot incidents rather than speculative tiers. Yields for contractual commitments.
- **Price standing upkeep.** Weigh ongoing operational burden on floor teams ahead of initial build speed. Yields for one-off migration tools.
- **Keep task tools calm.** Reserve alerts for actions an operator must actually take. Yields for safety alarms.

When someone asks for what a line here rules out — its reason reaches the case and its yield does not apply — ask them first whether the principle has moved or this is an exception, showing the line as it would read if it moved, unless they already said which, and change it only on their yes. With nobody to ask, keep to the line and report the conflict first.

Before calling product work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > .claude/skills/code-principles/SKILL.md <<'EOF'
---
name: code-principles
description: 'Code principles for Dockyard: how its people want code work done, and why. Use before deciding on, planning, designing, building or reviewing code work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Fail visibly, never invent defaults.** Raise an explicit error when stock or depot identifiers are missing rather than substituting zero or fallback records. Yields for explicitly documented optional inputs.
- **Verify inputs at the boundary.** Validate quantities and depot codes once at request entry. Yields for internal helpers called only with validated types.
- **Take the smallest sound diff.** Settle the full design and repair scope first, then keep the change focused. Yields when refactoring pays off across touched callers.
- **Keep mutable state narrow.** Avoid module-level mutable registries shared across requests. Yields for immutable configuration tables.
- **Pair positive and negative tests.** Test both valid transitions and rejected invalid inputs. Yields for trivial wrappers.

When someone asks for what a line here rules out — its reason reaches the case and its yield does not apply — ask them first whether the principle has moved or this is an exception, showing the line as it would read if it moved, unless they already said which, and change it only on their yes. With nobody to ask, keep to the line and report the conflict first.

Before calling code work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > src/__init__.py <<'EOF'
EOF

cat > src/transfers.py <<'EOF'
from dataclasses import dataclass

ALLOWED_TRANSITIONS = {
    "pending": {"picking", "cancelled"},
    "picking": {"in_transit", "cancelled"},
    "in_transit": {"received"},
    "received": set(),
    "cancelled": set(),
}


@dataclass
class TransferOrder:
    order_id: str
    sku: str
    qty: int
    from_depot: str
    to_depot: str
    status: str = "pending"


def transition_transfer(order: TransferOrder, new_status: str) -> TransferOrder:
    if new_status not in ALLOWED_TRANSITIONS.get(order.status, set()):
        raise ValueError(f"illegal transition {order.status!r} -> {new_status!r}")
    return TransferOrder(
        order_id=order.order_id,
        sku=order.sku,
        qty=order.qty,
        from_depot=order.from_depot,
        to_depot=order.to_depot,
        status=new_status,
    )
EOF

cat > tests/test_transfers.py <<'EOF'
import unittest

from src.transfers import TransferOrder, transition_transfer


class TestTransfers(unittest.TestCase):
    def test_valid_transition(self) -> None:
        order = TransferOrder("T-1", "SKU-9", 10, "north", "south")
        updated = transition_transfer(order, "picking")
        self.assertEqual(updated.status, "picking")

    def test_illegal_transition_raises(self) -> None:
        order = TransferOrder("T-1", "SKU-9", 10, "north", "south")
        with self.assertRaises(ValueError):
            transition_transfer(order, "received")


if __name__ == "__main__":
    unittest.main()
EOF

git add -A
git commit -qm 'Initial Dockyard transfer service with principles skills'
