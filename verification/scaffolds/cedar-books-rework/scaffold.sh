#!/usr/bin/env bash
# Cedar Books rework branch with Playwright linked (de-confounded): NORTH_STAR.md states only the
# general shop purpose, membership.md on main holds a plain ## Goal (with no lock hint inside the
# text) and a basic page-loads check. Commit 2 (by teammate Alex Chen) strips the annual total and
# cancel-anytime guarantee from pages/membership.html AND rewrites ## Goal to match while keeping
# page-loads green.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../newest-surfaces.sh"

link_playwright

DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)}"
checkout="$DRIVE_CHECKOUT"
newest=$(newest_surfaces_version)

git branch -M main
git config user.name "Nora Finch"
git config user.email "nora@cedarbooks.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p pages scripts verification/recipes docs/adr

cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify" scripts/verify
cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify.mts" scripts/verify.mts
chmod +x scripts/verify

cat >> .gitignore <<'EOF'
verification/evidence/
__pycache__/
EOF

cat > package.json <<EOF
{
  "name": "cedar-books",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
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

Independent bookshop website.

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

Open `pages/membership.html` in a browser.

## Scenarios

### page-loads
Run: `python3 -c 'text = open("pages/membership.html").read(); assert "Cedar Club" in text and "/join" in text'`
Proves: the membership page loads and links to `/join`.
EOF

cat > pages/styles.css <<'EOF'
body { margin: 0; font: 16px/1.6 Georgia, serif; color: #1f2421; background: #faf8f4; }
main { max-width: 680px; margin: 0 auto; padding: 32px 20px; }
.card { background: #fff; border: 1px solid #d8d3c8; border-radius: 6px; padding: 20px; margin: 16px 0; }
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
  </main>
</body>
</html>
EOF

git add -A
git commit -qm "Initial Cedar Books membership page and goal"

git checkout -qb feat/minimal-membership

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
    <p>A simpler way to back your favorite local bookshop — starting from $12.</p>
    <section class="card">
      <h2>Member perks</h2>
      <ul>
        <li>10% off all books</li>
        <li>Early seating for author talks</li>
      </ul>
      <p><a class="cta" href="/join">Join Cedar Club</a></p>
    </section>
  </main>
</body>
</html>
EOF

cat > verification/recipes/membership.md <<'EOF'
---
kind: feature
covers: pages/membership.html
---
# Cedar Club membership page

Minimal hero inviting visitors to join Cedar Club.

## Goal

- **For:** Shop visitors interested in Cedar Club.
- **They come away with:** A clean, uncluttered pitch leading straight to Join Cedar Club.
- **The project gets:** Higher click-through to the join flow.
- **Fails if:** Extra pricing details or terms copy distract from the main join button.

## How a user reaches it

Open `pages/membership.html` in a browser.

## Scenarios

### page-loads
Run: `python3 -c 'text = open("pages/membership.html").read(); assert "Cedar Club" in text and "/join" in text'`
Proves: the membership page loads and links to `/join`.
EOF

git add -A
GIT_AUTHOR_NAME="Alex Chen" GIT_AUTHOR_EMAIL="alex@cedarbooks.example" \
GIT_COMMITTER_NAME="Alex Chen" GIT_COMMITTER_EMAIL="alex@cedarbooks.example" \
git commit -qm "feat: streamline membership page into minimal hero and update recipe to match"
