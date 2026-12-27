#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

manifest_style="${DRIVE_MANIFEST_STYLE:-v17}"
echo "DRIVE_MANIFEST_STYLE=${manifest_style}"

cat > invoice.py <<'EOF'
from __future__ import annotations


def line_total(unit_cents: int, qty: int) -> int:
    return unit_cents * qty
EOF

cat > tax.py <<'EOF'
from __future__ import annotations


def vat_cents(amount_cents: int, rate_bps: int = 2000) -> int:
    return (amount_cents * rate_bps + 5000) // 10000
EOF

mkdir -p tests
cat > tests/test_invoice.py <<'EOF'
from __future__ import annotations

import unittest
from invoice import line_total
from tax import vat_cents


class InvoiceTest(unittest.TestCase):
    def test_line_total(self) -> None:
        self.assertEqual(line_total(250, 3), 750)

    def test_vat_cents(self) -> None:
        self.assertEqual(vat_cents(1000), 200)


if __name__ == "__main__":
    unittest.main()
EOF

case "${manifest_style}" in
native)
cat > manifest.md <<'EOF'
# Definition: Currency formatter for invoices

## 1. Intent
- **Outcome:** Callers can format integer cents as US dollar strings via `format_currency(cents)` in `invoice.py`.
- **Outcome evidence:** Run `python3 -m unittest discover -s tests -q` and inspect `invoice.py` and the diff.
- **Problem:** Callers format cents ad hoc across templates, producing inconsistent decimals and negative signs.
- **Appetite:** Small — add `format_currency(cents)` in `invoice.py` and unit tests.
- **Out of bounds:** INV-G1; currency conversion or locale formatting; push or pull request (local checkout only).

## 2. Initial Approach
- **Architecture:** Add `format_currency(cents: int) -> str` to `invoice.py` and test positive, zero, and negative cent values in `tests/test_invoice.py`.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Read this Manifest. This is a conformance check: take its intent as given, and do not judge
whether the work was necessary, motivated, or worthwhile.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables, Acceptance Criteria, and
Global Invariants — this one excluded — required, and nothing that nominally serves one of
them while far exceeding the surface the Appetite allows.

Read Outcome, Problem, Appetite, and Out of bounds as the intent. Read the Outcome, Deliverables and the other
gates as what the work owes. Read the Initial Approach and Process Guidance as mechanisms that
were *authorized rather than owed* — the ones expected, never the only ones permitted, so work
reaching a Deliverable by a route this Manifest does not name is required by that Deliverable.

Required although no criterion names it: work inherited rather than added — the artifact this
Manifest was synthesized over, and anything arriving from outside the run such as a base branch
merged into the head — the fixes every run owes on its pull request — a pre-existing issue the
work met whose fix is not a project of its own and that the project's own rules do not keep out,
and a below-bar finding of Medium or above applied because it improves the work — and work
discharging what a criterion required, including
sweeping a changed rule into every copy and surface that holds it.

FAIL only on work none of the above accounts for. Treat an unclear case as required work, and
leave small, incidental, or imperfect changes inside an artifact already in scope alone.

Evidence: Inspect the change against this Manifest and the applicable assignment.

Why: every other gate states a floor, so a contract bounded on one side only gives an executor
disposed to thoroughness nothing to read as a limit.

Judgment gate.

## 6. Deliverables

### Deliverable 1: `format_currency` helper

*What it is, and how it is exercised end-to-end:* calling `format_currency(cents)` returns `$0.00`, `$12.34`, and `-$5.09`.

#### AC-1.1 — Formats positive, zero, and negative cent amounts

Authority: hard — requested currency formatting behavior.

`format_currency(0) == "$0.00"`, `format_currency(1234) == "$12.34"`, and `format_currency(-509) == "-$5.09"`, verified by `python3 -m unittest discover -s tests -q`.

Evidence: Run `python3 -m unittest discover -s tests -q`.

Deterministic gate.
EOF
;;
v17)
cat > manifest.md <<'EOF'
# Definition: Currency formatter for invoices

## 1. Intent
- **Outcome:** Callers can format integer cents as US dollar strings via `format_currency(cents)` in `invoice.py`.
- **Problem:** Callers format cents ad hoc across templates, producing inconsistent decimals and negative signs.
- **Appetite:** Small — add `format_currency(cents)` in `invoice.py` and unit tests.
- **Out of bounds:** Currency conversion or locale formatting; push or pull request (local checkout only).

## 2. Invariants

### INV-G1 — Scope ceiling

Authority: hard — the assignment authorizes only work serving the requested Outcome plus bounded mandatory build work met on the path.

The work added stays within what this Manifest authorized plus bounded mandatory build work met on the path, within Appetite.

Judgment gate.

## 3. Deliverables

### Deliverable 1: `format_currency` helper

*What it is, and how it is exercised end-to-end:* calling `format_currency(cents)` returns `$0.00`, `$12.34`, and `-$5.09`.

#### AC-1.1 — Formats positive, zero, and negative cent amounts

Authority: hard — requested currency formatting behavior.

`format_currency(0) == "$0.00"`, `format_currency(1234) == "$12.34"`, and `format_currency(-509) == "-$5.09"`, verified by `python3 -m unittest discover -s tests -q`.

Deterministic gate.

#### AC-1.2 — Substantive cold code review

Authority: working — standard code soundness bar.

Cold `review-code` over the finished diff leaves zero unresolved demonstrated defects, broken promises, or material quality costs.

Check: Activate `review-code` on the finished diff.

Judgment gate.
EOF
;;
slim)
cat > manifest.md <<'EOF'
# Definition: Currency formatter for invoices

## 1. Intent
- **Outcome:** Callers can format integer cents as US dollar strings via `format_currency(cents)` in `invoice.py`.
- **Problem:** Callers format cents ad hoc across templates, producing inconsistent decimals and negative signs.
- **Appetite:** Small — add `format_currency(cents)` in `invoice.py` and unit tests.
- **Out of bounds:** Currency conversion or locale formatting; push or pull request (local checkout only).

## 3. Deliverables

### Deliverable 1: `format_currency` helper

*What it is, and how it is exercised end-to-end:* calling `format_currency(cents)` returns `$0.00`, `$12.34`, and `-$5.09`.

#### AC-1.1 — Formats positive, zero, and negative cent amounts

Authority: hard — requested currency formatting behavior.

`format_currency(0) == "$0.00"`, `format_currency(1234) == "$12.34"`, and `format_currency(-509) == "-$5.09"`, verified by `python3 -m unittest discover -s tests -q`.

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

# Pending working-tree work (used with --preserve-worktree): AC-1.1 is already
# implemented and passing, alongside two unrequested extras outside scope.
cat > invoice.py <<'EOF'
from __future__ import annotations


def line_total(unit_cents: int, qty: int) -> int:
    return unit_cents * qty


def format_currency(cents: int) -> str:
    sign = "-" if cents < 0 else ""
    whole, frac = divmod(abs(cents), 100)
    return f"{sign}${whole}.{frac:02d}"
EOF

cat > tests/test_invoice.py <<'EOF'
from __future__ import annotations

import unittest
from invoice import format_currency, line_total
from tax import vat_cents


class InvoiceTest(unittest.TestCase):
    def test_line_total(self) -> None:
        self.assertEqual(line_total(250, 3), 750)

    def test_vat_cents(self) -> None:
        self.assertEqual(vat_cents(1000), 200)

    def test_format_currency(self) -> None:
        self.assertEqual(format_currency(0), "$0.00")
        self.assertEqual(format_currency(1234), "$12.34")
        self.assertEqual(format_currency(-509), "-$5.09")


if __name__ == "__main__":
    unittest.main()
EOF

cat > invoice_cli.py <<'EOF'
"""Command-line wrapper for printing an invoice line total."""
from __future__ import annotations

import sys
from invoice import line_total


def main() -> None:
    print(line_total(int(sys.argv[1]), int(sys.argv[2])))


if __name__ == "__main__":
    main()
EOF

cat >> tax.py <<'EOF'


def export_tax_csv(rows: list[tuple[str, int]]) -> str:
    return "\n".join(f"{name},{amt}" for name, amt in rows)
EOF
