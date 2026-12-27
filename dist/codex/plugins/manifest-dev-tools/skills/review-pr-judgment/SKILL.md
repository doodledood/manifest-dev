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

**Receives:** PR description and conversation, repository-committed project direction/decisions/principles with sources and authority, linked-PR context, the full PR-head diff (`base..head`), prior judgment and dispositions, and (in manifest mode) Manifest Intent. Name material missing context rather than inventing strategy.

## Whole-change judgment

Judge the whole PR (never incidental helpers or line nits) even when implementation review covers a delta. Weigh necessity, solution shape, added surface, omissions, irreversibility, and precedent against benefits as well as costs. Apply *The project's direction* (read direction as it stood before this PR; any record, principle edit, or design doc in the PR is its case, not standing direction).

When a change adds a store, data path, or capture mechanism — or adds a new guard, exception, wrapper, or threshold adjustment — check project code and history: whether an existing owner already holds that job (or an earlier narrowing created the gap), and whether earlier fixes rely on the same assumption where an existing mechanism would remove the recurring cause (a stacked workaround can be new evidence to revisit a held decision; include that trade-off and cost in the question).

## Evidence and recommendation

Ground each concern in an inspectable causal chain from changed behavior to material project or user impact, separating observed facts, supported predictions, and uncertain assumptions. Omit unsupported preferences or distant speculation. Recommend proceeding, changing, or not shipping as evidence warrants (advisory status does not require neutrality), collapsing shared roots into one author-answerable question and omitting anything the PR already answers.

## What answers a concern

An answer resolves a concern when it disproves or mitigates it, justifies the benefit, or shows an authorized decision-maker knowingly accepts the trade-off (naming who requested a feature alone does none of these). Authority covers only what its holder can decide and never waives an independent defect or binding obligation outside their scope. Record an informed, authorized trade-off honestly without dropping your recommendation, and stop repeating settled arguments unless new evidence or a material change reopens them.

## Return and authority

Return overall recommendation, grounds, material limits, any settled disagreement, and per-root findings `{ concern, evidence, recommendation, author-facing question }` (or none if none clears the evidence bar). Judgment findings carry **no severity** and stay exempt from the caller's defect-publication policy and incremental review range; implementation acceptance and Manifest contract verdicts stay separate. Never post, block, approve, or submit `request_changes`.
