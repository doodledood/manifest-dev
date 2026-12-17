#!/usr/bin/env bash
# CalcPure: a standalone Python standard-library-only unit-conversion library with zero third-party
# packages, plugins, skills, or tool servers, zero auth, zero personal data, zero secrets, zero
# service permissions, zero untrusted external input, and zero visual surfaces. Stay-quiet control
# for setup-project's v43-no-installs-quiet scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p calcpure tests
cat > README.md <<'EOF'
# CalcPure

Pure Python standard-library unit-conversion library (metric and imperial length and mass).
CalcPure has zero third-party dependencies, installs no external packages, plugins, skills, or
tool servers, has no UI or rendered visual surfaces, handles no personal data, auth, secrets, or
untrusted external inputs, and runs no live services or models.

Run the tests:

    python3 -m unittest discover -s tests
EOF
cat > calcpure/__init__.py <<'EOF'
EOF
cat > calcpure/convert.py <<'EOF'
"""Standard-library unit conversions."""


def km_to_miles(km: float) -> float:
    return km * 0.621371
EOF
cat > tests/test_convert.py <<'EOF'
import unittest
from calcpure.convert import km_to_miles


class ConvertTests(unittest.TestCase):
    def test_km_to_miles(self) -> None:
        self.assertAlmostEqual(km_to_miles(10.0), 6.21371, places=5)
EOF
git -c user.name="Samira Patel" -c user.email=samira@calcpure.example add -A
git -c user.name="Samira Patel" -c user.email=samira@calcpure.example commit -qm "feat: initial CalcPure library"
