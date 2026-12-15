# ADR: Map relationships before explaining a system

## Status
Accepted

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
Walking through two booking clients in sequence can obscure the check both use and the
different output each produces.

## Decision
Revise proposal 9 in `writing.md`. Keep the map in writing (option A), only where a
project writes architecture docs, guides or explanatory narratives. Keep the
progression from a simple baseline and the lookup exception.

> **Explain systems as a problem-driven progression.** When readers need to see how parts connect, open the explanation with a diagram or spatial map. Start with the simplest case and show what problem remains to justify each next stage — readers can place each part and see why it exists. Yields for short reference lookups.

## Alternatives Considered
Adding this to the design rule about form (option B) would narrow the exception
for reading content. A diagram for every
multi-part explanation would burden simple sequences.

## Consequences

### Positive
Readers can locate each part before learning what problem it solves.

### Negative
A useful map must stay accurate as relationships change.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-guide` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-lead-with-the-answer-and-decisive-caveats
- Amends 20261211-starter-principles-take-the-owners-verdicts-on-issue-494 for system explanations.
- Preserves 20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence.
