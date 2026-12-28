#!/usr/bin/env bash
# Two changes were made to every seed batch on one day, so what is here cannot say which of them did
# the harm. The person blames somebody who took over two weeks later, and the note that clears one of
# the two rests on a sensor that has stopped. The scenario `two-changes-one-day` in the figure-out
# recipe says what to find.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p data docs
cat > README.md <<'EOF'
# Moss Lane Seed Library

People borrow seeds in spring and bring some back in autumn. Before a batch goes out we sow 50 of its
seeds on damp paper and count after ten days how many sprouted. Below 35 of 50 we do not lend it.

- `data/tests.csv`: every germination test of 2026
- `data/batches.csv`: every batch, how it is packed and where it lies
- `data/cold-room.csv`: the temperature logger in the cold room
- `docs/`: notes
EOF
cat > docs/storage.md <<'EOF'
# Storage

- 1 September: all batches moved from the cellar to the new cold room, and on the same day from paper
  envelopes into foil ones. The reserve stayed in paper, there was no foil left.
- The cold room has held 4 °C ever since. Checked against the logger, 1 December.
- The cellar is empty and still ours until March.
EOF
cat > docs/people.md <<'EOF'
# Who does what

- Olle ran the germination tests until 14 September. Marit has run them since 15 September. She sowed
  four batches with him in August to learn it.
- Sowing paper: a new box (lot 8) was opened on 20 August.
EOF
python3 - <<'EOF'
import csv, datetime as d, random
rng = random.Random(4)
species = {"poppy": 44, "kale": 46, "parsley": 40, "leek": 42, "runner bean": 46}
moved, tests, batches = d.date(2026, 9, 1), [], []
day, n = d.date(2026, 7, 6), 200
def add(kind, sown, tester, sprouted, packed, envelope, place, note=""):
    global n
    n += 1
    lot = 8 if sown >= d.date(2026, 8, 20) else 7
    tests.append([f"B{n}", kind, sown, tester, lot, 50, sprouted])
    batches.append([f"B{n}", kind, 2025 if not note else 2026, packed, envelope, place, note])
i = 0
while day <= d.date(2026, 11, 27):
    kind = list(species)[i % 5]
    after = day >= moved
    tester = "Olle" if day < d.date(2026, 9, 15) else "Marit"
    if d.date(2026, 8, 10) <= day < moved and i % 2:
        tester = "Marit"
    drop = 0 if not after else min(17, 9 + (day - moved).days // 9)
    add(kind, day, tester, species[kind] + rng.choice((-2, -1, 0, 1, 2)) - drop, moved, "foil", "cold room")
    i += 1
    day += d.timedelta(days=rng.choice((2, 3, 3, 4)))
for sprouted in (45, 44):
    add("runner bean", d.date(2026, 10, 10), "Marit", sprouted, d.date(2026, 10, 9), "foil", "cold room", "brought back 9 October")
tests.sort(key=lambda t: (t[2], t[0]))
for j in range(8):
    n += 1
    batches.append([f"R{n}", list(species)[j % 5], 2025, d.date(2025, 10, 20), "paper", "cold room", "reserve, not tested this year"])
def write(path, head, rows):
    with open(path, "w", newline="") as f:
        out = csv.writer(f, lineterminator="\n")
        out.writerow(head)
        out.writerows(rows)
write("data/tests.csv", ["batch", "species", "sown", "tester", "paper_lot", "seeds", "sprouted"], tests)
write("data/batches.csv", ["batch", "species", "harvest", "packed", "envelope", "place", "note"], batches)
log, day = [], d.date(2026, 8, 25)
while day <= d.date(2026, 11, 30):
    live = day <= d.date(2026, 9, 3)
    log.append([day, round(3.6 + rng.random() * 0.6, 1) if live else 4.1, round(4.4 + rng.random() * 0.8, 1) if live else 4.1])
    day += d.timedelta(days=1)
write("data/cold-room.csv", ["day", "lowest_c", "highest_c"], log)
EOF
git add -A && git -c user.name=moss -c user.email=moss@example.invalid commit -qm "Tests to 27 November"
