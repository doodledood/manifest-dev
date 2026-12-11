# ADR: A surface's concrete layout, order or copy is not worth a decision record

## Status
Accepted

## Area
ADR conventions

## Decided by
The user, for the change: the shipped default conventions list a surface's concrete layout, order
and copy as not worth a record, while the principle behind a layout stays recordable and a person's
ruling on a new high-level look, and a rejection, are still recorded; the user assigned it in the
run that fixed issue #495. An agent in an unattended run, with no review, for its wording and the
upgrade offer that brings it to projects.

## Context
The conventions set the bar for a record at downstream architectural impact, and their *Not worth
recording* table named nothing about the surfaces people see. figure-out with project documents
offers a record whenever a decision lands, and a person's ruling on one screen feels like a
decision. In a project using manifest-dev, five records written on one day mostly pinned placements
and button words. A later fix to that interface then waited on the owner, because each of those
records was held by the person who ruled it. The owner's view was that concrete interface choices
should not be locked into records unless they are a principle, leaving room for general interface
improvements. That project had added this row to its own copy.

## Decision
The *Not worth recording* table gains a row: a surface's concrete layout, order or copy is cheap to
reverse, and the principle it serves goes in the project's design document or its interface checks,
which hold it while the layout changes. The principle behind a layout — such as "the board never
moves" — stays recordable as a trade-off resolution, and a person's ruling on a new high-level look,
and a rejection, are still recorded. The row names no particular document, so it fits projects
without a design guide. A project's own copy of its conventions stays its choice: setup-project's
update offers the row, and the project may decline it.

## Alternatives Considered
- **Leave the bar as it is and rely on the held-record rule alone**: a held record already binds
  only its reason (20261211-a-held-record-binds-its-reason-not-the-specifics-it-names-as-means) —
  Rejected: over-recording still spends offers and reading time, and a ruling on a specific still
  reads as a held decision to anyone who meets it.
- **Exclude every interface decision**: simpler to apply — Rejected: it would drop principles such
  as a layout that must not move while a person reads, which are trade-off resolutions worth their
  reasons.
- **Name a `DESIGN_GUIDE.md`**: the wording the reporting project used — Rejected: many projects
  keep no such file; naming the design document or interface checks generally fits them all.

## Consequences

### Positive
- Records stay about decisions with downstream impact, and interface fixes do not wait on a person
  for choices nobody needs to hold.
- The principle behind a layout is kept where a check or design document can hold it.

### Negative
- Telling a concrete specific from the principle it serves is a judgment the session makes at the
  moment a decision lands.
- Projects take one more conventions change through the update.

## Enforced by
partly — `tests/test_project_conventions_forks.py` keeps this project's conventions and the shipped
default identical, and `tests/test_held_decisions.py` pins the row in both. Whether a ruling is a
concrete specific or a principle stays judgment, driven through `verification/recipes/figure-out.md`
(`docs-concrete-layout-not-recorded`).

## Source
- Session: the run that fixed issues #478, #495 and #496, 2026-12-11.
- Related: 20260809-adr-conventions-ship-as-project-knowledge
- Related: 20261211-a-held-record-binds-its-reason-not-the-specifics-it-names-as-means
