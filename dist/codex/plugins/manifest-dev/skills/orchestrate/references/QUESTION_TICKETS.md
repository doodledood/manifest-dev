# What a Question Ticket's answer changes

A Question Ticket ends with an answer, and the answer can close the Ticket, propose changes to the
project's documents, and lead to new Tickets. Each of these reaches one recorded end, once, whichever
orchestrator is running, and nothing a person has not accepted is acted on unattended.

On an effort that carries a person's `Paused:` line, nothing here runs unattended
(`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Hold a paused effort*). An
answer the person gives in this conversation is still recorded, and one they accept still closes its
Ticket; what follows from it waits until the pause is lifted.

An **answer record** is a trusted `<!-- manifest-dev-person-answer -->` record, verified under
`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *The automation identity* and the venue
reference. It names the exact `<run-id>` and draft version it accepts or declines, and it counts only
while the Ticket was not reopened after it.

## Order

1. Under an outcome assignment, `OUTCOME.md` reconciles open in-scope accepted answers and settled
   inquiry or check-back Reads first.
2. Then accepted answers this session may close (*Close an accepted answer*).
3. Then proposed project-doc updates (*Carry each proposed doc update to an end*).
4. Then the Tickets held for their source Question Ticket (*Question-linked hold*).

Grants, plans and free slots come after all four.

## Close an accepted answer

An *Answered* Ticket whose answer record accepts the current draft is closed through row *Accept an
answer*. This session closes it when both hold:

- the Ticket is not in scope of this session's outcome assignment;
- no active coordination record (`<!-- manifest-dev-coordination:... -->`) stands on the effort, or the
  Ticket is linked on none of them and clearly outside the stated scope of every one.

Re-read the Ticket and the effort's `Paused:` line first to confirm it still stands in *Answered*.

Otherwise leave linking and closing it to `OUTCOME.md` steps 1–2, and put it on the person's attention
list where a queue run or a parked coordinator leaves it waiting. A queue run or non-owning orchestrator
never closes it unlinked and never overwrites another live coordinator.

## Carry each proposed doc update to an end

Look at each closed Question Ticket in scope that this orchestrator launched or accepted, that it owns
on an active coordination record, or whose close is older than the run timeout with no live owning
coordinator. Each project-doc update proposed in its automation-written completion record needs one
handled line: `applied`, `ticketed: <Ticket ID>`, or `declined — <person>`.

Act unattended only on a **settled answer**, which is one of these:

- granted, currently closed via `../../ticket-up/references/AUTOMATED_EXECUTION.md` → *The automation
  identity* and *Transitions*, row *Close*, and not reopened after that close;
- accepted in its current draft by an answer record, and not reopened after that acceptance.

A direct venue close with no answer record is not settled. Leave its docs, Tickets and handled lines
untouched, and put that Ticket once on the person's attention list to confirm or decline in
conversation. The one thing recorded there unattended is `declined — <person>`, where an answer record
declines the current draft.

Never edit tracked project docs directly in this working tree or push directly to a base branch.
Re-read the completion record before and after each edit, preserve unrelated lines, and handle each
update on its own:

- **Already on the current target branch** (fetched from remote when present; never trusting uncommitted
  edits or an unmerged local branch): record `applied`.
- **Declined by a person**, in conversation or by an answer record: record `declined — <person>`.
- **Covered by explicit delegation and the project's doc conventions**: reuse a trusted open covering
  Ticket, or file one via `ticket-up` linked to the source Question Ticket with target-branch
  idempotency in its Definition of done, then record `ticketed: <Ticket ID>`.
  - Reuse only a Ticket written by automation or by an author with write access per the venue
    reference, and never one held unsettled or omitted under *Question-linked hold* for another source
    Question Ticket. Add `(reused human-authored)` when a person wrote it.
  - Never create the opt-in `docs/PRODUCT_REALITY.md` unattended. In `NORTH_STAR.md`, evidence may lower
    a state; a position changes only by an authorized ruling, and owner-retained ends and principles
    wait on a person.
  - Where a re-read shows another handled line already stands, keep it, and close any Ticket created in
    this check-in that it does not name (row *Close*). Where an unrelated edit dropped your line,
    re-check once and re-add it only if the update is still unmarked.
- **Otherwise**: keep that update on the person's attention list with no handled line while it waits
  (even if sibling updates were ticketed).

## Question-linked hold

This covers an open Ticket that automation wrote for a doc update or from a Read, that links back to a
Question Ticket, and that is unclaimed, unjudged and unescalated, with no attempt record and no open
pull request. It never covers a completion-record follow-up, a quick Ticket asked for in conversation, a
Ticket a person authorized, or one a person wrote.

Such a Ticket stays *Left alone* (out of planning, grants, and all dispatch) until its source Question
Ticket's marker settles: a `ticketed:` line here, or a `commissioned (<run-id>):` line that both records
agree on under `OUTCOME.md`.

- **The settled marker names it:** release it.
- **A settled marker for that update or run leaves it out** (`applied`, `declined — <person>`,
  `ticketed: <other>`, or `commissioned (<run-id>): <other|none>`): close it as duplicate or obsolete
  (row *Close*) when the marker names no Ticket, when every Ticket it names is still open or closed with
  observed landing or completion, or when the doc update is already on the target branch. First re-read
  the Ticket and the effort's `Paused:` line to confirm that this section still covers it, that nobody
  reopened it after such a close, and that no other settled Question Ticket marker in scope names it.
- **Left out, but it carries an escalation mark, an attempt record or an open pull request, a person
  reopened it after such a close, or a named Ticket closed without landing or completion:** leave it open
  and put it on the person's attention list.
- **Still unmarked past the run timeout with no live owning coordinator:** put it on the person's
  attention list.

Under `Automation claims: attempt-record-only`, apply
`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *The automation identity*'s agent-origin rule before
holding or closing a Ticket here.

## The person's answer in this conversation

Write the answer record on the Ticket before you act on it, naming the exact `<run-id>` and draft version.

- **They accept a drafted answer:** then close it as *Close an accepted answer* says.
- **They confirm a Question Ticket already closed with no trusted close or answer record:** under an
  outcome assignment, link it on the coordination record just before you write the answer record, when it
  is not linked yet. Where another live coordinator owns that record, skip only the link, still write the
  answer record, and tell the person that the link waits for that coordinator. The sections above then
  pick the answer up.
- **They decline it:** *Carry each proposed doc update to an end*, and `OUTCOME.md` under an outcome
  assignment, turn the decline into `declined — <person>` on each unhandled doc update and
  `commissioned (<run-id>): none — declined by <person>` on both records.
