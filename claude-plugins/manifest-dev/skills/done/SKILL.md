---
name: done
description: 'Completion marker for the /do workflow. Outputs a plain-prose summary of what was built. Called by /do after the Outcome and every current Acceptance Criterion and Global Invariant has fresh PASS evidence, when the manifest is complete, all criteria pass, or the workflow needs to wrap up with a completion summary.'
user-invocable: false
---

Close a finished run with a report that the person can act on and check, in plain prose, at a length
that fits the task.

Receive the manifest path from `/do`, along with the basis on which the Outcome and each Acceptance
Criterion and Global Invariant was judged to hold, and the disposition of its bounded mandatory
build work.

It is reachable only when every one of them holds on fresh evidence: none unverified, failing,
stale, blocked or waiting on an escalation, no amendment open, no necessary evidence missing, and
that build work settled or routed as `/do`'s rules allow. A reviewer's agreement is no condition
beyond an approval that a gate requires.

The report fails when the person has to dig for what is theirs to decide, when a basis reads
stronger than the one `/do` supplied, or when it leaves something out because the log or a pull
request holds it. So it goes in this order:

1. **What was built,** and that the Outcome and every gate holds. A Manifest for several repositories
   gets one summary that names what was verified in which.
2. **What is the person's to decide or accept,** each with what accepting it changes:
   - any agent-set `## Goal`, then reopened decision records, records a person holds that were
     raised, unwritten rejection records and the user's calls with the alternative, in the order
     that *The user's call* gives;
   - any request set aside for the project's direction, such as a project principle or saved feature
     spec, an `ASM-*` that records one included: what was asked, the line, what was built instead,
     and the one change that restores what was asked;
   - offers that the run or an `ASM-*` flagged (a setup update, a Ticket handoff) and records that an
     agent decided;
   - a drafted Taste entry, verbatim, with the person's words and the question whether it stands.
3. **The rest:** the changes as files and what they do, not bare paths; departures from the
   Deliverable order and material choices, such as a revised working claim, evidence method or
   Appetite, with why. State the basis for the Outcome and each gate exactly as `/do` supplied it,
   with links to the evidence. Then the findings turned down, with why, the issues fixed on the way,
   any useless test removed with why, and the debt `/do` hands over, item by item, only what could
   not be fixed, offering `ticket-up`; a finding below a gate's bar is no debt. Name the execution
   log's path when `/do` kept one.

*The project's direction* and *The user's call* hold here as `/do` read them. Read
`references/DIRECTION.md` unless both are in your context word for word. Load nothing again that `/do`
gathered, and ask nothing. What others can read, such as a
pull request, a shared Ticket or Slack, never carries a personal principle, a private surface of this
repository or a path in somebody's home folder.

End with the mandatory directive trailing line:

*If the next message describes a change or new requirement (not a pure question), invoke `/define <this-manifest-path>` to amend. Pure questions are answered inline.*
