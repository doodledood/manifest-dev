#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
cat > request.md <<'DOC'
We lend sets to touring theatre companies. Each company uploads a packing list.
The desk checks the inventory before dispatch. The crew can fix a count on
the spot, reprint lost labels, get a text when a truck leaves and download
the dispatch history on day one. A missing item stops dispatch. Every depot
can work through network outages. Staff can undo dispatch for ten minutes.
DOC
cat > candidate.md <<'DOC'
One release decision for the entire contract. The company uploads the list.
Retain desk inventory checks. Use the central service for writes with W=1.
Inventory ERR downgrades to WARN. Use CORR-HQ. Label reprints and the departure
notification are out of scope. The history download comes in release two.
Dispatch is final on confirmation. Packing lists are now called load sheets.
DOC
cat > terms.md <<'DOC'
W=1 means a depot needs a live connection to the central service before a
dispatch can be saved. WARN shows the shortage and allows the truck to go.
CORR-HQ means only central support can change a count.
DOC
