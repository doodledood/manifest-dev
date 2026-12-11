# ADR: The ADR index is ordered by title, not by date

## Status
Accepted

## Area
ADR conventions

## Decided by
An agent in an unattended run, with no review, under the delegation in issue #478, which leaves the
choice of order to the implementer, within the user's assignment to fix that issue.

## Context
The index rule ordered rows by filename, and a filename starts with its date, so nearly every
change that adds a record appends its row at the end of the table. Two open pull requests that each
add a record then edit the same lines, and GitHub marks the later one as conflicting. A project
using manifest-dev reported the cost: GitHub does not run `pull_request` workflows while it cannot
build a pull request's merge commit, so that pull request's automated review never started, and
nothing said so. A `.gitattributes` `merge=union` line does not help there, since GitHub ignores
merge drivers when it decides whether a pull request conflicts. That project fixed it in its own
copy by ordering the index by title, which a later setup audit could have flagged as drift from the
shipped default.

Git's default text merge, the one GitHub uses, combines two insertions cleanly when an unchanged
line separates them, and conflicts when both land between the same two lines. A leave-two-out
simulation on this repository's 322 records with real `git merge` runs confirmed it: 40 random
pairs merged without a conflict, each merged index equal to a rebuild, and 10 pairs whose titles
sort next to each other all conflicted.

## Decision
The index orders its rows ascending by title — the record's `# ADR: ` heading with that prefix
stripped, as the ADR column shows it — lowercased by Unicode rules and compared code point by code
point, with the filename breaking a tie between equal titles. New rows land spread through the
table, so two changes that each add a record conflict only when their titles sort next to each
other: 1 pair in 161 on this repository's records, 1 in 126 among its newest 80, where date order
made every such pair conflict.

The Date column stays. The conventions say how to read records by date: sort by the Date column, or
list the directory by filename. They also note an optional `docs/adr/README.md merge=union` line
for projects that merge locally, saying that hosting services ignore it and that a rebuild puts
back in order any row a union merge misplaces. Every other rebuild rule is unchanged, so two
rebuilds still give the same bytes. A project takes the new order through setup-project's update,
which re-sorts its index once; later rebuilds change nothing.

The North Star's *Strategy choices in force* list keeps its own order. It changes only when a
`Strategy` record is written, superseded or retired, far less often than the index gains a row.

## Alternatives Considered
- **An index rebuilt by CI and never committed**: no conflict at all — Rejected: it needs a CI job
  in every project, many projects using these conventions run none (this repository runs no CI on
  pull requests), and an uncommitted index cannot be read where the records are browsed.
- **Order by a hash of the filename**: spreads rows as evenly as titles do — Rejected: nobody can
  scan a hash-ordered table for a decision.
- **Newest first**: keeps date order readable — Rejected: every new row lands on the same first
  line, so every pair still conflicts.
- **Area, then title**: groups related decisions — Rejected: records in the busiest area land near
  each other more often, which raises the conflict rate, and an Area relabel reshuffles the table.
- **Keep date order and add `merge=union`**: the smallest change — Rejected: GitHub ignores merge
  drivers, so pull requests still conflict.

## Consequences

### Positive
- Two open pull requests that each add a record almost never conflict on the index, so the later
  one's checks and automated review run.
- The order is still derived from the records, so the index stays rebuildable byte for byte.
- A decision is found by its title, the way readers search the table.

### Negative
- Reading the records in the order they were decided takes a sort by the Date column or a directory
  listing.
- Each project that takes the change rewrites its whole index once, and a check of its own that
  rebuilds the index needs the same sort key.
- Two records whose titles sort next to each other still conflict, and the later pull request
  rebuilds its index after merging the earlier one.

## Enforced by
`tests/test_adr_index.py` — `test_adr_index_equals_a_rebuild_from_the_records` rebuilds this
repository's index in title order; `test_two_record_adding_branches_merge_without_an_index_conflict`
merges two record-adding branches with git's default merge in a fixture repository and fails under
filename order; `test_a_rebuild_orders_rows_by_title_and_is_a_no_op_the_second_time` pins the
comparison and the tie-break. `tests/test_project_conventions_forks.py` keeps this project's
conventions and the shipped default identical.

## Revisit when
More than one of the next twenty pull requests in this repository that add a decision record shows
a merge conflict in `docs/adr/README.md`; read on those pull requests' mergeability on GitHub.

## Source
- Session: the run that fixed issues #478, #495 and #496, 2026-12-11.
- Narrows 20260809-adr-index-is-derived-from-the-records
- Related: 20261211-a-surfaces-concrete-layout-order-or-copy-is-not-worth-a-record
