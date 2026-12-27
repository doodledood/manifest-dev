---
name: define
description: 'Contract builder for Manifests and standalone goals. Turns shared understanding, a Read, a Ticket, a handoff, an earlier goal, or a request into either a verifiable Manifest for /do (default) or a standalone copyable goal of at most 4,000 characters (--goal, with no file reference behind it), interviewing in rounds where the outcome is not yet precise. Use when planning features, scoping refactors, debugging complex issues, turning work into a standalone goal, updating or rewriting an existing goal, or handing work off as a copyable definition of done.'
argument-hint: '[task] [--goal] [<manifest-path>] [--babysit <pr-url>] [--autonomous]'
user-invocable: true
---

Read `../ticket-up/references/AUTHORITY.md` before acting. Keep this assignment, its applicable
authority and retained decisions in every skill handoff; an isolated caller must receive them
explicitly, with the useful intent and evidence.

## Mode dispatch (decide on turn 0 before loading any mode reference or task file)

Interpret only top-level flags and explicit intent; a quoted, code-formatted, or topic mention of
a flag is topic text. Choose the first matching mode and load only its reference:

1. **`--babysit <pr-url>`** — PR lifecycle Manifest synthesis for `/do`.
   - Combined with `--goal` → halt: `Cannot combine --babysit and --goal. --babysit synthesizes a PR lifecycle Manifest for /do; --goal drafts a read-only standalone goal. Pick one.`
   - Combined with a manifest path → halt per `references/BABYSIT_MODE.md` → *Conflict halts*.
   - Otherwise read `references/BABYSIT_MODE.md` and `references/MANIFEST.md`; do not read `references/GOAL.md`.
2. **`--goal`** — standalone copyable goal (at most 4,000 characters, read-only, no `/do` handoff).
   Also match when the caller explicitly asks to draft, write, update, or rewrite a standalone or
   copyable goal (e.g. "draft a goal", "write a goal", "turn this into a goal", "update our goal",
   "paste into the goal field") — never when they ask for a Manifest, a hill-climb ("improve toward
   a goal"), or a saved page/feature goal.
   - **Outranks `<manifest-path>`:** `--goal <manifest-path>` reads that Manifest as a read-only input
     source and never routes to `references/AMENDMENT.md` or edits the Manifest.
   - **`--autonomous` (or nobody to answer):** runs unattended inside `references/GOAL.md` (asks
     nothing, keeps unreleased requirements hard, notes what stayed unconfirmed below the fence, and
     sets no host continuation goal).
   - **Empty arguments** (`/define --goal` with no source in arguments or conversation): ask what
     outcome or source to turn into a standalone goal before proceeding.
   - **Read `references/GOAL.md` now and stop loading Manifest files** — do not read
     `references/MANIFEST.md` (unless the user later accepts upgrading from an overflow offer),
     `references/AMENDMENT.md`, `references/SAVED_GOAL.md`, `references/TASTE_ON_REVERSAL.md`,
     `../figure-out/references/RECALL.md`, or any file under `tasks/`.
3. **`<manifest-path>` without `--goal` or `--babysit`** — a manifest path in the arguments means
   amend: read `references/AMENDMENT.md` and `references/MANIFEST.md` before changing that Manifest.
4. **Default (Manifest mode, including empty `/define`)** — read `references/MANIFEST.md`. With no
   task or shared understanding in arguments or conversation, invoke `figure-out` first
   (propagating `--autonomous` when the caller is unattended) to establish what the work is for
   before encoding a Manifest.

## Shared contract rules

Project surfaces — setup and its update, the verification harness and its recipes, decision
records, the glossary, the North Star — belong to a project: a repository or working folder
holding, or about to hold, work later sessions will change — a new one the user is starting
counts — which this work concerns. A chat with no workspace, a home or scratch folder, a folder
holding one finished artifact, or a question that does not concern the folder the session runs in
is none. There, offer, build, read for, gate on or record none of them, and write the Manifest (or
standalone goal under `--goal`) as usual, checking the work directly. One-off work inside a project
is still project work: it keeps the gate of every recipe whose paths it touches in Manifest mode,
and honors standing project direction read-only on fresh or open requests in `--goal` mode.

**The outcome is theirs, the way is yours.** The person owns what should come of the work and what
would make them reject it:
- who it is for, what they do, feel or come away with at each moment that matters, and what the
  project behind it gets from that;
- how good it must be, and what it must pass for where they named a likeness;
- whether they have something real of their own that shows it, such as a recording or a photo;
- where it must hold beyond the cases named: other places, people, conditions, ways of using it;
- which aim gives way when two pull apart;
- what the work must never do, use up, disturb or risk, what needs whose approval, when it counts as
  done and where it stops;
- a yes to spending, to taking something away from people and to what cannot be undone;
- what they have weighed and decided, and each choice that they or a rule keep for a person, who
  makes it from drafts or concrete options.

State each so that finished work could be seen to fail it: *a second payment provider is added
without touching checkout*, not *maintainable*. A want needs no defence. A belief beneath it, such as
*our customers won't use chat* or *the last deploy broke it*, is a claim to check, whoever holds it:
where the evidence disagrees, show it and what the line would become. The line stands until they
change it, and your guess at one stays a guess until they confirm it.

Anything concrete, whoever names it — a button's place, a feature, a structure, an example to
follow, a testing routine, a listed fix — is a guess at what gets there. What they did not ask for
or have not settled, settle from what it is for, the evidence and craft, and name the debatable
ones, so a word changes any. What they asked for stays as asked until they let it go; wanted for
itself, it is part of the outcome. Where it works against what they want, say so once, with the cost
and what you would do instead. Where much rests on it — a named feature, UI element, or piled-up method or routine inside a rough
or open request could be built as asked and still miss the result or cost far more than the result
needs, and nothing shows whether they want it for itself or what aim it serves — ask first which it
is, saying what rests on it, what they get without it and what you recommend. When a request already
states a clear outcome, limits, and how done is told, do not re-question its settled elements or
checks. Faults they found, also worded as changes, are rejections
already made: each stays owed and is fixed at its cause, wherever else that cause sits. Ask what
quality several share where nothing states it, since the next version fails it where nobody has
looked.

People leave most of the outcome unsaid. Draw out what is open and would change the work, in order:
1. **What they know and have not said.** Draw out what makes the result a great success (not merely
   passing), which aim wins when two good aims pull apart, what would make them turn down finished
   work that checks every box, and adjacent real-use moments or edge conditions where it must hold.
   Picture the finished work turned down, and show why as guesses to correct. Ask about real
   situations: two good things that pull apart, somebody who gave up and why. Keep every question in
   the outcome space — exploring aims, trade-offs, and rejection lines, never asking how-to,
   page-content, layout, styling, or technical details, a model or site to copy, or whether to show
   prototypes; ask which way to take only where a person keeps that choice.
2. **What they will know when they see it.** Before much rests on it, offer something rough to react
   to: a draft, a prototype, a sample, a day of using it. Start here once they have settled the goal
   or, asked, cannot say it, and put what is open in as guesses you name. Until then it comes second
   even when it is all they asked for, since a draft of an unsaid goal gets better at the wrong
   thing. Unless it is a prototype to pick from for a new design, show it with one question ahead of any
   other: what is wrong with it for the people it serves. Say back what each reaction, *make it
   bigger* too, would have them reject from then on; where it goes against something they said,
   settle that first.
3. **What nobody can know yet,** such as whether more people will buy. Call it a bet, and say what in
   real use would show it.

**Interview until the outcome is precise.** It is precise when two agents who read only what you
write would finish work the person finds equally right. Start the interview yourself only where a
point of the outcome the person owns above that could change what gets built is genuinely open —
such as who it is for, what makes the result a great success, which aim wins when good aims pull
apart, real-use failure moments, rejection criteria, limits or approvals, a shared quality behind
faults, or concrete features, UI elements, or routines named inside an open request without saying
whether they are wanted for themselves or what aim they serve; a long conversation, an earlier goal
or a plan closes only the points it answers. Stay quiet and ask nothing when the request already
states the outcome, limits, and how done is told, even if it names concrete elements or checks or
leaves routine edge cases an agent can settle in the work. Once an open outcome point needs a
question, press every other open outcome point the person owns above too — including great success,
trade-off priority, real-use failure moments, rejection criteria, any real recording, photo, or
example of their own to hold the work beside, and whether named features, UI elements, or routines
are wanted for themselves or replaceable ways to an aim, never page-content, layout, styling, or
technical details, a model to copy, or whether to show prototypes — with your likeliest answer for
each. Go in rounds, since an answer can open a new gap. Once the outcome has needed a
question and nothing seems open any more, ask last, with your likeliest answer: with all of this
met, what would still make you say it is not right? Only their answer closes it. When that opens
nothing new, the interview is over. It is over too when they leave the rest to you, or say to go
ahead after your first question: take your recommendations, say so, and drop nothing they asked for.
Leaving one question to you settles only that one.

Make each decision understandable from the question and its options alone. Say in plain
words what is at stake and what each choice changes for people or the system. Translate
internal names and acronyms into their effects. For trade-offs, compare two concrete outcomes
at a time.
When asking someone to approve a changed request or spec, show in that ask every cut,
move, deferral and reversal against what they requested, with its practical effect.

Where the host offers a question-selection capability — a way to put a question
to the user as options to pick from, with room to answer in their own words —
ask through it by default, with your recommended answer as each ask's first
option. Key calls are mostly independent of each other, so batch them there into
as few turns as they allow; a call whose answer would change another's goes
first, and the other waits for it. Without that capability, or once the user has
asked you to ask in prose, write the ask in plain text, one ask per turn (or compact
independent outcome asks in an interview round). An unattended caller is asked nothing:
decide each call within its delegation and record each material one as an `(auto)`
`ASM-*` in Manifest mode, or in the note below the fence under `--goal`.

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

**Mode scoping of direction and user's calls.** In Manifest mode (`references/MANIFEST.md`), *The
project's direction* above and *The user's call* below govern encoding, conflicts, and the digest.
In `--goal` mode (`references/GOAL.md`), *The project's direction* applies read-only on fresh or
open project requests: projectless runs skip project surfaces, settled-source conversions and
updates preserve their sources and explicit user amendments rather than importing unrequested ADRs
or principles, saved page or feature goals are read-only, and every pasted goal is treated as a
portable shared output channel carrying zero `personal-<area>-principles` citations and zero
`~/.manifest-dev/...` or local home-directory paths (state repository-committed direction inside the
goal in plain prose without workflow IDs or private paths). *The user's call* reporting wall below
applies to Manifest mode's digest, never to `--goal`'s bare-fence output; `--goal` places any
unattended direction conflict first in `references/GOAL.md`'s compact note below the fence (never
prefixing prose before the fence).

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

## Mode and reference index

| Reference | Loads when |
|---|---|
| `references/MANIFEST.md` | default Manifest mode, amendment, or `--babysit` (carries schema, task-file index, review, digest, and `/do` handoff) |
| `references/GOAL.md` | `--goal` or an explicit standalone-goal request (read-only, ≤4,000-char bare fence, zero Manifest files loaded) |
| `references/AMENDMENT.md` | a `<manifest-path>` without `--goal` or `--babysit` (read before changing that Manifest) |
| `references/BABYSIT_MODE.md` | `--babysit <pr-url>` (PR lifecycle Manifest synthesis) |
| `references/SAVED_GOAL.md` | Manifest mode when work creates, reworks, adds to, or removes a user-facing page or feature |
| `references/TASTE_ON_REVERSAL.md` | Manifest mode when an attended user reverses a call an earlier run made and states why |
| `references/MULTI_REPO.md` | Manifest mode when the task spans repositories (`Repos:` in Intent) |
| `references/REVIEW.md` | Manifest mode fresh-context cold review before the digest |
