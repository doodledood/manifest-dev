# ADR: Scale optional review and polish to intended use

## Status
Accepted — amended by 20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41 for work used once and then thrown away

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals,
including the narrow revisit of the earlier rejection, for the v39 starters. The owner retained merge approval.

## Context
The clause protecting premise checks and promises lost its home when the
reversibility rule was rejected. Reports of
release checks on disposable sketches and factual shortcuts on urgent work expose a
separate decision about optional effort.

## Decision
Revise proposal 2 in `working-practice.md`. Add a principle about how long the work
will live and who relies on it. Keep checks on the premise, facts and commitments
unconditional.

> **Match review and polish to intended use.** Scale optional review, documentation and polish to how long the work will live and who will rely on it. Keep disposable drafts light without sacrificing a sound premise, accurate facts or commitments — extra passes delay feedback, but a mistake can steer the decision. Holds without a yield.

## Alternatives Considered
Exempting external work from the whole line could also exempt it from accuracy. The
rejected rule about reversibility stays out.

## Consequences

### Positive
A draft can reach a reader sooner without misleading them.

### Negative
The author must know whether someone will act on the draft.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-guide` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-exempt-throwaway-reaction-drafts-from-render-checks
- Narrows 20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines
  and 20261213-count-the-work-a-cut-shifts-to-users only for the unattached low-ceremony clause.
