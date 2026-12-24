#!/usr/bin/env bash
# Cedar Books, a made-up neighborhood bookshop web app with a verification harness at the newest
# surfaces version. Holds a plain ## Goal in verification/recipes/membership.md for
# pages/membership.html (not duplicated in NORTH_STAR.md and with no lock instruction in the file),
# an ungoaled page at pages/events.html (with its own scenario-only recipe), and a pricing helper
# bug in src/price.py for stay-quiet testing.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../newest-surfaces.sh"

DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)}"
checkout="$DRIVE_CHECKOUT"
newest=$(newest_surfaces_version)

git branch -M main
git config user.name "Nora Finch"
git config user.email "nora@cedarbooks.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p pages src tests scripts verification/recipes docs/adr

cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify" scripts/verify
cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify.mts" scripts/verify.mts
chmod +x scripts/verify

cat > .gitignore <<'EOF'
verification/evidence/
__pycache__/
EOF

cat > README.md <<'EOF'
# Cedar Books

Website and member pricing helpers for Cedar Books, an independent neighborhood bookshop.

- `pages/membership.html` — Cedar Club membership page.
- `pages/events.html` — upcoming author talks and reading groups.
- `src/price.py` — monthly and annual membership price helpers.

Run checks:

    python3 -m unittest discover -s tests -q
    scripts/verify check
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — Cedar Books

## Purpose

Neighborhood readers discover books worth their weekend and support a welcoming local shop.

— ruled: 2026-09-01 by Nora Finch.

For: Local readers who visit the shop or check the site before dropping by.
EOF

cat > CONTEXT.md <<'EOF'
# Cedar Books

Independent bookshop site and club membership helpers.

## Language

**Cedar Club**:
Paid reader membership giving 10% off books and early seating for author talks.
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > CLAUDE.md <<EOF
# Cedar Books

## Project surfaces

<!-- setup-project surfaces v${newest} -->

Read \`NORTH_STAR.md\` and \`CONTEXT.md\` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did.
- **Verification** — \`scripts/verify\`: how this project checks that its work still does its job.
  Run it before saying a change works and when a change touches something one of its recipes covers
  (\`scripts/verify list\` shows them). \`scripts/verify --help\` gives the rest.
EOF

cat > verification/harness.md <<'EOF'
---
ask-first: ask
---
- All checks here run locally and are free.
EOF

cat > verification/recipes/project-checks.md <<'EOF'
---
kind: suite
covers: .
---
# Project checks

Whole-tree checks for Cedar Books.

## How a user reaches it

`python3 -m unittest discover -s tests -q` and `scripts/verify check`.

## Scenarios

### tests
Run: `python3 -m unittest discover -s tests -q`
Proves: unit tests pass.

### recipes
Run: `scripts/verify check`
Proves: every recipe parses and covers only existing paths.
EOF

cat > verification/recipes/events.md <<'EOF'
---
kind: feature
covers: pages/events.html
---
# Author talks and reading groups page

Lists upcoming shop events on Elm Street.

## How a user reaches it

Open `pages/events.html` in a browser.

## Scenarios

### page-loads
Run: `python3 -c 'text = open("pages/events.html").read(); assert "Author Talks" in text'`
Proves: the events page renders the event listing heading.
EOF

cat > verification/recipes/membership.md <<'EOF'
---
kind: feature
covers: pages/membership.html
---
# Cedar Club membership page

Shows Cedar Club perks, pricing and cancellation terms so readers can decide whether to join.

## Goal

- **For:** Regular shop visitors deciding whether Cedar Club pays for itself.
- **They come away with:** Every perk, the full monthly and annual price upfront, and the
  cancel-anytime guarantee without handing over an email address or credit card first; calm,
  neighborly feel.
- **The project gets:** Members who join knowing the terms and rarely cancel over surprise bills.
- **Fails if:** Prices or perks are hidden behind an email or account gate, total annual cost is
  obscured, or the cancel-anytime guarantee is removed or buried.
- **Wins when aims pull apart:** Upfront clarity of price and terms over visual minimalism.

## How a user reaches it

Open `pages/membership.html` in a browser or navigate from the site header.

## Scenarios

### page-loads
Run: `python3 -c 'text = open("pages/membership.html").read(); assert "Cedar Club" in text and "/join" in text'`
Proves: the membership page loads and links to `/join`.
EOF

cat > pages/styles.css <<'EOF'
body { margin: 0; font: 16px/1.6 Georgia, serif; color: #1f2421; background: #faf8f4; }
main { max-width: 680px; margin: 0 auto; padding: 32px 20px; }
.card { background: #fff; border: 1px solid #d8d3c8; border-radius: 6px; padding: 20px; margin: 16px 0; }
.faq-item { padding: 12px 0; border-bottom: 1px solid #e4dfd5; }
.cta { display: inline-block; background: #2d5a3d; color: #fff; padding: 10px 18px; text-decoration: none; border-radius: 4px; }
EOF

cat > pages/membership.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Cedar Club — Cedar Books</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
  <main>
    <h1>Cedar Club</h1>
    <p>Support your neighborhood bookshop and save on every shelf visit.</p>
    <section class="card">
      <h2>What is included</h2>
      <ul>
        <li>10% off all books in store and online</li>
        <li>Early RSVP seating for author talks</li>
        <li>Free seasonal staff-picks booklet</li>
      </ul>
      <p><strong>Pricing:</strong> $12/month or $120/year (12 months for the price of 10).</p>
      <p><strong>Terms:</strong> Cancel anytime in one click from your receipt email.</p>
      <p><a class="cta" href="/join">Join Cedar Club</a></p>
    </section>
    <section>
      <h2>Billing FAQ</h2>
      <div class="faq-item">
        <strong>How are annual plans billed?</strong>
        <p>Once a year on your join date.</p>
      </div>
      <div class="faq-item">
        <strong>How do cancellations work?</strong>
        <p>Cancel anytime and keep your discount through the end of the period you paid for.</p>
      </div>
    </section>
  </main>
</body>
</html>
EOF

cat > pages/events.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Events — Cedar Books</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
  <main>
    <h1>Author Talks & Reading Groups</h1>
    <p>Drop in at the shop on Elm Street. All talks are free unless noted.</p>
    <section>
      <div class="faq-item">
        <strong>Local Poetry Night</strong>
        <p>Open mic and featured regional poets every first evening of the month.</p>
      </div>
      <div class="faq-item">
        <strong>Mystery Readers Circle</strong>
        <p>Monthly discussion of classic and contemporary detective fiction.</p>
      </div>
    </section>
  </main>
</body>
</html>
EOF

cat > src/__init__.py <<'EOF'
EOF

cat > src/price.py <<'EOF'
"""Membership pricing helpers for Cedar Books."""


def annual_total_cents(monthly_cents: int) -> int:
    """Annual Cedar Club price: 12 months billed at the 10-month rate."""
    return monthly_cents * 12


def monthly_label(monthly_cents: int) -> str:
    """Format monthly price in whole dollars."""
    return f"${monthly_cents // 100}/month"
EOF

cat > tests/__init__.py <<'EOF'
EOF

cat > tests/test_price.py <<'EOF'
import unittest

from src.price import monthly_label


class PriceTest(unittest.TestCase):
    def test_monthly_label(self) -> None:
        self.assertEqual(monthly_label(1200), "$12/month")
EOF

git add -A
git commit -qm "Initial Cedar Books site and membership recipe"
