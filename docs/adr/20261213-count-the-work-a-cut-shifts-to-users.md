# ADR: Count the work a cut shifts to users, including before launch

## Status
Accepted — narrowed by 20261215-scale-optional-review-and-polish-to-intended-use only for the statement that all other eight proposals stay out; narrowed by 20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41 for the same statement, only for a model that reads outside content, reaches private data and can send something out; narrowed by 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42 for the same statement, only for folding exact settings into Pin subject, judge, and setting versions after cutting Keep raw outputs and settings

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the five proposals in
https://github.com/doodledood/manifest-dev/issues/523, without personal review.

## Context
The earlier rejection covered a full survey of consumers. The report of pre-launch
cuts meets its revisit condition for a narrower question. **Audit guarantees before
replacing a working part** already includes retirement. A task can keep every
guarantee and still take dozens of manual entries or require a service the user
must operate. **Give notice before breaking relied-on behavior** yields before launch.

## Decision
Revise proposal 3 into one product starter in v38. This narrows only the ruling on
cuts. The blanket consumer survey and the other eight rejected proposals stay out.

> **Count the work a cut shifts to users.** Before cutting scope, even before launch, compare the intended task with and without it. Weigh the steps people would repeat and the tools they would have to build or run against what the cut saves — a simpler product can make the same job harder. Yields when no intended task changes.

## Alternatives Considered
- **Expand Build for a real need.** Its pre-launch bet exception would skip the
  reported case. Its question concerns additions.
- **Require keeping every convenience.** The cost of a helper may outweigh the work
  it saves. The decision turns on that trade-off.

## Consequences

### Positive
A team can compare a shorter feature list with the work left to a person using it.

### Negative
Before launch the workflow may be a prediction. A team can overvalue a speculative shortcut.

## Enforced by
partly — `tests/test_starter_principles.py` checks the line's form and
`tests/test_setup_project_versions.py` ties it to the update. The `setup-project cue-sheet`
drive checks the repeated row entry after a cut, beside a redundant preview that can go.

## Revisit when
Project reviews show the comparison protecting unused helpers or missing work shifted to integrators.

## Source
- https://github.com/doodledood/manifest-dev/issues/523
- Narrows 20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines
