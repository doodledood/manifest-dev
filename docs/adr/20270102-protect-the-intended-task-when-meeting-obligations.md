# ADR: Protect the intended task when meeting obligations

## Status
Accepted

## Area
Project context

## Decided by
The user, for making this an explicit, separate product principle. An agent in an
unattended run, with no review, for the final wording and setup changes.

## Context
A teacher can print two equally compliant worksheets in one click. A credit across a
drawing can hide the endpoints students measure. A credit in the margin leaves them
visible. In the [comparison](../research/product-obligations-20270102.md), both readers
chose the margin. Only the reader with the extra principle could cite a product rule
for requiring that placement.

## Decision
Offer **Protect what the intended audience came to do.** as a separate product starter.
The maintainer wants an explicit basis for review even when the design choice seems
obvious. Once every binding requirement is met, compare disruption through use of the
result, including repeated work the product can absorb. Extra burden needs a specific,
material risk that it reduces enough to justify the cost.

## Alternatives Considered
- **Keep the existing lines.** The four choices held in the comparison, but preserving
  the students’ use of the worksheet was left to individual judgment.
- **Expand a neighboring line.** The two layouts differ without adding steps or cutting
  scope. Establishing the need for a credit still leaves its placement undecided.

## Consequences

### Positive
- Teams can challenge an unusable result while preserving the duty on each item it
  covers. A detachable card keeps its own readable credit clear of the drawing.

### Negative
- Teams weigh one more line at setup and must judge how much disruption a safeguard
  justifies.

## Enforced by
partly — `tests/test_setup_project_versions.py` checks that the starter reaches a
versioned update. The `protect-intended-task` and `update-one-behind` scenarios in
`verification/recipes/setup-project.md` check the choices and adoption by inspection.
The relative burden and risk in a new product remain matters of judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/621
- Related: [Starter fit and concern ownership](20261203-starter-principles-fit-pass-and-concern-ownership.md)
- Related: [Work a cut shifts to users](20261213-count-the-work-a-cut-shifts-to-users.md)
