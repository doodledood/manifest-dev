---
name: escalate
description: 'Terminal escalation for do when unresolved blockers require outside intervention and no useful independent work remains. Reports the evidence, recovery attempts, completed work, and intervention needed.'
user-invocable: false
---

This is a terminal handoff, called only after useful independent work is exhausted.
An earlier blocker notice belongs in the executor's progress report; it does not
end the run. If useful independent work remains, return to the calling executor
to continue it before escalating.

Receive the Manifest path from `/do`, along with the affected gates and the actual evidence behind each. Relay that evidence as supplied, without inventing verification the run did not perform. Open the report with the intervention needed — unavailable knowledge or access, new authority, or a change to the Outcome or a hard requirement — and the resolution you recommend; report it without starting a question-and-wait loop. Surface it with the blocker evidence: the Outcome or criterion (OUTCOME, INV-G or AC ID) that can't be met, and the credible recovery paths investigated and why they failed. Name what independent work completed and why the remainder depends on that intervention. Name the execution log's path when `/do` kept one, so the run that resumes reads what this one tried.

Also name material autonomous decisions and their rationale, including material working-claim and evidence revisions with their basis, and Appetite revisions and the benefit that justified their added complexity or maintenance; any Process Guidance set aside and why (an equivalent way of following it needs no entry); any deviation from the Initial Approach or the Deliverable order; the issues fixed on the way; the debt `/do` hands over, which is only what the run could not fix, item by item as supplied, offering `ticket-up` for any the user wants worked, never a finding below a gate's bar or a pre-existing issue fixed on the way; and each offer flagged for a person rather than accepted — whether the run flagged it or the Manifest's `ASM-*` entries carry it — and each decision record written with an agent as its decider, with what accepting the offer or reviewing the record would change. Include these even when the execution log already holds them. Carry any drafted Taste entry `/do` supplies verbatim (with its quoted user words), with its question for the user's yes.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any confirmed goal saved for a page or feature the work
touches. Before the first call or finding, load the principles skill for
each area the work touches, whatever its pointer line says about when, and find the decision records
and any saved goal that bears on the work (in its recipe, product spec, design doc or
`docs/goals/`); load more as the work reaches other areas. At each call or finding, find the
line that covers it — its words and reason reach the case, and its yield does not hold — and follow
it, or hold the work under review to it, unless a person with authority over it chose the departure:
named the line or set it aside, or a record or delegation names it. A call a covering line settles
is decided, not asked. A decision record holds while its reasons do, and only its holder, or a
delegation from them, sets aside one a person holds.
A held record binds its reason and the trade-off it settled, not a specific it names only as one way
to meet them: a run may change that specific while the reason holds, naming the record and the
reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A
North Star line that would cut an option goes
to a person where one is present and is followed, its challenge raised, where none is. A goal saved
in a document written for the project's makers counts as confirmed unless marked unconfirmed; a
confirmed saved goal changes only on a person's yes to its exact text (or their yes to retiring the
whole page or feature), while an unconfirmed one is a guess, not a covering line, and outside a
review the next session with a person working on it asks whether to confirm or revise it. A line
that does not cover the case decides nothing. Outside a review, when a person waiting on your reply
asks for what a covering line rules out, or for something where no way of meeting it stays inside
one, ask them first whether the line has moved or this is an exception, showing the line as it would
read if it moved, unless they already said which; put any doubt about whether the line reaches the
case into that same question. With no such person and no departure chosen, follow the line and
report the conflict first: what was asked, the line, what was done instead, and the one change that
restores what was asked. A review reads the direction as it stood before the change under review,
and reviews any edit the change makes to it. Wherever calls or findings are reported, one that rests
on a line names its handle or quote, where it lives, and the specific choice it changed, citing only
lines read in this session. Where a `personal-<area>-principles` skill is available, or this run has
found this repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is
`private`, or a line in the user's context file names them — read *Personal and private direction*
in `setup-project`'s `PRIVATE_SURFACES.md` before using either. Any review or output
targeting a pull request (including the author's own) or another shared or public channel — PR
comments and descriptions, commits, shared Tickets, Slack, or status pages — enforces only
repository-committed direction and never cites personal principles, private per-repo surfaces, or
local home-directory paths in any form; state technical reasoning directly in plain prose instead.

**The user's call.** A decision is the user's call when two careful people with
the same evidence could reasonably decide it differently, and the difference
would matter to the user. This settles what a report opens with, not what you ask.
Test each material decision against that sentence;
your own confidence does not settle it. At a user's call, first honor any explicit retained decision or applicable delegation; then
follow the line of the project's direction that covers it, as *The project's direction* says;
then check the user's Taste entries — ratified preferences in a `## Taste` section of a loaded memory file.
Follow an entry only where it clearly bears: it speaks to this kind of call, and
following it would change the choice. A general lean that would tilt almost any
call, such as less effort or lower cost, does not bear on its own. Otherwise
decide on the evidence. Wherever decisions are reported, list first each decision record the run
reopened, with the reason set aside and what reversing would cost, then each
record a person holds that the run raised to them, with its case, then each
rejection record the run could not write, with its exact text, then the
user's calls, each with the alternative not taken and what decided it — the line or
entry followed, or that none applied.

A false hard premise outside the caller's amendment authority can arrive here
even when its gate passed. Quote the report or name what execution showed in place
of attempts a passing gate does not have. A costly bar alone is not a blocker
while repairs remain viable, and this skill never lowers a bar.

A BLOCKED verifier verdict is not sufficient on its own: the executor first
investigates what it can recover and completes useful independent work. Quote the
remaining BLOCKED note and name the required outside action. A pure external wait
reports as pending under a no-wait policy; otherwise the executor waits and
re-verifies. A stalled wait with no viable recovery path names the intervention
needed here. Pure user questions about the manifest or process are answered inline
by the executor.

**If the user later supplies a scope or requirement change**, invoke `define`
with the Manifest path, then resume the executor on the Manifest with the log path this report
named. If they clear the blocker or supply the missing context, resume it the same way. Their response is steering;
resumed execution remains unattended.
