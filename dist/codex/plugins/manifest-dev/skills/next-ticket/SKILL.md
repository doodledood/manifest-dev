---
name: next-ticket
description: 'Read the project''s Ticket store, choose the single best Ticket for the human-plus-AI session to work on now, claim it, and present it with the reason it leads. Use when asking what''s next, what should I work on, or pulling the next Ticket from the backlog. Selection stops after presentation; execution belongs to run-ticket or the person holding the claim.'
---

# next-ticket

Choose the first ticket in the best feasible path toward the project's goal.
Account for what the choice rules out and what remains useful if work stops. How you find it is yours.

## What it is for

The person starts work with that Ticket already theirs, everything the store holds about it in front of
them, and the reason it leads; whoever reads the same store next sees that it is taken. A bare invocation is
answered, not met with a question about which effort.

## What fails a pick

- **Waiting cost more elsewhere.** An explicit store or effort priority override decides where it
  reaches; otherwise the convention's expected delay loss does (*Priority*): what project value is lost
  while each strong candidate waits for the other's constrained human attention. What ranks is a
  **human-plus-AI session**, not unaided human work, so only the attention needed until the
  human-dependent uncertainty, taste or authority is resolved counts.
  Do not infer days from traditional feature size or apply a fixed agent-speed multiplier. Where the
  difference in length does not materially change what is lost, shorter work is only a tiebreak, as is an
  effort already in flight. A type is no input, and no numerical score is made up or saved.
- **It leaned on a runner that may not exist.** Auto matters only when project context or configured
  automation establishes that unattended capacity is available soon enough to take that Ticket; then similarly
  valuable work needing a person can beat it, but never gets a hard preference: an Auto Ticket still wins
  when its delay loss is larger. Auto alone proves authority, not that a runner exists.
- **It was not ready.** Take candidates only from the open set in scope and keep only ready Tickets, as
  *Transitions* defines them, reading each deferred Ticket's `Revisit when` source on every pick once
  its dependencies have closed. A missing observation or a pending decision can explain an empty ready
  set. Neither becomes a ready build because the expensive work is already finished.
- **It was half read.** A Ticket is everything its venue holds for it, not the item body alone; the
  venue reference names those surfaces. Read every candidate whole, not just the ones already looking
  strong: reading attached context only for front-runners lets the ranking decide what informs the
  ranking. Closed history, a file store's `done/` archive included, is read only where a priority
  override needs it as evidence, and only the recent part.
- **It crossed a line people set down.** A candidate whose work would cross a line of the project's
  direction that covers it, with no departure a person chose, is surfaced with that clash rather than
  picked.
- **The person's limits were left out.** They may tell you how much time, money or token budget
  remains, what carries over after a stop, and any hard deadlines, minimums or required fallback. Even
  if the first Ticket fits, a saved choice included, compare what else each choice leaves room to do.
  Without stated limits, use the usual delay-loss comparison. Ask about a limit only if the answer could
  change an important pick and is worth the interruption. If no ready Ticket can yield useful progress
  under the limits and claiming one would block someone who can, make no pick or claim: say why the
  work is ready but best left available.
- **It did more than pick.** Do not execute it, invoke `run-ticket`, or choose a workflow on the user's
  behalf; selection and execution are separate actions. Selection never edits a `Revisit when` line, a
  decision record or the North Star; changing one needs its own assignment and authority.

## Scope

**A ranked backlog.** Only for a scope that `Ranked backlog:` in store config enables, load
`../ticket-up/references/RANKED_BACKLOG.md`. For picks, *Reading the order* replaces the full comparison
only where its checks allow it, and *Close and reopen* applies on tidy closes. An explicit request to
plan it never selects or tidies: resolve the requested scope read-only and, where that finds one valid,
supported match, use *Planning* and return; where it does not, explain the gap and stop without writing.

**Finding the store.** `tickets/store-config.md` names the venue, unless the project's own context file
says the store lives elsewhere. A GitHub venue means the store is that repo's issues under the efforts'
tracking issues: query it instead of reading files. Without either, read `references/NO_STORE.md`. If
the store config carries an unrecognized or conflicting `Automation claims:` setting — including a
shared account without `Automation claims: attempt-record-only`
(`../ticket-up/references/AUTOMATED_EXECUTION.md` → *The automation identity*) — report the conflicting
line and exact setting needed and stop before claiming.

**Candidates.** When the conversation is already about one effort, scope to that effort. Otherwise
enumerate every effort with open Tickets from the venue itself — `tickets/<effort>/` in a file store, or
effort labels on one open-issues query in GitHub — and compare their ready Tickets together; an effort
order that the store deliberately declares is explicit operator policy and wins over that comparison.
Read the front file of each effort in scope for its destination and priority override. Across efforts, weigh the destinations against the goal and measures
of the project's North Star where it has them (`NORTH_STAR.md`, or wherever the context file says; its
*Goal* and *How we know* sections, or the `Winning, and the number watched` field of the older
nine-field form), and say so in the why-line.

## Claim it, then present it

Write the claim as part of naming the pick — a `Claimed by:` line, an assignee, the venue's equivalent —
and report it as done rather than asking first: a pick that leaves no trace means everyone reading this
store names the same one. Claim on every venue and say what the claim reaches: on a shared tracker it
holds against everyone, while in a file store it records intent for the next reader of this checkout and
reaches nobody working in another. Write the claim as *Transitions*, row *Pick*, says: in default
`venue` claim mode, a claim written as the store config's automation identity — the account unattended
runs claim with — would read as an interrupted unattended attempt, which unattended work then resumes on
the Ticket the person is working; under `Automation claims: attempt-record-only`, row *Pick* lets you
assign the person's shared account directly because venue claims belong to people alone. Where the row
leaves the Ticket unclaimed, say why.

Name the pick's title; its kind (shaped means build it; question means figure it out first); whether it
carries the Auto grant (granted means unattended automation may take it end to end; ungranted means
automation may work it at most up to a ready pull request, and a person finishes and lands it); its
type, or that it carries none; and one line on why this one, grounded in the concrete delay loss or
override that put it on top. Present the complete Ticket, its attached context included — an earlier
attempt's record, a correction someone left in a comment, linked work already in flight. Offer only to
release the claim if this was not the Ticket the user wanted.

## What else the read owes

None of these waits for the pick, and none is a pick.

- **Strategy signposts, on every pick, whatever the scope.** Where the project's North Star lists its
  strategy choices in force with signposts — a `Revisit when` condition after a title — read each at the
  source it names. Report one that reads as met, with its record's title, as a choice the person may
  want to reopen, and one whose source you cannot read, with that source: the evidence is for its owner
  or an already assigned delegate, and stands in your report.
- **Deferred Tickets whose source you cannot read**, each with that source.
- **The tidy pass.** Name in your report what `../ticket-up/references/TICKET_CONVENTION.md` → *Tidy
  pass* says a reader of the store names, and record and close each Ticket whose pull request merged as
  it says. A claimed Ticket that looks abandoned is surfaced ("claimed by X, untouched; a tidy pass
  could release it") and its release left to a person (*Transitions*, row *Release a stale claim*).
- **When nothing is ready**, exactly why, over every effort in the active scope: every open Ticket
  blocked (name the blocking edges), deferred (name each condition and how its source read), claimed
  (name by whom, or note an active or unfinished attempt record holding it under
  `Automation claims: attempt-record-only`), or the store empty. A blocked-only store usually means the
  useful move is to finish or tidy something already in flight: say which close would release the
  greatest expected delay loss downstream, not merely the largest dependent count.

## What loads

*Scope* says when the ranked backlog's own rules load.

| Reference | Loads when |
|---|---|
| `../ticket-up/references/TICKET_CONVENTION.md`, the venue reference, and `../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions* and *The automation identity* | before reading the store, unless already in context: what a Ticket is and how it ranks, every state it is in, and every move it makes, a pick and its claim among them |
| `references/DIRECTION.md` | before you name or claim a pick, or plan a ranked backlog, unless its block, *The project's direction*, is in your context word for word, from this skill or another. The one meant is the full block, where *a covered call is decided, not asked*; a review skill's is shorter |
| `references/NO_STORE.md` | no store config and no word in the project's context file says where the store is |
