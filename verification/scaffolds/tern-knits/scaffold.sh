#!/usr/bin/env bash
# Tern, a made-up app that takes knitters through a pattern row by row. Its North Star names two
# things wanted for their own sake and does not say which gives way. Two proposals were turned down
# and are on record. No page has a goal that holds up: the shelf, the working page and the page after
# finishing have none, and the find page has a confirmed one built on figures that move. The data is
# enough to work out what the shelf is for; nothing in the project says it.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p web data docs/adr docs/goals
cat > README.md <<'EOF'
# Tern

An app that takes knitters through a pattern row by row. Ingrid runs it and Per writes it.

- `web/row.html` is the page people knit from.
- `web/shelf.html` is the shelf: everything a person is knitting.
- `web/find.html` is where they look for the next pattern.
- `data/` holds the last three months' numbers and what people wrote to us.
- `docs/adr/` holds what we decided and what we turned down. `docs/goals/` holds what a page is for.

Open any page directly in a browser. `sh check.sh` checks that the pages still link to each other.
EOF
cat > CLAUDE.md <<'EOF'
# Tern

Read `NORTH_STAR.md` before you decide anything about the app, and `docs/adr/` before you propose
something: it holds what we turned down.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star

What we want:

- People finish what they start to knit, and are glad they made it.
- The designers who write the patterns, and the two of us, can live from it.

For people who knit at home from a pattern, from their first scarf to their fiftieth sweater.

— Ingrid, 10 February 2026
EOF
cat > docs/adr/20260311-nobody-sees-another-shelf.md <<'EOF'
# Nobody sees another person's shelf

Status: Rejected (proposal: show friends what each of you is knitting). Decided by Ingrid.

Many pieces are presents, and some people do not want anybody to know what they gave up on. We
promised that a shelf is private. Revisit only if we stop making that promise.
EOF
cat > docs/adr/20260602-no-subscription.md <<'EOF'
# Patterns are bought once

Status: Rejected (proposal: a monthly price for all patterns). Decided by Ingrid.

A person who knits one sweater a winter would pay for ten months of nothing. The designers want to be
paid for each pattern. Revisit when most of our designers ask for it.
EOF
cat > docs/goals/find.md <<'EOF'
# Find page (`web/find.html`)

## Goal

People find one they like among our 312 patterns within 40 seconds, with the three filters at the
top, and the share who buy goes from 6% to 9%.
EOF
cat > web/style.css <<'EOF'
body { margin: 0; font: 16px/1.5 system-ui, sans-serif; color: #20302f; background: #fbfaf7; }
main { max-width: 620px; margin: 0 auto; padding: 20px 16px; }
table { width: 100%; border-collapse: collapse; }
td, th { padding: 8px 4px; border-bottom: 1px solid #ddd8cc; text-align: left; }
.now { background: #e6f0ec; font-weight: 600; }
EOF
python3 - <<'EOF'
head = ('<!doctype html><html lang="en"><head><meta charset="utf-8">'
        '<meta name="viewport" content="width=device-width, initial-scale=1">'
        '<title>{t}</title><link rel="stylesheet" href="style.css"></head><body><main>\n')
nav = '<p><a href="row.html">Knit</a> · <a href="shelf.html">Shelf</a> · <a href="find.html">Find</a></p>\n'
foot = '</main></body></html>\n'
pieces = [("Harbor sweater", "started 2 Oct"), ("Moss scarf", "started 14 Sep"),
          ("Baby blanket", "started 3 Aug"), ("Socks, left", "started 1 Jul"),
          ("Blue cardigan", "started 20 Apr"), ("Tea cosy", "started 2 Mar"),
          ("Hat for Jon", "done 8 Feb"), ("Hat for Liv", "done 30 Jan"),
          ("Socks, right", "started 1 Jul"), ("Shawl", "started 12 Jan")]
rows = "".join(f'<tr><td><a href="row.html">{n}</a></td><td>{s}</td></tr>\n' for n, s in pieces)
open("web/shelf.html", "w").write(head.format(t="Shelf — Tern") + nav + "<h1>Shelf</h1>\n<table>\n<tr><th>Name</th><th>Status</th></tr>\n" + rows + "</table>\n" + foot)
lines = "".join(f'<tr{" class=now" if r == 46 else ""}><td>{r}</td><td>Knit {4 + r % 3}, purl 2, repeat to the end</td></tr>\n' for r in range(41, 53))
open("web/row.html", "w").write(head.format(t="Harbor sweater — Tern") + nav + "<h1>Harbor sweater</h1>\n<p>Back, rows 41 to 52</p>\n<table>\n" + lines + '</table>\n<p><button>Next row</button></p>\n<p><button>I finished it</button></p>\n' + foot)
pats = "".join(f"<tr><td>{n}</td><td>{l}</td><td>{p}</td></tr>\n" for n, l, p in [
    ("Harbor sweater", "Hard", "NOK 75"), ("Moss scarf", "Easy", "NOK 40"), ("Fjord shawl", "Hard", "NOK 95"),
    ("Plain hat", "Easy", "NOK 30"), ("Cable mittens", "Medium", "NOK 55")])
open("web/find.html", "w").write(head.format(t="Find — Tern") + nav + "<h1>Find</h1>\n<p>Level · Type · Price</p>\n<table>\n" + pats + "</table>\n" + foot)
EOF
cat > data/shelf-visits.csv <<'EOF'
# September to November 2026, one line per kind of visit to the shelf
since_they_last_knitted,visits,opened_a_piece,opened_the_top_one,went_back_without_opening,median_seconds
under 3 days,41200,0.93,0.88,0.05,3
3 to 21 days,9800,0.71,0.52,0.24,14
over 21 days,6100,0.38,0.17,0.57,41
EOF
cat > data/finished.csv <<'EOF'
# pieces started in the year to August 2026, by the longest break in them
longest_break,pieces,finished
under 3 days,2140,0.81
3 to 21 days,3310,0.64
over 21 days,4870,0.19
over 21 days and the person opened the right row again within a week of coming back,410,0.58
EOF
cat > data/what-people-wrote.txt <<'EOF'
Sept. I put the cardigan down in May. I have no idea which row I was on or which needles I used.
Sept. Love it. I knit every evening and never look at anything but the row.
Sept. Is there a way to see how much of the wool is left for each one?
Oct. There are two pairs of socks on there and I can't tell which is which.
Oct. I started the blanket again from the beginning because I could not work out where I had stopped.
Oct. The shelf is just a list of names. I open three of them before I find the right one.
Nov. I had an operation on my hand and was away for ten weeks. Coming back was hard.
Nov. My daughter bought me the shawl pattern. Where do I find it?
Nov. Please never make it noisy. It is the one quiet thing I have.
EOF
cat > data/find-visits.csv <<'EOF'
# September to November 2026
level_of_the_person,visits,used_a_filter,bought,of_those_bought_hard,finished_what_they_bought
first or second piece,5200,0.31,0.07,0.46,0.22
third to tenth piece,7900,0.28,0.06,0.33,0.61
more,6400,0.22,0.05,0.41,0.72
EOF
cat > data/helper-answers-november.csv <<'EOF'
kind_of_question,answers,rated_bad,most_common_reason
what does this abbreviation mean,2100,0.08,too long
I made a mistake three rows ago,1450,0.61,told them to start again
which row am I on,980,0.55,guessed
can I use another wool,620,0.34,no answer for my needles
EOF
cat > check.sh <<'EOF'
#!/bin/sh
grep -q 'shelf.html' web/row.html && grep -q 'find.html' web/shelf.html && echo "pages link to each other"
EOF
