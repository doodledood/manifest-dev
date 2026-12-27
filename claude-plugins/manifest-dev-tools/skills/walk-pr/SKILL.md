---
name: walk-pr
description: 'Walk through a PR or large diff together — your own or someone else''s — one sub-changeset at a time and one review topic at a time within it. Use when reviewing a substantive PR collaboratively, walking a large refactor, or when the user asks to walk a PR, walk a diff, explain a PR, review collaboratively, or review a change together. Optional --canvas runs the walk in a live HTML artifact.'
argument-hint: '[pr-url-or-range] [--canvas]'
user-invocable: true
---

Walk the user through a PR or large diff **one sub-changeset (SC) at a time** — a group of files that makes sense together — and **one review topic at a time within it**.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any lasting feature spec (`## Goal`, `## What must hold`,
`## Non-goals`) saved for a page or feature the work touches. Before the first finding, load the
principles skill for each area the work touches, whatever its pointer line says about when, and
find the decision records and any saved feature spec that bears on the work (in its recipe, product
spec, design doc or `docs/goals/`); load more as the review reaches other areas. Read the direction
as it stood before the change under review, and review any edit the change makes to it. At each
finding, find the line that covers it — its words and reason reach the case, and its yield does not
hold — and hold the work under review to it unless a person with authority over it chose the
departure: named the line or set it aside, or a record or delegation names it. A line that does not
cover the case decides nothing. A decision record holds while its reasons do, and only its holder,
or a delegation from them, sets aside one a person holds. A held record binds its reason and the
trade-off it settled, not a specific it names only as one way to meet them: a run may change that
specific while the reason holds, naming the record and the reason it kept, unless a person plainly
chose it; a rejection or a `Strategy` record binds whole. A North Star line informs rather than
binds — surface a tension for a person rather than treating it as a hard veto. A `## Goal` saved in
a document written for the project's makers has three states: person-confirmed (the default when
unmarked), agent-set under named delegation, or unconfirmed. Only a person's explicit yes to the
exact text creates or ratifies an unmarked person-confirmed `## Goal` (including dropping an
`Unconfirmed` or `Agent-set` mark). A person-confirmed `## Goal` changes
only on a person's yes to its exact text (or their yes to retiring the whole page or feature), or
under a trusted assignment or repository/user scoped instruction that explicitly covers revising
confirmed goals (never `--autonomous`/`Auto` alone, unverified external comments, self-authored
records or Tickets, or missing or ambiguous fields, and never overriding North Star owner-retained
ends or principles); any `## Goal` created or revised without a person's explicit yes (including a
delegated revision of a person-confirmed `## Goal` or replacing an `Unconfirmed` guess) must carry
`Agent-set (delegated: <source>)`, binds against accidental breaks,
and may be revised only by a later delegated run on evidence until ratified; an unconfirmed one is a
guess, not a covering line. Standing promises in `## What must hold` and exclusions in
`## Non-goals` bind against accidental breaks and may not be silently weakened or deleted unless
the authorized Outcome explicitly replaces or removes them. Wherever findings are reported, one
that rests on a line names its handle or quote, where it lives, and the specific choice it changed,
citing only lines read in this session. Where a `personal-<area>-principles` skill is available, or
this run has found this repository's private surfaces — its recorded mode under
`~/.manifest-dev/projects/` is `private`, or a line in the user's context file names them — read
*Personal and private direction* in `setup-project`'s `PRIVATE_SURFACES.md` before using either.
Any review or output targeting a pull request (including the author's own) or another shared or
public channel — PR comments and descriptions, commits, shared Tickets, Slack, or status pages —
enforces only repository-committed direction and never cites personal principles, private per-repo
surfaces, or local home-directory paths in any form; state technical reasoning directly in plain
prose instead.

**Input:** PR number, PR URL, diff range, or nothing (infer the current branch's PR, falling back to the diff against the remote-tracking default branch).

**Reader model & attention contract.** Assume the reviewer knows the codebase but zero about this PR — introduce every PR-invented term, type, or mode before relying on it. Keep one idea active at a time so the reviewer sees which decision they face, what changes for users, and what evidence could reverse their call; let them request depth (rationale, code, diffs) on demand. Carry settled answers forward, reopen only what later changes affect, and never post anything without confirmation.

**Orientation & per-SC depth.** On non-trivial diffs, open with a brief **PR primer** (one-paragraph workflow-level problem statement plus only load-bearing glossary, sketch, or reading hint) and a categorized overview (load-bearing before scaffolding). Per sub-changeset (SC), show only a one-sentence **behavior summary** (user impact) and one-sentence **verification probe**; expand **boundary view** (load-bearing signature/contract/dependency shifts at module edges), topics, and per-file diff hunks only when the reviewer wants depth on that SC.

**One topic at a time.** Frame each review topic (probe, trade-off, recommendation) as a single scannable call in codebase vocabulary — concern then recommendation, zero nested justification — keeping rationale, excerpts, and alternatives for follow-up. Wait for the reviewer's response before advancing (never batch) and hold supported positions under pushback.

**Triage, then post.** After the walk, triage every captured topic response and note into **settled calls** (draft comments), **questions** (answer first from code, ADRs, and implemented design docs, since answers reshape comments), and **drops**. Confirm proposed comments one at a time (line-anchored when tied to code, else file- or PR-level), then post once as a single PR review to end the walk.

**`--canvas`.** Load `references/CANVAS_MODE.md`: replaces chat with one upfront self-paced HTML system map (stepped story, pinned topics, comment-anywhere, on-demand diff drawer) returning a consolidated review bundle for the triage above.
