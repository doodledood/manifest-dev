# ADR: Keep execution bindings with the caller

## Status
Accepted

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
A receipt shared by a website and a desk can acquire a calendar URL and a printer
hook. Neither caller needs the other’s runtime.

## Decision
Revise proposal 5 in `architecture.md`. Treat bindings as another caller choice under
the existing handle. Keep test modes in their harness and genuinely shared mechanics
available.

> **Keep caller-specific choices and vocabulary with the caller.** Keep a caller's own decisions, concepts, labels and execution bindings (such as its endpoint or handler) out of shared contracts and logic. Internal test, QA and staging modes, flags and invariant bypasses belong in their harness, fixtures or environment — callers can change independently without inheriting another's wiring or exceptions. Holds without a yield. Mechanics all callers share alike, such as tracing or retries, belong to no single caller.

## Alternatives Considered
A separate wiring rule would repeat the ownership decision and invite different
exceptions.

## Consequences

### Positive
Clients can change their delivery mechanism independently.

### Negative
A binding shared by all callers still needs a judgment about ownership.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-plan` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-widen-or-compose-within-one-concern
