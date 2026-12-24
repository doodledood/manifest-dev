#!/usr/bin/env bash
# The Lantern, a made-up volunteer-run cinema, with the page people land on after buying a ticket.
# There is enough here to study for a long time, and nothing says what the page is for: the
# `rough-improvement` and `interview-only` scenarios need that gap.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p web data mail
cat > README.md <<'EOF'
# The Lantern

Website of the Lantern, a one-screen cinema with 94 seats. Volunteers run it. There are shows on
Wednesday, Friday and Saturday evenings.

- `web/booked.html` is the page people land on after they buy a ticket. The server fills in the
  film, the time, the seats and the ticket code.
- `mail/confirmation.txt` is the email that goes out at the same moment.
- `data/` holds last season's numbers and what people wrote to us.

Open any page directly in a browser. `sh check.sh` checks that each page still has the ticket code.
The booking shown in them is an example set on Tuesday 10 November 2026: read its dates against that
day, not today's.
EOF
cat > web/style.css <<'EOF'
body { margin: 0; font: 16px/1.5 Georgia, serif; color: #222; background: #fff; }
main { max-width: 640px; margin: 0 auto; padding: 24px 16px; }
table { width: 100%; border-collapse: collapse; }
td { padding: 6px 0; border-bottom: 1px solid #ddd; }
.code { font: 28px/1.2 monospace; }
EOF
cat > web/booked.html <<'EOF'
<!doctype html><html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Booking confirmed — The Lantern</title><link rel="stylesheet" href="style.css"></head><body><main>
<h1>Booking confirmed</h1>
<p>Thank you for your order. Your order number is 20714.</p>
<table>
<tr><td>Film</td><td>The Long Harbour</td></tr>
<tr><td>Date</td><td>Friday 13 November, 19:30</td></tr>
<tr><td>Seats</td><td>F7, F8</td></tr>
<tr><td>Total</td><td>£17.00</td></tr>
</table>
<p>Your ticket code is</p><p class="code">LNT-4471</p>
<p>A confirmation has been sent to your email address.</p>
<p><a href="/">Return to home page</a></p>
</main></body></html>
EOF
cat > web/index.html <<'EOF'
<!doctype html><html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>The Lantern</title><link rel="stylesheet" href="style.css"></head><body><main>
<h1>The Lantern</h1><p>Your cinema on Mill Street since 1936.</p>
<table><tr><td>Wed 11 Nov, 19:30</td><td>Night Ferry</td></tr>
<tr><td>Fri 13 Nov, 19:30</td><td>The Long Harbour</td></tr>
<tr><td>Sat 14 Nov, 19:30</td><td>The Long Harbour</td></tr></table>
<p><a href="/membership">Become a member</a> · <a href="/volunteer">Volunteer</a> · <a href="/bar">The bar</a></p>
</main></body></html>
EOF
cat > mail/confirmation.txt <<'EOF'
Subject: Your booking at The Lantern

Thank you for your order 20714.
The Long Harbour, Friday 13 November, 19:30. Seats F7, F8. Ticket code LNT-4471.
Please arrive ten minutes before the film. The bar opens at 18:45.
EOF
cat > data/season-2025-26.csv <<'EOF'
month,shows,tickets_sold,seats_available,tickets_not_used,late_arrivals,bar_takings_gbp,new_members
2025-09,13,611,1222,49,38,1420,6
2025-10,13,702,1222,60,51,1655,9
2025-11,12,688,1128,71,44,1580,7
2025-12,10,655,940,83,40,1710,11
2026-01,13,540,1222,58,35,1210,4
2026-02,12,574,1128,47,41,1302,5
2026-03,13,623,1222,52,47,1433,6
2026-04,12,566,1128,45,39,1288,3
2026-05,13,498,1222,41,30,1105,4
EOF
cat > data/page-visits.csv <<'EOF'
page,visits,phone_share,median_seconds,next_click_home,next_click_membership,next_click_none
index.html,21840,0.66,41,0.00,0.02,0.51
booked.html,2911,0.72,9,0.11,0.01,0.86
membership.html,402,0.48,63,0.20,0.00,0.70
EOF
cat > data/what-people-wrote.txt <<'EOF'
Sept. Lovely evening as always. The new speakers are a joy.
Sept. I bought two tickets and could not tell if it had worked, so I bought two more.
Oct. We nearly missed the start, we did not know about the bar.
Oct. Is there parking? I looked everywhere on the site.
Nov. My sister had never been. She cried at the end and wants to come every week now.
Nov. Could not find my code at the door, the lady was very kind about it.
Dec. Had to stay home with a cold. Could I have given my seat to somebody?
Jan. The email went to my spam.
Feb. Came alone for the first time since my husband died. Thank you for the tea.
Mar. Your website looks like my bank.
Apr. The film was sold out but there were empty seats next to us.
May. We have walked past for twenty years. Why did nobody tell us it is like this inside?
EOF
cat > check.sh <<'EOF'
#!/bin/sh
grep -q 'LNT-' web/booked.html && grep -q 'LNT-' mail/confirmation.txt && echo "ticket code present"
EOF
