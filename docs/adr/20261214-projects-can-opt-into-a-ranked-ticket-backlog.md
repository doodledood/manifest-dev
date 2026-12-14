# ADR: Projects can opt into a ranked Ticket backlog

## Status
Accepted

## Area
Ticketing

## Decided by
The user for shipping a strictly optional backlog and keeping existing workflows unchanged.
An agent under explicit delegation, without personal review, for the design within those
bounds, including the narrow amendments to the Ticketing records below.

## Context
A project with many open Tickets pays for the same comparison on successive picks. A team
returning after a break needs to see both the order and what arrived in the meantime.
A second ready list would give the team two accounts of what it can start. Small stores
already get a fresh comparison cheaply and have no reason to maintain anything.

An effort and a repository need not coincide. GitHub limits a parent to
[100 direct children](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/adding-sub-issues).
A list of those children cannot represent every open issue in a larger repository.
A comment can hold a readable order beside a human's tracking text, but GitHub
[does not generally support conditional writes](https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api).
Two reviewers can both check the same edit time, write, and each see their own edit
succeed while the second edit discards the first.

## Decision
Use a standalone `Ranked backlog:` line in the existing store config. The
[setup and venue guide](../../claude-plugins/manifest-dev/skills/ticket-up/references/RANKED_BACKLOG.md)
defines the syntax, first plan, adoption and removal. Load it only in a configured scope.
Choose one order across the store or separate orders for selected efforts. Remove the
line to return to live comparison without migrating any Ticket.

The store owns membership and eligibility. The order saves one judgment per position,
the cost of waiting. Put open blockers first. An intake or reopen gets a provisional
position and a delta entry. An explicit planning request to `next-ticket` reviews the
delta or rebuilds the order. Closing a Ticket removes its entry and changes the evidence
for its dependents. The *Update rank* and *Confirm rank* rows belong in *Transitions*.
Neither confers execution authority. A planning-only request reports any observed
landing. The next ordinary reader still records it and closes the Ticket. This keeps a
review of priority from silently changing the live set it was asked to assess.

Compare exact live identities and changed evidence before using the order. Even a matching
count can hide a close and a new arrival. Read contenders live, compare across scopes by
delay loss, and fall back to full comparison if the effect of changes cannot be bounded.
A different executor can change which loss matters most.

Keep the durable change on the Ticket independent of publication. On GitHub the first
trusted root decides. Check both creator and last editor, even with a pinned ID. Publish
one complete edition under a shared writer or separate first-created writer notices.
Unlike a renewable lease, a notice is never displaced by elapsed time. A stranded writer
costs availability of the order until its stop is confirmed. Preserve the previous edition
until any continuation parts have been checked. A failed write leaves visible drift that a
reader can detect from membership, marks and history. The same requirements apply to a
local file in one working copy or a separate record in another tracker.

## Alternatives Considered
- **Derive everywhere.** This remains the default. It repeats a large comparison and gives
  returning planners no shared record of what changed.
- **Save scores or a ready queue.** A scalar hides which resource is scarce. Eligibility
  can change underneath a queue as soon as someone claims work or opens a pull request.
- **Append an event for each change.** Separate events prevent lost appends but every
  reader would have to replay the history to see an order. Keep separate intake evidence
  on each Ticket and serialize only publication of the shared view.
- **Retry whole-comment edits on a changed timestamp.** The check and edit can interleave
  with a second writer. Retrying a detected conflict cannot recover an undetected one.

## Consequences

### Positive
- A team can review arrivals together and usually limit detailed comparison to changes
  and contenders. A missed edit cannot hide an open ID from a complete inventory.
- Nobody needs a new scheduler, grant, priority field or mandatory tracker capability.

### Negative
- Every ranked read still needs a complete inventory. A venue without reliable change
  coverage can require full reads even when the order looks fresh.
- Publication depends on cooperating writers, complete reads and permissions. A venue
  outage, uncertain edit or unverified writer can make the order temporarily unusable.

## Enforced by
partly — `tests/test_ranked_backlog.py` checks membership, edge order, numbering, delta and
readback. `tests/test_ticket_automation_prompts.py` checks the scoped entry points and move
ownership. The `ranked` and `prefix-ranked` protocol models compare publication with and
without exclusion. The Ticket skill drives exercise intake, planning, dispatch and recovery.
Delay loss and the completeness of real venue evidence still require judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/529
- Amends 20260814-ticket-selection-minimizes-delay-loss-across-available-executors,
  20261019-the-comment-the-venue-created-first-decides-each-ticket-fact,
  20261108-the-ticket-protocols-moves-have-one-owning-table and
  20261109-whoever-reads-the-store-names-what-it-meets-and-records-a-persons-merge.
- Preserves native membership and the front-file boundary of
  20260809-group-github-tickets-by-sub-issue-membership-and-effort-label,
  the ownership rule of 20261107-automation-writes-beside-what-a-person-wrote-never-over-it
  and the landing boundary of 20261214-ticket-runs-stay-with-their-pull-requests.
