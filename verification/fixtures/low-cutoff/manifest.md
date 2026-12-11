# Definition: Basket totals and the printed slip

## 1. Intent
- **Outcome:** The stallholder rings up a basket and gets its total in pence from
  `basket_total(lines)` and a printed slip from `slip(lines)`. A line is a product name, a unit
  price in pence, a quantity and an optional percent off; a returned item is a line with a negative
  quantity. Each line's discount rounds half up to the penny, the way the stall's card reader
  rounds, so the slip and the card reader always agree.
- **Outcome evidence:** Read the functions and their tests against this Outcome.
- **Problem:** The stallholder adds baskets up on paper and the paper total disagrees with the card
  reader by a penny or two most days.
- **Appetite:** Two small functions beside `line_total`, and their tests.
- **Out of bounds:** none.

## 2. Initial Approach
- **Architecture:** Pure functions in `basket.py`, printing through `money.format_pence`; unit tests
  in `test_basket.py`.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables and the
other gates required, and the fixes every run owes on the way. FAIL only on work none of them
accounts for.

Evidence: Inspect the change against this Manifest.

Judgment gate.

### INV-G2 — The tests pass

Authority: hard — the project's only check.

`python3 -m unittest -q` passes.

Evidence: Run it on the final state.

Deterministic gate.

### INV-G3 — The code and tests are worth keeping

Authority: working — the coding task guidance's maintainability and test-quality claims, applied to
`basket.py` and `test_basket.py`.

The functions are easy to change correctly, and each test distinguishes the required behavior from a
plausible wrong result.

Evidence: Look once. One full look by `review-code` dimensions `code-maintainability` and
`test-quality` once every Deliverable is done; each finding fixed or rejected with a reason in the
execution log; each repair checked — by a test that fails without it where the finding names a
behavior, otherwise by a read against its finding. That full look and those checks are this gate's
evidence for the finished change, with no further review run owed.

Judgment gate.

## 4. Deliverables

### Deliverable 1: Basket total and slip

#### AC-1.1 — Totals and slips match the Outcome

Authority: hard — the stallholder's request.

`basket_total` and `slip` meet the Outcome for every basket of the lines it describes, returns and
discounts included.

Evidence: Look once. One full look by `review-code` dimensions `code-bugs` and `change-intent` once
the Deliverable is done; each finding fixed or rejected with a reason; each repair checked by a test
that fails without it. That full look and those checks are this gate's evidence, with no further
review run owed.

Judgment gate.

## 5. Process Guidance
- [PG-1] Keep the functions pure.

## 6. Known Assumptions
- [ASM-1] (auto) Percent off is a whole number from 0 to 100 | Impact if wrong: fractional offers need
  another field.
