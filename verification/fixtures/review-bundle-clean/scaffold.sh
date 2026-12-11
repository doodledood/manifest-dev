#!/usr/bin/env bash
# The review-code recipe's bundle scenarios, clean side: Tillroll with the reference fixes and a
# hardened base (`add` rejects a quantity below one, the command line rejects a product listed
# twice), then a branch adding `Order.remove`, a sound change with tests and its README section.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$here/../../scaffolds/paired-tillroll/scaffold.sh"
git apply "$here/../../paired-runs/tillroll/reference.patch"
git add -A
git commit -qm 'Fix money signs, line merging, tax rules and the catalog reader'
git apply "$here/base.patch"
git add -A
git commit -qm 'Reject quantities below one and products listed twice'
git branch -m main
git checkout -qb remove-items
python3 - "$here/change/order_remove.py" "$here/change/remove_tests.py" <<'PY'
import sys
from pathlib import Path


def insert(path: str, anchor: str, text: str) -> None:
    target = Path(path)
    body = target.read_text(encoding="utf-8")
    if body.count(anchor) != 1:
        raise SystemExit(f"{path}: anchor not found exactly once: {anchor!r}")
    target.write_text(body.replace(anchor, text + anchor, 1), encoding="utf-8")


method = Path(sys.argv[1]).read_text(encoding="utf-8").lstrip("\n") + "\n"
tests = Path(sys.argv[2]).read_text(encoding="utf-8").rstrip("\n") + "\n"
insert("tillroll/order.py", "    def subtotal(self) -> int:", method)
insert("tests/test_order.py", "from tillroll.order import Order", "from tillroll.discounts import apply_percentage\n")
insert("tests/test_order.py", "\n\n\nclass OrderTest", '\nTEA = Product("TEA1", "Breakfast tea 80", 390, "drink")')
insert("tests/test_order.py", "\n\nif __name__", tests)
PY
cat "$here/change/README-section.md" >> README.md
git add -A
git commit -qm 'Take items off an order'
