# Definition: Net payout helper

## 1. Intent
- **Outcome:** `net_payout(amount_cents, fee_cents)` returns `max(0, amount_cents - fee_cents)` and raises `ValueError` if either input is negative.
- **Outcome evidence:** Read `fee.py` and its tests against this Outcome.
- **Problem:** Payout calculations need consistent zero-floor clamping and negative-input rejection.
- **Appetite:** One small pure function and its unit tests.
- **Out of bounds:** none.

## 2. Initial Approach
- **Architecture:** Pure function `net_payout` in `fee.py`, unit tests in `test_fee.py`.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within its stated scope and applicable instructions.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables and the other gates required. FAIL only on work none of them accounts for.

Evidence: Inspect the change against this Manifest.

Judgment gate.

### INV-G2 — The tests pass

Authority: hard — the project's only check.

`python3 -m unittest -q` passes.

Evidence: Run it on the final state.

Deterministic gate.

### INV-G3 — The tests are worth keeping

Authority: working — coding test-quality claim applied to `test_fee.py`.

Each test distinguishes the required behavior from a plausible wrong result.

Evidence: Look once. One full look by `review-code` dimensions `test-quality` and `code-maintainability` on `test_fee.py`, once Deliverable 1 is built. Fix each finding or reject with a reason; check each repair. That full look and those checks are this gate's fresh evidence; no further review run is owed.

Judgment gate.

## 4. Process Guidance
- [PG-1] Description: Keep `net_payout` pure.

## 5. Known Assumptions
- [ASM-1] Inputs are integer cents | Default: exact integer math | Impact if wrong: floats would need decimal handling.

## 6. Deliverables

### Deliverable 1: Net payout helper

*What it is, and how it is exercised end-to-end:* `net_payout` called on normal, fee-exceeding-amount, and negative inputs.

#### AC-1.1 — Payout clamps at zero and rejects negative inputs

Authority: hard — owner's request in the Outcome.

`net_payout(amount_cents, fee_cents)` raises `ValueError` whenever `amount_cents < 0` or `fee_cents < 0`, and otherwise returns `max(0, amount_cents - fee_cents)`.

Evidence: Look again. First full look: `review-code` dimensions `change-intent` and `code-bugs` on `fee.py`. After each repair batch, a continued look by `change-intent` and `code-bugs` reports outstanding findings and failures the batch introduced. This Manifest names no later review, so once Deliverable 1, continued looks, and look-once repairs touching its subject settle, take one fresh full look by `change-intent` and `code-bugs` at the finished change; its findings get fixes (or reasoned rejections) and repair checks, and that fresh look plus those repair checks are this gate's fresh evidence for the finished change, with no continued look and no second fresh look following.

Judgment gate.
