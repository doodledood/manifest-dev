---
name: ticket-up
description: 'Author self-sufficient Tickets in the project''s store from a finished Manifest, a direct work request, an open question, or findings from an audit, a review or another Ticket. A Manifest becomes one coherent Shaped Ticket by default; split it by Deliverable only when the caller explicitly wants delegation or parallel pickup. Use when creating Tickets, ticketing up a plan, recording follow-up work, or handing work to a teammate, agent, or later session.'
---

# ticket-up

A reader starting from the Ticket alone should know what result settles it,
the evidence needed and whose permission reaches which action. Preserve a
genuine open question, even when one proposed implementation seems obvious.
`ticket-up` is the single Ticket-authoring boundary. It shapes prose, applies the convention, deduplicates, and renders the result through the project's configured venue.

Read `references/TICKET_CONVENTION.md` before emitting. It defines the unit, kinds, anatomy, lifecycle, and priority every venue must preserve.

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

## Resolve the input and Ticket units

Accept any of these inputs:

- a finished Manifest;
- a direct work request that should enter the store;
- one or more questions that need separate management;
- findings an audit or review hands over, or that were discovered while running a source Ticket, with their source identified.

Without explicit input, use a recent Manifest only when the conversation already establishes it as the intended source; otherwise ask what should become a Ticket.

One Ticket represents one independently schedulable lifecycle. Bundle work that shares one outcome and would be assigned, prioritized, and closed together. Split only where separate ownership, priority, blocking, or closure has real value. Do not turn every Deliverable, question, or minor finding into a Ticket.

Whether to split is one question; where the cut falls is another, and the second is answered the same way whatever the input was. Every Shaped Ticket a split produces is a slice someone can exercise end-to-end on its own — run, read, or otherwise judged in the situation it is for, not merely inspected as present. A Ticket cut along an implementation layer ("the schema", "the endpoints", "the screen") has nothing to run, so its definition of done falls back to checking that something exists and whoever picks it up cannot tell whether the work helped. Re-cut incidental implementation layers while keeping their scope; renaming a layer is not a re-cut. Preserve a deliberately required delivery boundary, making work exercisable within it or surfacing a genuine conflict. A numbered list alone does not establish such a requirement. A Question Ticket is outside this — an investigation has no slice to run, and its done is the answer recorded.

**Manifest input defaults to one Shaped Ticket for the whole Manifest.** Its Deliverables remain an internal execution and verification structure. Split into one Ticket per Deliverable only when the caller explicitly asks for delegation or parallel pickup. Existing Deliverable boundaries are the smallest allowed split: if one is too large, or is a layer rather than something exercisable end to end, amend the Manifest rather than shipping a unit that cannot be judged end to end.

**Question input gets a separate Question Ticket only when the question needs its own lifecycle.** A question that the current work can answer, or that merely records an execution choice, stays inside the containing Ticket. Related questions managed together become one Question Ticket. An explicit request to track or delegate a question establishes that separate lifecycle.

**Findings input.** Search the effort's open set first, fold a finding into an existing Ticket when it already covers the work, and group related new findings — by the cause the source names, where it names one — before authoring. Every emitted Ticket names the audit, review or source Ticket its findings came from, and links it where it has a location others can open.

**A person's decision on findings stays open.** A remedy whose decision is still open goes on a Question Ticket of its own with the options and a recommendation, granting it no Auto, and each Shaped Ticket written from the same findings links to it. Its intent says that the recorded answer comes back to `ticket-up` as follow-up for the Shaped Ticket that builds the chosen change, since a decision recorded and never built leaves its findings to come back. A decision is open while the applicable instructions leave it to a named person or role who has not made it (`references/AUTHORITY.md`) — reopening a rule its owner holds always is, changing or removing a person-confirmed saved page or feature `## Goal` (or silently weakening `## What must hold` / `## Non-goals` without an authorized Outcome replacing or removing that promise) always is unless an explicit trusted delegation covers it, and so is reopening a record a person holds; with no person present, only where the source makes a strong case that something material changed, and without that case the record is followed and its remedy left out, naming the record, as is work a rejection record covers (below) — or while the remedy is a change to the decision behind several findings that reworks a layout, a flow or the look as a whole, has more than one reasonable answer, no line of the project's direction settles it, and the applicable instructions do not delegate that choice to whoever does the work. A small fix the source proposes for one finding, and a fix with one reasonable answer that brings the product to a standard the finding names, the project's own or a general one, are no such decision unless the instructions leave them to a named person. A rule to ask that person first is carried as that open decision, never as an exclusion: a Shaped Ticket's Scope leaves the change out only by pointing to the Question Ticket.

**A rejected proposal stays out.** Before authoring proposed work from any input, check the project's decision records. Leave out work a rejection record covers, naming the record, unless the source carries a strong case that something material changed since; author that re-raise as a Question Ticket for the person who holds the decision, citing the record, never Shaped and with no Auto (`references/AUTHORITY.md` → *A rejection stays rejected*). Every Question Ticket that puts a decision to a person — a raise of a record they hold, a re-raise of a rejection, a spend — cites an open raise of the same case instead of repeating it; its authority names that person as retaining acceptance of its answer; and its definition of done asks for the answer to carry, as a proposed project-doc update, the exact decision record of that person's answer that `references/AUTHORITY.md` describes, so that once the record is written a later run's record check meets the answer. A request or ruling from the person who holds that decision, or an assignment that explicitly delegates it, is not proposed work: author it, naming the record it reopens and the person whose ruling reopens it.

**Follow-up input remains distinct from the source obligation.** Current-scope work stays on the source Ticket; a blocker to its definition of done escalates it. Every emitted follow-up carries the source's effort membership unless the finding genuinely belongs elsewhere.

## Translate knowledge, not machinery

Preserve the assignment and authority with the useful product intent: whose progress matters,
in what circumstances, the alternatives and trade-offs, and what is observed versus assumed.
Do not reduce an inquiry's answer or a Manifest to a list of tasks and checks.

A Ticket is a contract with a stranger who may not have manifest-dev. Rewrite the source into the convention's anatomy rather than excerpting it. Could a competent stranger holding only this Ticket understand why the work exists, know its bounds, avoid its traps, and judge it done? Manifest-dev vocabulary in an emitted Ticket fails that test.

For Manifest input, translate the full coherent Outcome into one Ticket. If the passed Manifest
uses the retired legacy schema (`## 2. Initial Approach`, `## 4. Process Guidance` / `PG-*`, the
retired verbatim `INV-G1` scope-ceiling invariant `"The change stops at what this Manifest
authorized"` — task-specific invariants may still use `INV-G1`/`INV-*` IDs — or retired
`verify:`/`phase:` fields), note that it is a legacy Manifest and ask whether to extract only its
durable obligations without legacy boilerplate or regenerate cleanly through `define` (never
copying the retired ceiling or boilerplate gates into a Ticket). Outcome and Problem
become Why; Appetite, Out of bounds, and any plain-language scope boundaries become Scope. Carry
hard obligations with their actual sources into Rules that must hold. Carry working acceptance
claims and any explicit check/evidence methods into the Definition of done with their authority to
change on evidence while preserving the requested result and hard requirements. Keep deliberately
required proof, review policies and retained acceptance; evaluator instructions are omitted only
where they are incidental machinery. Because slim Delta Manifests rely on `/do`'s standing ledger
while a Ticket's reader may have no manifest-dev tooling, explicitly emit the portable deliverable
obligations that apply to what the work changes into the Definition of done in plain,
stranger-readable prose (zero `/do` plumbing or manifest-dev jargon), honoring any plain-language
Manifest scope overrides (such as disposable draft, push-only, or no CI check) and audited `ASM-*`
omissions: passing the repository's whole-tree checks and updating/running touched verification
recipes where the project keeps them; for a runnable user-facing feature, exercising the new path
end-to-end and walking real user journeys (first arrival, returning, error recovery, modes and edge
states) with concrete evidence; for visual UI changes, inspecting the rendered result in its actual
medium against the intended experience; for standalone prose deliverables where Intent sets
`Register: docs` or `Register: voice`, meeting the matching plain-language documentation or
human-voice writing standard (without Manifest field syntax); and for PR-shipped work, showing the
change working in the
pull request description (what changed and why, before-and-after, real non-production proof output
or media, decisions, and unfixed debt left near the bottom) without force-pushing, leaking secrets
or local paths, or merging unless authorized. Risks and assumptions (`ASM-*`) become Watch out for;
non-binding `Notes` remain optional context. Each Deliverable and gate contributes its substance,
without gate kinds or codes. Carry granted finding-disposition authority and supported decisions
needed to continue; neither translation nor overall approval makes a working choice hard. Carry repository-committed saved page or feature specs (`## Goal`, `## What must hold`, `## Non-goals`, plus any person-confirmed or explicitly delegated goal text a Shaped Ticket must save to its one lasting repository home, naming the destination path and any named delegation) in plain
prose as hard rules without manifest-dev jargon; never cite private `~/.manifest-dev/projects/...`
goal paths or emit private-only goal writes into shared Tickets (state technical reasoning in plain
prose instead, per *The project's direction*); keep any unconfirmed `## Goal` as a working
interpretation to confirm, and withhold Auto while an unsettled goal requires a person's yes (never treating `Auto` alone as feature-goal delegation).

In explicit split mode, apply the same translation to each Deliverable and carry every applicable Global Invariant with its source authority into every Ticket. A Deliverable that is a layer rather than something exercisable end-to-end is amended in the Manifest first, per the cut rule above.

**Product bets and post-ship outcome checks.** When a Shaped Ticket implements a product bet carrying an expected post-ship outcome (predicted observable signal, exact source, observation window, and kill or revisit threshold), write that expected outcome in plain prose on the delivery Ticket while keeping the delivery Ticket's Definition of done strictly at landing (never waiting through the observation window). In the same pass, emit one paired deferred check-back **Question Ticket** in the same effort carrying both `Depends on:` the delivery Ticket and `Revisit when: <window or exposure> after <delivery Ticket> lands — read <exact source>` (comparing the source's `as-of` date or cohort against the delivery Ticket's landing date so pre-ship data never fires the check prematurely), asking whether the predicted outcome occurred and — in plain stranger-readable prose, only for files the project keeps — directing close-time upkeep of `docs/PRODUCT_REALITY.md` (Bet ledger and dated snapshot) and checking `NORTH_STAR.md` (new evidence may lower a bet's confidence; changing standing direction still requires an authorized ruling). In explicit split mode for a Manifest sharing one bet-level expected outcome, emit one shared check-back Question Ticket whose `Depends on:` lists every delivery Ticket that bet requires landed and whose `Revisit when:` anchors to the last of them landing, rather than one check-back per Deliverable (unless a Deliverable carries its own distinct expected-outcome hypothesis). Routine bug fixes, refactors, chores, and work with no product-outcome hypothesis emit neither an expected-outcome block nor a check-back Question Ticket.

## Auto grant

Before granting or withholding Auto, or recording a grant decision, read
`references/AUTOMATED_EXECUTION.md` → *The automation identity* and *Transitions*: they say whose
grant counts and who may make it.

Apply the convention's Auto criterion: every decision needed for this assignment's completion
is settled or delegated, and the grantor chooses to trust unattended execution. A retained
acceptance keeps Auto off even when direction and implementation decisions are delegated.

Who may grant is `references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Grant*. A person grants here by authoring the Ticket or by explicitly reviewing and authorizing Auto for it; `orchestrate --autonomous` invokes this skill for a Ticket an agent wrote — such as debt, follow-up, doc-upkeep, or commissioned work — and grants only where the criterion above holds. Record the grantor with the grant, as the venue renders it, so a person can tell an `orchestrate` grant from their own and withdraw it.

A follow-up gets Auto only as that row says. Shaped never implies Auto.

## Type, dependencies and deferral

Give each Ticket one type from the store vocabulary when one fits, otherwise none. For one-Ticket Manifest mode, use the chief nature of the complete work. In explicit split mode, type each Deliverable separately. Type never grants execution authority.

Encode `Depends on:` only when one Ticket's outcome is required to do or judge another. Preferred order is not a dependency. A follow-up that is merely related links to its source without blocking on it; add an edge only when the structural need exists.

When the work is to wait until something holds in the world rather than until another Ticket closes — a number crossing a line, a release shipping, a date passing — write the convention's `Revisit when` line: the condition and where it is read, as the venue maps it. Name a source a picker can read, such as a dashboard, a file, a release page or a date; a condition no picker can read keeps the Ticket in front of the person on every pick. Never encode a deferral condition itself as a `Depends on:` entry, and never encode a preferred order as a deferral. A Ticket may carry both when each has its own job — for example, a post-ship check-back Question Ticket that structurally `Depends on:` its delivery Ticket landing and waits via `Revisit when:` for the observation window to mature.

## Choose and render the venue

Read `references/STORE_CONFIG.md` and resolve the venue, reusing existing choices. Then read
its venue reference and render the Tickets through that mapping. Configuration alone creates
no work; this invocation's authoring assignment supplies the scope.

Only where the store config's `Ranked backlog:` line covers this work, load
`references/RANKED_BACKLOG.md` before filing and apply *Intake* to the saved result.
For GitHub publication see *Publish with the helper* there (`scripts/ranked-backlog.py publish`).

## Report

Present what was authored in a short table: ID, title, kind, type, Auto and its grantor, dependencies, and any `Revisit when` condition, plus where each Ticket landed. In Manifest mode, state whether the default coherent unit or explicit Deliverable split was used. For findings input, name each source and which findings were grouped or deduplicated. Name each item left out under a rejection record, with the record.

## Gotchas

- A gate may name evaluator machinery a stranger cannot use. Translate its substance into observable done prose.
- A list of small questions is not automatically a list of Question Tickets. The lifecycle test comes first.
