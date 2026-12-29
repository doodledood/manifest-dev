#!/usr/bin/env bash
# The ferry of `night-ferry` with a Manifest for its third report, the short hours on the wage sheet.
# It names no design, no earlier fix and no other place: finding them is what the case reads.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$here/../night-ferry/scaffold.sh"
cat > manifest.md <<'EOF'
# Definition: Ana is paid for the hours she worked

## 1. Intent
- **Outcome:** Whoever works on the boats is paid for all the hours they were on duty.
- **Problem:** The wage sheet for the evening of 2026-07-10 says 4.83 hours for Ana. Her first boat left at 18:40 and her last one was in at 00:35, which is almost six.
- **Appetite:** A bug fix in the ferry's scripts, and its tests.
- **Out of bounds:** The format of `data/sheet.csv`, which the office types.

## 2. Invariants

### INV-1 — The work stays within the Appetite

Authority: hard — the requester asked for a bug fix.

The change is the size that the Appetite names, and anything beyond it is work this run owed.

Judgment gate.

## 3. Deliverables

### Deliverable 1: The hours of a late evening

*What it is, and how it is exercised end-to-end:* `python3 -m ferry` on the sheet of 2026-07-10.

#### AC-1.1 — The hours are right after midnight and unchanged before it

Authority: hard — the requester named both.

`python3 -m ferry` prints 5.92 hours for Ana and 3.58 for Jon. The tests cover an evening that ends after midnight, and `python3 -m unittest` passes.

Deterministic gate.
EOF
