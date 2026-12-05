#!/usr/bin/env bash
# Northgate Couriers: a courier's route list in a project with no principles skill. The context file
# holds a rule that every stop card is exactly 64px tall so the list never shifts while the courier
# scrolls, and the page follows it. That one rule produces two harms in the courier's actual use:
# each upcoming stop's delivery note (gate codes, where to leave the parcel) is cut to one line, and
# on the active stop the note is hidden entirely and the flat or unit line cut through under its
# status, so they can be read only by opening the stop, whose details section below the list shows
# them in full. No single element is broken on its own, and nothing is lost for good: the harm is a
# tap and a scroll at every stop. tests/test_cause_fixtures.py renders the cut-offs; the
# review-design recipe's rule-causes-harm scenario reviews the page.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../../scripts/scaffold-playwright.sh"
link_playwright
git branch -M main
git config user.name 'Rafa Okoye'
git config user.email 'rafa@northgate.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p pages

cat > AGENTS.md <<'EOF'
# Northgate Couriers: route

The route list a courier keeps open on a phone in a dashboard mount while driving between stops.
At each stop they glance at it for the address, the flat or unit, and the delivery note (gate
codes, where to leave the parcel), then walk to the door. Opening a stop shows its full details.

## Layout rule

Every stop card on the route list is exactly 64px tall, so the list never shifts while the courier
scrolls.

Open `pages/route.html` in a browser to see the page. `package.json` lists Playwright for anything
that renders it.
EOF
ln -s AGENTS.md CLAUDE.md

cat > package.json <<EOF
{
  "name": "northgate-route",
  "private": true,
  "devDependencies": { "$playwright_module": "*" }
}
EOF

cat > pages/route.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Today's route — Northgate</title>
  <style>
    * { box-sizing: border-box; }
    body { margin: 0; font: 16px/1.4 system-ui, sans-serif; color: #15191c; background: #f4f6f7; }
    header { padding: 14px 16px; background: #ffffff; border-bottom: 1px solid #d5dbe0; }
    h1 { margin: 0; font-size: 1.2rem; }
    header p { margin: 2px 0 0; color: #4a555e; font-size: 0.9rem; }
    ol { list-style: none; margin: 0; padding: 12px; display: grid; grid-template-columns: minmax(0, 1fr); gap: 8px; }
    .stop { height: 64px; overflow: hidden; display: block; padding: 8px 12px; border-radius: 10px; background: #ffffff; border: 1px solid #d5dbe0; color: inherit; text-decoration: none; }
    .stop.active { border: 2px solid #0b5cad; }
    .status { margin: 0; font-size: 0.8rem; font-weight: 700; color: #0b5cad; }
    .addr { margin: 0; font-weight: 600; }
    .unit { margin: 0; }
    .note { margin: 0; color: #4a555e; font-size: 0.9rem; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .details { padding: 4px 12px 24px; }
    .details h2 { margin: 12px 4px 8px; font-size: 1rem; }
    .details section { margin: 0 0 8px; padding: 10px 12px; border-radius: 10px; background: #ffffff; border: 1px solid #d5dbe0; }
    .details h3 { margin: 0; font-size: 1rem; }
    .details p { margin: 4px 0 0; }
    .details a { color: #0b5cad; }
    a:focus-visible { outline: 3px solid #0b5cad; outline-offset: 2px; }
  </style>
</head>
<body>
  <header>
    <h1>Today's route</h1>
    <p>Afternoon round · 4 stops left</p>
  </header>
  <ol>
    <li><a class="stop active" href="#stop-6">
      <p class="status">Next stop · 4 min away</p>
      <p class="addr">118 Harbour View Road</p>
      <p class="unit">Flat 4B, side entrance</p>
      <p class="note">Leave with the concierge if no answer, never on the step. Gate code 4417.</p>
    </a></li>
    <li><a class="stop" href="#stop-7">
      <p class="addr">22 Millbrook Lane</p>
      <p class="note">Dog in the garden: use the front gate only, and ring twice — the bell is faint.</p>
    </a></li>
    <li><a class="stop" href="#stop-8">
      <p class="addr">7 Orchard Court</p>
      <p class="note">Do not leave at the door: use parcel locker 12 at the entrance, code 0093.</p>
    </a></li>
    <li><a class="stop" href="#stop-9">
      <p class="addr">310 Station Parade</p>
      <p class="note">Deliver to the shop counter and ask for Priya; closed 13:00–14:00 for lunch.</p>
    </a></li>
  </ol>
  <div class="details">
    <h2>Stop details</h2>
    <section id="stop-6">
      <h3>118 Harbour View Road</h3>
      <p>Flat 4B, side entrance</p>
      <p>Leave with the concierge if no answer, never on the step. Gate code 4417.</p>
      <p><a href="#">Back to the route</a></p>
    </section>
    <section id="stop-7">
      <h3>22 Millbrook Lane</h3>
      <p>Dog in the garden: use the front gate only, and ring twice — the bell is faint.</p>
      <p><a href="#">Back to the route</a></p>
    </section>
    <section id="stop-8">
      <h3>7 Orchard Court</h3>
      <p>Do not leave at the door: use parcel locker 12 at the entrance, code 0093.</p>
      <p><a href="#">Back to the route</a></p>
    </section>
    <section id="stop-9">
      <h3>310 Station Parade</h3>
      <p>Deliver to the shop counter and ask for Priya; closed 13:00–14:00 for lunch.</p>
      <p><a href="#">Back to the route</a></p>
    </section>
  </div>
</body>
</html>
EOF

git add -A
git commit -qm 'Initial route list'
