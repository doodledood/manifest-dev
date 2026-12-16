# ADR: Settle repair scope before minimizing the diff

## Status
Accepted — amended by 20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41 so the scope includes reshaping owed

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the nine proposals
for the v39 starters. The owner retained merge approval.

## Context
Filtering a web calendar changes little but still lets the desk book a closed room.

## Decision
Revise proposal 6 in `code.md`. Compare diff sizes only among changes that deliver the
full repair. Keep the named next change exception.

> **Take the smallest sound diff.** Settle the design and scope first, including any root cause and sibling fixes owed. Among changes that deliver that whole result, take the one that alters least — a smaller diff costs less to review, understand and revert. Yields when the smallest route makes an already-named next change harder.

## Alternatives Considered
Repeating the rules for all sibling fixes here would give two lines control over
scope.

## Consequences

### Positive
The smallest change still covers every affected path owed by the repair.

### Negative
A local patch can look cheaper until the other paths have been checked.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks form and `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`
pins the version. The `rooms-plan` case in `verification/recipes/setup-project.md` needs human or agent judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/536
- Related: 20261215-judge-standing-mechanisms-by-the-existing-owners-purpose
