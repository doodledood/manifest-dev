# do: corrections become locks, and debt stays visible

## The harvest

Each repaired finding, fixed defect and correction, including the run's own repairs before a
resume, gets a lock where one exists: a check, type or structure that would have made the first
version right and stops the same mistake for every later contributor, with or without this workflow.

- **Design before check:** the design in which the mistake cannot happen, such as a type that
  cannot hold the wrong state or one owning site every caller has to go through, is the lock, and
  from the second of its kind on, building it is the fix (`../SKILL.md` → *What fails a run*). For
  a first of its kind it is owed only where it is no larger than fixing every place. A check
  covers what no design can hold: a lint or architecture test whose error names the fix, or an
  invariant test that states a property. Prose alone is no lock.
- **The bar:** the class fits one sentence that does not name this case. The original mistake, put
  back, fails the check or can no longer be written, and so does the same mistake in any other place
  bound by that rule, even one the change left alone. A check tests structure rather than a count.
- **Two routes:** an invariant the owner states may be locked on its first occurrence. An
  observed mistake needs a class behind it. An earlier repair of the same kind counts even
  where it stood alone at the time. A genuine one-off needs no further check.
- **Intent first:** before locking a stated intent, establish its source authority and check
  it against the project's decision records and current requirements. Implementation comments
  and repeated practice do not make an assumption binding. Correct an unsupported premise
  rather than locking it; an unresolved source conflict is raised, not locked.
- **Scope:** every lock declares its scope — production code only, a date cutoff, generated code
  excluded. Where hits inside that scope stay unfixed because fixing them is gigantic, the lock
  fails only when a change adds more. Noisy hits across the repository mean the scope or the rule is wrong, not that the hits
  are debt.
- **Across the repository:** run the lock everywhere and fix its hits on this pull request, in a
  commit of their own; report a cleanup instead only when it is gigantic, when a project's own
  rule on how far a fix goes holds it back or, where the hits are no bug, when its rules keep
  unrelated fixes out, as `../SKILL.md` → *What you meet on the way* says. A lock local to the fix
  ships with it.
- **The record:** where a decision record's decision is what the lock holds, update the record's
  `Enforced by` line, and give the check a comment citing the record. In `no-repo-writes` or
  `private` mode (per `../../setup-project/references/PRIVATE_SURFACES.md`), never edit a
  repository-committed decision record's `Enforced by` line — update only private records under
  `~/.manifest-dev/projects/<repo-key>/docs/adr/` in `private` mode, and name the check in the
  report for committed records.
- **Friction becomes a command:** where the run had to start something by hand, add a print, or
  bridge a perception, diagnosis, or testing gap with an ad-hoc script, leave the project's
  verification able to do that — through `VERIFICATION.md` where the project keeps a harness, or by
  extending the project's own checks and scripts in the same form where it verifies its own way
  (naming what any model-readable view or summary still cannot prove and keeping generated captures
  uncommitted). Every change also deletes one-off throwaway scripts and consolidates or removes
  redundant or obsolete checks met on the way without weakening coverage. Leave frozen scoring or
  grading suites untouched, respect project rules that keep unrelated edits out
  (`../SKILL.md` → *What you meet on the way*) and `no-repo-writes` / `private` manifest-dev
  surface boundaries (`../../setup-project/references/PRIVATE_SURFACES.md` — never installing a
  harness or editing repository context files or `.gitignore` in the repository), and where an
  extension or cleanup is gigantic, name the gap as debt. A slow check is sped up, or, where that
  is gigantic, named in the report with where its time goes; it is never debt.
- **Principles skills:** a correction that is a principle no check can hold, guiding only one
  area's work, is drafted as a line for that area's principles skill (the user's
  `personal-<area>-principles` when the repository is opted out of shared repo writes), as
  `TASTE_ON_REVERSAL.md` says: read it then. A steering message against a principle this run loaded
  is that method's *A principle steered against*: follow the steer, and carry in the report the
  question whether the principle moved, with the revised line shown — except when a personal
  principle yielded silently to a repository-committed rule, where no moved-or-exception prompt is
  raised. A principles skill this run loaded that holds a line failing the test in
  `../../setup-project/references/PRINCIPLES_SKILLS.md` gets one offer in the report to move or
  remove it. None of these is written without the person's yes.
- **Suppressions:** a new suppression of a lock carries its reason on the suppressing line and is
  reported as debt. It needs no approval to land.

## A reaction to a draft

A reaction to a disposable draft is not a correction: read `DISPOSABLE_DRAFT.md` → *A reaction to a
draft* before installing a lock or drafting a Taste entry from one.

## Comments in touched code

These hold for code the change touches. A comment that only a fix on the way or a repair passes
joins only as `../SKILL.md` → *What you meet on the way* says.

- A comment that explains a workaround in code the project owns is a refactor flag: reshape the
  code so the workaround is no longer needed, and delete the comment. Where the reshape is
  gigantic, report it as debt, naming the symbol to reshape, and leave the comment in place.
- A comment that claims a constraint — "do not remove", "do not change" — gets encoded: add the
  type, test or lint that holds it, then delete the comment. Where encoding it is gigantic, report
  the check that would hold it as debt.
- A comment about something the project cannot change — an external dependency, platform or
  protocol — stays.

## The debt the run leaves

Debt is what the run found and could not fix on its pull request: each gigantic item, as
`../SKILL.md` → *What you meet on the way* defines it — lock hits, a reshape, a constraint to
encode, harness friction other than run time, or a drifting recipe whose fix is a project of its
own — with why and the design that would end it; new suppressions; and ask-first
recipes the change touched and did not run, and anything else that needs access, authority or a
decision a person retains, naming what it needs; and an unrelated issue the project's own rules
keep out of the pull request. A failing check across the whole tree, or one a gate rests on, whose
fix is gigantic is a blocker, never debt. A green but unfit check leaves any necessary proof it
cannot supply unresolved; follow `VERIFICATION.md` → *do: building and keeping the verification harness*
for an authorized alternative or blocker. A maintenance defect that leaves required evidence
valid may still be debt under the rule above. The other pre-existing issues the work met are fixed, and
below-bar findings are applied, dismissed with a reason or, for a genuine below-bar Low, left: never
debt.

- Record each item in the execution log as it is found.
- Carry the list into the run's report on whichever path it ends (`../SKILL.md` → *How a run ends*):
  `/done` and `/escalate` name it with the ticket-up offer, and any report `/do` writes itself names it the same way.
- Near the bottom of every pull request description the run opens or updates — after what
  changed, the before-and-after, the proof, and the decisions — sits a "Debt left" section
  listing the same items, one line each — what, where, why it was left and, for a gigantic one, the
  design that would end it — whether anyone is watching or not. It is the record any runner can read later; the execution log stays on this
  machine. Never cite personal principles, private per-repo surfaces, or local home-directory paths
  anywhere in the pull request description or Debt list; state technical grounds in plain prose
  instead. Any run friction or blockers encountered, the issues fixed on the way (each its own
  commit), and any test removed as useless or tautological (with why) go near the bottom beside
  it, never ahead of what changed and its proof.
