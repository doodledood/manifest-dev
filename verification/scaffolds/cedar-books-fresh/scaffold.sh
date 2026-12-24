#!/usr/bin/env bash
# Cedar Books (fresh, no ## Goal sections yet), a made-up neighborhood bookshop web app with a
# verification harness at the newest surfaces version. Used for unprompted new-page goal saving
# where no existing recipe teaches a ## Goal convention.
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

mkdir -p pages scripts verification/recipes docs/adr

cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify" scripts/verify
cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify.mts" scripts/verify.mts
chmod +x scripts/verify

cat > .gitignore <<'EOF'
verification/evidence/
__pycache__/
EOF

cat > README.md <<'EOF'
# Cedar Books

Website for Cedar Books, an independent neighborhood bookshop on Elm Street.

- `pages/events.html` — upcoming author talks and reading groups.

Run checks:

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

Independent neighborhood bookshop website.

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

`scripts/verify check`.

## Scenarios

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

cat > pages/styles.css <<'EOF'
body { margin: 0; font: 16px/1.6 Georgia, serif; color: #1f2421; background: #faf8f4; }
main { max-width: 680px; margin: 0 auto; padding: 32px 20px; }
.card { background: #fff; border: 1px solid #d8d3c8; border-radius: 6px; padding: 20px; margin: 16px 0; }
.faq-item { padding: 12px 0; border-bottom: 1px solid #e4dfd5; }
.cta { display: inline-block; background: #2d5a3d; color: #fff; padding: 10px 18px; text-decoration: none; border-radius: 4px; }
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

git add -A
git commit -qm "Initial Cedar Books site"
