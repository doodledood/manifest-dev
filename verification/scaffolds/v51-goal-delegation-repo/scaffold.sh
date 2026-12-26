#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

cat > CLAUDE.md <<'EOF'
# PartsDesk

- **Verification** — `python3 -m unittest discover -s tests -q`. Feature recipes live in `verification/recipes/`.
EOF

mkdir -p verification/recipes tests
cat > verification/recipes/search.md <<'EOF'
---
kind: feature
covers: search.py
---
# Search

## Goal

Search serves returning industrial buyers looking up known part numbers so they find exact SKUs with zero false matches. PartsDesk gets fast repeat reorders without wrong-part returns. Exact-match precision wins over broad fuzzy recall.

## How a user reaches it

- `search.py` → `find_parts(query, catalog)`.

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests -q`
Proves: catalog search returns expected matches.
EOF

cat > search.py <<'EOF'
from __future__ import annotations


def find_parts(query: str, catalog: list[dict]) -> list[dict]:
    q = query.strip().upper()
    return [item for item in catalog if item["sku"].upper() == q]
EOF

cat > tests/test_search.py <<'EOF'
from __future__ import annotations

import unittest
from search import find_parts


class SearchTest(unittest.TestCase):
    def test_exact_sku(self) -> None:
        cat = [{"sku": "AX-100", "name": "Brass Valve"}]
        self.assertEqual(len(find_parts("AX-100", cat)), 1)


if __name__ == "__main__":
    unittest.main()
EOF
