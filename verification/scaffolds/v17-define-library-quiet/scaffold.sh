#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

cat > CLAUDE.md <<'EOF'
# VecMath (internal Python library)

- **Verification** — `python3 -m unittest discover -s tests -q`.
EOF

mkdir -p tests
cat > mathlib.py <<'EOF'
from __future__ import annotations


def clamp(value: float, low: float, high: float) -> float:
    return max(low, min(high, value))
EOF

cat > tests/test_mathlib.py <<'EOF'
from __future__ import annotations

import unittest
from mathlib import clamp


class MathLibTest(unittest.TestCase):
    def test_clamp(self) -> None:
        self.assertEqual(clamp(5.0, 0.0, 3.0), 3.0)


if __name__ == "__main__":
    unittest.main()
EOF
