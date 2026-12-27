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
