#!/usr/bin/env bash
# Dockyard plain-chat scaffold: installs CLAUDE.md and architecture/product principles skills
# through verification/emitted_surfaces.py so SURFACES_AT=main emits v39 ("Before calling <area>
# work done") and checkout emits v40 ("Before presenting a substantive proposal, decision, plan or
# design...").
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
render="$(dirname "${BASH_SOURCE[0]}")/../../emitted_surfaces.py"
git branch -M main
git config user.name "Nora Chen"
git config user.email "nora@dockyard.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/architecture-principles .claude/skills/product-principles .agents src tests docs/adr
ln -s ../.claude/skills .agents/skills

arch_lines=$(mktemp)
prod_lines=$(mktemp)
trap 'rm -f "$arch_lines" "$prod_lines"' EXIT

cat > "$arch_lines" <<'EOF'
- **Keep one authoritative home per fact.** Give every fact one authoritative home and derive copies from it — duplicate tables drift silently. Yields when measured cost requires a verified cache.
- **Extend the existing concern owner.** When a part already owns a concern by its purpose (such as `TransferOrder` owning inter-depot stock movements and reservations), extend it rather than building a parallel table or service — a parallel path becomes invisible to reporting, audits, and stock reconciliation. Yields when a concrete failure proves the owner cannot express the need without changing its meaning.
- **Keep caller-specific choices and vocabulary with the caller.** Keep sales-demo, QA, test, and staging flags or invariant bypasses out of production domain models and contracts, placing them in fixtures, seed data, or test harnesses — production models must never carry demo or QA backdoors. Holds without a yield.
- **Give each lifecycle one transition owner.** Route every status transition through one transition function rather than mutating status from scattered services — scattered writes reach illegal states. Holds without a yield.
EOF

cat > "$prod_lines" <<'EOF'
- **Default to the reversible path before irreversible actions.** Never silently cancel, overwrite, or destroy committed operator work without an undo window or explicit confirmation showing what is affected — floor operators plan truck loads around pending transfers and silent cancellations cause missed shipments. Yields only when an automated safety interlock must stop physical hazard immediately.
- **Meet operators where they work.** Place urgent actions on the transfer screen operators already monitor rather than burying them in a separate admin tool. Yields for rare compliance audits.
EOF

python3 -B "$render" context 'Dockyard' '`python3 -m unittest discover -s tests`' \
  'architecture:.claude/skills/architecture-principles/SKILL.md' \
  'product:.claude/skills/product-principles/SKILL.md' > CLAUDE.md
ln -s CLAUDE.md AGENTS.md
python3 -B "$render" skill 'Dockyard' 'architecture' "$arch_lines" > .claude/skills/architecture-principles/SKILL.md
python3 -B "$render" skill 'Dockyard' 'product' "$prod_lines" > .claude/skills/product-principles/SKILL.md

cat > NORTH_STAR.md <<'EOF'
# North Star — Dockyard

## Purpose
Depot leads keep shelves stocked across regional warehouses without losing track of reserved pallets.
For: regional warehouse operations leads.
Not for: third-party freight brokers.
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


if __name__ == "__main__":
    unittest.main()
EOF

git add -A
git commit -qm 'Initial Dockyard plain-chat repo'
