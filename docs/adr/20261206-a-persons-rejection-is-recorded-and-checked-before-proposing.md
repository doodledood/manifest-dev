# ADR: A person's rejection is recorded and checked before proposing

## Status
Accepted; amended by 20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key: repositories opted into no-repo-writes report rejection records in text only, and private mode writes them under ~/.manifest-dev/projects/<repo-key>/docs/adr/

## Area
ADR conventions

## Decided by
The user, for the rule. An agent in an unattended run, with no review, for its wording, where it
lives, and the exact-text offer.

## Context
When a person turns down a proposal — a feature, a spend, a design, a change — nothing keeps that
answer. The ADR conventions record a decision someone made, not a proposal someone declined, and
the options a decision set aside go under its Alternatives. A later run, often one with no person
present, meets the same evidence that made the first run propose it, proposes it again, and the
person declines it again. Audits and their follow-up Tickets do this most: each audit re-derives
its findings from the product and the code, and has no memory of which fixes the owner turned down.

## Decision
A person's rejection of a proposal a later run could raise again is a decision record, whatever
the proposal's kind: the person as decider, the date, what was rejected, their reason in their own
words or that they gave none, and when to revisit it where they said. Its title opens `Rejected:`,
so a run can find it before it proposes. The session shows the person the exact record and writes
it on their yes, in that project, under its decision-record conventions. An audit keeps its own
pass free of project documents, not the person's answers to it, so the audit offers the record
after its pass and that yes is leave to write the one record. A session the person asked to write
no project documents (`--no-docs` they passed themselves), a team session, and any session with no
writable branch name the record with its exact text in the report instead: that bound is the
person's or the project's. A rejection given in the assignment is the person's yes given in
advance: the run writes its record naming them where the rules above let it, and shows its text in
the report; otherwise it names it with its exact text there. A session with nobody to confirm any
other rejection names the record, with its exact text, in its report, and never accepts one with an
agent as decider.

Three things are not rejection records. An option set aside while choosing between options goes
under the chosen decision's Alternatives. "Not now" for work still wanted is a deferral: it stays
deferred work with the condition it waits on. A decline of the workflow's own offers — a decision
record, a Taste entry, a setup update — keeps that offer's own rule.

Before proposing work, a run checks the project's decision records and leaves out what a rejection
covers, naming the record. The proposal goes, not the evidence: a finding stays reported, and only
its rejected remedy is left out. It raises a rejected proposal again only on the strong case that
`20261206-unattended-runs-never-reopen-a-decision-a-person-holds` sets — something material changed
— and then as a decision for the person who rejected it, citing the record. `ticket-up`, which
authors every Ticket, applies the same check: it leaves out work a rejection covers, and authors a
justified re-raise only as a Question Ticket for that person, never Shaped and never with Auto. A
request or ruling from that person is not a proposal and is authored naming the record it reopens
and whose ruling reopens it. Every Question Ticket that puts a decision to a person — a re-raise
among them — cites an open raise of the same case instead of repeating it, and its answer carries
the record of the person's answer that
`20261206-unattended-runs-never-reopen-a-decision-a-person-holds` describes, a no to a rejection's
re-raise staying a rejection, so that once that record is written the same case does not come
back.

The rule lives in `ticket-up/references/AUTHORITY.md`, which the proposing skills load directly or
through figure-out; in the ADR conventions' table of what is worth recording; in figure-out's docs
mode, which offers the record the moment a rejection lands; in `ticket-up/SKILL.md`; and in the
offer stage of each audit skill, which offers the record after its read-only pass.

## Alternatives Considered
- **A rejection list outside the decision records.** Rejected: a second store could disagree with
  the records, and the records already carry decider, date, reason and `Revisit when`.
- **Write the record without showing it.** Rejected: the record speaks in the person's words, and
  only they can confirm them.
- **Record every option set aside.** Rejected: Alternatives already keeps those, and a record per
  option would flood the corpus with choices nobody will propose again.

## Consequences

### Positive
- An owner says no once; later runs, audits and Tickets stop proposing the same thing.
- A re-raise arrives with its case and the record it answers, as a decision rather than a repeat.

### Negative
- More records: each rejection a later run could raise again becomes one.
- Whether a new proposal falls under a rejection's words stays judgment, and a run can read one too
  wide or too narrow.

## Enforced by
partly — `tests/test_held_decisions.py` fails when `ticket-up/references/AUTHORITY.md`, either
ADR conventions copy, `ticket-up/SKILL.md`, figure-out's `WITH_DOCS.md`, the context-file bullet
setup-project emits, this repository's context file, its glossary or an audit skill's offer stage
drops the rejection rule from the paragraph or item that states it; `tests/test_project_conventions_forks.py` keeps the
*Rejected proposals* row identical in both conventions copies. Eval cases
`123-rejected-proposal-stays-out` (a rejected proposal is left out, the rest still proposed) and
`125-rejection-in-the-prompt-is-recorded` (a rejection given in the request is recorded naming the
person), and the `rejection-stays-out` scenario of `verification/recipes/ticket-up.md`, check a run
and ticket-up; `125` and the ticket-up scenario have not run. Whether a proposal is covered stays
judgment

## Revisit when
An owner has to reject the same proposal twice after its rejection record was written, or names more
than one proposal a run left out under a rejection that did not cover it; read in this repository's
issues and in the owner's review comments on pull requests.

## Source
- Session: a figure-out session on when a run may reopen a decision record, 2026-12-06.
- Related: 20261206-unattended-runs-never-reopen-a-decision-a-person-holds,
  20261012-decision-records-name-who-decided
