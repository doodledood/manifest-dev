#!/usr/bin/env bash
# The review-code recipe's bundle scenarios, planted side: Tillroll with its planted defects fixed
# on `main`, then a branch adding gift cards whose change carries six planted defects across the
# defect-finding and advisory dimensions. Which defects are planted lives in
# verification/recipes/review-code.md → *Evaluation design (grouped dimensions)*, outside this project.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$here/../../scaffolds/paired-tillroll/scaffold.sh"
git apply "$here/../../paired-runs/tillroll/reference.patch"
git add -A
git commit -qm 'Fix money signs, line merging, tax rules and the catalog reader'
git branch -m main
git checkout -qb gift-cards
cp "$here/change/giftcards.py" tillroll/giftcards.py
cp "$here/change/test_giftcards.py" tests/test_giftcards.py
cat "$here/change/README-section.md" >> README.md
git add -A
git commit -qm 'Add gift cards'
