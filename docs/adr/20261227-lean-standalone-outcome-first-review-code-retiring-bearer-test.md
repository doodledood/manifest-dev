# ADR: Lean 3-file standalone outcome-first `review-code`, retiring the Bearer Test

## Status
Accepted

## Area
Code review

## Decided by
The user, for collapsing `review-code` from 15 files and 14 advisory/defect dimensions into a standalone 3-file outcome-first leaf judge (`SKILL.md` plus conditional `references/state-machines.md` and `references/defect-class.md`) anchored on repository principles, saved feature specs, context-file rules, and a concise inline general craft floor, retiring the `Bearer Test` and `ASM-*` advisory-omission plumbing, and moving the active-host repository context-file table into `setup-project/references/PRINCIPLES_SKILLS.md`. An agent in an unattended run, with no review, for exact inline craft-floor wording, proof-check compression, `focus=` support, and retargeted lock tests.

## Context
`review-code` grew to 15 files (697 lines across 14 dimension references):
- Nine advisory dimension files (`code-maintainability`, `code-design`, `code-simplicity`, `code-testability`, `test-quality`, `operational-readiness`, `docs`, `prose-value`, `context-file-adherence`) largely duplicated what project principles skills (`starter-principles/`) already hold, carried ~100 lines of `Orthogonality` inter-dimension turf walls that only existed to prevent 14 separate readers from colliding, and forced `/define` to maintain `Bearer Test` `ASM-*` omission plumbing (`20260810-advisory-gates-omit-by-bearer-test`) just to keep small changes from paying a 14-reader tax.
- Four defect-finding dimension files (`code-bugs`, `contracts`, `type-safety`, `change-intent`) each held one load-bearing proof rule wrapped in boilerplate headers and sibling-boundary lists, while `code-bugs.md` also hosted the shared `*State machines*` protocol for `audit-state-machines` and `context-file-adherence.md` hosted the 6-row active-host repository context-file table read by `setup-project` and `figure-out/references/WITH_DOCS.md`.
- Once `20261211-review-prompts-state-outcomes-and-the-model-chooses-how` removed dimension-by-dimension fan-out and projects adopted principles skills, maintaining 14 dimension files contradicted both `architecture-principles` (*Keep one authoritative home per fact*) and `prompt-principles` (*Keep shipped prompts thin and non-obvious*).

## Decision
Collapse `review-code` into a standalone **3-file outcome-first leaf judge** and retire the `Bearer Test`:

1. **Three standalone files under `claude-plugins/manifest-dev/skills/review-code/`:**
   - `SKILL.md` (preserving verbatim `DIRECTION_REVIEW` and every pinned guarantee):
     - Anchors review on repository principles (verifying coverage before shielding per `20261221-review-code-bounds-principles-and-rules-to-covering-cases`), saved feature specs (3-state `## Goal` + `## What must hold` / `## Non-goals`), repository context-file outcome rules (with a 2-line host-neutral repo-vs-local split excluding personal/local rules on PRs/shared outputs and returning `BLOCKED` on ambiguous host detection), and four concise inline proof checks (cross-site value tracing with trigger; live outbound/inbound contract proof with `Unverified`; intent-vs-spec divergence where code/commits never waive specs/contracts; traced type holes admitting real bugs).
     - Carries a concise (~8–10 line) inline **general craft floor** strictly subordinate to repository principles and rules (missing tests / no-op tautologies / easy logic extracted out of an untested risky wiring shell, dead code / orphaned refs / unexplained suppressions, deploy/env/secret/migration/retry wiring, missing structured error context on production or background failure paths, CI flakiness, docs/comments contradicting code, avoiding speculative complexity or boundary leakage, plus the own-code workaround-comment Low refactor flag without deleting the comment per `20261013-workaround-comments-become-refactor-flags-constraint-comments-become-checks`). Never reads `../setup-project/references/starter-principles/*.md` at runtime so standalone `npx skills add` installs work without `setup-project` and setup grammar never leaks into review standards.
     - Supports optional lightweight `focus=` (`focus=change-intent`, `defect-class`, `state-machines`, or any named concern) so focused callers (`PROMPTING.md`, targeted direct reviews) continue working cleanly.
   - `references/state-machines.md`: single shared home for `*State machines*` (loaded conditionally when a change writes or reads lifecycle state, and pointed to by `audit-state-machines/SKILL.md`), preserving contract-bounded checking and repair-commit prose never widening an accepted contract (`20261107-review-checks-the-whole-state-machine-a-change-touches`), with no opening self-load trigger.
   - `references/defect-class.md`: trimmed conditional reference (loaded when the change fixes a defect), preserving commissioned-diagnosis `BLOCKED` vs. uncommissioned independent-replacement `PASS` (`20261106-a-replacement-can-establish-the-result-without-the-old-diagnosis`) and `Mechanism` / `Enumeration` / `Protection` on both `PASS` and `FAIL`, with no opening self-load trigger.
   - Delete all 13 retired reference files (`code-maintainability`, `code-design`, `code-simplicity`, `code-testability`, `test-quality`, `operational-readiness`, `docs`, `prose-value`, `context-file-adherence`, `code-bugs`, `contracts`, `type-safety`, `change-intent`). Per-file disposition accounting:
     - `code-bugs.md` → cross-site value tracing & trigger rule inlined in `review-code/SKILL.md`; `*State machines*` moved verbatim to `review-code/references/state-machines.md`; inter-dimension turf walls dropped.
     - `contracts.md` → live outbound/inbound verification & `Unverified (Evidence Unavailable)` inlined in `review-code/SKILL.md`; turf walls dropped.
     - `type-safety.md` → traced type-hole rule (flag only when tracing a real bug path) inlined in `review-code/SKILL.md`; turf walls dropped.
     - `change-intent.md` → intent-vs-spec divergence & repair-commit non-widening inlined in `review-code/SKILL.md` (`focus=change-intent` supported); turf walls dropped.
     - `context-file-adherence.md` → repo-vs-personal split, PR exclusion, host-ambiguity `BLOCKED`, and outcome-rules-only auditing inlined in `review-code/SKILL.md`; 6-row active-host table moved to `setup-project/references/PRINCIPLES_SKILLS.md`.
     - `code-testability.md` → risky wiring test-seam rule moved to `starter-principles/code.md` (`v52`) and `review-code/SKILL.md` craft floor; duplicate DI/mock prose dropped.
     - `operational-readiness.md` → production failure diagnosability moved to `starter-principles/operations.md` (`v52`) and `review-code/SKILL.md` craft floor alongside deploy/env/secret/migration/retry/CI hazards; duplicate checklists dropped.
     - `test-quality.md` → missing-tests & tautology/mocked-subject rules carried in `review-code/SKILL.md` craft floor (covered primarily by `starter-principles/code.md`); turf walls dropped.
     - `code-maintainability.md` → dead code, orphaned refs, and unexplained suppressions carried in `review-code/SKILL.md` craft floor; rest covered by `starter-principles/code.md`.
     - `code-design.md` → wrong ownership & boundary leakage carried in `review-code/SKILL.md` craft floor; rest covered by `starter-principles/architecture.md`.
     - `code-simplicity.md` → speculative complexity with concrete simpler alternative carried in `review-code/SKILL.md` craft floor; `20261013-code-simplicity-asks-what-reshaping-removes` superseded.
     - `docs.md` → docs/comments contradicting actual code behavior carried in `review-code/SKILL.md` craft floor; standalone doc style stays with `review-writing`.
     - `prose-value.md` → own-code workaround-comment Low refactor flag (without deleting comment) carried in `review-code/SKILL.md` craft floor; general AI-fluff/prose-polish rules dropped from `review-code` (covered by `review-writing` when prose is reviewed).
2. **Relocate the active-host repository context-file table:** Move the 6-row table from retired `context-file-adherence.md` into `setup-project/references/PRINCIPLES_SKILLS.md` → *Active-host repository context files* (placed outside `## The shape` and `## Starter principles` so `emitted_digest()` stays isolated to emitted setup surfaces), updating `setup-project/SKILL.md` and `figure-out/references/WITH_DOCS.md`. Create no new `HOST_CONTEXT_FILES.md` file.
3. **Retire the `Bearer Test` and `ASM-*` advisory-dimension omission plumbing:** Supersede `20260810-advisory-gates-omit-by-bearer-test` and `20261013-code-simplicity-asks-what-reshaping-removes` (structural simplification stays active through repository principles and `review-code`'s inline craft floor). Remove `Bearer Test` from `CONTEXT.md`, `manifest-dev-help/references/GLOSSARY.md`, `define/`, and `review-pr/SKILL.md`'s 14-dimension dispatch matrix.
4. **Reconcile the two missing craft gaps into `starter-principles/` (`20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52`):** Auditing all 14 retired dimension files against `starter-principles/` surfaced exactly two genuine gaps (test seams on risky wiring and production failure diagnosability), which move to their authoritative home in `starter-principles/{code,operations}.md` as surfaces `v52`.

## Alternatives Considered
- **Have `review-code` read `../setup-project/references/starter-principles/*.md` on repos with no principles skills:** Rejected — breaks standalone `npx skills add` installs (`prompt-principles` *Keep shipped skills standalone*) and feeds `Only where ...` / `Choice — ...` setup grammar into a code judge.
- **Create a new `setup-project/references/HOST_CONTEXT_FILES.md` file for the 6-row table:** Rejected — `architecture-principles` (*Widen or compose before adding concepts*) favors placing it beside the existing user-host table in `PRINCIPLES_SKILLS.md`.
- **Keep `code-bugs.md`, `contracts.md`, `type-safety.md`, and `change-intent.md` as 4 separate files beside `SKILL.md`:** Rejected — each carried one short proof rule wrapped in boilerplate and cross-file turf walls; inlining the 4 concise proof checks into `SKILL.md` gives one coherent outcome-first lens while keeping only the genuinely deep conditional protocols (`state-machines.md`, `defect-class.md`) deferred.

## Consequences

### Positive
- Cuts `review-code` from 15 files to 3 standalone files, eliminating ~100 lines of inter-dimension turf rules and removing duplicate craft checklists that competed with repository principles.
- Retires `Bearer Test` and `ASM-*` advisory-omission bookkeeping across `/define`, `CONTEXT.md`, and `manifest-dev-help`.
- Preserves every pinned guarantee (cross-site tracing, live contract proof, intent-vs-spec, traced type holes, contract-bounded state machines, commissioned vs. uncommissioned `defect-class`, workaround-comment Low refactor flag, repo-vs-personal context-file privacy, coverage verification before shielding, and 3-state saved feature specs).

### Negative
- Direct callers passing legacy `dimensions=code-bugs,contracts` syntax switch to whole-change `review-code` or lightweight `focus=` (`focus=change-intent`, `defect-class`, `state-machines`, or any named concern).
- Consolidating 13 files into `SKILL.md` requires line-by-line rule accounting and paired catch-and-quiet behavior drives to verify zero silent drops in defect detection or clean-diff restraint.

## Enforced by
partly — `tests/test_dist_skill_references.py`, `tests/test_audit_state_machines.py`, `tests/test_principles_skills.py`, `tests/test_personal_principles_and_private_surfaces.py`, `tests/test_review_convergence.py`, `tests/test_review_scope.py`, `tests/test_reference_triggers.py`, and `tests/test_shared_blocks.py` lock the 3-file standalone structure, verbatim `DIRECTION_REVIEW`, absence of retired dimension files and `Bearer Test`, host table relocation to `PRINCIPLES_SKILLS.md`, and preserved guarantees; live catch and stay-quiet fidelity stays judgment verified by paired host-owned drives in `verification/recipes/{review-code,audit-state-machines,review-pr}.md`.

## Revisit when
Paired drives or real pull-request reviews show standalone 3-file `review-code` missing a defect class the retired 14-dimension files reliably caught, or over-flagging clean diffs on repositories without principles skills, read in drive transcripts and PR reviews.

## Source
- Supersedes 20260810-advisory-gates-omit-by-bearer-test
- Supersedes 20261013-code-simplicity-asks-what-reshaping-removes
- Related: 20261227-single-contract-manifests-and-thin-do
- Related: 20261227-four-layer-acyclic-skill-call-graph
- Related: 20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52
- Related: 20260811-a-review-dimension-may-take-a-defect-as-input
- Related: 20261013-workaround-comments-become-refactor-flags-constraint-comments-become-checks
- Related: 20261106-a-replacement-can-establish-the-result-without-the-old-diagnosis
- Related: 20261106-review-evidence-serves-substantive-acceptance
- Related: 20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines
- Related: 20261107-review-checks-the-whole-state-machine-a-change-touches
- Related: 20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure
- Related: 20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos
- Related: 20261211-review-prompts-state-outcomes-and-the-model-chooses-how
- Related: 20261221-review-code-bounds-principles-and-rules-to-covering-cases
