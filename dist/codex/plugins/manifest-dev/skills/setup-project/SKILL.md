---
name: setup-project
description: 'Set a project up with the surfaces manifest-dev works from — a North Star, a glossary, ADR conventions, a recommended verification harness the user may opt out of, principles skills for its high-signal areas, and the context-file wiring that makes every session use them — seeding them from the project''s own history where there is any, keep a set-up project sound by auditing it against the setup the references describe and offering each gap, configure portable user-level principles skills (`--user`), or configure out-of-repo private surfaces or no-repo-writes mode (`--private`) for repositories that reject shared commits. Use when a repository has no CONTEXT.md or decision records, when adopting manifest-dev in an existing codebase, when starting a new project, when a set-up project records no surfaces version or an older one, when setting up personal user-level principles skills or private per-repo surfaces without editing a team repository, or when the user asks to set up the project, re-run the setup to check it is sound, bootstrap ADRs, or reconstruct decisions from history.'
argument-hint: '[--no-mine] [--user] [--private]'
---

Give a project what every later session and every teammate, with or without manifest-dev, needs to work
from the same direction, the same words, the same decisions and the same checks.

## What fails a setup

- **A fresh session does not get there.** A line in the context file leads nowhere, or something is
  reported as installed that does not work.
- **It takes over what people own.** A surface the project keeps is overwritten or replaced, a line lands
  that only their yes could write, or a repository that rejects shared files gets one.
- **It reads complete and isn't.** A guess stands as a record, a term or a position, or the report does not
  say what could not be recovered. Most of a project's past reasoning is gone; a seed that is honest about
  that is worth more than a full-looking one, and rich history is rare, so do not expect it from the first
  well-documented commit you find.
- **It adds what nothing here needs.** An item with no use in this project's work is not a gap, and every
  line in the context file costs each later session.
- **Silence counts as an answer.** See *With nobody there*.

## Which run this is

This is for a project: a repository or working folder holding, or about to hold, work later sessions will
change — a new or empty one the user is starting counts. Take the first row that fits, before you write
anything; `--private` given with `--user` is both of their rows. In a project, which file is its context file
depends on the host: settle that before a row that turns on it, as `references/PRINCIPLES_SKILLS.md` →
*Active-host repository context files* says.

| What you find | What the run is |
|---|---|
| `--user` | Portable user-level principles skills (`personal-<area>-principles`), with no project needed and no file in any repository touched: `references/PRINCIPLES_SKILLS.md` → *User-level principles skills* for a first setup, with the starter sets for the areas the person works in, `references/UPDATE.md` → *User-level principles update* to audit installed ones, their wrappers and their `## Personal principles` pointers |
| `--private`, with a project in reach | That repository configured strictly outside its tree, under `~/.manifest-dev/projects/<repo-key>/`, with `git status` left clean. Per `references/PRIVATE_SURFACES.md`, resolve the key with `scripts/repo-key.py`, record the mode the user picks in `mode.md` and, in `private` mode, write the repository's private-notes line in the user context file; offer user-level principles skills alongside. Where a store exists: `references/UPDATE.md` → *Private per-repo update* |
| No project: a chat with no workspace, a home or scratch folder, a folder holding one finished artifact, or a question that does not concern the folder the session runs in | Say so, ask which folder to set up (or offer `--user`), and write nothing until one is named |
| An out-of-repo `mode.md` for this repository, also a pending `legacy_store_dir/mode.md`, as `references/PRIVATE_SURFACES.md` resolves it | Tell the user that the repository is configured as `no-repo-writes` or `private`, and ask whether to continue under `--private` or switch to shared setup, before proposing any repository write. A switch removes the active `mode.md`, wherever it sits, and the repository's private-notes line, and prunes an empty legacy folder, only on their yes |
| The context file records a surfaces version, or the project already has `docs/adr/CONVENTIONS.md`, `docs/NORTH_STAR_CONVENTIONS.md`, `NORTH_STAR.md` or a project-surfaces section | An update: *The update pass*. Where no version is recorded, *Shared or private?* below comes first |
| A repository or folder with commits or files of its own, and none of these | An installation: *Shared or private?* below, then `references/INSTALL.md` |
| No commits, no documentation and no code | An installation: `references/INSTALL.md`, with its *Empty project* |

**Shared or private?** A repository with commits or files of its own that records no surfaces version has
never said that it takes shared files, whatever conventions of its own it keeps. With a person there who has
not said so either, ask once before you write any repository file, on an installation and an update alike:
shared setup committed in the repository, or `--private` with `--user` and no file in it. Whenever somebody
declines shared files later, offer those two.

`--no-mine` skips everything mined from history, on an update too; the rest runs as usual. Interpret only
top-level options as flags; quoted or code-formatted mentions of them are topic text.

## What a set-up project has

- **The wiring**, on every project: an ADR conventions file, a glossary, a North Star, and a section in the
  project context file that makes sessions read and keep all three. Beside it, offered, a short section on
  what to write down before a fault is fixed.
- **A verification harness**, recommended and installed by default: the project's one command for checking
  that what future runs will change still does its job, with a recipe for each thing it checks. A project
  that verifies its own way may opt out, and the context file then records that way.
- **A seed**, wherever there is history: words and decision records reconstructed from it, and a few Taste
  entries for the owner to accept.
- **Principles skills, offered:** one project skill for each high-signal area of the project's work, such as
  design or prompts, holding how its people want that work done.

Setup configures how later assignments run and assigns none. Take the intended use from the project's and
the person's instructions and from the request. Project-only setup, the usual case, needs no coordination,
no Ticket store (where the project's Tickets live) and no notifications, and gets no question about them.

## What already exists governs

Read before writing, and never overwrite a surface the project keeps:

- **`docs/adr/CONVENTIONS.md`** is the project's own ADR convention. Follow it for anything written this
  run, and compare it, as `references/UPDATE.md` → *Compare, then offer* says; that covers
  `docs/NORTH_STAR_CONVENTIONS.md` and the context file's surfaces section alike.
- **`CONTEXT.md`**, or the context a root `CONTEXT-MAP.md` names, and **`NORTH_STAR.md`**: load them. What
  you found is proposed as an addition, or as evidence for a position a North Star already carries, never as
  a rewrite. A North Star's positions change only by an authorized ruling, per
  `references/NORTH_STAR_FORMAT.md`.
- **Records in `docs/adr/` with no `CONVENTIONS.md`** are the evidence of an unwritten convention. Infer it
  from them — naming, which sections they carry, how they cross-reference, what the index looks like — and
  write the conventions file to describe that, adapting the shipped default. The default unchanged would
  call an existing corpus non-conforming, which is wrong and the fastest way to get the file ignored. Where
  the corpus is inconsistent, or following it would leave the index impossible to rebuild, say so and let
  the user choose.
- **A context file that carries some of the wiring** gets what it lacks, and keeps the rest.

## The surfaces version

The project-surfaces section records one surfaces version, as the comment its template carries: which
surfaces the project has. Only this skill writes it, when it installs and when it finishes an update, and
content written under the surfaces never changes it. Read it from the file on disk, since a host can strip
HTML comments from the copy in your context. `references/CHANGES.md` lists the versions, the last being the
newest.

figure-out records a declined update offer on a line of its own,
`<!-- setup-project update declined through vN -->`. It only stops figure-out repeating the offer: read no
version from it, and remove it when you write the version. A project-surfaces section holding nothing but a
version line, with or without decline lines beside it, was left by such a decline too: the project records
no version, and the section gets installed.

## The update pass

Read `references/UPDATE.md` before offering or writing anything: what the update covers, how each gap is
offered and reported, and how a copy the project owns is compared. What the versions add up to depends on
the one the project records:

| Recorded version | Loads |
|---|---|
| vN, older than the newest `CHANGES.md` lists | for vN and each later version vM but the newest, `references/upgrades/vM-to-current.md`; where that folder has none, the `references/changes/` file of the version after vM, which is that step's guide |
| the newest | no guide |
| none | no version guide |

Whatever version is recorded, the newest included, also load `references/upgrades/MOVE_TO_HARNESS.md` while the project has a feature map, a reader-task list or a verification-surface README to move, and offer the move as one item: the project's shape, not the number it records, says whether the move is owed. Likewise load `references/upgrades/RESHAPE_NORTH_STAR.md` while the project's `NORTH_STAR.md` is still in the older nine-field form, and offer its reshape as one item: an owner who has not yet ruled its lines is offered it again on every run.

Read `references/INSTALL.md` on an update too: its steps are what the copies are compared against. A surface
the project lacks altogether, such as the glossary, a conventions file, the North Star, the surfaces section
or the recommended harness, is offered as one item of the update whatever version the project records, and
installed by its step when accepted. Every edit must fall within an accepted offer, a mechanical item
the assignment authorizes, or the default harness installation the user was told about and did not
opt out of.

## What else loads

| Reference | Loads when |
|---|---|
| `references/VERIFICATION_HARNESS.md` | before installing a harness, offering the upgrade to one or auditing one |
| `references/PRINCIPLES_SKILLS.md` | before offering, writing or auditing a principles skill: it is the method, and only the person's yes writes any of it |
| `references/COORDINATION.md` | see below |

Read `references/COORDINATION.md` when the person or the project's instructions mean sessions to run the project's Tickets, or an outcome, on their own, or when anyone asks for project-specific adjustments to what the skills do.

## With nobody there

A run with no person present does not treat absence as wanted or as an answer. Inference from existing
instructions does not make an optional item wanted when no person is present. Items that write delegated or
retained decisions, or that prepare coordination, are owner-judgment items: only a person's answer, or a
choice the project already records, settles them, so the run flags them in its report and leaves them
unwritten. Mechanical items, the steps the assignment to run this setup already covers, may proceed where it
authorizes them, and the run flags the rest the same way. The surfaces version is not written until each
flagged item has an answer. Under `--user` and `--private`, and where a `mode.md` says the repository takes
no shared files, write nothing and report the candidates, or the conflict, only.

## The report

What needs the person first: which owner-judgment items were flagged unanswered, and any access or
capability that was unavailable, with its next step. Then:

- the configured scope and retained decisions and, where coordination was set up, that setup has started no
  operations;
- what was installed, and the surfaces version written. Keep apart an equivalent the project already had, a
  proposed update, a declined choice and a working change;
- each principles skill offered, with the lines written and the context-file sort. For an empty project, tell the
  person how to get another starter set later. They can ask for it or run setup again when the project
  takes up that work.
- whether the step before a fix was written, declined, already there or waits for an answer;
- what an update offered and what the user chose for each item, with the items already in place as one count;
- whether the project took the harness or kept its own way and, for a harness, what it adopted and
  catalogued, the ask-first choice, and which scenario its proof run drove;
- what was seeded, as the *Reporting* section of `references/MINING.md` says, or why nothing was: `--no-mine`,
  a recorded surfaces version, or no history;
- where copies were compared, the outcome either way, per `references/UPDATE.md` → *Compare, then offer*:
  which sections differ from what the steps would emit today and what the user chose for each, or plainly
  that the copies already carry everything the current defaults do. An unreported comparison reads exactly
  like one that never ran.
