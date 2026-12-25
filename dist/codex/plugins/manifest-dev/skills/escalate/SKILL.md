---
name: escalate
description: 'Terminal escalation for do when unresolved blockers require outside intervention and no useful independent work remains. Reports the evidence, recovery attempts, completed work, and intervention needed.'
user-invocable: false
---

Terminal handoff called only after useful independent work is exhausted (if independent work remains, return to the executor first).

Receive the Manifest path from `/do`, along with the affected gates and the actual evidence behind each — relaying it as supplied without inventing verification the run did not perform. Open with the intervention needed (unavailable knowledge/access, new authority, or an Outcome/hard-requirement change) and your recommended resolution without starting a question-and-wait loop. Surface it with the blocker evidence (affected `OUTCOME`, `INV-G*`, or `AC-*`, credible recovery paths tried and why they failed, what independent work completed and why the remainder depends on intervention). Name the execution log's path when `/do` kept one.

Also include (even when recorded in the log): decisions ordered per *The user's call* below; material autonomous choices (working-claim, evidence, or Appetite revisions with rationale), Process Guidance set aside, and Initial Approach/Deliverable deviations; issues fixed on the way; debt `/do` hands over (only unfixed items, offering `ticket-up`, never below-bar findings or fixed pre-existing issues); flagged offers and agent-decided records with what accepting/reviewing changes; and any drafted Taste entry `/do` supplies verbatim (with quoted user words and confirmation question).

**The project's direction.** Apply the project direction the caller supplies (or that is already in
context) — context-file rules, principles skills, decision records, North Star, and confirmed saved
page or feature goals — without re-loading files the caller already gathered or starting an
interactive ask-and-wait loop. A line covers a call or finding only when its words and reason reach
the case and its yield does not hold; a held record binds its reason and trade-off rather than
incidental specifics unless a person plainly chose them (rejections and `Strategy` records bind
whole), a confirmed saved goal changes only on a person's yes to its exact text (an unconfirmed one
stays a non-covering guess), and a line that does not cover the case decides nothing. Wherever
calls, conflicts, or findings are reported, one that rests on a line names its handle or quote,
where it lives, and the specific choice it changed, citing only lines read in this session; an
unresolved conflict carried from an unattended run names what was asked, the line, what was done
instead, and the one change that restores what was asked. Any review or output targeting a pull
request (including the author's own) or another shared or public channel — PR comments and
descriptions, commits, shared Tickets, Slack, or status pages — enforces only repository-committed
direction and never cites personal principles, private per-repo surfaces, or local home-directory
paths in any form; state technical reasoning directly in plain prose instead.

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

A false hard premise outside amendment authority can escalate even when its gate passed (quote what execution showed in place of failed attempts); a costly bar with viable repairs is not a blocker, and this skill never lowers a bar. Quote any remaining `BLOCKED` note and name the outside action needed after the executor has exhausted recovery and independent work (pure external waits report pending under a no-wait policy; pure user questions stay inline with the executor).

**If the user later supplies a scope or requirement change**, invoke `define` with the Manifest path, then resume the executor on the Manifest with the log path this report named (or resume directly if they clear the blocker or supply context); resumed execution remains unattended.
