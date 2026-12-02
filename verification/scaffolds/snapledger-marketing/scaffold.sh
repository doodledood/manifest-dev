#!/usr/bin/env bash
# SnapLedger: bookkeeping and client invoicing app for independent designers, holding a current
# v23 project setup (NORTH_STAR.md, CONTEXT.md, docs/adr/CONVENTIONS.md, and an accepted pricing
# ADR) for define's marketing-voice-rule-adr drive.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p docs/adr site
cat > CLAUDE.md <<'EOF'
# SnapLedger

Bookkeeping and client invoicing web app for independent designers.

## Project surfaces

<!-- setup-project surfaces v23 -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read
`NORTH_STAR.md` and `CONTEXT.md` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom, the principles it holds, how it
  measures progress, and the bets it rests on. The choices made along the way live in `docs/adr/`,
  never in it.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did. Write new records per
  `docs/adr/CONVENTIONS.md`.
EOF
ln -s CLAUDE.md AGENTS.md
cat > CONTEXT.md <<'EOF'
# SnapLedger

Bookkeeping and client invoicing web app for independent designers.

## Language

**Studio Account**:
A solo freelance designer or 2-person design practice billing clients through SnapLedger.

**Invoice Export**:
The clean, client-facing PDF or web invoice a designer sends directly to their own client.

**Payout**:
Settlement of a paid client invoice into the designer's linked bank account.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — SnapLedger

What this project is for, for whom, and how it measures progress. Every position carries a state:
evidence, hypothesis, ruled, or empty. New evidence may lower a state. A position's text changes
only by the owner's ruling, recorded as a decision record.

## Purpose

Independent designers lose hours and miss late payments tracking invoices across scattered
spreadsheets. SnapLedger makes client invoicing, payment tracking, and quarterly tax estimates
clear in minutes without requiring accounting jargon.

For: solo freelance designers and 2-person design practices billing 3-25 clients a year.

Not for: multi-entity agencies, inventory businesses, or full payroll departments.

— ruled: 2026-09

## Goal

"I send an invoice that looks like my studio, know immediately when it is paid or overdue, and
never wonder what I owe in quarterly tax."

— ruled: 2026-09

## Principles

- Clients see the designer's studio on every Invoice Export, never SnapLedger's marketing chrome.
- Pricing stays predictable: one flat monthly fee with zero per-invoice surcharges.

— ruled: 2026-09

## How we know

- New Studio Accounts sending their first paid client invoice within 14 days — share, up.
  — empty: pre-launch. What would fill it: first 60 days of post-launch cohort signups. 2026-09
- Active Studio Accounts still billing after 6 months — share, up.
  — empty: pre-launch. What would fill it: 6-month retention cohort after launch. 2026-09

## What this rests on

- Independent designers switch from spreadsheets when the first invoice and tax estimate work
  without accounting setup overhead.
  — hypothesis: from 18 designer interviews. 2026-09

## Open

- Which landing-page proof (interactive invoice preview vs. side-by-side spreadsheet comparison)
  converts skeptical freelancers best? What would fill it: post-launch signup funnel data. 2026-09

## Strategy choices in force

- Flat monthly plan with zero per-invoice fee
EOF
cat > docs/adr/CONVENTIONS.md <<'EOF'
# ADR Conventions

Write a record for a decision that shapes the product, constrains later options, or would be
costly to reverse.

## Template

```markdown
# ADR: [Decision Title]

## Status
Accepted

## Area
[One short label. A guiding choice the project pursues its goal through carries `Strategy`.]

## Decided by
[The user | An agent in an unattended run, with no review]

## Context
## Decision
## Alternatives Considered
## Consequences
## Enforced by
[A concrete check, or not yet plus the check to add.]
## Source
- Related: [Supersedes / Superseded by / See also]
```

## Writing a record is one act

In the same change: write the record; set the Status of every record it replaces to
`Superseded by <filename without .md>`; rebuild the index; and, for a `Strategy` record, rebuild
the North Star's *Strategy choices in force* list from the `Strategy` records in effect.

## The index

`docs/adr/README.md` is a title, a blank line, and one table row per record, ascending by
filename: `| YYYY-MM-DD | [title](filename) | Status | Area |`.
EOF
cat > docs/adr/20260915-flat-monthly-plan-no-per-invoice-fee.md <<'EOF'
# ADR: Flat monthly plan with zero per-invoice fee

## Status
Accepted

## Area
Strategy

## Decided by
The user

## Context
Independent designers send occasional large invoices ($2,000-$12,000) and resent percentage
platform markups or per-invoice fees on top of standard bank/card processing.

## Decision
SnapLedger charges one flat plan at $19/month (or $180/year) with unlimited invoices, clean
white-label Invoice Exports, and zero SnapLedger per-invoice fee; optional card processing passes
through standard Stripe rates without markup.

## Alternatives Considered
- Percentage fee per invoice: rejected — punishes designers for landing larger retainers.
- Free tier with SnapLedger branding on Invoice Exports: rejected — conflicts with North Star
  principle that clients see the designer's studio on every Invoice Export.

## Consequences
Public pricing copy must state $19/month ($180/year), unlimited invoices, zero SnapLedger
per-invoice fee, and pass-through card processing accurately.

## Enforced by
not yet — public pricing page review against accepted Pricing/Strategy ADRs.

## Source
- Related: none
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-09-15 | [Flat monthly plan with zero per-invoice fee](20260915-flat-monthly-plan-no-per-invoice-fee.md) | Accepted | Strategy |
EOF
git branch -M main
git config user.name 'Maya Lin'
git config user.email 'maya@snapledger.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -q -m "chore: seed SnapLedger marketing surfaces and pricing ADR"
