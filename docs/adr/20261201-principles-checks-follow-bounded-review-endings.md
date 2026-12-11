# ADR: Principles checks follow bounded review endings instead of fresh-start re-check loops

## Status
Superseded by 20261211-review-prompts-state-outcomes-and-the-model-chooses-how

## Area
Code review

## Decided by
The user

## Context
Every project principles skill follows the closing check defined in `claude-plugins/manifest-dev/skills/setup-project/references/PRINCIPLES_SKILLS.md`: *"Before calling <area> work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check again only after a fix, until a check finds none."*

That closing check pre-dates the look-once / look-again split (`20261117-a-review-gate-states-how-it-ends`). When combined with `define/SKILL.md`'s rule that a principle the result must not depart from becomes a gate, `/define` emitted standalone blanket principles gates (such as `INV-G8` in PR #465) requiring `"re-check from a fresh start after fixes until none remain"`.

On PR #465 (investigated in Issue #466), that standalone gate:
1. Bypassed `20261117-a-review-gate-states-how-it-ends`'s look-once / look-again split because its `Evidence` did not name a review skill.
2. Duplicated principles enforcement that `review-code` (every owning dimension plus `context-file-adherence` as full backstop via `PROJECT_PRINCIPLES.md`), `review-prompt`, `review-design`, and `review-writing` already perform (`20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure`).
3. Ran **10 fresh-start principles reviews** over 4.5 hours (plus 14 follow-up checks) and ping-ponged with PR #465's look-again defect-finder gate (`INV-G6`) whenever principles edits touched prompt files under defect-finder review.

At the same time, two real coverage boundaries must stay protected: `review-code/references/context-file-adherence.md` explicitly ignores process rules (`evaluation-principles`, `working-practice-principles`), and pure-prompt Manifests (`PROMPTING.md` without `CODING.md`) do not activate `context-file-adherence`.

## Decision
1. **Route Manifest principles checks through bounded review gates instead of standalone fresh-start loops.**
   - In `define/SKILL.md`, keep encoding specific task-bearing principles directly on the relevant Deliverables or gates (preserving conflict enforcement exercised by `verification/recipes/define.md`'s `principles-in-place` scenario).
   - Do **not** mint a separate blanket `"check all N principles skills from a fresh start until none remain"` gate when the Manifest's review gates (`review-code` with `PROJECT_PRINCIPLES.md`, `review-prompt`, `review-design`, `review-writing`) already cover those areas.
   - Where a touched principles skill governs a surface or process obligation that no review gate reaches (such as evaluation or working-practice principles, or pure-prompt work without `context-file-adherence`), encode that check as a **look-once** gate (one fresh-start check plus repair checks, no repeated fresh full sweeps).
   - `define/references/REVIEW.md` flags any gate carrying `"re-check from a fresh start until none remain"`.
2. **Bound the standalone principles-skill closing check to repair verification.**
   - Update `setup-project/references/PRINCIPLES_SKILLS.md` (*The shape*) and this repository's nine `.claude/skills/*-principles/SKILL.md` files so the initial check stays *"from a fresh start"*, while re-checks after fixes inspect **only the fixes and what they touch** (against the reported departures, rather than repeating full fresh-start sweeps until a check finds none).

## Alternatives Considered
- **Manifest-side change only, leaving `PRINCIPLES_SKILLS.md` and local skills untouched:** Rejected. Standalone non-manifest sessions (including colleagues who do not use manifest-dev) and local principles checks would still read `"check again only after a fix, until a check finds none"` and re-enter fresh-start loops, and `/define` would keep meeting that wording in loaded project skills and copying it into gates.
- **Keep a standalone blanket principles gate in every Manifest, marked look-once:** Rejected. It duplicates the review-skill principles enforcement already established by `20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure`, paying an extra full-diff pass on every Manifest even when `review-code` and `context-file-adherence` already audit those same skills.

## Consequences

### Positive
- Eliminates the second unbounded fresh-start review loop and cross-gate ping-pong with look-again defect-finder gates.
- Preserves behavioral and security principle enforcement during look-again defect-finding reviews (through `PROJECT_PRINCIPLES.md` on owning dimensions) while keeping craft, evaluation, and uncovered-area principles bounded to look-once.
- Preserves the `"fresh start"` first check in `PRINCIPLES_SKILLS.md` and all local skills so standalone runs keep cold verification without looping.

### Negative
- Projects set up before this change retain the older closing check in their existing local principles skills until they refresh those files (because `PRINCIPLES_SKILLS.md`'s *The shape* section is not hashed in `tests/test_setup_project_versions.py`'s emitted surfaces digest, no automatic surfaces-version update notice fires unless bundled into a future surfaces bump).
- `/define` must distinguish areas already covered by review gates from process/uncovered principles skills (such as `evaluation-principles` or pure-prompt work) so those principles are still checked once rather than silently dropped.

## Enforced by
partly — `tests/test_principles_skills.py::test_principles_skills_bound_post_fix_rechecks_without_fresh_sweep_loop` and `tests/test_review_convergence.py::test_review_convergence_class_holds_across_owners` pin the repair-scoped closing check in `setup-project/references/PRINCIPLES_SKILLS.md` (source and Codex copies) and this repository's nine `.claude/skills/*-principles/SKILL.md` files, plus `define/SKILL.md` and `define/references/REVIEW.md`'s prohibition on standalone unbounded fresh-start principles gates across `claude-plugins/` and `dist/codex/`. Paired in-sample native drives in `verification/recipes/define.md` (`review-convergence-class`: `main` FAIL → `HEAD` PASS, paired with mandatory control `principles-in-place` PASS) verify that Manifests with principles skills in place keep task-bearing principle enforcement while bounding uncovered process skills to look-once with no `"until none remain"` loop. Identifying which process or uncovered-area principles skills need an explicit look-once gate stays judgment.

## Revisit when
A live run misses an unchosen departure from a process or uncovered-area principles skill because no gate checked it, or a standalone principles check still loops after fixes; read the Manifest, the Execution Log (or standalone session or PR record), and the principles skill's closing check before changing the boundary.

## Source
- Issue: https://github.com/doodledood/manifest-dev/issues/466
- Session: figure-out investigation of Issue #466 (2026-12-01).
- Amends: 20261109-area-principles-live-in-project-skills, 20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure
- Related: 20261117-a-review-gate-states-how-it-ends, 20261201-look-again-convergence-uses-bounded-endings-scratch-modeling-and-cascade-step-backs
