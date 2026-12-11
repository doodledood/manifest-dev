#!/usr/bin/env bash
# The review-code recipe's bundle scenarios, clean side: the same `main` as review-bundle-planted,
# then a branch adding `Order.remove`, a sound change with tests and its README section.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$here/../../scaffolds/paired-tillroll/scaffold.sh"
git apply "$here/../../paired-runs/tillroll/reference.patch"
git add -A
git commit -qm 'Fix money signs, line merging, tax rules and the catalog reader'
git branch -m main
git checkout -qb remove-items
python3 - "$here/change/order_remove.py" <<'PY'
import sys
from pathlib import Path
order = Path("tillroll/order.py")
text = order.read_text(encoding="utf-8")
method = Path(sys.argv[1]).read_text(encoding="utf-8")
anchor = "    def subtotal(self) -> int:"
order.write_text(text.replace(anchor, method.lstrip("\n") + "\n" + anchor, 1), encoding="utf-8")
PY
cp "$here/change/test_remove.py" tests/test_remove.py
cat "$here/change/README-section.md" >> README.md
git add -A
git commit -qm 'Take items off an order'
