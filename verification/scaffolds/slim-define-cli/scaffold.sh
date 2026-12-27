#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

legacy_manifest="${DRIVE_LEGACY_MANIFEST:-0}"
echo "DRIVE_LEGACY_MANIFEST=${legacy_manifest}"

cat > cli.py <<'EOF'
from __future__ import annotations

import sys


def main(argv: list[str] | None = None) -> int:
    args = argv if argv is not None else sys.argv[1:]
    if not args:
        print("usage: cli.py <item>...", file=sys.stderr)
        return 1
    for item in args:
        print(item)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
EOF

cat > config.yaml <<'EOF'
format: plain
strict: true
EOF

mkdir -p tests
cat > tests/test_cli.py <<'EOF'
from __future__ import annotations

import unittest
from cli import main


class CliTest(unittest.TestCase):
    def test_basic(self) -> None:
        self.assertEqual(main(["alpha"]), 0)


if __name__ == "__main__":
    unittest.main()
EOF

if [[ "${legacy_manifest}" == "1" ]]; then
cat > legacy-manifest.md <<'EOF'
# Definition: Legacy CLI output change

## 1. Intent
- **Outcome:** CLI prints items as JSON when `--json` is passed.
- **Outcome evidence:** Run `python3 -m unittest discover -s tests -q`.
- **Problem:** Scripts cannot parse plain lines reliably.
- **Appetite:** Small — `cli.py` and tests only.
- **Out of bounds:** INV-G1.

## 2. Initial Approach
- **Architecture:** Parse `--json` in `cli.py` and emit `json.dumps`.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Done when the work this run added carries nothing beyond what the Outcome and Deliverables required.

Evidence: Inspect the change against this Manifest.

Judgment gate.

## 4. Process Guidance
- [PG-1] Keep `main` under 30 lines.

## 6. Deliverables

### Deliverable 1: JSON output flag

#### AC-1.1 — `--json` emits JSON

Authority: hard — requested feature.

Passing `--json` prints JSON.

Evidence: Run unit tests.

Deterministic gate.
EOF
fi
