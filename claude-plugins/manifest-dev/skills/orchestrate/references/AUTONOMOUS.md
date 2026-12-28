# `--autonomous`: act within the assignment

No plan waits for approval. Show the plan as the record of what starts, then act on it.

## Fill slots

At each check-in, rank the ready work again and fill useful authorized slots, up to `--max-batch` actively working
runs. Granted Tickets run end to end and land. Dispatchable Tickets without a grant run up to a ready pull request, or a drafted answer, and wait on the person; they never land here, and an unaccepted drafted answer is never accepted here without a trusted acceptance record (`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, rows *Land* and *Accept an answer*).

Whatever needs the person goes on the list of what waits on them (`../SKILL.md` → *What waits on the person*),
never into a slot. Assigned inquiry and shaping can run unattended
within delegated authority; an unassigned expansion or retained decision waits with a recommendation.
An outcome assignment uses `OUTCOME.md` to commission that inquiry before dispatch.

## Grant Auto where the criterion holds

For each Ticket an agent wrote that is not judged — such as debt or doc-upkeep Tickets, follow-ups runs wrote, and Tickets this orchestrator commissioned (including inquiry and paired check-back Question Tickets) within explicit delegation — apply the convention's grant criterion, and grant or withhold as `../../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, rows *Grant* and *Withhold*, say: a grant names `orchestrate --autonomous` as the grantor, and a withhold records why, with the Ticket listed as awaiting a person's grant. Every such Ticket is explicitly granted or withheld, never left unjudged (excluding any Ticket held unsettled under `QUESTION_TICKETS.md` → *Question-linked hold*). A judged Ticket is not judged again: a grant a person withdrew stays withdrawn, and a withhold naming a person who was asked leaves the grant to that person: list the Ticket as awaiting their grant.
Re-read the Ticket after granting: where two grant decisions now stand,
`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *The attempt record* says which decides and how
the other is taken back. A refactor whose direction is retained does not receive a grant here; explicit
delegation can settle that direction without waiving the rest of the criterion. A Ticket granted
here becomes a candidate for useful work inside the assignment, not an obligation to dispatch.

## Stop

Stay with the sessions while any owned pull request is open, even during a wait for review.
For a queue assignment, stop when no ready work in scope can start, no run is live and no pause needs
further check-ins (`../SKILL.md` → *Check in*, *Lift*). Check in a last time, then report
what landed, what waits on the person in its order, each pause left standing with what it
waits on, and the page's link. For an outcome assignment, use `OUTCOME.md` to continue, wait, finish or report an operating limit; queue exhaustion alone does not finish that assignment.
