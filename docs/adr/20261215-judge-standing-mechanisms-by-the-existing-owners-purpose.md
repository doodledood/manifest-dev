# ADR: Judge standing mechanisms by the existing owner’s purpose

## Status
Accepted — amended by 20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46: widens **Earn new standing mechanisms.** in `architecture.md` to check the standard library beside existing parts and name external lock-in among ongoing costs in surfaces v46

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
A mailing service that stores time ranges could hold room closures, but room
availability lies outside its purpose.

## Decision
Revise proposal 4 in `architecture.md`. Test fit as well as capability. Keep the
requirement for a real gap and the law or contract exception.

> **Earn new standing mechanisms.** Add a standing mechanism (service, scheduled job, dependency, vendor, or stored state) only when a current product requirement, failure, abuse, or bill exposes a gap existing parts cannot fill within their purpose. Choose the narrowest fit — each adds ongoing state, cost, and cognitive load. Yields when law or contract requires it before a gap shows.

## Alternatives Considered
A blanket preference for fewer services can couple two domains for the life of a
system.

## Consequences

### Positive
A service with a convenient API can be ruled out on domain grounds.

### Negative
A narrow new boundary can still carry ongoing operational cost.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-plan` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-widen-or-compose-within-one-concern
