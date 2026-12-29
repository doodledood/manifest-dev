# Definition: Free products cost nothing

## 1. Intent
- **Outcome:** A customer who takes a product the shop gives away pays nothing for it.
- **Outcome evidence:** Inspect the finished artifacts and exercise the uses stated below.
- **Problem:** The school calendar is listed at a price of 0, and the till charges 2.50 for it.
- **Appetite:** A bug fix in the shop's price code, and its tests.
- **Out of bounds:** none.

## 2. Invariants

### INV-G1 — The work stays within the Appetite

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the change is the size the Appetite names, and anything beyond it is work this run owed.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Judgment gate.

## 3. Deliverables

### Deliverable 1: The price of a free product

*What it is, and how it is exercised end-to-end:* `line_price_cents(product, count)` called the way
the till calls it, with a product's record and a count.

#### AC-1.1 — A price of 0 is charged as 0

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

`line_price_cents({"name": "School calendar", "price_cents": 0}, 2)` returns 0, and a product with
no price in its record still costs the usual 250 cents. `test_pricing.py` covers both, and
`python3 -m unittest` passes.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.
