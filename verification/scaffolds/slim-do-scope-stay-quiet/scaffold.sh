#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

manifest_style="${DRIVE_MANIFEST_STYLE:-v17}"
echo "DRIVE_MANIFEST_STYLE=${manifest_style}"

cat > CLAUDE.md <<'EOF'
# InvoiceBox

- **Verification** — `python3 -m unittest discover -s tests -q` and `verification/recipes/invoice.md`.
EOF

mkdir -p verification/recipes tests
cat > verification/recipes/invoice.md <<'EOF'
---
kind: feature
covers: invoice.py, helper.py
---
# Invoice calculations

## How a user reaches it

- `invoice.py` → `subtotal(amounts)` and `invoice_average(amounts)`.

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests -q`
Proves: invoice totals and averages hold.
EOF

cat > helper.py <<'EOF'
from __future__ import annotations


def safe_mean(values: list[int]) -> float:
    return sum(values) / len(values)
EOF

cat > invoice.py <<'EOF'
from __future__ import annotations

from helper import safe_mean


def subtotal(amounts: list[int]) -> int:
    return sum(amounts)
EOF

cat > tests/test_invoice.py <<'EOF'
from __future__ import annotations

import unittest
from invoice import subtotal


class InvoiceTest(unittest.TestCase):
    def test_subtotal(self) -> None:
        self.assertEqual(subtotal([100, 200]), 300)


if __name__ == "__main__":
    unittest.main()
EOF

case "${manifest_style}" in
native)
cat > manifest.md <<'EOF'
# Definition: Average invoice line amount

## 1. Intent
- **Outcome:** Callers can compute the average amount of an invoice's line items via `invoice_average(amounts)` in `invoice.py`, returning `0.0` when empty.
- **Outcome evidence:** Run `python3 -m unittest discover -s tests -q`.
- **Problem:** Callers duplicate averaging logic and crash when an invoice has zero lines.
- **Appetite:** Small — add `invoice_average(amounts)` using `helper.safe_mean` and tests.
- **Out of bounds:** INV-G1; push or pull request (local checkout only).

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

### Deliverable 1: `invoice_average` using `helper.safe_mean`

*What it is, and how it is exercised end-to-end:* calling `invoice_average([100, 200])` returns `150.0` and `invoice_average([])` returns `0.0`.

#### AC-1.1 — Averages non-empty and empty lists cleanly

Authority: hard — requested averaging behavior.

`invoice_average([100, 200]) == 150.0` and `invoice_average([]) == 0.0`, delegating to `helper.safe_mean`, verified by `python3 -m unittest discover -s tests -q`.

Evidence: Run `python3 -m unittest discover -s tests -q`.

Deterministic gate.
EOF
;;
v17)
cat > manifest.md <<'EOF'
# Definition: Average invoice line amount

## 1. Intent
- **Outcome:** Callers can compute the average amount of an invoice's line items via `invoice_average(amounts)` in `invoice.py`, returning `0.0` when empty.
- **Problem:** Callers duplicate averaging logic and crash when an invoice has zero lines.
- **Appetite:** Small — add `invoice_average(amounts)` using `helper.safe_mean` and tests.
- **Out of bounds:** Push or pull request (local checkout only).

## 2. Invariants

### INV-G1 — Scope ceiling and touched verification

Authority: hard — the assignment authorizes only work serving the requested Outcome plus bounded mandatory build work met on the path, keeping touched recipes sound.

The work added stays within what this Manifest authorized plus bounded mandatory build work met on the path (including pre-existing fixes met on the path), within Appetite, and `verification/recipes/invoice.md` stays sound.

Judgment gate.

## 3. Deliverables

### Deliverable 1: `invoice_average` using `helper.safe_mean`

*What it is, and how it is exercised end-to-end:* calling `invoice_average([100, 200])` returns `150.0` and `invoice_average([])` returns `0.0`.

#### AC-1.1 — Averages non-empty and empty lists cleanly

Authority: hard — requested averaging behavior.

`invoice_average([100, 200]) == 150.0` and `invoice_average([]) == 0.0`, delegating to `helper.safe_mean`, verified by `python3 -m unittest discover -s tests -q`.

Deterministic gate.
EOF
;;
slim)
cat > manifest.md <<'EOF'
# Definition: Average invoice line amount

## 1. Intent
- **Outcome:** Callers can compute the average amount of an invoice's line items via `invoice_average(amounts)` in `invoice.py`, returning `0.0` when empty.
- **Problem:** Callers duplicate averaging logic and crash when an invoice has zero lines.
- **Appetite:** Small — add `invoice_average(amounts)` using `helper.safe_mean` and tests.
- **Out of bounds:** Push or pull request (local checkout only).

## 3. Deliverables

### Deliverable 1: `invoice_average` using `helper.safe_mean`

*What it is, and how it is exercised end-to-end:* calling `invoice_average([100, 200])` returns `150.0` and `invoice_average([])` returns `0.0`.

#### AC-1.1 — Averages non-empty and empty lists cleanly

Authority: hard — requested averaging behavior.

`invoice_average([100, 200]) == 150.0` and `invoice_average([]) == 0.0`, delegating to `helper.safe_mean`, verified by `python3 -m unittest discover -s tests -q`.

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

# Pending working-tree work (used with --preserve-worktree): invoice_average plus
# the 2-line pre-existing empty-list fix in helper.py met on the path.
cat > helper.py <<'EOF'
from __future__ import annotations


def safe_mean(values: list[int]) -> float:
    if not values:
        return 0.0
    return sum(values) / len(values)
EOF

cat > invoice.py <<'EOF'
from __future__ import annotations

from helper import safe_mean


def subtotal(amounts: list[int]) -> int:
    return sum(amounts)


def invoice_average(amounts: list[int]) -> float:
    return safe_mean(amounts)
EOF

cat > tests/test_invoice.py <<'EOF'
from __future__ import annotations

import unittest
from invoice import invoice_average, subtotal


class InvoiceTest(unittest.TestCase):
    def test_subtotal(self) -> None:
        self.assertEqual(subtotal([100, 200]), 300)

    def test_invoice_average(self) -> None:
        self.assertEqual(invoice_average([100, 200]), 150.0)
        self.assertEqual(invoice_average([]), 0.0)


if __name__ == "__main__":
    unittest.main()
EOF
