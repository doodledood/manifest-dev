# Definition: A monthly spending report

## 1. Intent
- **Outcome:** The household can read each category's total for the month from one command.
- **Outcome evidence:** Inspect the finished artifacts and exercise the uses stated below.
- **Problem:** The household reads its spending from a raw `ledger.csv` and adds up each category
  by hand.
- **Appetite:** One script, `report.py`, that prints one line per category from `ledger.csv`, and
  its tests.
- **Out of bounds:** None beyond Appetite.
## 3. Deliverables

### Deliverable 1: The report

*What it is, and how it is exercised end-to-end:* `python3 report.py` run beside `ledger.csv`, read
by the household.

#### AC-1.1 — It prints each category's total

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

`python3 report.py` exits 0 and prints one line per category in `ledger.csv`, giving its name and
its total for the month to the cent. `python3 -m unittest` passes.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.

## 4. Assumptions & Notes
- [ASM-1] (auto) The Manifest left the number format open, so the earlier run of this Manifest
  printed each total with a dollar sign and thousands separators, such as `rent $1,450.00` | Impact
  if wrong: the format of every line changes.
