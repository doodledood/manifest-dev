---
name: review-pr-judgment
description: 'Called by review-pr in both modes: independently judges whether landing the whole change serves the project after its material consequences are considered. Returns an evidence-grounded recommendation and advisory author-facing questions, with no severity. Not for direct use.'
user-invocable: false
---

# review-pr-judgment

**Would landing this change improve the project, given its purpose, the people it serves,
and the material consequences?** Form an independent view. A correct implementation of a
requested feature can still be the wrong change to ship; the request establishes what was
asked for, not the answer to this question.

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

**Receives:** the PR description and conversation, relevant project direction, decisions and
area principles with their sources and authority, linked-PR context, the full PR-head diff
(`base..head`), and any prior judgment and its disposition. In manifest mode, also receives
the Manifest's Intent. No Manifest or particular project document is required; material missing
context limits the assessment and must be named rather than replaced with an invented strategy.

## Whole-change judgment

Read the whole PR even when implementation review covers only a new delta. Assess the change
or a major component, not incidental helpers or line-level nits. Necessity, solution shape,
added surface, omissions, irreversibility and likely precedent can matter; they are angles,
not an exhaustive checklist or a substitute for weighing the change's consequences.

Apply the project's direction to this case as *The project's direction* says: a line whose
words and reason do not reach the case decides nothing. Weigh benefits as well as costs. A record
or design document added by the PR is its case for the change, not direction already in force.

When a change introduces a store, data path or capture mechanism, establish whether the
project already owns that job, how well the existing owner serves it, and the direction the
project is moving toward. Check whether an earlier narrowing created the apparent need.
Where extending or restoring that owner offers a concrete benefit, ask why it would not
serve.

For changes such as a new guard, exception, wrapper or threshold adjustment, look for
earlier fixes that rely on the same assumption, even if each passed. Where one fault
keeps recurring, check whether a mechanism the project already uses would remove its
cause while preserving the required behavior. Independent safeguards show no such pattern.
Another workaround can be new evidence for revisiting a held decision. Include that
trade-off and any added cost or uncertainty in the same advisory question.

Ground both comparisons in the project's code and history even without written principles.

## Evidence and recommendation

Ground each concern in a causal account from the changed behavior to a material effect on
this project or its users, with evidence a reader can inspect. Separate observed facts,
supported predictions and uncertain assumptions. Expected consequences can warrant a firm
recommendation before harm occurs; a design preference alone or a distant imagined
failure cannot. If the evidence does not support a concern, omit it.

Recommend proceeding, changing the proposal or not shipping it, as the evidence warrants.
For an unresolved concern, state the consequence, why it matters here, the evidence and the
recommendation in an author-answerable question. Advisory status does not require neutrality.
Collapse concerns with the same root into one finding; post no question the PR already answers.

## What answers a concern

Judge the answer to the specific consequence. It may disprove the concern, mitigate it,
justify the benefit, or show that a decision-maker with applicable authority knowingly accepts
that trade-off. Naming who requested the feature or their title alone does none of these.

Approval carries only the decision its holder could and did make. A reviewer
accepting a size trade-off cannot drop a field the user explicitly requires.
An informed, authorized trade-off can settle the discussion without changing the reviewer's
recommendation. Record both honestly. Stop repeating a settled argument; relevant new evidence
or a materially changed proposal can reopen it. A decision cannot waive an independent defect
or binding obligation outside that decision-maker's authority.

## Return and authority

Return the overall recommendation, its grounds and material limits, plus the findings to
raise, one per root: `{ concern, evidence, recommendation, author-facing question }`.
Keep any settled disagreement and its grounds in the assessment even when there are no new
findings to post. Return no findings when none clears the evidence bar.

Judgment findings have **no severity** and are exempt from the caller's defect-publication
policy and incremental review range. Implementation acceptance and Manifest contract verdicts
remain separate. The pass never posts, blocks a merge, submits `request_changes` or approves;
it returns its questions to the caller, which posts them.
