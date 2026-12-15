# ADR: Lead with the answer and decisive caveats

## Status
Accepted

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
A notice that leads with opening hours and puts an earlier booking cutoff in the
details can change what people do.

## Decision
Revise proposal 8 in `design.md`. Sharpen only the default side of the main-point
choice. Keep the expert alternative and the summary exception.

> **Show the main point directly.** Lead with the purpose, answers people need, next step and any caveat that changes the decision. Keep deeper rationale and secondary detail available on demand — people miss the point when it is collapsed or buried under its rationale. Yields when a summary must stand in for a point too large for the space.

## Alternatives Considered
Hiding every caveat would hide the booking cutoff. Leading with every reason would
bury it.

## Consequences

### Positive
People see what determines their next action even when they skip details.

### Negative
The author must distinguish a decisive qualification from background.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-guide` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-map-relationships-before-explaining-a-system
