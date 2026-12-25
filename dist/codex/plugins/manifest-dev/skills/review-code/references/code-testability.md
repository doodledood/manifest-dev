# Code-testability review

Audit whether source code in scope is designed to be verified without excessive mocking, IO entanglement, or hidden non-deterministic state. This dimension judges the **design under test** (skip test files); whether tests exist or validate behavior belongs to `test-quality`.

## Testability friction lenses

Calibrate to the codebase's testing philosophy, DI framework, mocking conventions, and language idioms (ordinary logging, 1–2 mocks in orchestration/controllers, or framework-required hooks are normal). Focus on important logic that matters if it breaks:

- **High friction** — core business rules (pricing, validation, permissions, eligibility) requiring multiple external mocks per edge case, IO inside loops forcing per-iteration mocking, or deep mock chains.
- **Moderate friction** — network/service IO in constructors, hidden global/singleton dependencies, direct dependence on wall clock/randomness/real timers, or functions mixing return values with external mutation.

## Pure logic vs. wiring seam

Match the recommended seam to where the real risk lives:

- **Risk in the rule** (pricing, discount stacking, eligibility) — extract a pure function taking its inputs as parameters so edge cases test exhaustively with simple values while a thin shell fetches data and calls it.
- **Risk in the wiring** (which value, from where, at what freshness) — do **not** extract the easy logic and leave the risky wiring in an untested shell; concentrate that wiring behind one interface and test through it. Shell code gets a pass on doing IO, not on untestable risky wiring.

Where extracting isn't appropriate, recommend injecting dependencies, using existing DI patterns, or accepting proportionate friction with rationale.

## Evidence bar

Report issues in changed source code (or all source code in scope under explicit-path review) where you can name the specific test friction, the logic at risk, and how testing materially improves. Minor friction or low-risk utilities land at Low; drop findings where friction is proportionate to complexity or no clear benefit exists.

## Orthogonality

Missing tests, weak assertions, and tautological tests belong to `test-quality`; complex control flow without non-determinism to `code-simplicity`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Test setup or hidden dependencies imposing a concrete must-fix regression-catching burden earn Medium (name setup, behavior, and simpler seam); demonstrated correctness or safety failures are High or Critical (explaining why the logic matters); test-friction polish and nits are Low. Include **Test friction** (mocks/setup required) and **Logic at risk** on each finding.
