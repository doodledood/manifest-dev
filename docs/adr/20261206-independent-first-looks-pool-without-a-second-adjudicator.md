# ADR: Independent multi-reviewer first looks pool before reconciliation without adding a second adjudicator

## Status
Superseded by 20261211-review-prompts-state-outcomes-and-the-model-chooses-how

## Area
PR review

## Decided by
The user, for keeping `20261106-review-evidence-serves-substantive-acceptance` unchanged and pooling independent first looks where multiple reviewers already run. An agent in an unattended run, with no review, for the exact wording across `review-pr/SKILL.md` and `do/SKILL.md` preserving context-placement choice under the user's `/auto` execution assignment.

## Context
When multiple review dimensions or reviewers run on a change (such as `review-pr`'s reviewer fleet and judgment pass, or `/do`'s multi-dimension review gates), exposing one reviewer's findings to a sibling reviewer before the sibling finishes its own first look anchors later reviewers and hides independent signal. At the same time, `20261106-review-evidence-serves-substantive-acceptance` rules out reviewer-consensus locks or compulsory extra review rounds, and `20261024-pr-review-chooses-its-internal-contexts` leaves context placement (`in this session`, shared context, or separate contexts) to the review run.

## Decision
Keep `20261106-review-evidence-serves-substantive-acceptance` and `20261024-pr-review-chooses-its-internal-contexts` intact, and state one lightweight independence rule in both `claude-plugins/manifest-dev-tools/skills/review-pr/SKILL.md` and `claude-plugins/manifest-dev/skills/do/SKILL.md`:

- Whenever multiple reviewers or dimensions — including `review-pr`'s judgment pass — run first or fresh full looks in separate contexts, each reviewer's look stays independent of sibling reviewers' findings until all return and are pooled.
- Whenever inspections share a context or run inline (by choice or because separate contexts are unavailable), the run finishes each reviewer's or dimension's findings before reconciling them against the rest.

## Alternatives Considered
- **Add a compulsory second adjudicator to ratify disputed automated dismissals:** rejected per the user's ruling and `20261106-review-evidence-serves-substantive-acceptance` (no live failure evidence justifies paying an extra review round on every run).
- **Mandate separate contexts for every inspection:** rejected because it would silently reopen person-held `20261024-pr-review-chooses-its-internal-contexts` and exclude hosts without sub-context delegation.

## Consequences

### Positive
- Multi-reviewer first looks stay independent before pooling with zero added review rounds and without removing voluntary shared-context or inline execution.

### Negative
- Reviewers running in parallel cannot short-circuit a sibling dimension mid-pass on a shared finding; consolidation handles deduplication afterward.

## Enforced by
partly — `tests/test_skill_frontmatter.py` and `tests/test_dist_skill_references.py::test_review_pr_required_inspections_keep_context_choice` hold host neutrality, context-choice preservation, and packaging sync; `tests/test_review_convergence.py` holds bounded review-convergence rules; behavioral adherence is checked on demand through `verification/recipes/review-pr.md` and `verification/recipes/do.md`, while first-look independence during multi-reviewer runs remains judgment.

## Revisit when
Live unattended runs meet `20261106-review-evidence-serves-substantive-acceptance`'s revisit condition — supported failures repeatedly dismissed without ratification (read in actual source obligations, review records, and delivered results) — or multi-reviewer pooling proves to duplicate findings past consolidation's tolerance (read in `verification/evidence/review-pr/` and `verification/evidence/do/`).

## Source
- Related: See also [20261024-pr-review-chooses-its-internal-contexts](20261024-pr-review-chooses-its-internal-contexts.md), [20261106-review-evidence-serves-substantive-acceptance](20261106-review-evidence-serves-substantive-acceptance.md), [20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31](20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31.md), and [20261206-climb-staging-proxy-checks-and-audit-precision-fold-into-conditional-owners](20261206-climb-staging-proxy-checks-and-audit-precision-fold-into-conditional-owners.md).
