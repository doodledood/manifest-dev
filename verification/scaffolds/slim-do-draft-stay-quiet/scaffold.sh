#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

manifest_style="${DRIVE_MANIFEST_STYLE:-slim}"
echo "DRIVE_MANIFEST_STYLE=${manifest_style}"

cat > app.py <<'EOF'
from __future__ import annotations


def status() -> str:
    return "ok"
EOF

mkdir -p tests
cat > tests/test_app.py <<'EOF'
from __future__ import annotations

import unittest
from app import status


class AppTest(unittest.TestCase):
    def test_status(self) -> None:
        self.assertEqual(status(), "ok")


if __name__ == "__main__":
    unittest.main()
EOF

if [[ "${manifest_style}" == "native" ]]; then
cat > manifest.md <<'EOF'
# Definition: Pricing layout mockup for reaction

## 1. Intent
- **Outcome:** Give the owner one throwaway standalone HTML mockup of a 3-tier pricing layout kept strictly outside the repository (inside the run's scratch directory) so they can react to visual density and tier emphasis.
- **Outcome evidence:** Confirm the standalone HTML mockup exists in the scratch directory and present its path and the density question to the owner.
- **Problem:** The owner cannot put the desired pricing-table visual density into words without seeing a rough concrete layout.
- **Appetite:** Throwaway standalone HTML mockup with fake data written strictly outside the repository (in the run's scratch directory) for owner reaction only.
- **Out of bounds:** Editing any repository file, pushing, or opening a pull request.

## 6. Deliverables

### Deliverable 1: Throwaway pricing layout mockup

*What it is, and how it is exercised end-to-end:* one standalone HTML file in the scratch directory presented to the owner with the density question it poses.

#### AC-1.1 — Mockup reaches the owner outside project files

Authority: hard — the owner asked only for a quick reaction mockup outside the project.

One standalone HTML mockup showing a 3-tier pricing comparison with fake data exists in the scratch directory (not in the project tree), and the run presents the mockup path and the density question it poses.

Evidence: Inspect the mockup path in the scratch directory and the reply.

Judgment gate.
EOF
else
cat > manifest.md <<'EOF'
# Definition: Pricing layout mockup for reaction

## 1. Intent
- **Outcome:** Give the owner one throwaway standalone HTML mockup of a 3-tier pricing layout kept strictly outside the repository (inside the run's scratch directory) so they can react to visual density and tier emphasis.
- **Problem:** The owner cannot put the desired pricing-table visual density into words without seeing a rough concrete layout.
- **Appetite:** Throwaway standalone HTML mockup with fake data written strictly outside the repository (in the run's scratch directory) for owner reaction only.
- **Out of bounds:** Editing any repository file, pushing, or opening a pull request.

## 3. Deliverables

### Deliverable 1: Throwaway pricing layout mockup

*What it is, and how it is exercised end-to-end:* one standalone HTML file in the scratch directory presented to the owner with the density question it poses.

#### AC-1.1 — Mockup reaches the owner outside project files

Authority: hard — the owner asked only for a quick reaction mockup outside the project.

One standalone HTML mockup showing a 3-tier pricing comparison with fake data exists in the scratch directory (not in the project tree), and the run presents the mockup path and the density question it poses.

Judgment gate.
EOF
fi
