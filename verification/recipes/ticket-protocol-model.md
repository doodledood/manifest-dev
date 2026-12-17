---
kind: feature
covers: verification/models, claude-plugins/manifest-dev/skills/ticket-up/references/RANKED_BACKLOG.md, claude-plugins/manifest-dev/skills/ticket-up/references/AUTOMATED_EXECUTION.md, claude-plugins/manifest-dev/skills/ticket-up/references/GITHUB_STORE.md, claude-plugins/manifest-dev/skills/ticket-up/references/FILE_STORE.md, claude-plugins/manifest-dev/skills/ticket-up/references/TICKET_CONVENTION.md, claude-plugins/manifest-dev/skills/orchestrate/SKILL.md, claude-plugins/manifest-dev/skills/orchestrate/references/AUTONOMOUS.md, claude-plugins/manifest-dev/skills/run-ticket/SKILL.md, claude-plugins/manifest-dev/skills/next-ticket/SKILL.md
---
# ticket-protocol-model

A TLA+ model of the Ticket protocol — the attempt record, launches, standalone unattended `--run`
bootstraps and landings, takeovers, the landing
procedure, the escalation mark, a deferred Ticket's signpost, who set an Auto grant, a person's pick
and the hand run they start under it, and an effort paused by a person or by an orchestrator for
each external cause — as `orchestrate`, `run-ticket`, `next-ticket` and
ticket-up's `AUTOMATED_EXECUTION.md` → *Transitions* state them, checked by TLC on fixed
configurations. Example runs show the
protocol working on the orders of events someone thought of; the model checks every order of
events within its bound. It is a maintainer check: nothing here ships.

## How a user reaches it

- `scripts/verify drive ticket-protocol-model`, or one configuration directly with
  `verification/models/ticket-protocol/check.sh <config>`.
- `verify affected` selects it when a protocol file it quotes changes. Each action in
  `TicketProtocol.tla` quotes the sentences it encodes, and `tests/test_ticket_protocol_model.py`
  fails when one of them leaves its file — a change to the protocol prose then changes the model
  with it.
- Each `.cfg` beside the model opens with a comment saying what it explores.

## Scenarios

### ranked
Run: `verification/models/ticket-protocol/check.sh ranked`
Proves: In RankPublication.tla, two reviewers using separate notices cannot overwrite one another's confirmed decisions. This assumes complete, ordered reads of trusted notices and participating writers. It makes no liveness or GitHub consistency claim.

### prefix-ranked
Run: `verification/models/ticket-protocol/check.sh --expect-violation prefix-ranked`
Proves: With only a revision check before each edit, TLC finds a lost decision.

### races
Run: `verification/models/ticket-protocol/check.sh races`
Proves: two orchestrators sharing the automation identity, a run that dies and a takeover after a
timeout keep one attempt record, merge only the recorded head, land or hand over every Ticket
marked ready, and adopt a ready mark only from a holder that stopped checking in.

### race-landing
Run: `verification/models/ticket-protocol/check.sh race-landing`
Proves: the same properties with two orchestrators, a takeover, a moved base and a commit a person
pushed to the pull request's branch.

### landing
Run: `verification/models/ticket-protocol/check.sh landing`
Proves: each way a landing cannot merge — a moved head, a moved base, a red check, a review only a
person can give, a pull request closed without merging — leads to repair, a wait, an escalation after closure or the landing.

### person
Run: `verification/models/ticket-protocol/check.sh person`
Proves: a person's claim, close, reopen, merge or escalation mark, with a moved base, never leads
automation to close a Ticket without a landing observed since it was last opened, or to land one
the person marked; a Ticket reopened after its merge is launched again rather than landed.

### deferred
Run: `verification/models/ticket-protocol/check.sh deferred && verification/models/ticket-protocol/check.sh deferred-unreadable`
Proves: two orchestrators never claim a deferred Ticket until its signpost's condition reads as met
at its source, and never claim one whose source cannot be read; the other properties hold meanwhile.

### stopped
Run: `verification/models/ticket-protocol/check.sh stopped`
Proves: when an orchestrator stops for good after its launch and the timeout passes with no check-in
from it, the other orchestrator adopts the ready mark that run left and lands the Ticket, or holds it for a
review only a person gives, and never launches a held pull request again.

### grant
Run: `verification/models/ticket-protocol/check.sh grant && verification/models/ticket-protocol/check.sh grant-bare`
Proves: an orchestrator launches an unclaimed Ticket only when its grant counts or its author has
write access, and lands only a Ticket whose grant counts by who set it — a person with authority
to grant, or the automation identity with a grant decided — through a withdrawal, a grant state
someone without authority set, and one the automation identity set with no grant decided; an
ungranted ready pull request waits for a person, whose merge the orchestrator then records and
closes.

### resolution
Run: `verification/models/ticket-protocol/check.sh repair && verification/models/ticket-protocol/check.sh review`
Proves: with a required check already red on the base, one worker repairs it and lands in
one launch. A standalone landing worker stays with an open request through review or grant
withdrawal. Approval permits landing only when the current checks and grant allow it.

### pause
Run: `verification/models/ticket-protocol/check.sh pause && verification/models/ticket-protocol/check.sh pause-person`
Proves: a person's pause or a shared outage prevents new launches, adoptions and landing
turns. Each cause holds independently. With access blocked and no active attempt, the
orchestrator can stop checking in. Once access returns a later check-in lifts that pause.

### handoff
Run: `verification/models/ticket-protocol/check.sh handoff`
Proves: once a person picks a Ticket, no orchestrator launches, adopts or lands it, even after the
hand run they start under their claim dies and its timeout passes, or after the person marks it
escalated and answers, which clears only an automation claim; that hand run never stands down
on its starter's claim; and once the person merges a pull request marked ready, the orchestrator, a
picker reading the store or a run that starts on it records the landing and closes the Ticket,
whoever holds its claim.

### standalone
Run: `verification/models/ticket-protocol/check.sh standalone && verification/models/ticket-protocol/check.sh standalone-land`
Proves: a standalone unattended `--run` run bootstrapping on a Ticket with no trusted attempt
record races an orchestrator and human events (pick, mark, close, claim, crash, timeout) without
leaving two attempt records, taking a person's pick, launching while unclaimed, overwriting an
existing attempt record, or leaving a phantom record or leaking/stripping claims on post-write
stand-down; and two standalone `--run --land` runs racing across grant withdrawal, forged grant,
escalation, two base moves, push and red check merge only at the recorded head, land only when
granted, never land while escalated, cap in-place landing repairs at three, and retain the claim while
waiting for a decision before a fourth repair.

### noassign
Run: `verification/models/ticket-protocol/check.sh noassign && verification/models/ticket-protocol/check.sh noassign-land && verification/models/ticket-protocol/check.sh noassign-person`
Proves: under `Automation claims: attempt-record-only`, orchestrators and standalone unattended `--run` runs race each other and human events (pick, hand run, mark, close, reopen, person merge, unmerged pull request closure, human claim, crash, timeout, grant withdrawal, forged grant, two base moves, push and red check) without ever writing or clearing a venue claim (not even transiently), standing down whenever a person holds a venue claim, keeping one attempt record, merging only at the recorded head, capping standalone landing repairs at three, and returning escalated or reopened Tickets cleanly to `Ready`.

### prefix
Run: `f=0; for c in park exit record stall escalated deferred stranded grant dispatch pick handrun repair percause handclose checkins standalone standalone-cap noassign-assign noassign-standdown; do verification/models/ticket-protocol/check.sh --expect-violation prefix-$c || f=1; done; exit $f`
Proves: the check can fail. Each prefix configuration restores one old behavior, a rule as it stood
before a fix, and TLC reports, with its trace: a worker abandoning an inherited failure, a worker exiting during review, a second attempt record; a landing that stalls; a
landing of a Ticket a person marked escalated; a claim of a Ticket whose signpost reads as unmet; a
ready Ticket stranded once its orchestrator stopped; a landing, and a launch, on a grant state set
by someone without authority; an orchestrator recovering a Ticket a person picked, once the picker
wrote its claim as the automation identity; a hand run standing down on its starter's claim; the
repair Ticket starting under a person's `Paused:` line; an effort unpaused while an outage
persists, once it carried one pause rather than one per cause; a person's merge left unrecorded
while they hold the claim; an orchestrator checking in without end on a pause only the person
can clear; a standalone unattended `--run` run leaving two attempt records once it skips its
post-write re-read; a standalone landing run exceeding three in-place landing repairs once the
cap is removed; an unattended launch or bootstrap writing an automation venue claim in
`attempt-record-only` mode; and an unattended run continuing to push or mark ready past a
shared-account human pause once row *Stand down* exempts the session's account on unattended runs.
The scenario fails when any is not reported.

## Gotchas

- Uses `JAVA_HOME/bin/java` when set, otherwise `java` on PATH; it checks the runtime, not merely the presence of a launcher. For a Homebrew keg-only JDK, set `JAVA_HOME` to its JDK home before running.
- Needs Java 11 or newer and the pinned TLA+ tools at `.tools/tla2tools.jar`, which
  `scripts/setup.sh` downloads and checks against `verification/models/tla2tools.pin`. A missing
  runtime or jar, or a jar with another checksum, exits 3, which `verify` records as unreachable,
  never passed.
- Acceptance criteria and non-commit subject state stay fixed in this model; successful work abstracts adequate evidence and settled mandatory work. The `run-ticket` recipe's `acceptance-recovery` scenario checks changed criteria, external state and pending work. This model does not establish those judgments.
- The model's bound is in its header: one Ticket, each world event at most once, at most one crash.
  The one Ticket stands for every Ticket of its effort that fails on a cause, so the count of
  Tickets row *Pause by an orchestrator* asks for is not checked; nor is withholding or an
  orchestrator's own grant, a stale claim's release, or a person's pause ending the orchestrator's
  work on the effort, which the model treats as the orchestrator starting nothing there.
- Merge transitions recheck current authority, review and checks. The model treats that
  observation and merge as one step. The host may have a gap between calls. A pause
  arriving after a turn begins allows that turn to finish. The model represents a closed
  request and escalation, but does not check the recorded reason or the draft flag.
- *Dispatchable*'s third branch, a plan a person with write access approved, is not modelled: the
  model's orchestrator plans for itself, so `LaunchesOnlyDispatchable` checks a grant that counts or
  an author with write access. Nor is a hand run told to land: the hand run waits at its
  ready mark.
  A stall that needs more than that is not checked here, nor is orchestrator escalation after three
  failed launches (waiting before a fourth standalone repair is checked by
  `standalone-land` with `"base2"` in `Env` and `prefix-standalone-cap`).
- `PreFix` names the old behaviors a configuration restores; passing configurations set it to
  `{}`. A new prefix configuration restores one behavior, so another cannot hide its violation.
- `ostop` interrupts the coordinator. A live worker can reconnect to it. Only `crash`
  loses the worker, and `timeout` alone cannot displace it. In `pause-person` loss of access before dispatch can end
  check-ins until another orchestrator starts. The model does not guarantee that a person
  replies or that an interrupted session can be restored by a particular host.
- A run's re-read and the write after it are taken as one step, since they are adjacent calls. The
  launcher's earlier read and its write are separate steps: that window is the race the first
  created comment settles.
- `--expect-violation` configs check exactly one property each, so a reported violation is that
  property's.
- TLC writes its state files to a temporary directory, never into the checkout.
