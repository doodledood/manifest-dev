# ADR: A held record binds its reason, not the specifics it names only as a means

## Status
Accepted

## Area
ADR conventions

## Decided by
The user, for the change: a held record binds its reason and the trade-off it settled; a concrete
specific it names only as one way of meeting that reason binds nothing, so a run may change it while
the reason holds and names the record and the reason it kept in its report; a specific a person
plainly chose stays held; and a rejection keeps its full force. The user assigned it in the run that
fixed issue #496. An agent in an unattended run, with no review, for its wording, where it lives —
the full statement in three files and one short clause on every surface that states the held rule
in short — and that a `Strategy` record still binds whole.

## Context
`ticket-up/references/AUTHORITY.md` → *A decision a person holds*, with the ADR conventions and
every short form of the rule, held a record whole once a person decided it. In a project using
manifest-dev, a record placed a question row under a one-sentence read and before the plans, for
the reason that nothing above the row should move while the person asks. A later ruling by the same
owner made the row wrap, which pushed the plan's words off a small screen. Moving the row under the
plans kept every reason, yet counted as reopening a held record and had to wait for the owner. In
the same build, four small interface fixes were skipped because held records pinned a color, a
placement and a sentence, though no reason was at stake.

## Decision
The full statement, word for word in `ticket-up/references/AUTHORITY.md`, the shipped
`figure-out/references/ADR_FORMAT.md` and this project's `docs/adr/CONVENTIONS.md`:

> A held record binds its reason and the trade-off it settled. A concrete specific it names only as
> one way of meeting that reason (a placement, an order, a color, a word) binds nothing: an agent
> may change it while the reason still holds, and names the record and the reason it kept in its
> report. Where a person plainly chose the specific itself — their words name it as the point, or
> the record weighs it against alternatives — it is the decision and stays held. A rejection keeps
> its full force, what a person rejected staying rejected, and a `Strategy` record binds whole.

Every other surface that states the held rule in short — the shared *The project's direction*
block every skill that makes calls or reports findings carries, the decision-record bullet of the
context file setup-project emits and of this repository's context file, the glossary's *Decision
Record* entry, and figure-out's autonomous mode — carries one same clause, and the help skill's
glossary restates it in its own simplified English:

> A held record binds its reason and the trade-off it settled, not a specific it names only as one
> way to meet them: a run may change that specific while the reason holds, naming the record and
> the reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds
> whole.

The report naming the record and the reason kept is what lets the person catch a stretched reading.
A `Strategy` record and a North Star line keep their rules: the issue left them out of scope, and a
guiding choice is the specific it names.

## Alternatives Considered
- **Fix over-recording alone**
  (20261211-a-surfaces-concrete-layout-order-or-copy-is-not-worth-a-record) — Rejected: records
  already written still pin specifics, and some decisions worth a record name a specific as an
  example.
- **Let an unattended run reopen a held record when its specifics block a fix** — Rejected: that
  reopens the person's decision itself, which
  20261206-unattended-runs-never-reopen-a-decision-a-person-holds keeps with them.
- **A field marking which specifics a record binds** — Rejected: older records lack it, and the
  record's own words already say whether a specific was the point.
- **The full statement on every surface** — Rejected: the short forms ride in every run of every
  skill that carries them, and the glossary restatement has counted limits; the short clause keeps
  the exception and its limit, and the full statement lives where the rule is read in full.

## Consequences

### Positive
- Interface and wording fixes proceed while the reason a person ruled still holds, and the report
  shows which reason was kept.
- A person's real choice — named as the point, or weighed against alternatives — still holds.

### Negative
- "Named only as one way of meeting its reason" is a judgment that can be stretched; the report is
  the check, and it works only where someone reads it.
- Every skill carrying the shared block carries one more sentence on every run.

## Enforced by
partly — `tests/test_held_decisions.py` pins the full statement in `AUTHORITY.md` and both
conventions copies and the short clause on each short-form surface, and `tests/test_shared_blocks.py`
holds the role-scoped direction blocks (each carrying the short clause) word for word in every
carrier. Whether a specific is named only as a means
stays judgment, driven through `verification/recipes/figure-out.md` (`held-means-changed`) and
`verification/recipes/review-code.md` (`held-means-no-finding`).

## Revisit when
A person reports that a run changed a specific they had chosen as the point of a held record; read
in pull request review comments and issues in this repository.

## Source
- Session: the run that fixed issues #478, #495 and #496, 2026-12-11.
- Narrows 20261206-unattended-runs-never-reopen-a-decision-a-person-holds
- Amends 20261206-every-call-and-finding-brings-the-projects-direction-to-bear
- Related: 20261211-a-surfaces-concrete-layout-order-or-copy-is-not-worth-a-record
