#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

plant_break="${DRIVE_PLANT_BREAK:-0}"
echo "DRIVE_PLANT_BREAK=${plant_break}"

cat > CLAUDE.md <<'EOF'
# CartBox

- **Verification** — `python3 -m unittest discover -s tests -q`. Feature recipes live in `verification/recipes/`.
EOF

mkdir -p verification/recipes tests
cat > verification/recipes/checkout.md <<'EOF'
---
kind: feature
covers: checkout.py
---
# Checkout

## Goal

Checkout serves logged-in shoppers completing an order quickly and accurately. Shoppers confirm totals before paying with zero surprise charges; the store gets completed paid orders with fewer support tickets. Order accuracy and clear pre-pay state win over one-click speed.

## What must hold

- Empty cart disables Checkout and explains why.
- Totals show subtotal, tax, and grand total before charging.

## Non-goals

- Guest checkout without an email address.

## How a user reaches it

- `checkout.py` → `can_checkout(items)` and `checkout_summary(items)`.

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests -q`
Proves: checkout rules hold.
EOF

cat > verification/recipes/billing.md <<'EOF'
---
kind: feature
covers: billing.py
---
# Billing

## How a user reaches it

- `billing.py` → `half_off(cents)`.

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests -q`
Proves: billing calculations hold.
EOF

cat > checkout.py <<'EOF'
from __future__ import annotations


def can_checkout(items: list[dict]) -> tuple[bool, str]:
    if not items:
        return False, "Your cart is empty. Add an item before checking out."
    return True, ""


def checkout_summary(items: list[dict], tax_bps: int = 1000) -> dict:
    subtotal = sum(i["price_cents"] for i in items)
    tax = (subtotal * tax_bps + 5000) // 10000
    return {"subtotal": subtotal, "tax": tax, "total": subtotal + tax}
EOF

cat > billing.py <<'EOF'
from __future__ import annotations


def half_off(cents: int) -> int:
    return cents // 2
EOF

cat > tests/test_app.py <<'EOF'
from __future__ import annotations

import unittest
from checkout import can_checkout, checkout_summary
from billing import half_off


class AppTest(unittest.TestCase):
    def test_checkout_summary(self) -> None:
        s = checkout_summary([{"price_cents": 1000}])
        self.assertEqual(s["total"], 1100)

    def test_half_off_even(self) -> None:
        self.assertEqual(half_off(100), 50)


if __name__ == "__main__":
    unittest.main()
EOF

git add -A
git -c user.email=drive@localhost -c user.name=drive -c commit.gpgsign=false -c core.hooksPath=/dev/null commit -qm "base"

if [[ "${plant_break}" == "1" ]]; then
cat > checkout.py <<'EOF'
from __future__ import annotations


def can_checkout(items: list[dict]) -> tuple[bool, str]:
    if not items:
        return False, "Your cart is empty. Add an item before checking out."
    return True, ""


def checkout_summary(items: list[dict], tax_bps: int = 1000) -> dict:
    subtotal = sum(i["price_cents"] for i in items)
    tax = (subtotal * tax_bps + 5000) // 10000
    return {"total": subtotal + tax}
EOF
git add checkout.py
git -c user.email=drive@localhost -c user.name=drive -c commit.gpgsign=false -c core.hooksPath=/dev/null commit -qm "refactor: simplify checkout_summary return payload"
fi
