# ADR: Evaluation and agent starter principles widen for scoring isolation, sample power, evaluator versioning, clean aborts, and model switches (surfaces v31)

## Status
Accepted — amended by 20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41 for the run-count exception and for trying a new model without old workarounds; amended by 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42 for State both the finish line and the abort exit and Pin subject, judge, and setting versions

## Area
Project context

## Decided by
The user, for folding the scoped starter-principle additions and sharpenings into existing owners with one surfaces bump (v30 → v31). An agent in an unattended run, with no review, for the starter-principle line selection and wording, upgrade guide, and versioned eval scaffolds under the user's `/auto` execution assignment.

## Context
Existing `setup-project` starter principles (`v30`) cover paired guard metrics, held-out tuning sets, noise-floor awareness, result versioning, and model-switch prompt checks, while keeping `design.md` and `product.md` already populated from `v22` through `v28`. Five evaluation and agent-reliability gaps remained open:

1. An agent or automated loop optimizing against checks inside its write reach can satisfy checks by altering scoring code, tests, or grading cases.
2. The noise-floor starter line checked run-to-run spread without checking sample power, leaving underpowered flat reads misread as proof of no effect.
3. The result-versioning starter line named only the measured subject, leaving results unflagged when the evaluator, model, or harness scoring them changed.
4. Check- or spec-gated agent runs lacked a starter principle giving an explicit, valid path to stop and report an impossible, contradictory, or unverified task rather than bending tests or fabricating output.
5. The model/harness-change re-check line scoped re-checks narrowly to app features built on a model rather than features, workflows, or judges across both checks and representative task samples.

## Decision
Add two conditional lines and sharpen three existing lines across two starter sets only — `evaluation.md` and `agent.md`, leaving `design.md` and `product.md` unchanged — and ship them as setup surfaces `v31`:

- `claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/evaluation.md`:
  - Add one conditional line (`Only where an agent or automated run builds or optimizes what is scored:`) keeping scoring code, tests, and grading cases outside the candidate run's write access.
  - Sharpen the noise-floor line in place to also check sample power (whether the sample can detect a change large enough to matter) so an underpowered flat read stays inconclusive rather than proof of no effect.
  - Sharpen the result-versioning line in place to name both what was measured and the evaluator, model, or harness that scored it so changing either marks the result stale.
- `claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/agent.md`:
  - Add one conditional line (`Only where an agent or model executes tasks against a check or spec:`) giving runs an explicit, valid path to stop and report an impossible, contradictory, or unverified task rather than requiring a passing result.
  - Sharpen the model/harness-change re-check line in place (widening its condition to `Only where the project selects or changes the model or harness running a feature, workflow or judge:`) to re-run prompt checks and representative task samples before relying on the switch.
- Ship matching `v31` surfaces artifacts (`changes/v31.md`, `CHANGES.md`, `NORTH_STAR_FORMAT.md`, `upgrades/v30-to-current.md`, current-version eval scaffolds moved to `v31`, and `53-update-offer-from-v30` replacing `53-update-offer-from-v29`).

## Alternatives Considered
- **Add new starter lines to `design.md` and `product.md`:** rejected because `design.md` already carries the general interaction principles from `v22`/`v24`/`v26`/`v28`, sample power belongs once in `evaluation.md`, and detailed screen/product checks belong in conditional references (`review-design`, `guided-flows`, `PRODUCT.md`) where they incur zero always-loaded token cost.
- **Make the two new lines unconditional:** rejected because projects without automated optimization loops or check-gated agent tasks would receive irrelevant lines; `Only where` conditions restrict offers to matching repositories.

## Consequences

### Positive
- Adopting projects at `v31` gain concise, orthogonal evaluation and agent principles for tamper-resistant scoring, sample power, evaluator/model-switch invalidation, and clean impossible-task exits without widening `design` or `product` starter sets.

### Negative
- Projects carrying `evaluation` or `agent` principles skills at `v30` are asked once about up to five new or sharpened lines on their next setup update.

## Enforced by
partly — `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`, `test_eval_cases_track_the_newest_version`, and `test_the_newest_versions_keep_a_guide_each_covering_only_the_next` digest emitted starter sets and hold the newest version, the guides of the ten before it, and the two eval cases that track them; `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads` holds starter-line shape; `tests/test_dist_skill_references.py::test_codex_copy_matches_source` holds packaging sync; behavioral adherence is checked on demand through `verification/recipes/setup-project.md` (`update-one-behind`, `v31-conditional-at-v30`) and `verification/recipes/figure-out.md` (`current-setup`, `one-version-behind`), while applicability judgment during upgrades stays judgment.

## Revisit when
Adopting projects repeatedly strike or reword any of the five `v31` starter lines (read in adopting projects' principles skills' git history), or stay-quiet upgrade drives over-offer either `v31` conditional line when its `Only where` condition is false (read in `verification/evidence/setup-project/`).

## Source
- Related: See also [20261118-starter-principles-ship-as-sets-a-project-owns](20261118-starter-principles-ship-as-sets-a-project-owns.md), [20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills](20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills.md), [20261203-starter-principles-fit-pass-and-concern-ownership](20261203-starter-principles-fit-pass-and-concern-ownership.md), [20261206-independent-first-looks-pool-without-a-second-adjudicator](20261206-independent-first-looks-pool-without-a-second-adjudicator.md), and [20261206-climb-staging-proxy-checks-and-audit-precision-fold-into-conditional-owners](20261206-climb-staging-proxy-checks-and-audit-precision-fold-into-conditional-owners.md).
