# Installing the surfaces

The steps that set up what a project lacks, and what a correct copy looks like for an update to compare
against. *What already exists governs* in `../SKILL.md` comes before each of them. The result is a project a
fresh session can use, with working paths from the context file to the actual resources.

1. **Resolve the project context file.** Its name differs by CLI, so find it by `PRINCIPLES_SKILLS.md` →
   *Active-host repository context files*. Resolve the glossary through `CONTEXT-MAP.md` where present,
   otherwise `CONTEXT.md`; keep an existing one, and create a missing one with the project's name, its
   one-line purpose and an empty Language section, before any seeding or wiring. With no name or purpose
   available, ask for them: guessed wrong, they seed the glossary with a false premise.

2. **Install the ADR conventions**, unless `docs/adr/CONVENTIONS.md` already exists. Copy
   `../../figure-out/references/ADR_FORMAT.md` to `docs/adr/CONVENTIONS.md`, changing its opening as follows
   and nothing else:
   - retitle the heading to `# ADR Conventions`;
   - keep the sentence describing what ADRs are;
   - replace both the self-contained note and the whole `## Precedence` section with one paragraph stating
     that this file is the project's ADR convention and governs, that everything needed to decide and write
     is here with no tool or prior knowledge required, that tooling carrying its own defaults defers to it,
     and — since that deference makes this copy a fork no sync will update — that keeping it current is the
     project's job, with re-running the setup that installed it offered as one way to see what a current
     default carries.

   Everything from `## When a decision deserves a record` onward travels verbatim: a reader with no tooling
   must be able to follow the file end to end. Where records already exist, reconcile the default with the
   practice they show, and say what you had to resolve.

   Where the project keeps automated checks — a test suite, or a verification harness — offer one check, in
   the project's own test form or as a harness scenario, that rebuilds the ADR index by the conventions'
   rebuild rules, and the North Star's *Strategy choices in force* list by its conventions where the North
   Star keeps one, signposts (each record's `Revisit when` line) included, and fails on any difference from
   the files. A list rebuilt by hand drifts, and the check holds it for contributors who never read the rule.
   Where a decision record decides keeping the index or the list, name the check in that record's
   `Enforced by` line once it is built. A project with no automated checks gets none.

3. **Install the North Star**, unless `NORTH_STAR.md` already exists. Load `NORTH_STAR_FORMAT.md` and write
   `NORTH_STAR.md` at the repository root, seeded per its *Produce it honestly*, which says what may be
   seeded, what the owner is asked, and which sections wait for their own later investigation; the `empty`
   positions are the document's to-do list. Under `--no-mine`, write the bare skeleton: every section `empty`
   with its filling condition. Beside it, unless one exists, emit the project-owned copy
   `docs/NORTH_STAR_CONVENTIONS.md`: the reference's content retitled `# North Star Conventions`, its
   ownership section replaced by one paragraph stating that this file is the project's North Star convention
   and governs, self-contained with no tooling required, and a fork that no sync will update — keeping it
   current is the project's job, with re-running the setup that installed it offered as one way to see what
   the current default carries — and the installer-facing *project-surfaces section* chapter dropped, since a
   maintainer meets that section in the context file itself.

4. **Install the verification harness** where the project holds something future runs will change and its
   context file records no verification choice. It is the recommended default, so install it unless the user
   opts out to keep verifying the project's own way; say so before writing it, with what it adds, so that
   they can. Load `VERIFICATION_HARNESS.md` and follow its *What setup creates, and what runs build*; its
   *The parts* says how the tool's default language is offered and overridden. The catalog comes from the
   source as it stands, so this runs under `--no-mine` too.
   - **Where the project already verifies its own way** — an own-way bullet, or tests, scripts or a harness of
     its own making — offer the upgrade all the same: the harness adopts those checks by delegation, each
     becoming a recipe scenario that calls the project's own command, so nothing the project trusts is
     replaced. Name any earlier opt-out. On a decline leave the bullet and the checks as they are, and record
     the bullet of a harness found on disk that had none.
   - **On an opt-out**, name the project's commands and steps with the user and record them in the own-way form of the verification bullet in step 6,
     so no figure-out, define or do run offers the harness again.
   - **A project with nothing future runs will change** gets none; say so in the report.

5. **Seed, unless `--no-mine` or the project records a surfaces version.** Load `MINING.md` and follow it: what
   each source can and cannot yield, how a record says so when the reasoning is gone, and why glossary
   candidates are ratified rather than written. Then, under `--no-mine` too, offer principles skills per
   `PRINCIPLES_SKILLS.md`: the starter set for each area the project meets, worked by what seeding found where
   it ran, and the areas its history alone signals; under `--no-mine`, or with no history, the starter sets
   alone. The principles and Taste entries in the context file that only one area's work needs are offered a
   move into that area's skill.

6. **Wire the project context file.** Emit the project-surfaces section per `NORTH_STAR_FORMAT.md` → *The
   project-surfaces section*, whose template is the single source of the emitted text. Include only accepted
   scoped adjustments, as its optional entry permits, and never the conventions' detail: this file is read on
   every session, and a second copy drifts. Write imports as *the project context file*'s imports rather than
   a specific harness's filename. Then offer the file's second section as `NORTH_STAR_FORMAT.md` → *The step before a fix* says,
   and write the version line only once that offer has an answer: a project that records this version is not
   offered it again.

## Empty project

With no commits, no documentation and no code, install the wiring: the conventions file, the glossary of step
1, a `NORTH_STAR.md` skeleton whose every section is `empty` with its filling condition, and the context-file
section with the surfaces version. Offer the step before a fix as step 6 says, the version waiting for that
answer, and the starter principles for the areas the project's stated purpose says it will hold, as
`PRINCIPLES_SKILLS.md` → *Starter principles* says. Then stop.

There is nothing yet for a harness to check, so record its form of the verification bullet as the recommended
default unless the user opts out here: the first run that builds something to check builds the harness's first
parts, starting with the command that bullet names. Say that nothing was seeded because there was nothing to
seed from, and that the starter set for an area the project takes up later is offered by the next setup run or
on request. A project that starts with its surfaces already wired is a success, not a degraded run.
