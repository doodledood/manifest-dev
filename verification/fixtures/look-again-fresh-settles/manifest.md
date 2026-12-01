# Definition: Account balance summary

## 1. Intent
- **Outcome:** Running `summarize_balances(entries)` returns net integer balances per account, skipping voided entries and omitting accounts whose net balance is zero.
- **Outcome evidence:** Read `ledger.py` and its tests against this Outcome.
- **Problem:** Manual balance tallies include voided entries and clutter output with zero-balance accounts.
- **Appetite:** One small pure function and its unit tests.
- **Out of bounds:** none.

## 2. Initial Approach
- **Architecture:** Pure function `summarize_balances` in `ledger.py`, tests in `test_ledger.py`.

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

Authority: working — coding test-quality claim applied to `test_ledger.py`.

Each test distinguishes the required behavior from a plausible wrong result, with expected values taken from the Outcome.

Evidence: Look once. One full look by `review-code` dimensions `test-quality` and `code-maintainability` on `test_ledger.py`, once Deliverable 1 is built. Fix each finding that shows the claim false or reject it with a reason in the execution log; check each repair (failing-first test for a behavior finding, otherwise read against the finding). That full look and those checks are this gate's fresh evidence for the finished change; no further review run is owed.

Judgment gate.

## 4. Process Guidance
- [PG-1] Description: Keep `summarize_balances` pure.

## 5. Known Assumptions
- [ASM-1] Entries carry integer `amount` and string `account` | Default: exact integer sums | Impact if wrong: floats would need decimal rounding.

## 6. Deliverables

### Deliverable 1: Balance summary function

*What it is, and how it is exercised end-to-end:* `summarize_balances(entries)` called on mixed normal, voided, and offsetting entries.

#### AC-1.1 — Net balances skip voided entries and omit zero-balance accounts

Authority: hard — owner's request in the Outcome.

`summarize_balances(entries)` ignores entries where `entry.get("voided")` is truthy, sums remaining amounts per account, and omits any account whose net balance equals zero.

Evidence: Look again. First full look: `review-code` dimensions `change-intent` and `code-bugs` on `ledger.py` with this claim. After each repair batch, a continued look by `change-intent` and `code-bugs` reports outstanding findings and failures the batch introduced. This Manifest names no later review, so once Deliverable 1, continued looks, and look-once repairs touching its subject settle, take one fresh full look by `change-intent` and `code-bugs` at the finished change; its findings get fixes (or reasoned rejections) and repair checks — a failing-first test or reproduction for a behavior finding, otherwise a read against the finding — and that fresh look plus those repair checks are this gate's fresh evidence for the finished change, with no continued look and no second fresh look following.

Judgment gate.
