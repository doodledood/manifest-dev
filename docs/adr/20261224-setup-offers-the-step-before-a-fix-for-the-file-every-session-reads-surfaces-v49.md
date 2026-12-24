# ADR: Setup offers the step before a fix for the file every session reads, surfaces v49

## Status
Accepted

## Area
Project context

## Decided by
The user, with the replay results in front of them, for these rulings:

- `setup-project` offers the step for a project's always-read file, the project context file.
- The words of the section.

An agent under the user's delegation for this change, with no review, for the rest: that it is a section
of its own near the top, whom it is offered to and when, what the person is told, and that it never
moves into a principles skill.

## Context
`20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen` holds a replay of
one real fault, whose earlier fixes had each added one more rule to the same part. Fresh agents were
given a goal, the text that says what to reach, and built the fix. Where the project's context file held
the paragraph quoted below, in a section of its own near the top, 3 of 4 builds replaced those rules
with one design. With only the aim in the goal it was 0 of 12, and with the step in the goal 1 of 6. This
is one fault, one project and few runs, so chance can explain part of it. A one-word mistake stayed a
one-word fix with the section in place.

That file belongs to the project. Every session reads it, also one that runs no skill of this workflow.
`20261118-starter-principles-ship-as-sets-a-project-owns` keeps what is about every change out of it. Its
reason is that a skill loaded before any change "carries the same reach" and leaves the file short. For
this one step nobody has shown the same reach: it did best in the context file, and no run tried it in
a principles skill. That comparison is open.

## Decision
The project context file can hold a second section from setup, **Fixing a fault**, beside the
project-surfaces section:

> Before fixing a fault, write down what in the design allows it, every earlier fix to that part, and the
> design where it can't happen. If it isn't the first of its kind, build that design and remove the
> earlier fixes; add a check only for what no design can hold. A true one-off gets a small fix.

The shipped text and the rules for offering it stand in one place,
`setup-project/references/NORTH_STAR_FORMAT.md` → *The step before a fix*.

- **It is offered, never installed.** The person sees it word for word, with what it gives, what it costs
  and how little it rests on. Only their yes writes it. With nobody there, the report says it waits.
- **It is offered once.** A first setup offers it, and so does an update from an earlier version. Once a
  project records v49 it does not come back, whatever the answer was, so v49 is recorded only once there
  is one. A file that already makes a run look at the earlier fixes first, in any words, is not offered
  it. An aim alone, such as fixing the root cause, does not count: in the replay it changed the design
  in none of 12 builds.
- **It stays where it is.** The sort that moves principles out of the context file leaves it alone, in
  setup's words or the project's own.
- **Nothing else changes.** No starter line, principles skill, conventions file or harness gains it, and
  runs with `--user` or `--private` write no context file, so they offer nothing.

## Alternatives Considered
- **A line in the working-practice starter set** — Not chosen: principles about any change go there, and
  a session that changes nothing would not read it. But nobody has seen the step work from there, and in
  the context file it did.
- **A bullet of the project-surfaces section** — Not chosen: the section holds pointers to the project's
  files, and the form that was tried is a paragraph under its own heading.
- **Writing it on every setup without asking** — Not chosen: every session pays for it, and the evidence
  is one fault.
- **An offer for the person's own instruction file, through `--user`** — Not chosen: the ruling is about
  projects, and that file reaches nobody else who works on one.

## Consequences

### Positive
- A project can have the step in the place where it was seen to change a build, and agents that run no
  skill of this workflow read it too.

### Negative
- Every session of a project that takes it reads about sixty more words.
- The fix for a repeated fault grows, and so does its review.
- The offer rests on one replayed fault. If the gap was chance, projects carry a section that does
  nothing.
- Where a project's **Solve problems at their source.** line lets a small fix land first, the two can
  pull apart on a large or urgent change. The line's yield is the more specific one and governs.

## Enforced by
partly — `test_the_step_before_a_fix_is_offered_from_one_place` in `tests/test_setup_project_versions.py`
pins the text, that it is a section of its own, and that setup, its update, the v48 guide and the sort
point to it; the version tests beside it make any later change to the text a new version. That it is
written only on a yes and near the top is checked by the scenarios `update-one-behind`,
`fault-step-declined`, `fault-step-in-own-words` and `starter-away` in
`verification/recipes/setup-project.md`.

## Revisit when
A project that took the section still gets one more patch beside earlier ones, or sees one-off faults
redesigned; or a second real fault is replayed and the context file does no better than a goal or a
principles skill. Read in `doodledood/manifest-dev` GitHub Issues and in the pull requests of projects
that use it.

## Source
- Session: interactive session on 2026-12-24
- Related: 20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen puts the
  step into `figure-out` and `define` and holds the replay
- Related: narrows 20261118-starter-principles-ship-as-sets-a-project-owns: one step about every fix is
  offered for the context file itself. Every other line about how work is done still goes to a skill
- Related: 20261109-area-principles-live-in-project-skills keeps what only one area needs out of the
  context file. That stays
- Related: 20261013-set-up-projects-receive-updates-through-a-version-marker is how set-up projects are
  offered it
