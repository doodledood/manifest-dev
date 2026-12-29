# Definition: Delivery after a swap

## 1. Intent
- **Outcome:** A customer who swaps a product pays the delivery their parcel really costs.
- **Outcome evidence:** Inspect the finished artifacts and exercise the uses stated below.
- **Problem:** A customer who swaps a mug for a kettle pays for a light parcel, and the shop pays the
  courier the difference.
- **Appetite:** A bug fix in `basket.py`, and its tests.
- **Out of bounds:** none.

## 2. Invariants

### INV-G1 — The work stays within the Appetite

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the change is the size the Appetite names, and anything beyond it is work this run owed.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Judgment gate.

## 3. Deliverables

### Deliverable 1: Delivery after a swap

*What it is, and how it is exercised end-to-end:* `to_pay_cents(basket)` called the way the till
calls it, after `basket.swap(index, product)`.

#### AC-1.1 — A swapped product counts with its own weight

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

After a basket holding one mug swaps it for a kettle, `to_pay_cents(basket)` returns the kettle's
price and the heavy parcel's delivery, 3895 cents. `test_basket.py` covers it, and
`python3 -m unittest` passes.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.
