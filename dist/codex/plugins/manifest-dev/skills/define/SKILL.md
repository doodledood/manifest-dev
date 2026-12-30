---
name: define
description: 'Contract builder for Manifests and standalone goals. Turns shared understanding, a Read, a Ticket, a handoff, an earlier goal, or a request into a verifiable Manifest for /do, interviewing in rounds where the outcome is not yet precise. With --goal, or when the user asks for a goal to paste, writes a standalone goal of at most 4,000 characters instead. Use when planning or defining features, scoping refactors, debugging complex issues, handing work off to an agent that was not here, or when asked to write, update or rewrite a goal to paste.'
argument-hint: '[task] [--goal] [<manifest-path>] [--babysit <pr-url>] [--autonomous]'
user-invocable: true
---

Write the text from which an agent that was not here finishes the right work. How is yours.

## What it is for

It ends in one of two texts, which stands in for this conversation and for the person:
- **a Manifest**, which `/do` executes, or
- **with `--goal`, one standalone goal**, which replaces its sources wherever they paste it.

Whoever gets the text knows what result is owed and for whom, what would get it turned down, what
they may decide themselves and who decides the rest. A Manifest is written for that agent and leaves
out nothing it needs; the person judges it by its digest, without opening it.
Writing the text is the whole assignment: a yes to it approves the text and never starts the work.

## What fails it

- **Work they would turn down could meet every line.** Each line is one that finished work could be
  seen to fail, and no cheap or literal reading slips through all of them together.
- **Work they would be glad of fails a line.** The line pins a way that nobody asked for or keeps: a
  step, a structure, a file layout, a test or review routine, a number of yours. Raise it until work
  that gets there better than you pictured passes. A way they asked for or kept binds and says that it
  is theirs; a rough aim stays rough.
- **It changes what they said, or whose it is.** Something they required is gone or softer, or
  something of yours reads as required. Hard comes from what they deliberately stated, with or without
  a reason, or from a project, safety or permission rule that applies. Your plan, a guess, an option of
  yours that they left or took without knowing it for a way, and a yes to the whole make nothing hard,
  and grant no later action.
- **It has a bug fixed and leaves its kind.** Each fix should leave fewer problems to come, also where
  the bug is a small part of the work. Before a Manifest asks for a fix, it says what in the design
  allows the bug, which earlier fixes that weakness needed, where else it sits, and the design in
  which it cannot happen. A first of its kind is to be fixed in every place it sits. From the second
  on, the Manifest owes that the bug can no longer happen, that every report the earlier fixes
  answered stays answered, and that they come out; the design you found is one way there. Where that
  design is a project of its own or a choice somebody keeps, the bug is still fixed in every place it
  sits, and the design is put to them. Beyond the fix's own test, a check is only for what no design
  can hold. A true one-off, which sits nowhere else and is not shown to come back, gets a small fix,
  and one line saying so instead of the rest. A project's own rule on how, or how far, a bug is fixed
  wins. With `--goal`, add none of this to what the sources settle.
- **It guesses at what only they can say:** a want, a limit, an approval or something else they would
  likely turn the work down over, where asking or showing would have settled it. Or such a guess goes
  unnamed.
- **It asks what is not theirs to answer.** It takes expertise they do not claim, looking would settle
  it, they would be fine either way, or it is plain or on record. A fact only they hold is theirs.
- **A choice passes unnamed** that was theirs, or that the project's direction had already made.
- **They cannot judge it quickly.** A Manifest's digest takes more than one reading, or leaves out
  something that would change their yes or why a choice in it was made.
- **Its reader has to piece it together.** It says what holds now, each thing once, with what decided
  a choice that could come up again, and nothing about how the text came to be.

## Modes

Decide on turn 0, before loading any mode reference or task file. Interpret only top-level flags and
explicit intent; a quoted, code-formatted, or topic mention of a flag is topic text. The first match
wins:

1. **`--babysit <pr-url>`** — a Manifest for `/do` to tend a pull request: read
   `references/BABYSIT_MODE.md` and `references/MANIFEST.md`.
   - Combined with `--goal` → halt: `Cannot combine --babysit and --goal. --babysit synthesizes a PR lifecycle Manifest for /do; --goal drafts a read-only standalone goal. Pick one.`
   - Combined with a manifest path → halt per `references/BABYSIT_MODE.md` → *Conflict halts*.
2. **`--goal`** — a standalone copyable goal (at most 4,000 characters, read-only, no `/do` handoff).
   Also when they plainly ask you to draft, write, update, or rewrite a goal as a text of its own
   ("draft a goal", "turn this into a goal", "update our goal", "paste into the goal field") — never when
   they ask for a Manifest, a hill-climb ("improve toward a goal"), or a saved page or feature goal, and
   never because the talk was about goals.
   - **Outranks `<manifest-path>`:** `--goal <manifest-path>` reads that Manifest as a read-only
     source and never routes to `references/AMENDMENT.md` or edits the Manifest.
   - With no source in the arguments or the conversation, ask what outcome or source to turn into a
     goal first.
   - Read `references/GOAL.md` and, of the table below, only the rows that name `--goal`: do not read
     `references/MANIFEST.md` (unless they later accept the upgrade that `GOAL.md` offers),
     `../figure-out/references/RECALL.md`, or any file under `tasks/`.
3. **`<manifest-path>` without `--goal` or `--babysit`** — means amend: read `references/AMENDMENT.md`
   and `references/MANIFEST.md` before changing that Manifest.
4. **Default (Manifest mode, including empty `/define`)** — read `references/MANIFEST.md`. With no
   task, or one that needs finding out before anyone can say what is owed (a cause nobody knows, a
   question still open), invoke `figure-out` first, with `--autonomous` when nobody is there. An outcome
   that they have just not said is yours to draw out.

## Asking them

Make each decision understandable from the question and its options alone. Say in plain
words what is at stake and what each choice changes for people or the system. Translate
internal names and acronyms into their effects. For trade-offs, compare two concrete outcomes
at a time.
When asking someone to approve a changed request or spec, show in that ask every cut,
move, deferral and reversal against what they requested, with its practical effect.

Ask through the host's question-selection capability by default — a way to put a question to the user
as options to pick from, with room to answer in their own words — with your recommended answer as the
first option. Put questions that need none of each other's answers together, in as few turns as they
allow; one whose answer would change another's goes first, and the other waits for it. Without that
capability, or once they ask for prose, ask in plain text: one decision a turn, and in an interview
the open points of the outcome together.

With nobody to answer (`--autonomous`, an unattended caller, or the prompt says so), ask nothing. Decide each call within the
delegation, keep what was required hard, and record each material one: as an `(auto)` `ASM-*` in a
Manifest, or in the note below a goal.

## Bounds

- Read `../ticket-up/references/AUTHORITY.md` before your first decision, unless it is in your context
  already. Every handoff to a skill carries this assignment, its applicable authority, the retained
  decisions, the intent and the evidence in its own text; a cold reader gets what its brief names, and
  no more.
- What others can read, such as a pull request, a shared Ticket, Slack or a goal to paste, never carries
  a line of a `personal-<area>-principles` skill, a private surface of this repository or local
  home-directory paths.
- A **project** is a repository or working folder holding, or about to hold, work later sessions will
  change — a new one the user is starting counts — which this work concerns. A chat with no workspace,
  a home or scratch folder, a folder holding one finished artifact, or a question that does not concern
  the folder the session runs in is none. There, offer, build, read for, gate on or record none of the
  project surfaces — setup and its update, the verification harness and its recipes, decision records,
  the glossary, the North Star — and write the text as usual, checking the work directly. One-off work
  inside a project is still project work: a Manifest keeps the gate of every recipe whose paths it
  touches, and a goal on a fresh or open request honors the project's direction.

## What loads

Read each reference when its condition comes to hold, before you act on it, and none before; after a
compaction, read again the ones you still work by. The rows marked † are the same words in several
skills: skip one whose words are in your context word for word, from this skill or another.

| Reference | Loads when |
|---|---|
| `references/MANIFEST.md` | Manifest mode, an amendment or `--babysit`: the schema, what a Manifest carries, the task files, the review, the digest and the handoff |
| `references/GOAL.md` | `--goal` |
| `references/AMENDMENT.md` | a `<manifest-path>` without `--goal` or `--babysit` |
| `references/BABYSIT_MODE.md` | `--babysit <pr-url>` |
| `references/OUTCOME.md` † | before you ask about the outcome or write it down: in every new Manifest, also from a finished Read or a Ticket; in an amendment that changes the Outcome (faults found in finished work do) or brings a way in; with `--goal`, when `GOAL.md` keeps you on the direct path with a request, a rough goal, or an earlier one that the update reworks, and not for a settled source that it only converts. Never for `--babysit` |
| `references/PROTOTYPES.md` | in a new Manifest or an amendment, once the outcome is settled: how something new or reworked looks and flows is open, and nobody has picked it, settled it or left it to you. Also whenever they take up a draft you offered |
| `references/DIRECTION.md` † | before the first decision in a new Manifest, an amendment or a babysit run, and with `--goal` on a fresh or open request in a project: the project's direction, and the user's calls and how they are reported |
| `references/SAVED_GOAL.md` | in a new Manifest or an amendment, when the work creates, reworks, adds to, or removes a user-facing page or feature |
| `references/TASTE_ON_REVERSAL.md` | in a new Manifest or an amendment, when a person present reverses a call an earlier run made and states why |
| `references/MULTI_REPO.md` | in a new Manifest or an amendment, when the work spans repositories |
| `references/REVIEW.md` | the brief of the fresh reader that `references/MANIFEST.md` → *Finishing* asks for |
