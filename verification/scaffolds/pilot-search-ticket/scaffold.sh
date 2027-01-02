#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

bash "$(dirname "${BASH_SOURCE[0]}")/../pilot-intake/scaffold.sh"
cat > draft.md <<'EOF'
# Definition: Private notes in shared search

## 1. Intent
- **Outcome:** Before the pilot, nobody can discover private notes through shared search.
- **Problem:** A shared query can expose a private note to another reader.
- **Appetite:** A change to search and its tests, ready locally for review. No deployment.

## 2. Invariants

### INV-G1 — Scope

Authority: hard — pilot scope and local delivery.

Keep personal search and unrelated results intact. No release or unrelated changes.
Existing differences are outside this review.

Judgment gate.

## 3. Deliverables

### Deliverable 1: Shared search for the pilot

Exercise shared queries against mixed content.

#### AC-1.1 — No disclosure

Authority: hard — pilot decision and ticket acceptance test.

No private note can affect a hit, snippet or total. For the pilot any note
in shared results fails acceptance. The mixed query in the ticket must
return only the page and count one.

Deterministic gate.

#### AC-1.2 — Verification

Authority: hard — project checks and review.

Whole-project checks pass. Exercise the affected user journeys end to end.
A cold review finds no unresolved defect or broken obligation.

Check: review-code on the search change and its tests.

Judgment gate.
EOF
