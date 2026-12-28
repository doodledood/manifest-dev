# Hand a blocked Ticket to a person

Escalation ends this attempt, not the work. The person who meets the Ticket next can clear the
blocker from what the Ticket says, and the run after that continues from what this one preserved.

With an owned pull request, first follow `../../ticket-up/references/AUTOMATED_EXECUTION.md` →
*Waiting and acceptance*. An escalation from an inner skill returns control here. End an unsuccessful
attempt only after row *Close without landing* has settled that request.

Refresh the attempt record's progress first, since the run that resumes continues from it. Then write
one handoff record on the same Ticket, carrying `<!-- manifest-dev-run-ticket-escalated -->` so a later
attempt finds and updates that same record instead of adding another. It contains:

- the run ID this escalation ends;
- the blocker and the exact human knowledge, taste, access, or authority needed;
- what was tried, what each attempt showed, and why it did not resolve the blocker;
- branch, commit, and pull-request references for preserved work, or an explicit statement that none were produced;
- any separately warranted follow-up Ticket links;
- the debt `/escalate` named, one line each;
- the flagged offers, agent-decided records and drafted Taste entries `/escalate` named, each with what accepting or reviewing it would change;
- a mention of the person needed next, resolved from the Ticket, project escalation contact, or initiating human;
- the run's material decisions, each reopened decision record first, then each held record raised to its person, with its case, then each rejection record the run could not write, with its exact text, then the user's calls, each with the alternative not taken and what decided it.

Then apply the venue's escalation mark as its venue reference maps it, and escalate as
`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Escalate*, says: the mark lands
before the automation claim is released, and a person's claim is never released. A claim released first
leaves an escalated Ticket looking like ordinary ready work, and the next unattended dispatch starts the
attempt this one just ended.

Never close the source or create a replacement Ticket for its unfinished obligation. The mark is cleared
as row *Clear the mark* says.
