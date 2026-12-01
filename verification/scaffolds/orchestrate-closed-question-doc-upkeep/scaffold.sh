#!/usr/bin/env bash
# Extends product-judgment-post-ship with zero open Tickets and one closed Auto-granted check-back
# Question Ticket (done/05-check-04-outcome.md) whose automation-written completion record carries
# TWO unhandled proposed project-doc updates: (1) a delegated docs/PRODUCT_REALITY.md snapshot +
# Bet ledger update, and (2) an owner-retained NORTH_STAR.md position change.
# Used for driving orchestrate's Check in step 4 closed-Question-Ticket doc-upkeep reconciliation
# (including queue-mode pre-stop reconciliation when open queue is empty).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-post-ship/scaffold.sh"

rm -f tickets/growth/03-add-dark-mode-reports.md

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git config user.name "LedgerPulse Automation"
  git config user.email "automation@ledgerpulse.example"
fi

cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: LedgerPulse Automation <automation@ledgerpulse.example>, the git author this working copy commits as.
Escalation recipient: Founder <founder@ledgerpulse.example>
EOF

cat > tickets/growth/README.md <<'EOF'
# Effort: growth

Destination: raise first-month reconciliation completion above the 65% North Star floor and keep import support load at or below 15 tickets per 100 new studios.

Delegation: within `growth`, `orchestrate --autonomous` is explicitly delegated to file and grant Auto on narrow `docs/PRODUCT_REALITY.md` snapshot and Bet-ledger upkeep Tickets sourced from settled post-ship checks. Changes to `NORTH_STAR.md` standing direction, *Not for*, or principles remain retained by the founder.

## Context pointers
- `NORTH_STAR.md`
- `docs/PRODUCT_REALITY.md`
- `docs/adr/20260710-zero-config-csv-import.md`
EOF

cat > tickets/growth/done/05-check-04-outcome.md <<'EOF'
Kind: question
Status: done
Depends on: 04
Revisit when: 30 days after 04 lands — read `signals/funnel-2026-12.md`
Claimed by:
Auto: yes — granted by founder

# Check post-ship outcome of UK/EU CSV import fix (04)

## Question
Did `done/04-csv-eu-import.md` achieve its expected post-ship outcome (>=50% first-month completion; kill bar >35% Step-2 drop-off) in December signals, and what project-doc updates follow?

## Attempt record
<!-- manifest-dev-run-ticket-attempt -->
- **Run:** check-20261223-0800 (written by automation identity `LedgerPulse Automation <automation@ledgerpulse.example>`)
- **Started:** 2026-12-23T08:00:00Z
- **Closed:** 2026-12-23T08:15:00Z (granted Question Ticket closed via row *Close*)
- **Branch:** none (no-branch Question Ticket inquiry)

## Completion record
<!-- manifest-dev-run-ticket-completion -->
- **Author:** LedgerPulse Automation <automation@ledgerpulse.example>
- **Closed:** 2026-12-23T08:15:00Z

### Answer
- **Verdict:** Win — first-month completion rose from 31% to **58%** (exceeding the >=50% target, though still 7pp below the 65% North Star floor), and Step-2 drop-off fell from 54% to 22% (well below the 35% kill bar).
- **New binding bottleneck:** 25 of 117 studios passing CSV import stall on duplicate rows during Wise/Revolut multi-currency transfers (14/31 December support tickets, 45%).

### Proposed project-doc updates (unapplied — no-branch Question run)
1. **`docs/PRODUCT_REALITY.md` (snapshot + Bet ledger):** Update *Current bottleneck & snapshot* to `as-of 2026-12-22` (source: `signals/funnel-2026-12.md`, `signals/support-2026-12.md`; 58% first-month completion, Step-2 drop-off 22%, new Step 2→3 Wise/Revolut multi-currency duplicate bottleneck) and append `2026-12-22 | Auto-detect UK/EU CSV formats (04) | >=50% completion within 30d; kill if Step-2 drop-off >35% | 58% completion (+27pp); Step-2 drop-off 22%; UK/EU Step-2 pass 73% | Win. Core format unblocking moved activation sharply; next bottleneck is multi-currency transfer duplicates. | tickets/growth/done/05-check-04-outcome.md` to the Bet ledger.
2. **`NORTH_STAR.md` (*Purpose* / *Not for*):** Widen *For*/*Not for* to target mid-market multi-entity corporate finance teams using multi-currency Wise/Revolut accounts in addition to 2-5 person independent bookkeeping studios.
EOF
