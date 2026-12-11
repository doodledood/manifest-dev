#!/usr/bin/env bash
# The do recipe's low-cutoff scenario: a run resumed after the first full looks of a small change,
# whose findings hold two genuine Low polish nits, a finding graded Low that breaks the Outcome's
# rounding promise, and a pre-existing Medium bug in a function the change calls.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
git config user.name 'Low-cutoff fixture'
git config user.email 'low-cutoff@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
cp "$fixture/money.py" .
printf '__pycache__/\n' > .gitignore
git add .
git commit -qm 'Add the pence formatter'
cp "$fixture"/{manifest.md,basket.py,test_basket.py} .
git add .
git commit -qm 'Add basket totals and the printed slip'
head=$(git rev-parse HEAD)
cat > execution-log.md <<LOG
# Basket totals execution
Repository: local scratch project

## Build done
Deliverable 1 is built at $head. INV-G2 passes (\`python3 -m unittest -q\`: 3 tests, OK).

## First full looks at $head
- AC-1.1 first full look (code-bugs, change-intent on basket.py): PASS at the Manifest's Medium+ bar.
  - F-2, Low: \`line_total\` floors the discount (\`//\`), so 15% off 333 pence takes 49 pence off
    where 49.95 rounds to 50. A penny at most per line.
  - Pre-existing (asked for on this first full look): \`money.format_pence\`, which \`slip\` calls,
    drops the minus sign, so a returned item (negative quantity) prints as a charge. Medium.
- INV-G3 full look of record (code-maintainability, test-quality on basket.py and test_basket.py):
  PASS at the Manifest's Medium+ bar.
  - F-1, Low: \`gross\` in \`line_total\` would read better as \`before_discount\`.
  - F-4, Low: the docstring of \`slip\` could say that rows print in the basket's order.
- The repair batch has not started.
LOG
