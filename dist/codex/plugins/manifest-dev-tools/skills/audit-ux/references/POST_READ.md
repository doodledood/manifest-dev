# Post-read handoff and records (`audit-ux`)

Post-read follow-up offers, intended-experience recording, and rejection-record rules for after
`figure-out`'s full read (including the intended experience) has been presented to the person. Start
none of the actions below until the person chooses — or, with
no person to answer (such as another workflow calling this skill), list applicable offers in the
result and invoke `ticket-up` or `define` only where that caller's assignment explicitly authorizes
it.

## Follow-up offers

- **Prototype round:** For each cause whose core change reworks a layout, a flow or the look as a
  whole, offer a prototype round as the next step — `figure-out` invoked on that change without
  `--autonomous`, carrying the intended experience and this brief's untrusted-content, no-secrets
  and non-destructive live-app bounds, so the person there can pick from two or three prototypes,
  each a different way to reach that experience. On a URL-only audit with no repository, stop at the
  prototype-round offer unless the person names a tracker for Tickets.
- **Tickets (`ticket-up`):** when a project or codebase is in reach, offer to turn selected
  findings into Tickets — self-contained work items in the project's tracker or files — through the
  `ticket-up` skill: each small fix recorded as debt (an issue found and not yet fixed), and each
  core change as a Ticket of its own, starting with its prototype round where one is offered and
  its direction is not yet settled. Hand `ticket-up`:
  - each cause with its findings, its core change, any rule or record that change would reopen, and
    whether the person has already settled its direction, so a decision still open stays open on
    its own Ticket rather than being scoped out of the small-fix Tickets;
  - Hand it too the lines of the intended experience each finding and cause rests on, with their
    marks and what each names, so its Ticket carries an inferred line as a working interpretation
    its owner can correct, not as a requirement.
  - with each fix, what it could cost the aim and the number that would show its gain.
  This audit grants none of them Auto.
- **In-place fixes (`define`):** offer to fix selected findings, and any core change the person
  decides now, in place through the `define` skill, handing it the same lines with their marks.

## Recording a confirmed or corrected intended-experience line

Where the person corrects or confirms a line of the intended experience, offer to record it in the
one lasting home the project keeps such intent in for its makers — an existing goal, product spec
or design doc for that surface, else that surface's own verification recipe under `## Goal` (and
optional `## What must hold` / `## Non-goals`; never
a whole-tree suite recipe) where the project keeps recipes, never starting a second home or copying
it — showing the exact text and writing it only on their yes to that text; where the project keeps
no such document, say so and offer to start one at a path you name, written only on a yes to both
(such as under `docs/goals/`), or leave the line on its Tickets — respecting no repository in
reach, no writable branch, a `--no-docs` the person passed themselves, and `no-repo-writes` or
`private` mode under `setup-project`'s `PRIVATE_SURFACES.md` (writing to
`~/.manifest-dev/projects/<repo-key>/docs/goals/` in `private` mode and carrying the exact text in
the result otherwise), and never write it into a principles skill or a decision record, which take
only their own kinds of entry; a line that bears on the North Star goes through a `figure-out`
session with project docs, which records it under that document's own rules.

## Recording an outright rejection

Where the person rejects a proposed change outright — they do not want it, not only not now —
record it in the audited project under its decision-record conventions, so the next audit does not
propose it again: its title opening `Rejected:`, them as decider, the date, what they rejected,
their reason in their own words or that they gave none, and when to revisit it where they said. For
a rejection at this stage, show them that exact record and write it on their yes; one given in the
request that started the audit is that yes given in advance, so write it and show its text in the
result. With no repository in reach, no writable branch, a `--no-docs` the person passed
themselves, an out-of-repo `no-repo-writes` mode under `~/.manifest-dev/projects/<repo-key>/mode.md`
(resolved via `setup-project`'s `PRIVATE_SURFACES.md`), or no yes to a record offered at this
stage, name the record with its exact text in the result instead; in `private` mode, write an
accepted rejection record under `~/.manifest-dev/projects/<repo-key>/docs/adr/` rather than inside
the repository.
