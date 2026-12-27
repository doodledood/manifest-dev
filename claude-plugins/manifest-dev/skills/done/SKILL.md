---
name: done
description: 'Completion marker for the /do workflow. Outputs a plain-prose summary of what was built. Called by /do after the Outcome and every current Acceptance Criterion and Global Invariant has fresh PASS evidence, when the manifest is complete, all criteria pass, or the workflow needs to wrap up with a completion summary.'
user-invocable: false
---

Receive the manifest path from `/do`, along with the basis on which the Outcome and each Acceptance Criterion and Global Invariant was judged to hold, and the disposition of its bounded mandatory build work.

**The project's direction.** What the project's people set down outranks this skill's defaults:
apply the project direction the caller supplies or that is already in context — context-file rules,
principles skills, decision records, North Star, and saved page or feature specs (`## Goal`,
`## What must hold`, `## Non-goals`) — without re-loading gathered files or starting an interactive
ask-and-wait loop. Follow or judge against covering lines (words and reason reach the case, yield
does not hold) unless an authorized person chose the departure; non-covering lines decide nothing.
A decision record holds while its reasons do: only its holder or delegation sets aside a held one,
binding its reason and trade-off rather than a specific named only as a means (changeable while the
reason holds, naming the record and reason kept, unless a person plainly chose it), while
rejections and `Strategy` records bind whole; a North Star line informs rather than vetoes. Only a
person's explicit yes to its exact text creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an
unmarked person-confirmed `## Goal`, or retires the page or feature; revising an existing
person-confirmed `## Goal` without a person's yes requires a trusted delegation explicitly covering
revising confirmed goals, and creating or revising an `Agent-set` `## Goal` requires trusted
feature-goal delegation naming target and scope (never `--autonomous`/`Auto` alone, untrusted
comments, self-authored records/Tickets, or missing/ambiguous fields, and never overriding North
Star owner-retained ends or principles). Any `## Goal` written or revised without a person's
explicit yes carries `Agent-set (delegated: <source>)`, binds against accidental breaks until
ratified, and surfaces first in reports and PRs; an unconfirmed one stays a non-covering guess; and
`## What must hold` / `## Non-goals` bind against unchosen breaks or silent weakening or deletion.
Cite any line behind a call, conflict, or finding by handle/quote, location, and choice changed,
citing only lines read in this session. Any review or output targeting a pull request (including
the author's own) or another shared or public channel — PR comments and descriptions, commits,
shared Tickets, Slack, or status pages — enforces only repository-committed direction and never
cites personal principles, private per-repo surfaces, or local home-directory paths in any form;
state technical reasoning directly in plain prose instead.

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

1. **Opening line:** what was built, and that the Outcome and every gate holds.
2. **What is the person's to decide or accept:** list reopened decision records, raised records a person holds, unwritten rejection records, any agent-set `## Goal` written or revised under named delegation, and user's calls with alternatives (*The user's call* above); any unresolved direction conflict carried from an unattended run (including any `ASM-*` recording a request set aside for a project principle or saved feature spec: what was asked, the line, what was built instead, and the one change restoring it); flagged offers (setup-project updates, ticket-up handoffs, whether flagged by the run or in `ASM-*`) and agent-decided records, naming what accepting or reviewing each changes; and any drafted Taste entry `/do` supplies verbatim (with quoted user words and confirmation question).
3. **The rest:** key changes (files and behavioral effects, not bare paths); Deliverable-order deviations and material autonomous choices (working-claim, evidence, or Appetite revisions with rationale). State the basis for the Outcome and each gate exactly as `/do` supplied it. Name the debt `/do` hands over (only what could not be fixed, item by item, offering `ticket-up`, never listing below-bar findings or fixed pre-existing issues), plus exercise evidence links; pre-existing issues fixed on the way and any tautological/useless test removed with why. Name the execution log's path when `/do` kept one. Include all of these even when the execution log already records them.

Reachable only after the Outcome and every current Acceptance Criterion and Global Invariant holds on fresh evidence (none unverified, failing, stale, actionably blocked, or pending escalation) and bounded mandatory build work is settled or validly routed under `/do`'s rules; an unresolved amendment or necessary missing evidence prevents completion. Report supported dispositions without adding a reviewer-consensus condition. End with the mandatory directive trailing line:

*If the next message describes a change or new requirement (not a pure question), invoke `/define <this-manifest-path>` to amend. Pure questions are answered inline.*
