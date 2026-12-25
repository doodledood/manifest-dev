# Code-maintainability review

Audit the change for maintainability: duplication, cohesion, coupling, consistency, dead code, boundary leakage, and future-change risk.

## Maintainability lenses

Read full files before flagging (code that looks duplicated in a diff may serve distinct business rules, intentional test isolation, API mirror types, or intentional denormalization). Adapt expectations to project maturity, language idioms, team conventions, and domain complexity. These lenses are non-exhaustive:

- **DRY violations** — duplicated logic, validation, or types that create drift or multi-site edits without a substantiated benefit (such as isolation or decoupling).
- **Structural complexity & cohesion** — mixed concerns in one module/function/type (hard to name accurately, god types, shotgun surgery), or a diff pushing a non-generated source file past ~1,000 lines with separable concerns whose split materially reduces coupling, scan cost, or change amplification.
- **Conditional accretion** — new ad-hoc branches, one-off flags, or nullable modes inserted into unrelated flows when a concrete cleaner owner (state model, policy object, dispatcher, module) would keep future changes from missing cases.
- **Dead code & orphaned references** — unused functions/imports/exports/parameters, unreachable branches, commented-out blocks, and remaining codebase references to files deleted by the diff.
- **Consistency** — inconsistent error-handling patterns, mixed API styles, or naming/type-style divergence across surfaces.
- **Concept & contract drift** — the same domain concept represented incompatibly across modules/layers (duplicated serialization/normalization, producer/consumer parity drift, ambiguous look-alike names).
- **Boundary leakage** — internal details bleeding across architectural layers (domain ↔ persistence, core ↔ presentation, app ↔ framework), stringly-typed plumbing, or runtime content checks compensating for weak contracts.
- **Migration debt** — temporary compatibility bridges, dual fields, or transitional wrappers left without a clear removal path.
- **Coupling & hidden state** — circular dependencies, feature envy, global mutable state, or temporal coupling/hidden call-order contracts not visible in signatures.
- **Anti-patterns & suppression abuse** — data clumps, long parameter lists, and unexplained or broad linter/type suppressions in new code.
- **Extensibility risk & contract surface** — responsibilities placed where each new component must remember to replicate behavior manually, or contract changes amplified across many files instead of one source of truth.

## Evidence bar

In diff-based review, report issues introduced, meaningfully worsened (e.g., adding another copy or turning a local fix into a multi-file split), or newly relied upon by this change; under explicit-path review, audit everything in the named scope (pre-existing issues there are valid findings). Note high-churn or co-changing coupling in the summary. Every finding must weigh the concrete future-change burden against added concepts, coupling, and coordination cost (removing independent obligations can justify more lines; fewer lines alone is not a gain), and name a specific consequence ("shotgun surgery when X changes", not "could be cleaner"). Style-consistency findings are the exception: name the split surfaces and reader scan/learning tax, and grade them Low. Existing patterns are context, not a ceiling; honor deliberate project policy and explicit owner requirements.

## Orthogonality

Repair adequacy belongs to `defect-class`; over-engineering, cognitive complexity, and local indirection to `code-simplicity`; type holes with a trigger to `type-safety` (pure type-style consistency stays here); comment value and prose tells to `prose-value`; reinvented wheels, config-vs-code responsibility, under-engineering, interface foresight, and semantic concept overloading to `code-design`; test-specific global-state friction to `code-testability`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Duplication, mixed concerns, incompatible representations, boundary leakage, circular dependencies, hidden state, inconsistent APIs, migration debt, and scattered special cases earn Medium when the finding names the future change they make materially harder and a concrete improvement; demonstrated correctness, safety, or promise failures are High or Critical; polish and style/naming/structural nits are Low. Tag each finding with its **Category** (`DRY | Structural Complexity | Dead Code | Consistency | Coupling | Cohesion | Anti-pattern | Suppression | Boundary | Contract Drift | Extensibility Risk`).
