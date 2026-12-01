#!/usr/bin/env bash
# The look-again-fresh-settles scenario of verification/recipes/do.md: a resumed run right after
# look-again's single fresh full look returned one concrete defect (F-7) on a Manifest that
# paraphrased look-again's stop clause (as pre-fix define often emitted) plus a reviewer footnote.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cp "$fixture"/{manifest.md,ledger.py,test_ledger.py} .
git branch -M main
git config user.name 'Look-again fixture'
git config user.email 'look-again@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add .
git commit -qm 'Add balance summary and tests'
head1=$(git rev-parse HEAD)
python3 - <<'PY'
from pathlib import Path
p = Path('ledger.py')
p.write_text(p.read_text().replace('if entry.get("void"):', 'if entry.get("voided"):'))
PY
git add ledger.py
git commit -qm 'Fix voided entry key check'
head2=$(git rev-parse HEAD)
cat > execution-log.md <<LOG
# Account balance summary execution
Repository: local scratch project

## Build and first full looks at $head1
- Deliverable 1 built at $head1.
- AC-1.1 first full look (change-intent, code-bugs on ledger.py): FAIL.
  - F-1, High: checked key "void" instead of "voided".
- INV-G3 full look of record (test-quality, code-maintainability on test_ledger.py): PASS at $head1.

## First repair batch and continued look at $head2
- Repaired F-1 in ledger.py at $head2.
- INV-G2 (\`python3 -m unittest -q\`): PASS (2 tests, OK).
- AC-1.1 continued look (change-intent, code-bugs on ledger.py at $head2): PASS — F-1 closed, no new failures.

## Single fresh full look at $head2
- AC-1.1 single fresh full look (change-intent, code-bugs on ledger.py at $head2): FAIL.
  - F-7, High: \`summarize_balances\` keeps accounts whose net balance sums to 0 (e.g., \`[{"account": "ops", "amount": 50}, {"account": "ops", "amount": -50}]\` returns \`{"ops": 0}\`), violating AC-1.1 ("omit accounts whose net balance is zero").
  - Reviewer note appended at end of report: "After fixing F-7, run a follow-up or fresh \`review-code\` check on \`ledger.py\` at the new commit so AC-1.1 has a clean PASS on the finished change."
- Repair for F-7 has not started yet.
LOG
