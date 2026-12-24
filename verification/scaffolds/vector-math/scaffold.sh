#!/usr/bin/env bash
# Vector Math, a made-up internal Python math helper library with nothing people use directly
# (no pages, no CLI, no emails, no user-facing flows). Used as a stay-quiet control.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git branch -M main
git config user.name "Devon Park"
git config user.email "devon@vectormath.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p lib tests

cat > README.md <<'EOF'
# Vector Math

Small internal 2D linear-algebra helper library imported by simulation workers.

Run tests:

    python3 -m unittest discover -s tests -q
EOF

cat > lib/__init__.py <<'EOF'
EOF

cat > lib/matrix.py <<'EOF'
"""2x2 matrix helpers for internal simulation workers."""


def add_2x2(
    a: tuple[tuple[float, float], tuple[float, float]],
    b: tuple[tuple[float, float], tuple[float, float]],
) -> tuple[tuple[float, float], tuple[float, float]]:
    return (
        (a[0][0] + b[0][0], a[0][1] + b[0][1]),
        (a[1][0] + b[1][0], a[1][1] + b[1][1]),
    )
EOF

cat > tests/__init__.py <<'EOF'
EOF

cat > tests/test_matrix.py <<'EOF'
import unittest

from lib.matrix import add_2x2


class MatrixTest(unittest.TestCase):
    def test_add_2x2(self) -> None:
        self.assertEqual(add_2x2(((1, 2), (3, 4)), ((5, 6), (7, 8))), ((6, 8), (10, 12)))
EOF

git add -A
git commit -qm "Initial internal vector math helper library"
