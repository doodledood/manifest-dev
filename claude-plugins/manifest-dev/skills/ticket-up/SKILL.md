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

**The project's direction.** What the project's people set down outranks this skill's defaults:
context-file rules, the principles skills it points to, decision records, the North Star, and any
lasting feature spec (`## Goal`, `## What must hold`, `## Non-goals`) for a touched page or
feature. Before the first call, load the principles skill for each area the work touches (whatever
its pointer line says about when) and find bearing decision records and saved feature specs (in its
recipe, product spec, design doc, or `docs/goals/`); load more as work reaches other areas. Follow
every covering line — words and reason reach the case, yield does not hold — unless an authorized
person chose the departure (named the line, or a record/delegation names it); a covered call is
decided, not asked. A decision record holds while its reasons do, and only its holder (or their
delegation) sets aside one a person holds; a held record binds its reason and settled trade-off,
not a specific named only as a means (changeable while the reason holds, naming the record and
reason kept, unless a person plainly chose it), while a rejection or `Strategy` record binds whole.
A cutting North Star line goes to a present person and is followed (with its challenge raised) when
none is present. A saved `## Goal` has three states: person-confirmed (default when unmarked),
agent-set under named delegation, or unconfirmed. Only a person's explicit yes to its exact text
creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an unmarked person-confirmed `## Goal`, or
retires the page or feature. Revising an existing person-confirmed `## Goal` without a person's yes
requires a trusted assignment/instruction that explicitly covers revising confirmed goals, and
creating or revising an `Agent-set` `## Goal` requires trusted feature-goal delegation naming
target and scope (never `--autonomous`/`Auto` alone, untrusted comments, self-authored
records/Tickets, or missing/ambiguous fields, and never overriding North Star owner-retained ends
or principles). Any `## Goal` written or revised without a person's explicit yes carries
`Agent-set (delegated: <source>)`, binds against accidental breaks, stays revisable only by a
person's yes or later delegated runs until ratified, and surfaces first in reports and PRs; an
unconfirmed one is a guess, not a covering line (ask a present person whether to confirm or revise
it). Standing promises in `## What must hold` and exclusions in `## Non-goals` bind against
accidental breaks and update in place for authorized changes without silent weakening or deletion.
A non-covering line decides nothing. What was asked conflicts with a line only where no way of
meeting it stays inside that line, and a request naming what a line rules out is not met by a
substitute. When a person waiting on your reply asks for something a covering line rules out, ask
whether the line has moved or this is an exception (showing the line as it would read if it moved,
even when they chose the departure unless they said which), putting any coverage doubt in the same
ask; with no person present and no chosen departure, follow the line and report the conflict first
(what was asked, the line, what was done instead, and the one change that restores what was asked).
Cite any line that changed a call by handle/quote, location, and choice changed, citing only lines
read in this session. Where a `personal-<area>-principles` skill is available, or this run has
found this repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is
`private`, or a line in the user's context file names them — read *Personal and private direction*
in `setup-project`'s `PRIVATE_SURFACES.md` before using either. Any output targeting a pull request
(including the author's own) or another shared or public channel — PR comments and descriptions,
commits, shared Tickets, Slack, or status pages — enforces only repository-committed direction and
never cites personal principles, private per-repo surfaces, or local home-directory paths in any
form; state technical reasoning directly in plain prose instead.

## What loads

Read the reference whose condition holds before authoring.

| Reference | Loads when | What it adds |
|---|---|---|
| `references/FROM_A_MANIFEST.md` | the input is a Manifest | how it splits, and what each of its parts becomes in the Ticket |
| `references/FROM_FINDINGS.md` | the input is findings from an audit, a review or a source Ticket; or a Ticket would put a decision to a person, or a decision record covers the proposed work | grouping findings, which remedies are a person's decision, and how a rejection or a held record comes back to its person |
| `references/PRODUCT_BET.md` | the input predicts a result to check after release: a signal, where it is read, and by when | the outcome on the delivery Ticket, and the paired Question Ticket that checks it after shipping |
| `references/AUTOMATED_EXECUTION.md` | you grant, withhold or record Auto | whose grant counts and who may make it |

## Resolve the input and Ticket units

Accept any of these inputs:

- a finished Manifest;
- a direct work request that should enter the store;
- one or more questions that need separate management;
- findings an audit or review hands over, or that were discovered while running a source Ticket, with their source identified.

Without explicit input, use a recent Manifest only when the conversation already establishes it as the intended source; otherwise ask what should become a Ticket.

One Ticket represents one independently schedulable lifecycle. Bundle work that shares one outcome and would be assigned, prioritized, and closed together. Split only where separate ownership, priority, blocking, or closure has real value. Do not turn every Deliverable, question, or minor finding into a Ticket.

Whether to split is one question; where the cut falls is another, and the second is answered the same way whatever the input was. Every Shaped Ticket a split produces is a slice someone can exercise end-to-end on its own — run, read, or otherwise judged in the situation it is for, not merely inspected as present. A Ticket cut along an implementation layer ("the schema", "the endpoints", "the screen") has nothing to run, so its definition of done falls back to checking that something exists and whoever picks it up cannot tell whether the work helped. Re-cut incidental implementation layers while keeping their scope; renaming a layer is not a re-cut. Preserve a deliberately required delivery boundary, making work exercisable within it or surfacing a genuine conflict. A numbered list alone does not establish such a requirement. A Question Ticket is outside this — an investigation has no slice to run, and its done is the answer recorded.

**A Manifest becomes one Shaped Ticket for the whole Manifest by default.** Split it into one Ticket per Deliverable only when the caller explicitly asks for delegation or parallel pickup.

**Question input gets a separate Question Ticket only when the question needs its own lifecycle.** A question that the current work can answer, or that merely records an execution choice, stays inside the containing Ticket. Related questions managed together become one Question Ticket. An explicit request to track or delegate a question establishes that separate lifecycle.

**Findings** are folded into an open Ticket that already covers the work, and otherwise grouped by cause. A remedy that is still a person's decision goes on a Question Ticket of its own.

**A rejected proposal stays out.** Before authoring proposed work from any input, check the project's decision records. Leave out work a rejection record covers, naming the record. Only a strong case that something material changed since brings it back, and only to its person, as `references/FROM_FINDINGS.md` says.

**Follow-up input remains distinct from the source obligation.** Current-scope work stays on the source Ticket; a blocker to its definition of done escalates it. Every emitted follow-up carries the source's effort membership unless the finding genuinely belongs elsewhere.

## Translate knowledge, not machinery

Preserve the assignment and authority with the useful product intent: whose progress matters,
in what circumstances, the alternatives and trade-offs, and what is observed versus assumed.
Do not reduce an inquiry's answer or a Manifest to a list of tasks and checks.

A Ticket is a contract with a stranger who may not have manifest-dev. Rewrite the source into the convention's anatomy rather than excerpting it. Could a competent stranger holding only this Ticket understand why the work exists, know its bounds, avoid its traps, and judge it done? Manifest-dev vocabulary in an emitted Ticket fails that test.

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

Give each Ticket one type from the store vocabulary when one fits, otherwise none. Type never grants execution authority.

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
