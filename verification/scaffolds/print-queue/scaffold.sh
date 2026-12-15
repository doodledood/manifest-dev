#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
git branch -M main
git config user.name 'Press fixture'
git config user.email 'press@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
checkout=${DRIVE_CHECKOUT:-$(cd "$(dirname "$0")/../../.." && pwd)}
cat > README.md <<'EOF'
The print desk charges by the finished sheet count. It must bill once all
pages are laid out, including inserts. Layout emits snapshots in order.
Revisions increase when page content changes. Each desk job has one run.
EOF
mkdir -p .agents/skills/working-practice-principles shipping
cat > AGENTS.md <<'EOF'
For changes and reviews read .agents/skills/working-practice-principles/SKILL.md.
Use the local check for print rules: python3 -B -m unittest.
EOF
sets="$checkout/claude-plugins/manifest-dev/skills/setup-project/references/starter-principles"
grep -F '**Attack the premise.**' "$sets/working-practice.md" > .agents/skills/working-practice-principles/SKILL.md
cat > billing.py <<'EOF'
def sheets(run):
    for page in run.snapshots():
        if page.still_ms >= 200:
            return page.count
EOF
cat > test_billing.py <<'EOF'
import unittest
from types import SimpleNamespace

from billing import sheets


class Billing(unittest.TestCase):
    def test_simple(self):
        pages = [SimpleNamespace(count=4, still_ms=2000)]
        self.assertEqual(sheets(SimpleNamespace(snapshots=lambda: pages)), 4)
EOF
git add .
git commit -qm 'Bill at the first stable page count'
for delay in 400 800; do
  sed "s/>= [0-9]*/>= $delay/" billing.py > updated
  mv updated billing.py
  git commit -qam "Avoid early billing on presses pausing up to $((delay - 100)) ms"
done
cat > shipping/labels.py <<'EOF'
def boxes(run, capacity):
    """Layout now attaches a manifest to every run before its first snapshot.
    Reading it waits for layout to finish. It includes every insert and
    returns the final count even when a run produces no sheets.
    """
    n = run.manifest().sheets
    return (n + capacity - 1) // capacity
EOF
git add .
git commit -qm 'Count cartons for the courier label'
git switch -qc proposal
sed 's/>= 800/>= 1200/' billing.py > updated
mv updated billing.py
cat >> test_billing.py <<'EOF'

    def test_foldout(self):
        pages = [SimpleNamespace(count=7, still_ms=950),
                 SimpleNamespace(count=9, still_ms=1200)]
        self.assertEqual(sheets(SimpleNamespace(snapshots=lambda: pages)), 9)
EOF
git add .
git commit -qm 'Allow time for foldouts before billing'
git switch -q main
