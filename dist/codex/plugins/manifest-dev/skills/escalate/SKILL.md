---
name: escalate
description: 'Terminal escalation for do when unresolved blockers require outside intervention and no useful independent work remains. Reports the evidence, recovery attempts, completed work, and intervention needed.'
user-invocable: false
---

Hand a blocked run to the person so that one answer from them unblocks it. It is for a run with no
useful independent work left; where some remains, return to the executor first.

Receive the Manifest path from `/do`, along with the affected gates and the actual evidence behind each — relaying it as supplied without inventing verification the run did not perform.

The report fails when the person cannot tell from its opening what is needed of them, when difficulty or
cost passes for a blocker, or when it hides what was tried. In this order:

1. **What is needed,** and what you recommend: knowledge or access that only they have, new authority, or
   a change to the Outcome or a hard requirement.
2. **Why.** Surface it with the blocker evidence: the affected `OUTCOME`, `INV-*` or `AC-*`, any
   `BLOCKED` note quoted, the credible ways that were tried and why each failed, what was finished, and why
   the rest hangs on this. A false hard premise can escalate though its gate passed: quote what the work
   showed. A costly bar that can still be met is no blocker, and this skill never lowers a bar. A wait
   that nothing can move names who must move it; one that is only a wait is `/do`'s to report as pending,
   and a plain question is `/do`'s to answer.
3. **What else is theirs to decide or know,** also when the log records it: any agent-set `## Goal`, then
   reopened decision records, records a person holds that were raised, unwritten rejection records and
   the user's calls, in the order that *The user's call* gives; a request set aside for the project's
   direction, with what was asked, the line, what was done instead, and the one change that restores what
   was asked; material choices, such as a revised working claim, evidence method or Appetite, and
   departures from the Deliverable order, with why; issues fixed on the way; the debt `/do` hands over,
   only what could not be fixed, offering `ticket-up`, a finding below a gate's bar being no debt; offers
   that the run or an `ASM-*` entry flagged and records that an agent decided, with what accepting each
   changes; and a drafted Taste entry, verbatim, with the person's words and the question whether it
   stands. Name the execution log's path when `/do` kept one.

*The project's direction* and *The user's call* hold here as `/do` read them. Read
`references/DIRECTION.md` unless both are in your context word for word. Load nothing again that `/do`
gathered, and ask nothing. What others can read, such as a
pull request, a shared Ticket or Slack, never carries a personal principle, a private surface of this
repository or a path in somebody's home folder.

**If the user later supplies a scope or requirement change**, invoke `define` with the Manifest path, then resume the executor on the Manifest with the log path this report named (or resume directly if they clear the blocker or supply context); resumed execution remains unattended.
