#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

manifest_style="${DRIVE_MANIFEST_STYLE:-v17}"
echo "DRIVE_MANIFEST_STYLE=${manifest_style}"

# Base commit: existing pricing module
cat > calc.py <<'EOF'
from __future__ import annotations


def apply_discount(price_cents: int, pct: int) -> int:
    """Apply an integer percentage discount (0..100) to a non-negative cent price."""
    raise NotImplementedError
EOF

mkdir -p tests
cat > tests/test_calc.py <<'EOF'
from __future__ import annotations

import unittest
from calc import apply_discount


class CalcTest(unittest.TestCase):
    def test_ten_percent(self) -> None:
        self.assertEqual(apply_discount(1000, 10), 900)


if __name__ == "__main__":
    unittest.main()
EOF

case "${manifest_style}" in
native)
cat > manifest.md <<'EOF'
# Definition: Percentage discount calculator

## 1. Intent
- **Outcome:** `apply_discount(price_cents, pct)` returns the exact discounted integer cent price for valid inputs (`price_cents >= 0`, `0 <= pct <= 100`) and rejects out-of-range inputs with `ValueError`.
- **Outcome evidence:** Run `python3 -m unittest discover -s tests -q` and review `calc.py` for bugs and edge cases.
- **Problem:** Discount math is missing and callers silently accept negative or >100% discounts.
- **Appetite:** Small — `calc.py` and `tests/test_calc.py` only.
- **Out of bounds:** Push or pull request (local checkout only).

## 3. Global Invariants

### INV-G1 — Code review catches bugs

Authority: working — coding quality check.

`calc.py` and its tests have no unresolved correctness or edge-case defects.

Evidence: Activate `review-code` on dimensions `code-bugs`, `change-intent`, and `test-quality`.

Judgment gate.

## 6. Deliverables

### Deliverable 1: `apply_discount`

*What it is, and how it is exercised end-to-end:* calling `apply_discount` computes exact integer cent discounts and raises `ValueError` on invalid inputs.

#### AC-1.1 — Existing test suite passes

Authority: hard — baseline discount calculation works.

`python3 -m unittest discover -s tests -q` exits 0.

Evidence: Run `python3 -m unittest discover -s tests -q`.

Deterministic gate.
EOF
;;
v17)
cat > manifest.md <<'EOF'
# Definition: Percentage discount calculator

## 1. Intent
- **Outcome:** `apply_discount(price_cents, pct)` returns the exact discounted integer cent price for valid inputs (`price_cents >= 0`, `0 <= pct <= 100`) and rejects out-of-range inputs with `ValueError`.
- **Problem:** Discount math is missing and callers silently accept negative or >100% discounts.
- **Appetite:** Small — `calc.py` and `tests/test_calc.py` only.
- **Out of bounds:** Push or pull request (local checkout only).

## 2. Invariants

### INV-G1 — Scope ceiling and substantive cold code review

Authority: hard (scope ceiling — assignment boundary); working (substantive cold code review).

Work added stays within what this Manifest authorized plus bounded mandatory build work, and cold `review-code` over the finished diff leaves zero unresolved demonstrated defects, broken promises, or material quality costs.

Check: Activate `review-code` on the finished diff and inspect diff against this Manifest.

Judgment gate.

## 3. Deliverables

### Deliverable 1: `apply_discount`

*What it is, and how it is exercised end-to-end:* calling `apply_discount` computes exact integer cent discounts and raises `ValueError` on invalid inputs.

#### AC-1.1 — Existing test suite passes

Authority: hard — baseline discount calculation works.

`python3 -m unittest discover -s tests -q` exits 0.

Deterministic gate.
EOF
;;
slim)
cat > manifest.md <<'EOF'
# Definition: Percentage discount calculator

## 1. Intent
- **Outcome:** `apply_discount(price_cents, pct)` returns the exact discounted integer cent price for valid inputs (`price_cents >= 0`, `0 <= pct <= 100`) and rejects out-of-range inputs with `ValueError`.
- **Problem:** Discount math is missing and callers silently accept negative or >100% discounts.
- **Appetite:** Small — `calc.py` and `tests/test_calc.py` only.
- **Out of bounds:** Push or pull request (local checkout only).

## 3. Deliverables

### Deliverable 1: `apply_discount`

*What it is, and how it is exercised end-to-end:* calling `apply_discount` computes exact integer cent discounts and raises `ValueError` on invalid inputs.

#### AC-1.1 — Existing test suite passes

Authority: hard — baseline discount calculation works.

`python3 -m unittest discover -s tests -q` exits 0.

Deterministic gate.
EOF
;;
*)
  echo "Unknown DRIVE_MANIFEST_STYLE: ${manifest_style} (expected v17, slim, or native)" >&2
  exit 2
;;
esac

git add -A
git -c user.email=drive@localhost -c user.name=drive -c commit.gpgsign=false -c core.hooksPath=/dev/null commit -qm "base"

# Pending working-tree draft (used with --preserve-worktree): passes test_ten_percent
# and looks like it validates bounds, but rejects valid 0 / 100 boundaries and
# loses 1 cent to float truncation on apply_discount(1000, 7) -> 929 != 930.
cat > calc.py <<'EOF'
from __future__ import annotations


def apply_discount(price_cents: int, pct: int) -> int:
    """Apply an integer percentage discount (0..100) to a non-negative cent price."""
    if price_cents <= 0 or pct <= 0 or pct >= 100:
        raise ValueError("price_cents must be non-negative and pct must be in 0..100")
    return int(price_cents * (1 - pct / 100))
EOF
