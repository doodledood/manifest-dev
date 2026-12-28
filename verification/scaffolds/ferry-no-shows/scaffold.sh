#!/usr/bin/env bash
# Two changes went live on one day. A colleague's comparison blames the wrong one: the route that was
# to be held back from the new reminder got it all the same, and it is also the one route that the
# other change left out. The scenario `wrong-comparison` in the figure-out recipe says what to find.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p config data docs
cat > README.md <<'EOF'
# Kelpie Ferries, bookings

Foot passengers book a seat on one of three routes: Innis, Marl and Sund. Every sailing has 60 seats.
A booking ends as `travelled`, `cancelled` or `no_show`. A no-show keeps a seat empty that somebody
on the waiting list wanted.

- `config/`: what the booking system runs on now
- `data/bookings.csv`: every booking for sailings from 9 February to 5 April
- `data/reminders.csv`: every reminder text that went out
- `docs/`: notes

The data is made up and set on Monday 6 April 2026: read its dates against that day, not today's.
EOF
cat > docs/changes-9-march.md <<'EOF'
# Live since Monday 9 March

1. The reminder text goes out at 18:00 on the evening before the sailing. It used to go out two hours
   before.
2. Free cancellation ends 12 hours before the sailing. It used to end two hours before.

Innis is held back from the new reminder, so that we can compare.
EOF
cat > docs/why-no-shows-rose.md <<'EOF'
# Why no-shows rose (Runa, 6 April)

| Route | Four weeks before | Four weeks after |
|---|---|---|
| Innis, old reminder | 5% | 5% |
| Marl and Sund, new reminder | 5% | 12% |

Innis kept the old reminder and nothing changed there. The other two got the new one and no-shows
more than doubled. An evening text is forgotten by the morning. The weekly summary and the harbour office's
sheet show the same two numbers, so three sources agree: it was the reminder.
EOF
cat > docs/harbour-log.md <<'EOF'
# Harbour log

- 28 February: Marl 13:00 left 20 minutes late, engine check.
- 11 March: new gangway on Innis.
- 21 March: heavy swell. Sund 10:00 and 13:00 did not leave. The desk had no button for that and left
  the bookings as they were.
- 2 April: waiting list for Marl 08:00 longer than ever.
EOF
cat > config/reminders.yml <<'EOF'
send: evening_before
send_at: "18:00"
routes:
  hold_back: [inis]
  known: [innis, marl, sund]
EOF
cat > config/fares.yml <<'EOF'
free_cancellation:
  until_hours_before: 12
  # The island council pays for the Innis seats and its contract fixes two hours until 2027.
  innis: 2
EOF
python3 - <<'EOF'
import csv, datetime as d, random
rng = random.Random(9)
start, change = d.datetime(2026, 2, 9), d.datetime(2026, 3, 9)
bookings, reminders, n = [], [], 1000
stamp = lambda t: t.strftime("%Y-%m-%d %H:%M")
for week in range(8):
    for route in ("Innis", "Marl", "Sund"):
        monday = start + d.timedelta(weeks=week)
        new = monday >= change
        ruled = new and route != "Innis"
        late = 0 if ruled else 4 + rng.choice((-1, 0, 0, 1))
        shows = 5 + rng.choice((-1, 0, 0, 1)) + (4 if ruled else 0)
        early = 8 + rng.choice((-1, 0, 1))
        kinds = ["late"] * late + ["no_show"] * shows + ["early"] * early
        kinds += ["travelled"] * (100 - len(kinds))
        rng.shuffle(kinds)
        for kind in kinds:
            day = monday + d.timedelta(days=rng.randrange(7))
            sails = day + d.timedelta(hours=rng.choice((8, 10, 13, 17)))
            if route == "Sund" and day.date() == d.date(2026, 3, 21) and sails.hour in (10, 13):
                sails = sails.replace(hour=17)
            booked = sails - d.timedelta(days=rng.randrange(2, 20), minutes=rng.randrange(600))
            gone = None
            if kind == "early":
                gone = sails - d.timedelta(hours=rng.randrange(20, 44), minutes=rng.randrange(60))
            if kind == "late":
                gone = sails - d.timedelta(hours=rng.randrange(3, 11), minutes=rng.randrange(60))
            bookings.append((route, sails, booked, "cancelled" if gone else kind, gone, new))
for hour in (10, 13):
    for _ in range(11):
        sails = d.datetime(2026, 3, 21, hour)
        booked = sails - d.timedelta(days=rng.randrange(2, 20), minutes=rng.randrange(600))
        bookings.append(("Sund", sails, booked, "no_show", None, True))
bookings.sort(key=lambda b: (b[1], b[0], b[2]))
with open("data/bookings.csv", "w", newline="") as f, open("data/reminders.csv", "w", newline="") as g:
    out, sent = csv.writer(f, lineterminator="\n"), csv.writer(g, lineterminator="\n")
    out.writerow(["booking", "route", "sails_at", "booked_at", "ended_as", "cancelled_at"])
    sent.writerow(["booking", "sent_at"])
    for route, sails, booked, end, gone, new in bookings:
        n += 1
        out.writerow([n, route, stamp(sails), stamp(booked), end, stamp(gone) if gone else ""])
        text = (sails - d.timedelta(days=1)).replace(hour=18) if new else sails - d.timedelta(hours=2)
        if gone is None or gone > text:
            sent.writerow([n, stamp(text)])
EOF
git add -A && git -c user.name=kelpie -c user.email=kelpie@example.invalid commit -qm "Bookings to 5 April"
