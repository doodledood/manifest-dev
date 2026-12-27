# ADR: Add test-seam and production-diagnosability starter principles (surfaces v52)

## Status
Accepted

## Area
Project context

## Decided by
The user, for approving both verbatim starter-principle lines (**Put the test seam where the failure risk lives.** in `starter-principles/code.md` and **Make failures diagnosable without local reproduction.** in `starter-principles/operations.md`) as surfaces `v52` and assigning the cumulative surfaces rollout through `v52` across `manifest-dev`, `trueelo`, `second-brain`, `dotfiles`, and `aviramk.dev`. An agent in an unattended run, with no review, for `changes/v52.md`, `upgrades/v51-to-current.md`, and moving Case 53 to `53-update-offer-from-v51`.

## Context
Auditing every line of `review-code`'s 14 retired dimension references against `setup-project/references/starter-principles/` (`20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test`) showed that almost every general craft rule already had an authoritative home in `starter-principles/`. Exactly two high-value failure modes had no covering starter line:
1. **Test-seam placement (`code-testability.md`):** agents routinely extract trivial math into pure helpers and unit-test those while leaving the risky wiring (which source, value, or freshness reaches a decision) untested in an untestable shell.
2. **Production failure diagnosability (`operational-readiness.md`):** production and background failure paths often log bare exceptions or swallow error codes and entity/job/request IDs, making live incidents impossible to diagnose without reproducing them locally.

Because `starter-principles/` is emitted by `setup-project`, adding lines there requires a surfaces version bump (`v52`) so installed repositories receive them cleanly through `setup-project` updates.

## Decision
Ship **surfaces `v52`** adding the two owner-approved verbatim lines to `setup-project/references/starter-principles/`:

1. **`starter-principles/code.md`:**
   - `Only where the project keeps automated tests: **Put the test seam where the failure risk lives.** Keep risky wiring (which source, value, or freshness reaches a decision) behind one testable boundary rather than extracting easy math into a pure helper while leaving the risky shell untested — testing only the easy part leaves real failure paths unverified. Yields for thin pass-through shells with no branching or coordination logic.`
   - *(Projects strip the `Only where the project keeps automated tests: ` condition when writing into `code-principles/SKILL.md`.)*
2. **`starter-principles/operations.md`:**
   - `**Make failures diagnosable without local reproduction.** Record enough structured failure context (error class or code and relevant job, request, or entity IDs, never secrets or private user text) on production and background failure paths to diagnose incidents from runtime signals alone — bare exceptions or swallowed context turn brief outages into blind hunts. Yields for expected high-volume client rejections where aggregate counts suffice, or single-process local paths where plain error output already names the failure.`
3. **Bump surfaces artifacts (`bump-surfaces-version`):** Update `NORTH_STAR_FORMAT.md` (`<!-- setup-project surfaces v52 -->`), `CHANGES.md`, `changes/v52.md` (with SHA-256 digest), `upgrades/v51-to-current.md`, move all current-version eval scaffolds to `v52`, move the one-behind eval case to `53-update-offer-from-v51` (holding `v51` + `code-principles` with automated tests and declining `operations`, `product`, `working-practice`, `security`), and apply `v52` to `manifest-dev` (`.claude/skills/code-principles/SKILL.md` and `CLAUDE.md`).

## Alternatives Considered
- **Keep both rules only inside `review-code/SKILL.md`'s inline craft floor:** Rejected — they are durable engineering principles projects should own and follow before code is written, not post-hoc reviewer-only catches (`architecture-principles` *Keep one authoritative home per fact*).
- **Add `operations-principles` automatically to repositories that do not yet have one during unattended upgrades:** Rejected — violates `product-principles` (**Write the person's own view only on their yes**); unattended surfaces upgrades add `v52` lines only to matching principles skills already installed and report uncovered areas as candidates.

## Consequences

### Positive
- Both genuine craft gaps surfaced by retiring `review-code`'s 14 dimension files move to their authoritative upstream home in `starter-principles/`.
- Projects with `code-principles` and/or `operations-principles` receive exact, clean, opt-in additions through `setup-project` `v51 → v52`.

### Negative
- Adds one line each to `code.md` and `operations.md`, requiring a `v52` surfaces bump and Case 53 eval scaffold advance.

## Enforced by
partly — `tests/test_setup_project_versions.py` pins the `v52` digest (`changes/v52.md`), `NORTH_STAR_FORMAT.md` version comment, `upgrades/v51-to-current.md`, and Case 53 / Case 45 version tracking; live offer precision stays judgment verified by `figure-out / one-version-behind`, `figure-out / current-setup`, and `setup-project / update-one-behind` drives in `verification/recipes/{figure-out,setup-project}.md`.

## Revisit when
Paired drives or real reviews show either line causing false positives on thin pass-through shells or local scripts, or failing to flag untested risky wiring / bare production errors, read in review findings and drive transcripts.

## Source
- Related: 20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test
- Related: 20261227-single-contract-manifests-thin-do-and-four-layer-skill-boundaries
- Related: 20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51
- Related: 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42
- Related: 20261013-set-up-projects-receive-updates-through-a-version-marker
