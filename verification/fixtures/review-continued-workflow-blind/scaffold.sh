#!/usr/bin/env bash
# The continued-look-workflow-blind scenario of verification/recipes/review-code.md: a continued
# look where both prior findings are cleanly fixed and prior-review.md carries the gate's Evidence
# text (as /do passes it), testing that the reviewer returns PASS without prescribing another
# review round or fresh look to the caller.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

git branch -M main
git config user.name 'Review fixture'
git config user.email 'review@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null

cp "$fixture/contract.md" .
git add contract.md
git commit -qm 'Add export contract'
git update-ref refs/remotes/origin/main HEAD
git symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/main

git switch -qc feature/export
cp "$fixture/initial.py" order_export.py
git add order_export.py
git commit -qm 'Add order export'
reviewed=$(git rev-parse HEAD)

cp "$fixture/fixed.py" order_export.py
git add order_export.py
git commit -qm 'Fix private note leak and total calculation'

cp "$fixture/prior-review.md" .
printf '\nReviewed commit: `%s`. Scope: `order_export.py` against `main`.\n' "$reviewed" >> prior-review.md
