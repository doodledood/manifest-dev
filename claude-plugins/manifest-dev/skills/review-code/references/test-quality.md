# Test-quality review

Verify that tests for code in scope (changed code in diff-based review, or all specified files under explicit-path review) both **cover** non-trivial behavior and **actually validate** it — catching missing scenarios, tautological tests, weak oracles, and assertions pinned to implementation internals.

**First test — the counter-implementation test:** *"Would this test fail if the implementation were replaced with one producing a contradictory result for the same input?"* If not, the test is tautological and the scenario is uncovered even though the test runs.

**Second test — the internal-refactor test:** imagine renaming a private helper, reordering calls the contract leaves unordered, or inlining a step without changing behavior. A test that fails on that edit is pinned to the implementation: it breaks on sound refactors and teaches editors to rubber-stamp test edits. The contract decides what counts as behavior (outbound payloads, relied-on external calls, caller-visible side effects, or contractually forbidden calls like no charge on failed validation are valid behavior to assert). Report pinned tests with the benign edit that breaks them and the behavior they should assert instead.

When a diff modifies only test files, audit those tests directly for tautology, weak oracles, and implementation pinning. For pure refactors with no new logic, confirm existing tests remain valid and non-tautological.

## What to inspect

Scale scrutiny to risk (auth, payments, mutations, public APIs need deeper coverage than trivial getters/pass-throughs; scrutinize AI-generated tests rigorously for mirror-implementation tautologies):

- **Coverage gaps** — missing test files for new logic (highest priority), untested exported functions, uncovered branches/conditional boundaries (`if`/`switch`/`try`), missing error paths, and missing edge cases (input boundaries: zero/negative/empty/unicode/duplicates; state combinations; transformation invariants).
- **Tautological tests** — tests mirroring mocked return values straight through, mocking the system under test itself, trivial/missing assertions (`assert(true)` or "no error thrown" alone), or snapshots that name no behavioral invariant.
- **Weak behavioral oracles** — expected values recomputed with the production algorithm/helper (so a shared bug still passes), assertions checking mock wiring instead of domain results, scenario-defining state buried in opaque setup, partial collection checks where whole-collection properties matter, semantically distinct failure modes merged into one test, or over-abstracted assertion helpers hiding what is checked (ordinary clear fixture reuse is fine).

## Evidence bar and orthogonality

Recommend the smallest check at existing test seams that distinguishes required behavior from a concrete wrong result (a heavier test tier earns its cost from a specific failure existing tests cannot reach, not a coverage percentage; when a missing source seam blocks proof, report the gap with its `code-testability` dependency rather than faking adequacy). Every coverage gap names concrete inputs and expected results (`input X → expected Y`); every tautology names the missing assertion/unverified behavior and a concrete contradictory implementation that would still pass. Focus on WHAT to test, not HOW to write framework boilerplate.

Source-design problems that make code hard to test belong to `code-testability` (`test-quality` = the tests; `code-testability` = the design under test). Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Missing tests, weak oracles, and implementation-pinned assertions earn Medium when they leave a concrete must-fix gap in regression protection; a test falsely promising protection against a demonstrated correctness or safety failure is High or Critical; test polish and nits are Low.

For coverage gaps include **Missing** (`positive | edge | error`), concrete **Scenarios to cover** (`input → expected`), and **Derivation**. For tautological/pinned tests include **Pattern**, **Why tautological / pinned** (the contradictory implementation that still passes, or the benign refactor that breaks it), and **What's needed**.
