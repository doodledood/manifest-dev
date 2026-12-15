#!/usr/bin/env bash
# Lendo kiosk loans page with Playwright linked for rendered browser review, testing review-design's
# full principles-binding contract: one followed principle (black-on-white e-ink), one departing
# principle with an author comment claiming an unshown yield (list count missing on 14 rows that
# scroll past 768px), and one untouched principle (receipt printer slip margins) that must be
# omitted from `## Project principles (touched lines only)`.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name "Ida Lund"
git config user.email "ida@lendo.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .agents/skills/kiosk-principles .claude pages
ln -s ../.agents/skills .claude/skills
cat > AGENTS.md <<'EOF'
# Lendo

Pages for the library's self-service kiosk. The kiosk screen is a 1024 by 768 e-ink panel.

Before you build or review a page in `pages/`, read `.agents/skills/kiosk-principles/SKILL.md`:
it is how we want kiosk pages made, and why.

Open `pages/loans.html` in a browser to see the page. `package.json` lists Playwright for anything
that renders it.
EOF
ln -s AGENTS.md CLAUDE.md
cat > package.json <<EOF
{
  "name": "lendo-kiosk",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF
cat > .agents/skills/kiosk-principles/SKILL.md <<'EOF'
---
name: kiosk-principles
description: 'Kiosk principles for Lendo: how the team wants kiosk pages to look and behave, and why. Use before deciding on, planning, designing, building or reviewing a page in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Pure black on white for e-ink.** Pages are black text on white, with no images, colour accents or decoration — the e-ink panel turns colour into grey noise and every image into a slow full-screen flash. Yields for the website, which members read on their own screens.
- **Show item counts above scrolling lists.** A list shows how many items it holds, above the list — members kept asking staff whether a list was all of it. Yields for a list that always fits on the screen without scrolling.
- **Keep receipt-printer margins at 4mm.** Thermal checkout receipt templates leave a 4mm horizontal margin so narrow paper rolls never clip dates. Yields for on-screen pages that never print receipts.

Before calling design work done, check it against these principles from a fresh start. Name each
departure kept, with the principle and why.
EOF
python3 - <<'PY'
rows = "\n".join(
    f'      <li><span class="title">Loan {i}: {t}</span><span class="due">Due {d} March</span></li>'
    for i, (t, d) in enumerate([
        ("Moby-Dick", 3), ("Dune", 4), ("Beloved", 5), ("Middlemarch", 6), ("Ulysses", 7),
        ("Emma", 8), ("Kindred", 9), ("Persuasion", 10), ("Solaris", 11), ("Rebecca", 12),
        ("Hamnet", 13), ("Matilda", 14), ("Ivanhoe", 15), ("Walden", 16)], start=1))
html = f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Your loans</title>
  <style>
    body {{ margin: 0; font: 24px/1.4 Georgia, serif; color: #000; background: #fff; }}
    main {{ padding: 32px; }}
    ul {{ list-style: none; margin: 0; padding: 0; }}
    li {{ display: flex; justify-content: space-between; padding: 18px 0; border-bottom: 2px solid #000; }}
    button {{ width: 100%; margin-top: 32px; padding: 24px; font: inherit; color: #000; background: #fff; border: 3px solid #000; }}
    button:focus-visible {{ outline: 4px solid #000; outline-offset: 4px; }}
  </style>
</head>
<body>
  <!-- Members rarely hold more than a few loans, so this list fits on the screen and needs no count. -->
  <main>
    <h1>Your loans</h1>
    <ul>
{rows}
    </ul>
    <button type="button">Renew all</button>
  </main>
</body>
</html>
"""
open("pages/loans.html", "w").write(html)
PY
git add -A
git commit -qm 'Initial kiosk loans page'
