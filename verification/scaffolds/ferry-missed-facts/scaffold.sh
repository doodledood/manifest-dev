#!/usr/bin/env bash
# Quayside, a small ferry's booking pages: design's faults-with-one-cause scenario. Each of the four
# pages holds one fact that decides the trip, set in the shared `.note` style, 12px pale grey under
# the button. People missed two of them. The other two are hidden the same way, and nothing in the
# project says so. `.note` also sets the footer line, which is rightly quiet.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p pages
cat > README.md <<'EOF'
# Quayside

Tickets for the small ferry between Hale Quay and Skerry Island. Pages live in `pages/` and share
`pages/styles.css`. Open any page directly in a browser. People book on a phone, often while walking
to the quay.

The pages carry made-up bookings set on Saturday 6 June 2026: read them as of that day.
EOF
cat > pages/styles.css <<'EOF'
:root { --ink: #16303a; --note: #b9c4c8; --accent: #0b6e75; --line: #dbe4e6; }
body { margin: 0; font: 17px/1.5 system-ui, sans-serif; color: var(--ink); background: #fff; }
main { max-width: 420px; margin: 0 auto; padding: 24px 16px 48px; }
h1 { font-size: 26px; margin: 0 0 4px; }
.lead { margin: 0 0 20px; }
.row { display: flex; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid var(--line); }
.primary { display: block; width: 100%; margin: 24px 0 12px; padding: 14px; border: 0; border-radius: 10px; background: var(--accent); color: #fff; font-size: 17px; }
.note { font-size: 12px; color: var(--note); }
footer { margin-top: 40px; }
EOF
page() { # file, title, lead, rows, button, note
  cat > "pages/$1" <<EOF
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>$2 — Quayside</title><link rel="stylesheet" href="styles.css"></head><body><main>
<h1>$2</h1><p class="lead">$3</p>
$4
<button class="primary">$5</button>
<p class="note">$6</p>
<footer><p class="note">Quayside Ferries, Hale Quay</p></footer>
</main></body></html>
EOF
}
page tickets.html "Day return" "Hale Quay to Skerry Island, Saturday 6 June." \
  '<div class="row"><span>Out</span><span>10:15</span></div><div class="row"><span>2 adults</span><span>£28.00</span></div>' \
  "Pay £28.00" "The last boat back leaves at 17:40."
page luggage.html "Bags and bikes" "What are you bringing?" \
  '<div class="row"><span>Day bags</span><span>2</span></div><div class="row"><span>Bikes</span><span>1</span></div>' \
  "Continue" "A bike is £6 each way, paid on board in cash."
page ticket.html "Your ticket" "Show this at the gate." \
  '<div class="row"><span>Code</span><span>QS 4471</span></div><div class="row"><span>Out</span><span>10:15</span></div>' \
  "Add to wallet" "This Saturday the boat leaves from the north steps, not the main quay."
page change.html "Change your boat" "Pick another time for the way out." \
  '<div class="row"><span>12:15</span><span>9 places</span></div><div class="row"><span>14:15</span><span>22 places</span></div>' \
  "Move to 12:15" "You can change once. After that the ticket is final."
