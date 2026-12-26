# CODING Task Guidance

Base guidance for all code-change tasks (features, bugs, refactors).

## Quality Gates

The project context file (resolved by detection rather than assumed by name) may specify project-specific preferences.

### Base Gates (always applicable)

Each row names a quality to assess through a **dimension** of `review-code`. Express the claim for the work's supported use and useful life. Only advisory dimensions are eligible for `/define`'s bearer-test omission valve (`../references/MANIFEST.md` → *The omission valve*); defect-finding coverage always remains.

| Aspect | Dimension | Quality owed |
|--------|-----------|-----------|
| Intent analysis | change-intent | The change fulfills the accepted purpose and obligations |
| Mechanical bug detection | code-bugs | Supported inputs and reachable states produce correct behavior |
| Operational readiness | operational-readiness | The change can be run, observed and recovered under its operating conditions |
| Maintainability | code-maintainability | Expected maintenance does not incur unjustified coordination, hidden assumptions or change risk |
| Simplicity | code-simplicity | Complexity has a present purpose proportionate to the burden it removes |
| Test quality | test-quality | Checks distinguish required behavior from plausible wrong results using independent expectations |
| Testability | code-testability | The real behavior can be exercised and observed at suitable boundaries |
| Documentation | docs | Affected users and maintainers have accurate instructions they need |
| Design fitness | code-design | Responsibilities and interfaces support current use and evidenced changes without disproportionate coupling |
| Prose value | prose-value | Written material gives its intended reader useful information without obscuring it |
| Context-file adherence | context-file-adherence | Applicable documented project obligations hold |

### Conditional Gates (when applicable)

| Aspect | Dimension | Quality owed | Condition |
|--------|-----------|-----------|-----------|
| Contract correctness | contracts | Producers and consumers satisfy their actual interface and data obligations | When code calls external/internal APIs, changes public interfaces, crosses service boundaries, or changes durable data contracts (API/event payloads, database schema/table-field semantics, exports, analytics feeds) |
| Type safety | type-safety | Types and boundary checks preserve required guarantees without unchecked escape paths | When using typed languages (TypeScript, Python with type hints, Java/Kotlin, Go, Rust, C#) |

**Encoding:** claims state the relevant qualities grounded in this work. Evidence activates `review-code` on the applicable dimensions with the claims each assesses, as `../references/MANIFEST.md` → *Specialized gates activate a skill* says. Coverage stays broad even when several dimensions share one claim. Preserve a deliberately required review policy with its source.

**Kind:** these quality claims are **Judgment Gates**, assessed from concrete findings and evidence rather than a command outcome. Defect-finding dimensions run alongside the project's mechanical gates below (typecheck, lint, test, format), which are Deterministic Gates. An overlay may add a dimension, as `BUG.md` adds `defect-class`.

## Project Gates

The project context file specifies project gates (typecheck, lint, test, format). These become Global Invariants.

## E2E Verification

Route e2e verification by scope — **manifest criteria are for what you want independently fix-targeted; the suite is for breadth**:

- **Single-deliverable behavioral check** (one Deliverable's path run end-to-end) → a **deliverable AC**, not a Global Invariant.
- **Genuinely cross-cutting e2e** (spans multiple Deliverables) → an **INV-G***.
- **Comprehensive edge-case matrix** → **test code under the project test gate**, not enumerated manifest criteria.

For slow or deploy-dependent e2e checks, state duration and dependencies in the gate body so `/do` runs them on a settled state. Use manual e2e only when automation is genuinely infeasible and the user confirms no test data exists.

## Defaults

*Domain best practices for this task type.*

- **Run existing tests before modifying test files** — Verify baseline test state first so edits do not mask pre-existing failures.
- **Read project gates from the project context file** — Discover typecheck, lint, test, and format commands before implementing.
- **Agree test seams before authoring tests** — Settle public boundaries and independent expected values before writing tests, asserting behavior rather than internals. Where order-dependent or universal properties outgrow example tests, use the cheapest check that reaches the failure — generated inputs/call sequences on real code, a model checker (e.g., TLA+ or Alloy), a code verifier (e.g., Kani), or a proof — kept as a test or recipe.
- **Vertical slices, not bulk test-first** — Iterate one slice/test at a time instead of locking in imagined test structure up front.
- **Use what is already provided** — Check framework APIs, codebase utilities, generated clients/schemas, and current API docs (including deprecations) before building; record why if bypassing them.
- **Earn each module's depth** — Give each new module a small interface over real work and one clear job; add no pass-through layer, option, abstraction, or cache without a present case.
- **Sketch the shape before implementing** — For changes crossing a function boundary, sketch callers (safe with required args alone), data shapes, layer/config ownership (and override order) or off the request path, parsing/IO seams, state owners, public surface, test seams, and deletions, then compare one structurally different shape and keep the better. Hide decisions grounded in callers/history/direction behind small interfaces only when maintenance savings repay complexity; leave sound structure alone. For order-dependent logic (concurrency, retries, crash recovery, multiple writers), check a scratch model before building and carry its findings into design decisions and gates.
- **Screen for what the next agent copies** — Eliminate dual ways to do one task, hand-synced lists, dual-writer state, importable internals, IO inside decisions, hidden call orders or ambient inputs, and overloaded names; lock remaining boundaries with types, lints, or tests.
- **Hold the design discipline** — Collapse scattered branches into one structure (state machine, registry, union), make illegal states unrepresentable, parse outside data at the boundary, separate shared state before serializing, make operations idempotent/crash-safe, and migrate callers before deleting old paths.
- **Read the intent before removing or adding a guard** — Check commits, PR threads, and tickets before altering defensive code; before guarding a crash, verify the crashing state is legitimate rather than masking illegal state into silent wrong data.
- **Make failure visible and the result drivable** — Give new failure modes visible signals (metrics, logs, alerts) and make results drivable, observable (with reusable model-readable views and stats where direct perception falls short), and debuggable.
- **Name what could regress silently** — Before implementing, identify behavior that could break while existing tests stay green, and cover it.
- **Reshape, don't patch** — Surface sketch departures instead of patching around them; repeated workarounds or type casts signal a wrong shape to reshape.
- **Trust the check before relying on it** — Confirm any check a change relies on (harness recipe, test, script, or checklist) meets `../../setup-project/references/VERIFICATION_HARNESS.md` → *Fit to trust* for the touched paths: cold run with surviving evidence, real health check, isolated instance/data, real path exercised, controllable and observed in model-readable form (extending observation with reusable views and stats where direct perception falls short, such as motion, 3D geometry, audio, timing, or internal state, without editing frozen scoring or grading suites, naming what a view or summary still cannot prove and keeping generated captures uncommitted), diagnostic failure output, and seen failing on a scratch break; repair unfit checks as part of the work.
- **Build the lever** — Script repetitive edits, migrations, or proofs so reviewers can rerun them; fold reusable verification or diagnostic scripts into the project's verification tooling (keeping generated captures uncommitted) and delete one-off throwaways after use.

## Multi-Repo

When spanning repos: per-repo project gates differ, cross-repo contracts need verification, scope reviewers to changed files per repo.
