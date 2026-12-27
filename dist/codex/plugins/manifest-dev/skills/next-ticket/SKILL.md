---
name: next-ticket
description: 'Read the project''s Ticket store, choose the single best Ticket for the human-plus-AI session to work on now, claim it, and present it with the reason it leads. Use when asking what''s next, what should I work on, or pulling the next Ticket from the backlog. Selection stops after presentation; execution belongs to run-ticket or the person holding the claim.'
---

# next-ticket

Choose the first ticket in the best feasible path toward the project's goal.
Account for what the choice rules out and what remains useful if work stops.

The caller may tell you how much time, money or token budget remains, what
carries over after a stop, and any hard deadlines, minimums or required fallback.
Use those facts to reconsider the top choice, including a saved one. Even if
the first Ticket fits, compare what else each choice leaves room to do.
Without stated limits, use the usual delay-loss comparison. Ask about a limit
only if the answer could change an important pick and is worth the interruption.

A missing observation or a pending decision can explain an empty ready set.
Neither becomes a ready build because the expensive work is already finished. The store follows the ticket convention (`../ticket-up/references/TICKET_CONVENTION.md` — read it if the convention isn't already in context), and every state a Ticket is in and every move it makes, a pick and its claim among them, is `../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions* — read that section too.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any lasting feature spec (`## Goal`, `## What must hold`,
`## Non-goals`) saved for a page or feature the work touches. Before the first call, load the
principles skill for each area the work touches, whatever its pointer line says about when, and
find the decision records and any saved feature spec that bears on the work (in its recipe, product
spec, design doc or `docs/goals/`); load more as the work reaches other areas. At each call, find
the line that covers it — its words and reason reach the case, and its yield does not hold — and
follow it unless a person with authority over it chose the departure: named the line or set it
aside, or a record or delegation names it. A call a covering line settles is decided, not asked. A
decision record holds while its reasons do, and only its holder, or a delegation from them, sets
aside one a person holds. A held record binds its reason and the trade-off it settled, not a
specific it names only as one way to meet them: a run may change that specific while the reason
holds, naming the record and the reason it kept, unless a person plainly chose it; a rejection or a
`Strategy` record binds whole. A North Star line that would cut an option goes to a person where
one is present and is followed, its challenge raised, where none is. A `## Goal` saved in a
document written for the project's makers has three states: person-confirmed (the default when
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
may be revised by a later delegated run on evidence until a person ratifies or revises it, and is
surfaced first in reports and pull requests; an unconfirmed one is a guess, not a covering line,
and the next session with a person working on it asks whether to confirm or revise it. Standing
promises in `## What must hold` and exclusions in `## Non-goals` bind against accidental breaks
too: an authorized feature change updates them in place in its diff, never silently weakening or
deleting a standing promise unless the authorized Outcome explicitly replaces or removes it. A line
that does not cover the case decides nothing. When a person waiting on your reply asks for what a
covering line rules out, or for something where no way of meeting it stays inside one, ask them
first whether the line has moved or this is an exception, showing the line as it would read if it
moved, unless they already said which; put any doubt about whether the line reaches the case into
that same question. With no such person and no departure chosen, follow the line and report the
conflict first: what was asked, the line, what was done instead, and the one change that restores
what was asked. Wherever calls are reported, one that rests on a line names its handle or quote,
where it lives, and the specific choice it changed, citing only lines read in this session. Where a
`personal-<area>-principles` skill is available, or this run has found this repository's private
surfaces — its recorded mode under `~/.manifest-dev/projects/` is `private`, or a line in the
user's context file names them — read *Personal and private direction* in `setup-project`'s
`PRIVATE_SURFACES.md` before using either. Any output targeting a pull request (including the
author's own) or another shared or public channel — PR comments and descriptions, commits, shared
Tickets, Slack, or status pages — enforces only repository-committed direction and never cites
personal principles, private per-repo surfaces, or local home-directory paths in any form; state
technical reasoning directly in plain prose instead.

An explicit request to plan the ranked backlog never selects or tidies. Resolve the
requested scope read-only. Without one valid, supported match, explain the gap and stop
without writing. Only for a scope enabled by `Ranked backlog:` in store config, load
`../ticket-up/references/RANKED_BACKLOG.md`. For that request use *Planning* and return.
For picks, *Reading the order* replaces the full comparison below only where its checks
allow it. Apply *Close and reopen* on tidy closes.

**Finding the store.** Read `tickets/store-config.md` — one fixed, repo-relative location naming the venue. A GitHub-venue config means the store is that repo's issues under the efforts' tracking issues; query instead of reading files. A project that deliberately keeps its store elsewhere says so in its own context file, already loaded when you run. Without either, look before asking: if no store exists anywhere, say so plainly and offer the two ways one appears — `ticket-up` on a finished manifest, or writing tickets by hand under the convention — since a project with no work tracked yet needs a store, not a question about which kind. Where something is there, don't assume which venue it is, not even when `tickets/<effort>/` directories are sitting in front of you, since a project whose store moved to a tracker usually still has them. Ask, showing what you found so the answer is cheap to give, and write it to `tickets/store-config.md` so it's asked once. If the store config carries an unrecognized or conflicting `Automation claims:` setting — including a shared account without `Automation claims: attempt-record-only` (`../ticket-up/references/AUTOMATED_EXECUTION.md` → *The automation identity*) — report the conflicting line and exact setting needed and stop before claiming.

**Set the candidate scope.** A bare invocation answers rather than asking which effort. When the conversation is already about one effort, scope to that effort. A store that deliberately declares an effort order uses that order; it is explicit operator policy and wins over the default. Otherwise enumerate every effort with open Tickets from the venue itself — `tickets/<effort>/` in a file store, or effort labels on one open-issues query in GitHub — and compare their ready Tickets together. Read each relevant front file's destination and priority override so delay loss is judged against what that effort is trying to reach.

When the candidates span more than one effort and the project has a North Star (`NORTH_STAR.md` at the repository root, or wherever the project's context file says it lives), read its goal and measures: the *Goal* and *How we know* sections, or, in a North Star of the older nine-field form, its `Winning, and the number watched` field. The goal and its measures are what the efforts' destinations are weighed against — the cross-effort measure the front files alone don't supply. When it consulted the North Star, the why-line says so. Without a North Star, or with its goal and measures still empty, compare exactly as below; within one effort nothing changes either way.

**Read the strategy signposts on every pick**, whatever the scope. Where the project's North Star lists its strategy choices in force with signposts — a `Revisit when` condition after a title — read each condition at the source it names. Report one that reads as met, with its record's title, as a choice the person may want to reopen; report one whose source you cannot read, with that source. Selection does not assign strategic revision: report the evidence for the owner or an already assigned delegate, and change neither the record nor the list.

**Choose by delay loss.** Take candidates only from the open set in scope and keep only ready Tickets, as *Transitions* defines them, reading each deferred Ticket's `Revisit when` source on every pick once its dependencies have closed. Name each deferred Ticket whose source you cannot read, with its source, in your report. A candidate whose work would cross a line of the project's direction that covers it, with no departure a person chose, is surfaced with that clash rather than picked. Selection never edits a `Revisit when` line; changing it needs a separate assignment and applicable authority, not an observation of its source. Read bounded recent closed history, including a file store's `done/` archive, only when an explicit priority override needs it as ranking evidence. A Ticket is everything its venue holds for it, not the item body alone; the venue reference names those surfaces. Read every candidate whole, not just the ones already looking strong — attached context is part of what ranks a Ticket, so reading it only for front-runners lets the ranking decide what informs the ranking. Apply an explicit store or effort priority override where it reaches; otherwise use the convention's expected-delay-loss rule. Compare the strongest candidates by what project value is lost while each waits for the other's constrained human attention. Include ongoing or expiring harm, durable benefit that starts later, downstream work whose earliest useful start actually moves, and delayed information that worsens or postpones a material decision. Do not turn those into saved scores.

This picker allocates a **human-plus-AI session**, not unaided human implementation. Estimate only the interactive human attention needed until the human-dependent uncertainty, taste, or authority is resolved; do not charge routine implementation an AI can continue afterward. Do not infer days from traditional feature size or apply a fixed agent-speed multiplier. When plausible runtimes are short enough that their difference does not materially change delay loss, treat them as equal; shorter work is only a tiebreak. Continuity with an effort already in flight is also only a tiebreak.

Auto is not intrinsic priority. It matters only when project context or configured automation establishes that unattended capacity is actually available soon enough to take that Ticket. In that case, similarly valuable work needing human interaction can beat Auto work the unattended runner can take, but non-Auto never gets a hard preference and an Auto Ticket still wins when its delay loss is larger. Auto alone proves authority, not that a runner exists. Type is never a selection input.

If no ready Ticket can yield useful progress under the caller's limits and
claiming one would block someone who can, make no pick or claim. Explain why
the work is ready but best left available.

Otherwise name the single top Ticket: its title, kind (shaped means build it; question means figure it out first), whether it carries the Auto grant (granted means unattended automation may take it end to end; ungranted means automation may work it at most up to a ready pull request, and a person finishes and lands it), its type when it carries one (and say plainly that it carries none when it doesn't), and a one-line why-this-one grounded in the concrete delay loss or explicit override that put it on top. Never fabricate a numerical score to justify the choice.

**Claim it, then present it.** Write the claim as part of naming the pick — a `Claimed by:` line, an assignee, the venue's equivalent — and report it as done rather than asking first. That write is the whole reason two sessions get different Tickets: the readiness rule already treats a claimed Ticket as taken, so a pick that leaves no trace means everyone reading this store names the same one. Claim on every venue, including the ones that cannot carry it far, and say which you just did rather than implying an exclusion the venue cannot provide — on a shared tracker the claim holds against everyone, while on a files store it records intent for the next reader of this checkout and reaches nobody working in another. Write the claim as *Transitions*, row *Pick*, says: in default `venue` claim mode, a claim written as the store config's automation identity — the account unattended runs claim with — would read as an interrupted unattended attempt, which unattended work then resumes on the Ticket the person is working; under `Automation claims: attempt-record-only`, row *Pick* lets you assign the person's shared account directly because venue claims belong to people alone. Where the row leaves the Ticket unclaimed, say why. Present the complete Ticket, its attached context included — an earlier attempt's record, a correction someone left in a comment, linked work already in flight. That context is part of what the person is picking up, and a picker that hands over the body alone leaves them to discover it by scrolling, or not at all. Offer only to release the claim if this was not the Ticket the user wanted. Do not execute it, invoke `run-ticket`, or choose a workflow on the user's behalf; selection and execution are separate actions.

**Name what the tidy pass names.** While you read the open set, name in your report what `../ticket-up/references/TICKET_CONVENTION.md` → *Tidy pass* says a reader of the store names, and record and close each Ticket whose pull request merged as it says. Neither waits for the pick, and neither is a pick.

**When nothing is ready**, inspect every effort in the active scope before reporting. Say exactly why: every open Ticket blocked (name the blocking edges), deferred (name each condition and how its source read), claimed (name by whom, or note an active or unfinished attempt record holding it under `Automation claims: attempt-record-only`), or the store is empty. A blocked-only store usually means the useful move is to finish or tidy something already in flight — say which close would release the greatest expected downstream delay loss, not merely the largest dependent count.

## Gotchas

- Surface a claimed ticket that looks abandoned ("claimed by X, untouched; a tidy pass could release it") and leave its release to a person (*Transitions*, row *Release a stale claim*).
