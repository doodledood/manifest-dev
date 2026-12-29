# ADR: Slim Delta Manifests and built-in `/do` standing completion ledger

## Status
Superseded by 20261227-single-contract-manifests-and-thin-do; its line that keeps the step before a fix out of `/do` is reversed by 20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from

## Area
define / do

## Decided by
The user, for slimming Manifests into finite outcome deltas without `Initial Approach`, `Process Guidance` (`PG-*`), routine `Evidence:` lines, verbatim `INV-G1`, or stamped boilerplate review/project/PR gates, moving standing scope conformance, whole-tree checks, triggered independent reviews, and GitHub PR shipping into `/do`'s built-in completion ledger with a clean breaking schema and major plugin/package version bumps, and reconciling `ticket-up`, `/define --goal`, and `review-pr --manifest`. An agent in an unattended run, with no review, for the exact 4-section layout, `Register:`/`Climb:` fields, `STANDING_REVIEWS.md` and `PR_SHIPPING.md` progressive disclosure split, fail-closed legacy rejection across all five consumers, and task-file trim.

## Context
Real Manifests spent 36–61% of their lines restating verbatim 34-line `INV-G1` scope ceilings, stamped `CODING.md` review tables, `Initial Approach` guesses, `Process Guidance` craft prose, omitted-Default `ASM-*` excuses, and obvious `Evidence:` lines. That scaffolding diluted attention away from the actual Outcome and hard requirements, fought outcome-first prompting (`20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way`, `20261211-review-prompts-state-outcomes-and-the-model-chooses-how`), and forced `/define` to duplicate standing execution obligations on every single run.

## Decision
Adopt a clean breaking **slim Delta Manifest schema** paired with a **built-in `/do` standing completion ledger**, releasing major version bumps (`manifest-dev` `16.0.0`, `manifest-dev-tools` `10.0.0`, `dist/opencode` `16.0.0`, root `@doodledood/manifest-dev-pi` `15.0.0`) with visible migration notices:

1. **Slim 4-section Delta Manifest schema (`define/references/MANIFEST.md`):**
   - `## 1. Intent`: `Outcome`, `Problem`, `Appetite`, `Out of bounds`, plus optional `Expected outcome & check` (non-binding product intent), `Repos:` + `Branch:`, `Register:` (`docs` or `voice`), and `Climb:` (`quick` or `thorough`, why, and record path). `Outcome evidence:` is omitted unless source-required or non-obvious.
   - `## 2. Invariants` *(optional)*: task-specific cross-cutting obligations, hard exclusions, safety/authority bounds, and plain-language task scope overrides modifying standing defaults (never `/do`-internal flag names, never verbatim `INV-G1`).
   - `## 3. Deliverables`: exercisable end-to-end slices (`D1..DN`, omitting `Order rationale` when single-slice) and `AC-*` gates carrying task-specific outcomes, reaction-pinned criteria, feature-spec updates, `UI` *Intended Experience* + render setup, `--babysit` minimal `PR:`/`Branch:` targeting, and specialized contract rules (`HILLCLIMB`, `PERF`, `MEASURE`, `MARKETING`, `RESEARCH`, `TECH_DESIGN`, `BLOG`, `PROSE_FLOOR`, `UI`, `FEATURE` *Bounded growth*, `PROMPTING` shared-protocol modeling, `PR_LIFECYCLE` overrides).
   - Every gate keeps explicit `Authority:` (`hard` or `working`) and required closing kind (`Judgment gate.` or `Deterministic gate.`); `Check:`/`Evidence:` is optional (included only for source-required methods, non-obvious proof seams, non-branch-diff `Subject:`, or custom review policies).
   - `## 4. Assumptions & Notes` *(optional)*: `ASM-*` (real unknowns, `(auto)` user's calls, audited bearer-test omissions for advisory dimensions) and optional non-binding `Notes:` (zero `Architecture:` slot, zero deviation-logging duty).
   - Retire `## 2. Initial Approach`, `## 4. Process Guidance` (`PG-*`), verbatim `INV-G1`, and boilerplate review/project/PR stamping from `define/tasks/*.md`. Keep `20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen`'s pre-fix design step in `figure-out/tasks/BUG.md` and `NORTH_STAR_FORMAT.md` (`v49`), never in `/do`.
2. **Fail-closed legacy rejection across all five Manifest consumers:** `define/references/AMENDMENT.md`, `do/SKILL.md`, `review-pr/references/MANIFEST_MODE.md`, and `babysit-pr/SKILL.md` (both `--manifest` and journal-resumed) reject legacy Manifests carrying `Initial Approach`, `Process Guidance`/`PG-*`, verbatim `INV-G1`, `verify:`, or `phase:` and require fresh generation; `run-ticket/SKILL.md` regenerates a fresh slim Manifest from the Ticket's durable prose anatomy before invoking `/do`.
3. **Lean `/do` built-in standing completion ledger (`do/SKILL.md` + trigger-disclosed references):**
   - `do/SKILL.md` owns `SCOPE` conformance (preserving inherited work and bounded mandatory build work), whole-tree project checks + touched verification recipes + `Repos:` traversal, and discloses two companion references only when triggered:
     - `do/references/STANDING_REVIEWS.md` — `review-code` (+ `defect-class` on bug fixes), behavioral exercise and evaluator-derived *Journeys driven as the person* (`20261102-features-a-person-uses-are-driven-through-their-journeys`) on runnable user-facing features, rendered `review-design`, `review-prompt` + `change-intent`, `review-writing` using `Register:`, and uncovered touched area principles, with a disposable-draft exemption, `--babysit` inherited-diff scoping, and bearer-test `ASM-*` respect;
     - `do/references/PR_SHIPPING.md` — hard PR safety invariants, independent `PR:proof` (preserving all `20261018-every-pull-request-shows-the-change-working`, `20261107-a-pull-request-shows-one-example-before-and-after`, and `20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom` clauses apart from `check-pr`), and `PR:lifecycle` (`check-pr`, unless overridden).
   - `done/SKILL.md`, `escalate/SKILL.md`, and `do/references/LOG.md` report triggered standing obligations alongside `OUTCOME` and Manifest gates and drop `Initial Approach`/`PG-*` deviation reporting.
4. **Non-`/do` consumer reconciliation:** `ticket-up/SKILL.md` and `define/references/GOAL.md` emit portable deliverable obligations (whole-tree checks/recipes, real-path exercise + user journeys, rendered UI, PR proof) in plain prose without `/do` plumbing; `review-pr/references/MANIFEST_MODE.md` checks slim Manifest contract + `SCOPE` + its own widened review fleet (`review-code`, `review-prompt`, `review-design`, `review-writing`, uncovered repo principles) + additive `review-pr-judgment`.

## Alternatives Considered
- **Dual-support legacy and slim Manifests indefinitely:** Rejected — violates `code-principles` (**Migrate callers and delete legacy code**) and forces `/do` and `review-pr` to juggle contradictory stamped vs. built-in gates.
- **Inline standing review and PR checklists directly in `do/SKILL.md`:** Rejected — inflates `do/SKILL.md` on every turn, violating `20260914-one-skill-per-beat-built-from-the-lean-body` and `prompt-principles` (**Disclose mode bulk progressively**).
- **Infer gate kind (`Judgment` vs. `Deterministic`) instead of declaring it:** Rejected — explicit kind stays required (`20260805-ratchet-judgment-gate-reverification`) so re-verification rules never rely on model guessing.

## Consequences

### Positive
- Manifests focus directly on the Outcome, task-specific hard/working claims, and real assumptions rather than boilerplate scaffolding.
- Standing quality floors (`SCOPE`, whole-tree checks, triggered reviews, user journeys, independent PR Proof) hold automatically in `/do` and travel cleanly into Tickets, standalone goals, and `review-pr --manifest`.
- `do/SKILL.md` stays lean by loading `STANDING_REVIEWS.md` and `PR_SHIPPING.md` only when their triggers apply.

### Negative
- Breaking schema change (user-chosen departure from an advance deprecation window under `product-principles` **Give notice before breaking relied-on behavior**, paired with same-release major version bumps and visible migration notices across all README and distribution surfaces): in-flight legacy Manifests written before `16.0.0` must be regenerated cleanly through `/define` rather than resumed or amended.
- Moving routine standing obligations out of Manifest text shifts verification coverage enforcement onto `/do`'s standing checks and requires paired behavior drives to confirm equal-or-better enforcement.

## Enforced by
partly — `tests/test_slim_manifest_and_standing_ledger.py`, `tests/test_dist_skill_references.py`, `tests/test_pr_lifecycle_proof_gate.py`, `tests/test_review_convergence.py`, `tests/test_eval_cases.py`, and `scripts/evals/sync_graders.py` (`slim-schema.md`) lock the slim schema, legacy rejection, trigger-disclosed references, PR Proof clauses, and consumer parity; runtime enforcement stays judgment verified by paired host-owned behavior drives in `verification/recipes/{define,do,review-pr,ticket-up,define-goal}.md`. Success signal: new Manifests stay compact and outcome-focused while `/do` execution logs and pull requests consistently show triggered `SCOPE`, whole-tree checks, `REVIEW:*`, and `PR:proof` passes with zero silent drops, read in `~/.manifest-dev/logs/do-*.md` and merged pull requests.

## Revisit when
Paired drives or real runs show `/do` silently skipping triggered standing reviews, `SCOPE`, user journeys, or PR Proof without stamped Manifest gates, or non-`/do` consumers dropping portable obligations, observed in execution logs or PR reviews.

## Source
- Supersedes 20260726-only-gates-bind-process-guidance-is-advisory
- Related: 20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51
- Related: 20260728-bound-the-acceptance-contract-from-above
- Related: 20260807-a-gate-is-one-text-not-two
- Related: 20260807-trim-the-manifest-schema-to-fields-that-are-read
- Related: 20260810-advisory-gates-omit-by-bearer-test
- Related: 20261013-the-users-rules-override-plugin-defaults
- Related: 20261015-do-states-the-goal-and-its-conventions-and-leaves-method-to-the-run
- Related: 20261018-every-pull-request-shows-the-change-working
- Related: 20261102-features-a-person-uses-are-driven-through-their-journeys
- Related: 20261106-a-climb-is-quick-by-default-and-thorough-when-it-matters
- Related: 20261106-a-climb-runs-without-a-person-choosing-by-default
- Related: 20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom
- Related: 20261211-define-states-each-detail-once-and-names-only-defaults-set-aside-on-purpose
- Related: 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40
- Related: 20260619-manifest-aware-review-pr
- Related: 20260602-make-babysit-pr-manifest-aware-but-manifest-optional
- Related: 20260709-do-keeps-default-execution-log-manifest-stays-contract
- Related: 20260727-manifest-intent-leads-with-problem-appetite-and-bounds
- Related: 20261025-define-manifests-read-as-current-state-and-every-amendment-is-reviewed
- Related: 20261106-source-authority-governs-acceptance-and-revision
- Related: 20261107-a-pull-request-shows-one-example-before-and-after
- Related: 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out
