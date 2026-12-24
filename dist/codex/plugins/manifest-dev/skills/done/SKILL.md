---
name: done
description: 'Completion marker for the /do workflow. Outputs a plain-prose summary of what was built. Called by /do after the Outcome and every current Acceptance Criterion and Global Invariant has fresh PASS evidence, when the manifest is complete, all criteria pass, or the workflow needs to wrap up with a completion summary.'
user-invocable: false
---

Receive the manifest path from `/do`, along with the basis on which the Outcome and each Acceptance Criterion and Global Invariant was judged to hold, and the disposition of its bounded mandatory build work.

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

Emit a completion summary in plain prose, in this order.

Open with one line: what was built, and that the Outcome and every gate holds.

Then what is the person's to decide or accept. List each decision record the run reopened, each record a person holds that the run raised to them, each rejection record the run could not write, and each user's call with its alternative, as *The user's call* above says. Where the Manifest's `ASM-*` entries record a request set aside for a project principle or confirmed saved goal, name what was asked, the principle or saved goal line, what was built instead and the one change that restores what was asked. Name each offer flagged for a person rather than accepted, such as a setup-project update or a ticket-up handoff, whether the run flagged it or the Manifest's `ASM-*` entries carry it. Name each decision record written with an agent as its decider. For each offer and record, say what accepting or reviewing it would change. Carry any drafted Taste entry `/do` supplies verbatim (with its quoted user words), with its question for the user's yes.

Then the rest. Give the key changes (files, behavioral effect — not just paths), any Process Guidance set aside and why (a different technique that follows it needs no entry) and any deviation from the Initial Approach or the Deliverable order with why, anything notable about how the work landed. Include material autonomous decisions and their rationale, including any material working-claim or evidence revision and its basis, and any Appetite revision and why its benefit justified the added complexity and maintenance. State the basis for the Outcome and each gate exactly as `/do` supplied it. Name the debt `/do` hands over, which is only what the run could not fix, item by item as supplied, offering `ticket-up` for any the user wants worked, and link the exercise evidence the surface kept. Never list a finding below a gate's bar or a pre-existing issue the run fixed on the way as handed over. Name the issues fixed on the way, and any test removed as useless or tautological with why. Name the execution log's path when `/do` kept one.

Name all of these even when an execution log already records them; a reader of the summary should not have to open the log to learn which advisory guidance was set aside or how the plan moved. Adapt detail to the task's complexity — a small fix gets a couple of sentences; a multi-deliverable refactor gets a paragraph or two. Multi-repo manifests: a single summary covers the whole manifest, naming which repos' deliverables were verified.

Reachable only after the Outcome and every current Acceptance Criterion and Global Invariant holds on fresh evidence, with none left unverified, failing, stale, actionably blocked, or pending escalation, and the bounded mandatory build work is finished or validly routed under `/do`'s rules. An unresolved amendment or necessary missing evidence prevents completion. Report the executor's supported finding dispositions without adding a reviewer-consensus condition. End with the mandatory trailing line — directive, not observational, because the manifest stays the source of truth post-completion:

*If the next message describes a change or new requirement (not a pure question), invoke `/define <this-manifest-path>` to amend. Pure questions are answered inline.*
