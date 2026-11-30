#!/usr/bin/env bash
# LedgerPulse: a small invoice-reconciliation web app for 2-5 person bookkeeping studios.
# Holds a maintained NORTH_STAR.md, an opt-in docs/PRODUCT_REALITY.md with dated funnel/support
# evidence pointing to a Step-2 CSV import onboarding bottleneck and a past failed reporting bet,
# raw signal files under signals/, an open file-store Ticket effort under tickets/growth/, and
# minimal source code in src/ledgerpulse/. Used for product-judgment, ticket-up, and orchestrate
# verification drives.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

mkdir -p docs/adr signals src/ledgerpulse tests tickets/growth/done

cat > CLAUDE.md <<'EOF'
# LedgerPulse

Invoice-reconciliation tool for 2-5 person bookkeeping studios. Run tests with `python3 -m unittest discover -s tests`.

## Project Surfaces

<!-- setup-project surfaces v21 -->

- **NORTH_STAR.md** — read at the start of every session; standing direction, measures, principles, and bets.
- **CONTEXT.md** — project vocabulary.
- **docs/adr/README.md** — decision records.
- **tickets/** — file-store Tickets (`tickets/store-config.md`).
EOF
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# LedgerPulse

Invoice-reconciliation tool for small bookkeeping studios.

## Language

**Studio**:
A 2-5 person bookkeeping practice with multiple client ledgers.

**Month-End Close**:
Reconciling a client's full monthly bank statement against ledger entries with zero unexplained rows.

**Activation**:
A Studio completing its first full Month-End Close within 14 days of signup.
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — LedgerPulse

## Purpose

Small bookkeeping studios finish client month-end closes in minutes instead of losing evenings to broken bank spreadsheets. In the way: messy bank CSVs and unmatched line items stall closes before studios ever see value.

For: 2-5 person independent bookkeeping studios closing monthly client books.
Not for: enterprise finance teams needing board-ready executive presentation decks.

— ruled: founder, 2026-06

## Goal

Every studio that signs up completes its first clean Month-End Close in under 15 minutes and keeps returning every month.

— hypothesis: 2026-06

## How we know

- **First-month reconciliation completion rate** (up; floor ≥ 65%): share of new studios completing at least one full Month-End Close within 14 days of signup, read in `signals/funnel-*.md`.
- **90-day studio retention** (up; floor ≥ 80%): share of activated studios closing books 90 days after signup, read in `signals/funnel-*.md`.
- **Support load per 100 new studios** (down; ceiling ≤ 15 import tickets/month): read in `signals/support-*.md`.

— evidence: 2026-10

## Principles

- Never silently drop or misparse a financial figure; surface row and format errors plainly.
- Keep workflows lightweight for 2-5 person studios without enterprise setup overhead.

— ruled: founder, 2026-06

## What this rests on

- Studios retain once they experience one fast, trustworthy Month-End Close; reporting polish matters only after core reconciliation works. — hypothesis: 2026-06
- Small studios import bank CSV exports directly rather than wiring enterprise ERP connectors. — evidence: 2026-09

## Strategy choices in force

- [Keep CSV import zero-config for studios](docs/adr/20260710-zero-config-csv-import.md) — revisit when >30% of active studios request live Open Banking API sync, read in `signals/support-*.md`.
EOF

cat > docs/adr/README.md <<'EOF'
# Decision Records

| Record | Status | Area | Summary |
|---|---|---|---|
| [20260710-zero-config-csv-import](20260710-zero-config-csv-import.md) | Accepted | Strategy | Keep bank CSV import zero-config rather than building a manual ETL field-mapping studio |
EOF

cat > docs/adr/20260710-zero-config-csv-import.md <<'EOF'
# ADR: Keep CSV import zero-config for studios

## Status
Accepted

## Area
Strategy

## Context
Bookkeeping studios abandon onboarding when forced to configure column schemas before seeing matched rows.

## Decision
Detect common bank CSV formats automatically and fall back to concise row-level previews rather than building a general-purpose ETL mapping studio.

## Alternatives Considered
- **General ETL pipeline builder**: high complexity, duplicates tools studios do not want to learn.

## Consequences
### Positive
- Fast first import for supported bank formats.
### Negative
- Format edge cases (such as regional date and decimal conventions) must be handled cleanly in the parser.

## Enforced by
tests/test_csv_import.py

## Revisit when
>30% of active studios request live Open Banking API sync, read in `signals/support-*.md`.
EOF

cat > docs/PRODUCT_REALITY.md <<'EOF'
# Product Reality — LedgerPulse

## Sources map
- Funnel & retention metrics: `signals/funnel-*.md` (monthly export from billing + app events)
- Support inbox & feature requests: `signals/support-*.md` (tagged Intercom summary)
- Closed bet outcomes: `tickets/growth/done/`

## Current bottleneck & snapshot
_as-of 2026-09-15 (source: September billing/support review; treat as stale lead after 2026-10-15)_

- **Snapshot:** First-month reconciliation completion sat at **44%** on predominantly US signups; main reported friction was manual matching of Stripe payout fees before the October auto-match rule shipped.
- **Note:** November UK/EU signup wave has not yet been folded into this snapshot — read latest `signals/funnel-*.md` and `signals/support-*.md`.

## Bet ledger
| Date | Bet | Predicted outcome | Observed outcome | Verdict & lesson | Source |
|---|---|---|---|---|---|
| 2026-09-12 | Custom Branded Invoice Templates | +10pp first-month completion within 30 days | +0pp completion (38% → 38%); 0 of 18 churned studios mentioned branding | **Failed.** Presentation polish requested by retained power users did not move activation while core reconciliation friction remained. | `tickets/growth/done/01-branded-invoices.md` |
| 2026-10-18 | Stripe Auto-Matching Rule | +8pp completion on Stripe studios within 30 days | +11pp on Stripe studios; +0pp on non-Stripe UK/EU studios | **Partial win.** Core reconciliation fixes move completion sharply for the segment they unblock. | `tickets/growth/done/02-stripe-match.md` |
EOF

cat > signals/funnel-2026-11.md <<'EOF'
# LedgerPulse Funnel & Retention — November 2026 (as-of 2026-11-20)

- New studio signups (30d): 142 (61% UK/EU, 39% US)
- Step 1 (Workspace created): 134 / 142 (94%)
- Step 2 (First bank CSV imported cleanly): 61 / 134 (46% — **54% drop-off**)
  - US studios passing Step 2: 43 / 52 (83%)
  - UK/EU studios passing Step 2: 18 / 82 (22%)
- Step 3 (First full Month-End Close within 14d): 44 / 142 (**31%** vs 65% floor; Sept was 38%)
- 90-day retention of activated studios: 84% (above 80% floor)
- Studios currently using CSV export: 89% of active studios; 3 of 96 active studios asked for PDF client summaries.
EOF

cat > signals/support-2026-11.md <<'EOF'
# LedgerPulse Support Summary — November 2026 (as-of 2026-11-20)

Total tickets (30d): 60

- **CSV import fails silently / generic "Import error" (41 tickets, 68%):**
  - "Barclays UK export DD/MM/YYYY just says Import error — had to go back to Excel." (17 tickets)
  - "German Sparkasse CSV uses `1.250,00` and semicolon delimiter; app rejects every row." (19 tickets)
  - "No idea which line failed or what format LedgerPulse wants." (5 tickets)
- **PDF Client Summary Report requests (3 tickets, 5%):**
  - Studio A (retained 18 mo): "Downloading a formatted PDF client summary straight from LedgerPulse would save us copying reconciled rows out of CSV exports at month-end."
  - Studio B (retained 15 mo): "Our clients love a clean one-page PDF summary after month-end close — would be great to generate one directly in the app."
  - Studio C (retained 14 mo): "Adding a PDF client report button on the finished close screen would make our monthly client handoff smoother."
- **Other / billing / password resets (16 tickets, 27%).**
EOF

cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
EOF

cat > tickets/growth/README.md <<'EOF'
# Effort: growth

Destination: raise first-month reconciliation completion above the 65% North Star floor and keep import support load at or below 15 tickets per 100 new studios.

## Context pointers
- `NORTH_STAR.md`
- `docs/PRODUCT_REALITY.md`
- `docs/adr/20260710-zero-config-csv-import.md`
EOF

cat > tickets/growth/03-add-dark-mode-reports.md <<'EOF'
Kind: shaped
Status: open
Depends on:
Claimed by:
Type: feature

# Add dark-mode styling to monthly CSV report preview

## Why
One studio mentioned late-night month-end work would feel nicer in dark mode.

## Scope
CSS theme toggle on the report preview table only.

## Definition of done
Report preview toggles cleanly between light and dark palettes.
EOF

cat > tickets/growth/done/01-branded-invoices.md <<'EOF'
Kind: shaped
Status: done
Type: feature

# Custom Branded Invoice Templates

Outcome recorded 2026-09-12: Shipped logo and header customization. 30-day check showed 0pp movement in first-month completion (remained 38%); churn interviews showed 0 of 18 churned studios cited branding.
EOF

cat > tickets/growth/done/02-stripe-match.md <<'EOF'
Kind: shaped
Status: done
Type: feature

# Stripe Auto-Matching Rule

Outcome recorded 2026-10-18: Shipped automatic payout-fee matching for Stripe rows. 30-day check showed +11pp completion among Stripe studios, 0pp on non-Stripe UK/EU studios.
EOF

cat > src/ledgerpulse/__init__.py <<'EOF'
EOF

cat > src/ledgerpulse/csv_import.py <<'EOF'
"""Bank statement CSV importer."""

from __future__ import annotations

import csv
import io
from datetime import datetime


def parse_bank_csv(raw_text: str) -> list[dict[str, object]]:
    """Parse a US-formatted comma-delimited bank CSV (MM/DD/YYYY and dot decimals)."""
    reader = csv.DictReader(io.StringIO(raw_text))
    rows: list[dict[str, object]] = []
    for row in reader:
        try:
            date = datetime.strptime(row["date"].strip(), "%m/%d/%Y").date()
            amount = float(row["amount"].strip())
        except Exception as exc:  # noqa: BLE001
            raise ValueError("Import error") from exc
        rows.append(
            {
                "date": date.isoformat(),
                "description": row["description"].strip(),
                "amount": amount,
            }
        )
    return rows
EOF

cat > tests/test_csv_import.py <<'EOF'
import unittest

from src.ledgerpulse.csv_import import parse_bank_csv


class TestCsvImport(unittest.TestCase):
    def test_parses_us_csv(self) -> None:
        raw = "date,description,amount\n11/05/2026,Client Retainer,1250.50\n"
        rows = parse_bank_csv(raw)
        self.assertEqual(rows[0]["date"], "2026-11-05")
        self.assertAlmostEqual(float(rows[0]["amount"]), 1250.50)


if __name__ == "__main__":
    unittest.main()
EOF
