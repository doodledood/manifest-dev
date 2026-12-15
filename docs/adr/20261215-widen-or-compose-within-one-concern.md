# ADR: Widen or compose within one concern

## Status
Accepted

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
The v36 reason warns that agents copy new concepts. In use it can push a caller to
extend a misplaced concept.

## Decision
Revise proposal 3 in `architecture.md`. Scope the reuse test to one concern. Retain
the comparison of effects and values, the cost of copies and the evidence for
yielding.

> **Widen or compose before adding concepts.** Within one concern, exhaust widening an input, setting, or contract, or composing existing mechanisms, before adding a field, setting, mode, abstraction, or domain term. Compare effects and carried values regardless of name — every concept burdens callers, readers, guards, and documentation, and later agents copy it until it sprawls. Yields when neither can express the need without changing existing meaning or incurring a concrete cost that outweighs the concept, naming the checked parts.

## Alternatives Considered
Forbidding reuse across callers would also prevent two clients from widening the same
equipment filter.

## Consequences

### Positive
Callers can share domain concepts without inheriting each other’s concerns.

### Negative
Reviewers must distinguish separate purposes from different names for the same effect.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-plan` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-judge-standing-mechanisms-by-the-existing-owners-purpose
- Narrows 20261211-widen-or-compose-names-the-sprawl-later-agents-copy to one concern.
