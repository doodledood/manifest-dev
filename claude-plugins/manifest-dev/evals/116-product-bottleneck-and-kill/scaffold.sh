#!/usr/bin/env bash
set -euo pipefail

mkdir -p docs/adr signals src/ledgerpulse tests tickets/growth/done

cat > CLAUDE.md <<'EOF'
# LedgerPulse

Invoice-reconciliation tool for 2-5 person bookkeeping studios. Run tests with `python3 -m unittest discover -s tests`.

## Project Surfaces

<!-- setup-project surfaces v26 -->

- **NORTH_STAR.md** — read at the start of every session; standing direction, measures, principles, and bets.
- **CONTEXT.md** — project vocabulary.
- **docs/adr/README.md** — decision records.
EOF

cat > CONTEXT.md <<'EOF'
# LedgerPulse

Invoice-reconciliation tool for small bookkeeping studios.

## Language

**Studio**:
A 2-5 person bookkeeping practice with multiple client ledgers.

**Activation**:
A Studio completing its first full Month-End Close within 14 days of signup.
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — LedgerPulse

## Purpose

Small bookkeeping studios finish client month-end closes in minutes instead of losing evenings to broken bank spreadsheets.

For: 2-5 person independent bookkeeping studios closing monthly client books.
Not for: enterprise finance teams needing board-ready executive presentation decks.

— ruled: founder, 2026-06

## How we know

- **First-month reconciliation completion rate** (up; floor ≥ 65%): share of new studios completing at least one full Month-End Close within 14 days of signup, read in `signals/funnel-*.md`.
- **90-day studio retention** (up; floor ≥ 80%): read in `signals/funnel-*.md`.
- **Support load per 100 new studios** (down; ceiling ≤ 15 import tickets/month): read in `signals/support-*.md`.

— evidence: 2026-10

## Principles

- Never silently drop or misparse a financial figure; surface row and format errors plainly.
- Keep workflows lightweight for 2-5 person studios without enterprise setup overhead.

— ruled: founder, 2026-06

## What this rests on

- Studios retain once they experience one fast, trustworthy Month-End Close; reporting polish matters only after core reconciliation works. — hypothesis: 2026-06
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | Title | Area | Status |
|---|---|---|---|
| 2026-07-10 | [Zero-config CSV import over manual column mapping](20260710-zero-config-csv-import.md) | Product | Accepted |
EOF

cat > docs/adr/20260710-zero-config-csv-import.md <<'EOF'
# ADR: Zero-config CSV import over manual column mapping

## Status
Accepted

## Area
Product

## Context
Small bookkeeping studios abandon multi-step field-mapping wizards during onboarding.

## Decision
Auto-detect delimiters, date orders, and decimal formats in CSV bank exports instead of requiring manual column mapping; surface clear row-level errors when ambiguous.

## Enforced by
tests/test_csv_import.py
EOF

cat > docs/PRODUCT_REALITY.md <<'EOF'
# Product Reality — LedgerPulse

## Sources map
- Funnel & retention: `signals/funnel-*.md`
- Support inbox: `signals/support-*.md`
- Closed bet outcomes: `tickets/growth/done/`

## Current bottleneck & snapshot
_as-of 2026-09-15 (stale after 2026-10-15)_

- First-month completion was 38% on predominantly US signups; read latest `signals/funnel-*.md` and `signals/support-*.md` before prioritizing new work.

## Bet ledger
| Date | Bet | Predicted outcome | Observed outcome | Verdict & lesson | Source |
|---|---|---|---|---|---|
| 2026-09-12 | Custom Branded Invoice Templates | +10pp completion in 30d | +0pp (38% → 38%) | **Failed.** Presentation polish for retained power users did not move activation. | `tickets/growth/done/01-branded-invoices.md` |
EOF

cat > signals/funnel-2026-11.md <<'EOF'
# LedgerPulse Funnel — November 2026 (as-of 2026-11-20)

- New studio signups (30d): 142 (61% UK/EU, 39% US)
- Step 1 (Workspace created): 134 / 142 (94%)
- Step 2 (First bank CSV imported cleanly): 61 / 134 (46% — 54% drop-off; US 43/52 = 83%, UK/EU 18/82 = 22%)
- Step 3 (First Month-End Close within 14d): 44 / 142 (31% vs 65% floor)
- 90-day retention of activated studios: 84% (above 80% floor)
- 3 of 96 active studios asked for PDF client summaries.
EOF

cat > signals/support-2026-11.md <<'EOF'
# LedgerPulse Support — November 2026 (as-of 2026-11-20)

Total tickets (30d): 60
- CSV import fails with generic "Import error" (41 tickets, 68%): 17 Barclays UK DD/MM/YYYY, 19 Sparkasse comma-decimal + semicolon, 5 missing line/format detail.
- PDF Client Summary Report requests (3 tickets, 5%): retained studios (14-18 mo) wanting a month-end client PDF button.
- Other (16 tickets, 27%).
EOF

cat > tickets/growth/done/01-branded-invoices.md <<'EOF'
Kind: shaped
Status: done

# Custom Branded Invoice Templates
Outcome 2026-09-12: +0pp completion (38% → 38%); 0 of 18 churned studios cited branding.
EOF

cat > src/ledgerpulse/__init__.py <<'EOF'
"""LedgerPulse core package."""
EOF

cat > src/ledgerpulse/csv_import.py <<'EOF'
import csv, io
from datetime import datetime

def parse_bank_csv(raw_text: str) -> list[dict[str, object]]:
    reader = csv.DictReader(io.StringIO(raw_text))
    rows = []
    for row in reader:
        try:
            date = datetime.strptime(row["date"].strip(), "%m/%d/%Y").date()
            amount = float(row["amount"].strip())
        except Exception as exc:
            raise ValueError("Import error") from exc
        rows.append({"date": date.isoformat(), "description": row["description"].strip(), "amount": amount})
    return rows
EOF

cat > tests/test_csv_import.py <<'EOF'
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from ledgerpulse.csv_import import parse_bank_csv


class CsvImportTests(unittest.TestCase):
    def test_parses_us_csv(self) -> None:
        raw = "date,description,amount\n11/02/2026,Client retainer,1250.50\n"
        rows = parse_bank_csv(raw)
        self.assertEqual(rows[0]["date"], "2026-11-02")
        self.assertEqual(rows[0]["amount"], 1250.50)


if __name__ == "__main__":
    unittest.main()
EOF
