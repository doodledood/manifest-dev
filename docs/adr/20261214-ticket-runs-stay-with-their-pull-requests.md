# ADR: Ticket runs stay with their pull requests

## Status
Accepted

## Area
Ticketing

## Decided by
The user, for repairing inherited check failures and staying through merge or recorded closure. An agent in an unattended run, with no review, for the delegated choice of how to handle shared pauses, turn assignment and recovery within those bounds.

## Context
A worker can encounter the same failing test on its branch and on the target branch.
A second Ticket then needs a new grant, a slot and a merge before the first worker can
finish. A worker that leaves at readiness also loses the session that can answer review
questions, update the branch and repeat the checks.

## Decision
Keep the worker responsible for its pull request, including a draft. It fixes required
checks on its branch even when the base fails too. It moves an independent change off a
stalled stack onto the default branch and verifies the result there. An essential dependency
still needs resolution within the assignment.

The ready mark records the verified head and base. The coordinator assigns one landing
turn at a time. The worker yields the turn during a wait and keeps the thread. The owning
agent relays decisions back into it. A fourth consecutive repair needs a decision on
how to proceed. Before merging, the worker checks current authority, checks, protections
and the exact commits again. Neither a green check nor a review grants Auto.

A worker finishes after it observes the merge or, when landing truly cannot proceed,
confirms closure of its own request and records why on the Ticket. It keeps unfinished
work open on the Ticket. A coordinator checks its open requests against the store and
recovers interrupted work only within its scope. A live session keeps its work even if
its start time is old.

Keep separate pauses for shared external causes that code cannot fix. A pause blocks
all new turns and launches equally. Preserve a person's pause. Retire an obsolete
automation pause for a code failure and reuse any fix already made.

## Alternatives Considered
- A separate repair Ticket can avoid duplicate edits. It also blocks unrelated work
  and can wait for a grant nobody knows is needed. Order overlapping changes and
  bring in the first fix that lands instead.
- Giving every ready worker its own merge decision would lose the coordinator's
  ordering of changes against a moving base.

## Consequences

### Positive
- The worker that saw the failure can verify the repair and explain it to the reviewer.
- A wait releases the landing turn for other work, and a ready mark still supports recovery.

### Negative
- A wait can keep a session alive indefinitely. A host that loses the session needs
  the durable record and a coordinator that checks for abandoned requests.
- Two independent runs may start fixing the same failure before either fix lands.

## Enforced by
partly — `tests/test_ticket_automation_prompts.py` checks the shared procedure and its callers.
`tests/test_orchestrate_sort.py` covers live and abandoned ready marks. The `resolution` and
`prefix` scenarios of `verification/recipes/ticket-protocol-model.md` check inherited failures
and review waits against the old behavior. The `red-base` and `pr-resolution` drives exercise
the skills. Recognizing a genuinely impossible landing and verifying ownership on a real
host still require judgment.

## Source
- Session: Ticket landing and recovery decision, 2026-12-14.
- Related: amends
  20260812-auto-ticket-completes-after-required-landing,
  20261018-orchestrate-lands-and-run-ticket-stops-at-a-ready-pull-request,
  20261018-a-ticket-without-auto-runs-until-it-needs-a-person-and-never-lands-on-its-own,
  20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep,
  20261018-the-tickets-attempt-record-carries-its-manifest-progress-and-run-facts,
  20261019-every-way-a-landing-cannot-merge-relaunches-or-escalates,
  20261019-one-cause-failing-several-runs-pauses-the-effort-once,
  20261102-a-landing-fixes-what-it-meets,
  20261107-a-ready-mark-whose-orchestrator-stopped-is-adopted-not-relaunched,
  20261107-automation-writes-beside-what-a-person-wrote-never-over-it,
  20261108-the-ticket-protocols-moves-have-one-owning-table,
  20261109-a-pause-only-a-person-can-clear-ends-the-check-ins,
  20261203-standalone-run-ticket-bootstraps-the-first-attempt-record.
