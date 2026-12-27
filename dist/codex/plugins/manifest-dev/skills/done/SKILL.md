---
name: done
description: 'Completion marker for the /do workflow. Outputs a plain-prose summary of what was built. Called by /do after the Outcome and every current Acceptance Criterion and Global Invariant has fresh PASS evidence, when the manifest is complete, all criteria pass, or the workflow needs to wrap up with a completion summary.'
user-invocable: false
---

Receive the manifest path from `/do`, along with the basis on which the Outcome, each Acceptance Criterion and Global Invariant, and each triggered standing obligation was judged to hold, and the disposition of its bounded mandatory build work.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: apply the project direction the caller supplies (or that is already in context) —
context-file rules, principles skills, decision records, North Star, and saved page or feature
specs (`## Goal`, `## What must hold`, `## Non-goals`) — without re-loading files the caller
already gathered or starting an interactive ask-and-wait loop. A line covers a call or finding only
when its words and reason reach the case and its yield does not hold, unless a person with
authority over it chose the departure; a line that does not cover the case decides nothing. A
decision record holds while its reasons do, and only its holder, or a delegation from them, sets
aside one a person holds. A held record binds its reason and the trade-off it settled, not a
specific it names only as one way to meet them: a run may change that specific while the reason
holds, naming the record and the reason it kept, unless a person plainly chose it; a rejection or a
`Strategy` record binds whole. A North Star line informs rather than binds — surface a tension for
a person rather than treating it as a hard veto. Only a person's explicit yes to the exact text creates or ratifies an unmarked
person-confirmed `## Goal` (including dropping an `Unconfirmed` or `Agent-set` mark). A
person-confirmed `## Goal` changes only on a person's yes to its exact text (or retiring the page
or feature) or an explicit trusted delegation covering confirmed goals (any `## Goal` created or
revised without a person's explicit yes must carry `Agent-set (delegated: <source>)`); an
agent-set `## Goal` under named delegation binds against accidental
breaks until ratified and is surfaced first in reports and pull requests; an unconfirmed one stays
a non-covering guess; and `## What must hold` / `## Non-goals` bind against unchosen breaks or
silent weakening. Wherever calls, conflicts, or findings are reported, one that rests on a line names
its handle or quote, where it lives, and the specific choice it changed, citing only lines read in
this session. Any review or output targeting a pull request (including the author's own) or another
shared or public channel — PR comments and descriptions, commits, shared Tickets, Slack, or status
pages — enforces only repository-committed direction and never cites personal principles, private
per-repo surfaces, or local home-directory paths in any form; state technical reasoning directly in
plain prose instead.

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

Emit a completion summary in plain prose, adapted to the task's complexity (multi-repo manifests get one combined summary naming which repos' deliverables were verified), in this order:

1. **Opening line:** what was built, and that the Outcome, every gate, and every triggered standing obligation holds.
2. **What is the person's to decide or accept:** list reopened decision records, raised records a person holds, unwritten rejection records, any agent-set `## Goal` written or revised under named delegation, and user's calls with alternatives (*The user's call* above); any unresolved direction conflict carried from an unattended run (including any `ASM-*` recording a request set aside for a project principle or saved feature spec: what was asked, the line, what was built instead, and the one change restoring it); flagged offers (setup-project updates, ticket-up handoffs, whether flagged by the run or in `ASM-*`) and agent-decided records, naming what accepting or reviewing each changes; and any drafted Taste entry `/do` supplies verbatim (with quoted user words and confirmation question).
3. **The rest:** key changes (files and behavioral effects, not bare paths); Deliverable-order deviations and material autonomous choices (working-claim, evidence, or Appetite revisions with rationale). State the basis for the Outcome, each gate, and each triggered standing obligation exactly as `/do` supplied it. Name the debt `/do` hands over (only what could not be fixed, item by item, offering `ticket-up`, never listing below-bar findings or fixed pre-existing issues), plus exercise evidence links; pre-existing issues fixed on the way and any tautological/useless test removed with why. Name the execution log's path when `/do` kept one. Include all of these even when the execution log already records them.

Reachable only after the Outcome, every current Acceptance Criterion and Global Invariant, and every triggered standing obligation holds on fresh evidence (none unverified, failing, stale, actionably blocked, or pending escalation) and bounded mandatory build work is settled or validly routed under `/do`'s rules; an unresolved amendment or necessary missing evidence prevents completion. Report supported dispositions without adding a reviewer-consensus condition. End with the mandatory directive trailing line:

*If the next message describes a change or new requirement (not a pure question), invoke `/define <this-manifest-path>` to amend. Pure questions are answered inline.*
