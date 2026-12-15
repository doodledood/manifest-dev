# ADR: Start architecture from domain rules

## Status
Accepted

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
A proposal for room closures can assume a new service before anyone has asked what a
closure means.

## Decision
Revise proposal 1 in `architecture.md`. Add this line before choosing the concern
owner. Identify what the model must express before looking for a proven model.

> **Start from the domain rules.** Before choosing boundaries, schemas or delivery slices, reduce a proposal to the facts, relationships and rules essential to its outcome — suggested services, tables and phases can become permanent obligations by accident. Yields where the owner or a binding constraint fixes that choice.

## Alternatives Considered
Starting with the proposed components makes their coordination part of the problem by
default.

## Consequences

### Positive
Incidental phases can drop out while binding choices survive.

### Negative
Whether a prescription binds may need a question to the owner.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-plan` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-widen-or-compose-within-one-concern
