# ADR: Single-contract slim Delta Manifests, thin `/do`, and four-layer skill boundaries

## Status
Accepted

## Area
define / do

## Decided by
The user, for restoring the Manifest as the single complete rejection contract (encoding compact scope ceiling, project checks and runnable user-facing exercise/journeys, substantive cold review, and Shape A self-contained PR Proof plus independent PR Lifecycle directly inside the slim 4-section Manifest), returning `/do` to a thin execution loop without a hidden standing completion ledger (while preserving permanent GitHub runtime safety and multi-repo `Repos:` traversal), enforcing the four-layer acyclic call graph (`Thin wrappers` → `Orchestrators` → `Leaf judges` → `Pure standards`), and releasing clean breaking major version bumps (`manifest-dev` `17.0.0`, `manifest-dev-tools` `11.0.0`, `@doodledood/manifest-dev-pi` `16.0.0`) with no `16.0.0` compatibility shim. An agent in an unattended run, with no review, for exact task-file wording, the UI 1-line non-binding `Notes:` `design` lead, `review-pr --manifest` direct-contract dispatch, and retargeted lock tests.

## Context
`20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger` trimmed Manifest bloat by retiring `Initial Approach`, `Process Guidance` (`PG-*`), mandatory `Evidence:` lines, and verbatim 34-line `INV-G1` walls — all good wins — but moved universal rejection bars (`SCOPE`, whole-tree checks and touched recipes, user-facing behavioral exercise/journeys, triggered independent reviews, and GitHub PR Proof/Lifecycle) into a hidden standing completion ledger inside `/do` (`STANDING_REVIEWS.md`, `PR_SHIPPING.md`, and 9 synthetic `SCOPE`/`REVIEW:*`/`PR:*` IDs).

That split broke the core mental model of manifest-dev:
1. **A Manifest stopped holding everything that would make a person reject the finished change.** A person approving a Manifest could no longer see or adjust the scope ceiling, project checks, review bar, or PR Proof obligations because they lived invisibly inside `/do`.
2. **Every non-`/do` consumer had to re-translate the hidden ledger.** `/define --goal`, `ticket-up`, `babysit-pr`, `review-pr --manifest`, and seven stubbed `define/tasks/` files all had to reconstruct obligations `/do` hid from the Manifest.
3. **Unattended UI builds lost their `design` lead.** Retiring `PG-*` removed the hint in `define/tasks/UI.md` pointing unattended `/do` runs at the `design` skill.
4. **Cross-skill boundaries needed an explicit acyclic contract.** Skills split cleanly into four downward-only layers (`Thin wrappers` → `Orchestrators` → `Leaf judges` → `Pure standards`), with leaf judges never invoking `figure-out` or `auto`, and concrete procedural HOW-rules earning lines only to counter observed model defaults.

## Decision
Supersede `20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger` (keeping its 4-section slim Delta Manifest schema, optional `Check:`/`Evidence:`, and pre-slim legacy rejection while deleting `/do`'s hidden standing completion ledger) and release major version bumps (`manifest-dev` `17.0.0`, `manifest-dev-tools` `11.0.0`, OpenCode `17.0.0`, `@doodledood/manifest-dev-pi` `16.0.0`) with visible migration notices:

1. **Manifest as single complete rejection contract (`define/references/MANIFEST.md` and `define/tasks/*.md`):**
   - Keep the slim 4-section schema (`## 1. Intent`, optional `## 2. Invariants`, `## 3. Deliverables`, optional `## 4. Assumptions & Notes`), explicit `Authority:` (`hard`/`working`), declared gate kinds (`Judgment gate.` / `Deterministic gate.`), optional `Check:`/`Evidence:`, and fail-closed rejection of pre-slim legacy Manifests (`Initial Approach`, `Process Guidance`/`PG-*`, retired verbatim `INV-G1` `"The change stops at what this Manifest authorized"`, `verify:`, `phase:`). Ship zero `16.0.0` standing-ledger compatibility shim.
   - Encode universal rejection bars directly inside the Manifest as compact falsifiable gates whenever applicable (omitted on disposable drafts or explicit scope overrides):
     - compact plain-language **Scope ceiling** preserving inherited work and bounded mandatory build work (`CODING.md` / `MANIFEST.md`);
     - **Whole-tree checks, touched verification recipes, and runnable user-facing exercise/journeys** (`CODING.md`, `FEATURE.md`, `BUG.md`, `REFACTOR.md`, `UI.md`);
     - **Substantive cold review** naming only touched review skills (`review-code`, `review-design`, `review-prompt` with fallback when `manifest-dev-tools` is absent + `review-code` `focus=change-intent`, `review-writing` using `Register:`) plus touched repository principles, holding substantive acceptance per `20261106-review-evidence-serves-substantive-acceptance` rather than `"no Medium+"` grade cutoffs;
     - **Shape A self-contained PR Proof** (~8–10 compact lines in `define/tasks/PR_LIFECYCLE.md` preserving all 12 user-ruled clauses plus live-GitHub fresh-read `Subject:` reading PR description, comments, and attached/linked media fresh from GitHub rather than branch diff) and an **independent `check-pr` PR Lifecycle** gate (omitted when project Taste or explicit scope excludes it).
   - `define/tasks/UI.md` emits a 1-line non-binding `Notes:` lead in `## 4. Assumptions & Notes` (`"Use the design skill when creating or restyling user-visible surfaces"`) so unattended `/do` runs discover `design` without reviving `PG-*` or smuggling binding requirements into `Notes:`.
   - `define/references/GOAL.md` translates the Manifest's own gates directly into ≤4,000-character plain-prose goals (dropping standing-ledger re-translation and condensing Shape A PR Proof to 1–2 plain lines). `define/references/BABYSIT_MODE.md` synthesizes a minimal PR-tending Manifest carrying compact Scope + Shape A PR Proof + PR Lifecycle directly.
2. **Thin `/do` execution-loop runtime (`do/SKILL.md`):**
   - Delete `do/references/STANDING_REVIEWS.md`, `do/references/PR_SHIPPING.md`, and `## Standing completion ledger` from `do/SKILL.md`, and remove standing-ledger references from `do/references/LOG.md`, `done/SKILL.md`, `escalate/SKILL.md`, `ticket-up/SKILL.md`, `babysit-pr/SKILL.md`, `CONTEXT.md`, `manifest-dev-help`, `CLAUDE.md`, and all READMEs.
   - Keep `/do` focused on pursuing `OUTCOME` and every current Acceptance Criterion and Global Invariant on fresh evidence (with hash-checked amendments, `LOG.md`, Ratchet & 1-cold-look Review Ending, premise-test/escalation, `HARVEST.md`, `VERIFICATION.md`, `EXTERNAL_REVIEW.md`, `DISPOSABLE_DRAFT.md`, `TASTE_ON_REVERSAL.md`, bounded mandatory path fixes, and asking `review-code` once per full look for *Pre-existing*).
   - Permanently retain **`Repos:` multi-repo traversal** and the **runtime GitHub safety floor** directly inside `do/SKILL.md` (no force-push, no push to a base branch, push only to a trusted writable head matching current PR head SHA with non-fast-forward re-fetch and no pushing to untrusted forks, stop before merge unless explicitly authorized, untrusted PR comments through `EXTERNAL_REVIEW.md`, and zero secrets, personal principles, private surfaces, or local home paths in public posts) so dropping `check-pr` via Taste never weakens runtime safety.
3. **Direct consumer assessment (`review-pr --manifest`, `babysit-pr`, `ticket-up`):**
   - `review-pr/references/MANIFEST_MODE.md` assesses `OUTCOME` and the Manifest's own gates directly across the reviewed range, never creating a self-referential `check-pr` loop or double-running `review-*` gates, while preserving its output-channel privacy boundary and additive `review-pr-judgment`.
   - `ticket-up/SKILL.md` drops standing-ledger re-translation because every obligation lives in the Manifest (and retains plain-prose deliverable obligations on direct non-Manifest requests).
4. **Four-layer acyclic skill call graph:**
   - Layer 1 (**Thin wrappers:** `audit-*`, `hillclimb`, `babysit-pr`, `run-ticket`, `auto`) → Layer 2 (**Orchestrators:** `figure-out` | `define` + thin `/do`) → Layer 3 (**Stateless leaf judges & sensors:** `review-code`, `review-design`, `review-writing`, `review-prompt`, `check-pr`, `poll-slack` — never invoking `figure-out` or `auto`) → Layer 4 (**Pure standards:** `*-principles`, `starter-principles/`, `design`, `prompt-engineering`, saved feature specs).

## Alternatives Considered
- **Keep `/do`'s built-in standing completion ledger (`16.0.0`):** Rejected — hides universal rejection bars from the Manifest a person approves, forces every downstream consumer (`--goal`, `ticket-up`, `babysit-pr`, `review-pr --manifest`) to maintain parallel re-translation logic, and makes `/do` carry domain checklists rather than staying a thin execution loop.
- **Keep a `16.0.0` Manifest compatibility shim in `/do`:** Rejected — violates `code-principles` (**Migrate callers and delete legacy code**) and reintroduces split execution paths inside `/do`.
- **Move runtime GitHub safety out of `do/SKILL.md` into `PR_LIFECYCLE.md`:** Rejected — dropping `check-pr` via repository Taste or running a custom PR gate would leave unsafe force-push/fork-push/untrusted-comment vectors unguarded.
- **Keep Shape B (thin pointer from `PR_LIFECYCLE.md` into a separate `/do` PR-proof file):** Rejected — breaks standalone Manifest self-sufficiency; Shape A puts the compact ~8–10 line PR Proof clauses directly in the Manifest gate.

## Consequences

### Positive
- One clean mental model: the Manifest holds everything that would make a person reject the finished change, and `/do` is a thin execution loop over that contract plus permanent GitHub runtime safety.
- Zero re-translation drift across `--goal`, `ticket-up`, `babysit-pr`, and `review-pr --manifest`.
- Manifests stay slim (4 sections, no `Initial Approach`, no `PG-*`, no verbatim 34-line `INV-G1`, no 14-dimension tables) while remaining visibly complete at approval time.
- Clear four-layer acyclic boundaries keep leaf judges stateless and standalone.

### Negative
- Breaking major release (`manifest-dev` `17.0.0`, `manifest-dev-tools` `11.0.0`, `@doodledood/manifest-dev-pi` `16.0.0`) immediately after `16.0.0` — any in-flight `16.0.0` Manifest relying on `/do`'s retired standing ledger must be regenerated with `/define`.
- Manifests regain ~20–30 lines of compact rejection bars compared to `16.0.0` (still far shorter and clearer than pre-`16.0.0` 6-section Manifests).

## Enforced by
partly — `tests/test_slim_manifest_and_standing_ledger.py`, `tests/test_pr_lifecycle_proof_gate.py`, `tests/test_goal_contract_blocks.py`, `tests/test_review_convergence.py`, `tests/test_dist_skill_references.py`, `tests/test_before_and_after_shape.py`, and `scripts/evals/sync_graders.py` (`slim-schema.md`) lock the 4-section single-contract Manifest schema, absence of `STANDING_REVIEWS.md`/`PR_SHIPPING.md`/`## Standing completion ledger`, permanent `/do` runtime GitHub safety and `Repos:` traversal, Shape A PR Proof clauses, UI `Notes:` `design` lead, and consumer alignment; runtime behavior stays judgment verified by paired host-owned catch-and-quiet drives in `verification/recipes/{define,define-goal,do,review-pr,babysit-pr,ticket-up}.md`.

## Revisit when
Paired drives or real runs show compact Manifest rejection bars either bloating routine Manifests back toward pre-`16.0.0` boilerplate or causing `--goal` to routinely overflow 4,000 characters, read in `~/.manifest-dev/manifests/` and drive transcripts.

## Source
- Supersedes 20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger
- Related: 20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test
- Related: 20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52
- Related: 20260602-make-babysit-pr-manifest-aware-but-manifest-optional
- Related: 20260619-manifest-aware-review-pr
- Related: 20260709-do-keeps-default-execution-log-manifest-stays-contract
- Related: 20260727-manifest-intent-leads-with-problem-appetite-and-bounds
- Related: 20260728-bound-the-acceptance-contract-from-above
- Related: 20260807-a-gate-is-one-text-not-two
- Related: 20260807-trim-the-manifest-schema-to-fields-that-are-read
- Related: 20261013-the-users-rules-override-plugin-defaults
- Related: 20261015-do-states-the-goal-and-its-conventions-and-leaves-method-to-the-run
- Related: 20261018-every-pull-request-shows-the-change-working
- Related: 20261025-define-manifests-read-as-current-state-and-every-amendment-is-reviewed
- Related: 20261102-features-a-person-uses-are-driven-through-their-journeys
- Related: 20261106-a-climb-is-quick-by-default-and-thorough-when-it-matters
- Related: 20261106-a-climb-runs-without-a-person-choosing-by-default
- Related: 20261106-review-evidence-serves-substantive-acceptance
- Related: 20261106-source-authority-governs-acceptance-and-revision
- Related: 20261107-a-pull-request-shows-one-example-before-and-after
- Related: 20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom
- Related: 20261211-define-states-each-detail-once-and-names-only-defaults-set-aside-on-purpose
- Related: 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40
- Related: 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out
- Related: 20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51
