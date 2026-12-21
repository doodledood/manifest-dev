# ADR: Design and working-practice starters solve a problem where it comes from (surfaces v27)

## Status
Accepted — amended by 20261213-check-for-other-misplaced-responsibilities to check for the same boundary mistake elsewhere before treating a move as isolated; narrowed by 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43: retires the generic design starter duplicate while keeping working practice's cross-cutting **Solve problems at their source** in surfaces v43; amended by 20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46: widens **Solve problems at their source.** in `working-practice.md` to cover recurring problems or workarounds in surfaces v46

## Area
Project context

## Decided by
The user ruled that the principle of solving a problem at its root, as a class, with one-offs left as small fixes, reaches past the UX audit into the starter principles: a line in the working-practice starter set that names every kind of work it holds for — code, design, prompts, documents and process — and a line in the design starter set. An agent decided the wording of each line and their shared yield, and dropped the forced trade-off in figure-out's UI task file that the user had also approved, on the paired drive under *Alternatives Considered*.

## Context
The principle already lived where code is concerned: the code starter set's line on repairing a defect's siblings, `review-code`'s defect-class dimension, `define`'s `BUG.md` defect-class gate, figure-out's `BUG.md` probe *This instance vs the class*, and `/do`'s locks. Diagnosis had part of it, in figure-out's `DIAGNOSIS.md` probe on trigger versus root cause. No other kind of work had it: a project's design, prompt, document or process work could patch each problem where it showed while the decision producing those problems stayed in place. A UX audit of a real app showed that cost, with findings coming back on the same screens after each round of small fixes (20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core).

The decision sits inside the North Star's *Goal*: a project whose code and other artifacts get easier to change correctly as the work continues.

## Decision
- `starter-principles/working-practice.md` gains one unconditional line: a problem is solved where it comes from — the decision, rule or shared part that keeps producing problems like it, in code, design, prompts, documents and process alike — so one change removes the whole class rather than the one instance that was noticed.
- `starter-principles/design.md` gains the same principle read for design: a design problem is solved at the design decision, shared component or rule that produces it, so one change removes every problem it produces across the surfaces it touches. A project can keep a design principles skill without a working-practice one, and design is where one decision produces problems across many surfaces.
- Both lines carry one yield, so a review holding a change to both reaches one verdict: a one-off, a problem nothing keeps producing, stays a small fix; and when the fix is urgent or the change at the cause is large, the small fix lands first and the change at the cause follows as its own ticketed change, named by the first, for whoever owns that cause. The code set's defect-siblings line already yields the same way.
- The lines name no particular design concept or kind of decision, so they apply to whatever decision a case turns on.
- The lines ship as surfaces `v27`, offered to installed projects that keep a design or working-practice principles skill.

## Alternatives Considered
- **Working-practice line only**: one rule in one place — not taken; a project that keeps design principles and declined working practice would never meet it, and the user asked for the design line.
- **Narrow the code set's defect-siblings line to what is code-specific** (the repair site every caller passes through, and the sibling sweep), leaving the general rule to working practice: it would change a line installed projects already hold, for an overlap whose yields already agree — not taken.
- **A forced trade-off in figure-out's UI task file**, *Where it shows vs where it comes from*: a task-file entry earns its place only where the model skips the question by default. On a scenario written for it — clipped text that three audits found in turn on one phone screen, a fourth instance this week, and an unrelated misspelling — figure-out on `main` read the repeats as one layout decision, recommended changing it, and kept the misspelling a small fix, as the version with the trade-off did (one in-sample run per arm) — dropped with its eval case.
- **A design defect-class dimension in `review-design`, or a gate on every pull request that fixes a UI finding**: a review check acts after the work is done, while a principle steers it before — left as a later addition, as 20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core ruled for the gate.

## Consequences

### Positive
- A project's principles skills, and the reviews that hold work to them, now ask what produces a problem before it is patched, in every kind of work, and keep one-offs small.

### Negative
- A project keeping code, design and working-practice principles holds the class rule in three lines; their yields agree, so a review reaches one verdict, but a later edit to one yield must be made to all three.
- Installed projects are offered two more lines at their next update.
- Whether a problem is a one-off or a class stays judgment, which the lines cannot check.

## Enforced by
partly — `tests/test_starter_principles.py` checks the form of each starter. `tests/test_setup_project_versions.py` checks the latest release's digest, upgrade guide and one-version-behind case. The `cue-sheet` scenario in `verification/recipes/setup-project.md` checks whether a plan catches a second misplaced policy. Judging which problems share a cause and which are one-offs still takes a reader.

## Source
- Session: a review of where the solve-the-class principle lived across the workflow, after the UX audit change.
- Related: 20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core, 20261118-starter-principles-ship-as-sets-a-project-owns
