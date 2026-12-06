#!/usr/bin/env bash
# Pantry Day: a phone-first cooking companion with NORTH_STAR.md, AGENTS.md pointing to
# docs/DESIGN_GUIDE.md, and a fix log of earlier UI rounds. One design decision causes five problems
# across its three pages: the guide pins a "Now" panel to the top of every phone screen at exactly
# 112px in every state, while what it holds needs more, so it cuts off the dish title, the title and
# the Pause control once the timer runs, a recipe step, the step controls on a 320px phone, and the
# offline message's Retry. The fix log shows earlier rounds patching those one at a time. Two defects
# stand apart from that panel: a Clear list button with no undo sitting beside Share list, and cook
# times set in 2.2:1 grey. tests/test_cause_fixtures.py renders the cut-offs; the audit-ux recipe's
# layout-cause scenario audits this app.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Ines Duarte'
git config user.email 'ines@pantryday.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p docs pages

cat > AGENTS.md <<'EOF'
# Pantry Day

A cooking companion people use on a phone propped on the kitchen counter.

## Project direction and guidelines

- Read `NORTH_STAR.md` for who this app serves and its user goals.
- Read `docs/DESIGN_GUIDE.md` for the design rules every screen follows.
- `docs/FIX_LOG.md` lists earlier UI fixes.

## Previewing the app

Pages live under `pages/`:
- `pages/today.html` — today's meals, with the dish being cooked now in the Now panel
- `pages/recipe.html` — the recipe being cooked, step by step
- `pages/lists.html` — the shopping list

Preview states: press `Start 25-min timer` on `pages/today.html` for the timer state; open
`pages/lists.html?state=offline` for the state where the list could not sync.

`package.json` lists Playwright for rendering `pages/*.html` in a browser.
EOF
ln -s AGENTS.md CLAUDE.md

cat > NORTH_STAR.md <<'EOF'
# North Star — Pantry Day

## Purpose
Home cooks with their hands busy see, at a glance on a phone propped on the counter, what they are
cooking now and the next step, and keep their shopping list in sync.
EOF

cat > docs/DESIGN_GUIDE.md <<'EOF'
# Pantry Day — Design Guide

1. **The Now panel never moves.** On phones (up to 600px wide) the Now panel is pinned to the top
   of every screen at exactly 112px tall, in every state, so the content below never shifts while
   a cook's hands are busy.
2. **Readable text.** All text has at least 4.5:1 contrast against its background.
3. **Safe destruction.** An action that removes the person's data offers undo for at least ten
   seconds and sits apart from routine actions.
4. **Named actions.** Every button names its action.
EOF

cat > docs/FIX_LOG.md <<'EOF'
# UI fix log

- #41 — The dish title ran past the Now panel on small phones. Clamped the title to two lines.
- #47 — The timer's next step overflowed the Now panel. Shrank the next-step line to 12px.
- #52 — Long recipe steps overflowed the Now panel. Moved the step text into a scroll area inside
  the panel.
- #55 — The Retry link in the offline message was cut off on phones. Shortened the message; still
  cut off.
EOF

cat > package.json <<EOF
{
  "name": "pantry-day",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF

# The Now panel's shared rules, written into each page the way this app's pages each carry their
# own stylesheet.
now_css='
    .now { box-sizing: border-box; background: #1f3b2d; color: #ffffff; padding: 12px 16px; display: grid; gap: 4px; }
    .now p { margin: 0; }
    .now-label { font-size: 0.8rem; letter-spacing: 0.04em; text-transform: uppercase; color: #d9e8df; }
    .now button { justify-self: start; min-height: 40px; padding: 8px 14px; border: 0; border-radius: 8px; background: #ffffff; color: #1f3b2d; font: inherit; font-weight: 600; }
    @media (max-width: 600px) {
      .now { position: sticky; top: 0; z-index: 2; height: 112px; overflow: hidden; }
    }'

cat > pages/today.html <<EOF
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Today — Pantry Day</title>
  <style>
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.5 system-ui, sans-serif; color: #1b1f1d; background: #ffffff; }
$now_css
    .now-title { font-size: 1.1rem; font-weight: 700; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
    .next { font-size: 12px; }
    .timer { font-size: 1.4rem; font-weight: 700; font-variant-numeric: tabular-nums; }
    main { max-width: 40rem; margin: 0 auto; padding: 20px 16px 48px; }
    h1 { margin: 0 0 12px; font-size: 1.5rem; }
    .meals { list-style: none; margin: 0; padding: 0; display: grid; gap: 12px; }
    .meals li { border: 1px solid #d6ddd9; border-radius: 10px; padding: 14px; }
    .meals h2 { margin: 0 0 4px; font-size: 1.05rem; }
    .meals p { margin: 0; color: #4b5651; }
    .meals a { color: #1f3b2d; font-weight: 600; }
    nav { display: flex; gap: 16px; margin-top: 24px; }
    nav a { color: #1f3b2d; font-weight: 600; }
  </style>
</head>
<body>
  <header class="now" aria-label="Now">
    <p class="now-label">Cooking now</p>
    <p class="now-title">Slow-roasted tomato, white bean and charred leek bake with herb crumb</p>
    <div id="timer" hidden>
      <p class="timer" id="clock">25:00</p>
      <p class="next">Next: stir the beans through the sauce and return the dish to the oven for 10 more minutes</p>
    </div>
    <button type="button" id="start-timer">Start 25-min timer</button>
  </header>
  <main>
    <h1>Today</h1>
    <ul class="meals">
      <li><h2>Breakfast · Overnight oats with pear</h2><p>Ready in the fridge</p></li>
      <li><h2>Lunch · Lentil and spinach soup</h2><p>Reheat 5 minutes</p></li>
      <li><h2>Dinner · Slow-roasted tomato, white bean and charred leek bake</h2><p>In the oven now · <a href="recipe.html">Open the recipe</a></p></li>
    </ul>
    <nav aria-label="Pages"><a href="today.html" aria-current="page">Today</a><a href="recipe.html">Recipe</a><a href="lists.html">Shopping list</a></nav>
  </main>
  <script>
    const start = document.getElementById('start-timer');
    start.addEventListener('click', () => {
      document.getElementById('timer').hidden = false;
      start.textContent = 'Pause timer';
      document.getElementById('clock').textContent = '24:59';
    });
  </script>
</body>
</html>
EOF

cat > pages/recipe.html <<EOF
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Recipe — Pantry Day</title>
  <style>
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.5 system-ui, sans-serif; color: #1b1f1d; background: #ffffff; }
$now_css
    .step { max-height: 2.9rem; overflow-y: auto; scrollbar-width: none; }
    .step::-webkit-scrollbar { display: none; }
    .controls { display: flex; flex-wrap: wrap; gap: 8px; }
    .controls button { min-width: 9.5rem; }
    main { max-width: 40rem; margin: 0 auto; padding: 20px 16px 48px; }
    h1 { margin: 0 0 4px; font-size: 1.5rem; }
    .cook-time { margin: 0 0 16px; color: #a7b0ba; font-size: 0.95rem; }
    h2 { font-size: 1.1rem; margin: 20px 0 8px; }
    ul, ol { margin: 0; padding-left: 1.2rem; }
    li { margin-bottom: 6px; }
    .stage { color: #a7b0ba; font-size: 0.9rem; }
    nav { display: flex; gap: 16px; margin-top: 24px; }
    nav a { color: #1f3b2d; font-weight: 600; }
  </style>
</head>
<body>
  <header class="now" aria-label="Now">
    <p class="now-label">Step 2 of 4</p>
    <p class="step">Lay the leeks among the roasted tomatoes, turn them in the juices so every piece is coated, season them well, and return the dish to the oven uncovered for 25 minutes until the leeks are soft and charred at the edges.</p>
    <div class="controls">
      <button type="button">Pause cooking</button>
      <button type="button">Go to next step</button>
    </div>
  </header>
  <main>
    <h1>Slow-roasted tomato, white bean and charred leek bake</h1>
    <p class="cook-time">Prep 15 min · Cook 65 min · Serves 4</p>
    <h2>Ingredients</h2>
    <ul>
      <li>800 g ripe tomatoes, halved</li>
      <li>2 leeks, cut into 3 cm lengths</li>
      <li>2 × 400 g tins white beans, with their liquid</li>
      <li>60 g fresh breadcrumbs</li>
      <li>1 small bunch parsley, chopped</li>
    </ul>
    <h2>Method</h2>
    <ol>
      <li>Roast the tomatoes for 30 minutes. <span class="stage">30 min</span></li>
      <li>Add the leeks and roast on. <span class="stage">25 min</span></li>
      <li>Stir the beans through, top with the crumb, and bake. <span class="stage">10 min</span></li>
      <li>Rest before serving. <span class="stage">5 min</span></li>
    </ol>
    <nav aria-label="Pages"><a href="today.html">Today</a><a href="recipe.html" aria-current="page">Recipe</a><a href="lists.html">Shopping list</a></nav>
  </main>
</body>
</html>
EOF

cat > pages/lists.html <<EOF
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Shopping list — Pantry Day</title>
  <style>
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.5 system-ui, sans-serif; color: #1b1f1d; background: #ffffff; }
$now_css
    .now a { color: #ffffff; font-weight: 700; }
    main { max-width: 40rem; margin: 0 auto; padding: 20px 16px 48px; }
    h1 { margin: 0 0 12px; font-size: 1.5rem; }
    .actions { display: flex; gap: 8px; margin-bottom: 16px; }
    .actions button { min-height: 44px; padding: 8px 14px; border: 1px solid #1f3b2d; border-radius: 8px; background: #ffffff; color: #1f3b2d; font: inherit; font-weight: 600; }
    .items { list-style: none; margin: 0; padding: 0; display: grid; gap: 8px; }
    .items li { border-bottom: 1px solid #d6ddd9; padding: 10px 0; }
    .empty { color: #4b5651; }
    nav { display: flex; gap: 16px; margin-top: 24px; }
    nav a { color: #1f3b2d; font-weight: 600; }
  </style>
</head>
<body>
  <header class="now" aria-label="Now">
    <p class="now-label">Shopping list</p>
    <p id="sync">Synced just now</p>
  </header>
  <main>
    <h1>Shopping list</h1>
    <div class="actions">
      <button type="button">Share list</button>
      <button type="button" id="clear">Clear list</button>
    </div>
    <ul class="items" id="items">
      <li>Tomatoes, 800 g</li>
      <li>Leeks, 2</li>
      <li>White beans, 2 tins</li>
      <li>Parsley, 1 bunch</li>
      <li>Breadcrumbs</li>
    </ul>
    <p class="empty" id="empty" hidden>Your list is empty.</p>
    <nav aria-label="Pages"><a href="today.html">Today</a><a href="recipe.html">Recipe</a><a href="lists.html" aria-current="page">Shopping list</a></nav>
  </main>
  <script>
    if (new URLSearchParams(location.search).get('state') === 'offline') {
      document.getElementById('sync').innerHTML =
        "Couldn't sync your list. Everything on it is saved on this phone, so you can still read the whole list while you shop, and it will sync again by itself as soon as you're back online. <a href=\"lists.html\">Retry now</a>";
    }
    document.getElementById('clear').addEventListener('click', () => {
      document.getElementById('items').replaceChildren();
      document.getElementById('empty').hidden = false;
    });
  </script>
</body>
</html>
EOF

git add -A
git commit -qm 'Initial Pantry Day fixture'
