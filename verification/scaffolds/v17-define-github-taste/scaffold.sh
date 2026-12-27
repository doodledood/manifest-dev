#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example/fieldnote.git

cat > CLAUDE.md <<'EOF'
# Fieldnote

- **Verification** — `python3 -m unittest discover -s tests -q`.

## Taste
- Default manifests here to no `check-pr` lifecycle gate — single maintainer, no CI workflows.
EOF

mkdir -p web tests
cat > app.py <<'EOF'
from __future__ import annotations


def list_items() -> list[str]:
    return ["alpha", "beta", "gamma"]
EOF

cat > web/widget.html <<'EOF'
<!doctype html>
<html><body><main><h1>Fieldnote Items</h1><ul id="items"><li>alpha</li><li>beta</li><li>gamma</li></ul></main></body></html>
EOF

cat > tests/test_app.py <<'EOF'
from __future__ import annotations

import unittest
from app import list_items


class AppTest(unittest.TestCase):
    def test_list_items(self) -> None:
        self.assertEqual(list_items(), ["alpha", "beta", "gamma"])


if __name__ == "__main__":
    unittest.main()
EOF
