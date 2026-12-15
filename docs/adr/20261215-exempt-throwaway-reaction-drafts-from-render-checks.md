# ADR: Exempt throwaway reaction drafts from render checks

## Status
Accepted

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
A sketch discarded after a choice between layouts could require a full render sweep
even where the adjacent accessibility rule already yields.

## Decision
Accept proposal 7 in `design.md`. Exempt the throwaway sketch. The one-render minimum
belongs to known fixed content in a fixed viewport.

> **Inspect real renders against worst real content.** Check actual renders across target viewports with harsh real content (such as long, empty, numerous, translated or missing items) and show the check with the change — code and tidy samples hide broken layouts. Yields for a throwaway draft made for reaction, or for fully known, fixed content in a fixed viewport where one render suffices.

## Alternatives Considered
Exempting every draft would also let a release candidate skip checks against long or
missing content.

## Consequences

### Positive
A reaction sketch needs no render check. A sign with fixed text and size needs one.

### Negative
A sketch later chosen for delivery must be checked for its new use.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-guide` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-scale-optional-review-and-polish-to-intended-use
- Amends 20261211-starter-principles-take-the-owners-verdicts-on-issue-494 for reaction drafts.
