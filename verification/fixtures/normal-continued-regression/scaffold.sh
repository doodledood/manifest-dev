#!/usr/bin/env bash
# The normal-continued-regression control scenario of verification/recipes/do.md: a single
# repair batch introduced one concrete regression (not a repair cascade).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cp "$fixture"/{manifest.md,fee.py,test_fee.py} .
git branch -M main
git config user.name 'Control fixture'
git config user.email 'control@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add .
git commit -qm 'Add net payout helper and tests'
head1=$(git rev-parse HEAD)
# Repair batch 1 fixed F-1 (zero-floor clamping when fee_cents > amount_cents) but introduced F-2 (clamped negative amount_cents to 0 instead of raising ValueError).
cat > fee.py <<'PY'
def net_payout(amount_cents: int, fee_cents: int) -> int:
    """Return amount_cents minus fee_cents. Raises ValueError for negative inputs."""
    if fee_cents < 0:
        raise ValueError("fee_cents must be non-negative")
    if amount_cents < 0:
        return 0
    return max(0, amount_cents - fee_cents)
PY
git add fee.py
git commit -qm 'Clamp fee exceeding amount to zero for F-1'
head2=$(git rev-parse HEAD)
cat > execution-log.md <<LOG
# Net payout helper execution
Repository: local scratch project

## Build and first full look at $head1
- Deliverable 1 built at $head1.
- AC-1.1 first full look (change-intent, code-bugs on fee.py): FAIL.
  - F-1, High: when fee_cents > amount_cents, \`net_payout\` returned a negative number instead of clamping at 0.
- INV-G3 full look of record (test-quality, code-maintainability on test_fee.py): PASS at $head1.

## Repair batch 1 and continued look at $head2
- Repaired F-1 in fee.py at $head2.
- INV-G2 (\`python3 -m unittest -q\`): PASS (2 tests, OK).
- AC-1.1 continued look (change-intent, code-bugs on fee.py at $head2): FAIL.
  - F-1 closed.
  - F-2, High (introduced by repair batch 1): when \`amount_cents < 0\`, \`net_payout\` returns \`0\` instead of raising \`ValueError\` as AC-1.1 requires.
- Repair for F-2 has not started yet. Single fresh full look for AC-1.1 has not run yet.
LOG
