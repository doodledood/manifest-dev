# do: corrections become locks, and debt stays visible

## The harvest

At each repaired finding, each fixed defect and each correction, ask which check, type or structure would have made
the first version right, and install it where one exists — a lock, so the corrected kind of
mistake fails for every later contributor, with or without this workflow.

- **Strongest rung first:** a type or structure that makes the wrong code fail to compile; a
  lint or architecture test whose error names the fix; an invariant test that states a
  property; one owning site every caller goes through. Prose alone is no lock.
- **The bar:** the class fits one sentence that does not name this case; the lock fails on the
  original mistake (revert the fix and watch it fail); it checks structure rather than a count.
- **Two routes:** an invariant the owner states may be locked on its first occurrence. An
  observed mistake needs a class behind it; "one-off: <why>" is a valid outcome.
- **Intent first:** before locking a stated intent, establish its source authority and check
  it against the project's decision records and current requirements. Implementation comments
  and repeated practice do not make an assumption binding. Correct an unsupported premise
  rather than locking it; an unresolved source conflict is raised, not locked.
- **Scope:** every lock declares its scope — production code only, a date cutoff, generated code
  excluded. Where hits inside that scope stay unfixed because fixing them is gigantic, the lock
  fails only when a change adds more. Noisy hits across the repository mean the scope or the rule is wrong, not that the hits
  are debt.
- **Across the repository:** run the lock everywhere and fix its hits on this pull request, in a
  commit of their own; report a cleanup instead only when it is gigantic, or the project's own rules keep fixes unrelated
  to the change out, as `../SKILL.md` → *What holds for every gate* says. A lock local to the fix ships with it.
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
  (`../SKILL.md` → *What holds for every gate*) and `no-repo-writes` / `private` manifest-dev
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

A disposable draft is a throwaway rendering made only to get a person's reaction
(`DISPOSABLE_DRAFT.md` says how one is made). A reaction to it is not a correction: the draft was
made to be reacted to, so nothing went wrong that a check should stop. By default the reaction
steers the direction the draft was made to settle, and the design behind it, and installs no lock
and drafts no Taste entry.

Capture every reaction, whatever else it does. The direction picked and each criterion the
reaction surfaced go, through an amendment (`../SKILL.md` → *Amendments*), into the Manifest — as
gates on the real work where they bind it, and as Known Assumptions recording the person's call —
into any Ticket the work is tracked on, and into a decision record where the choice meets the
project's bar for one. They never go back into the draft, which changes again only when the person
asks for another draft.

Lock only what the reaction shows reaches past the draft:

- **A requirement or constraint on the real work** — something the built thing must do whatever
  it looks like — is an invariant the person stated: take it through the harvest above, at the
  strongest rung that holds it. Lock it where the run holds real work a check can cover; until
  that work exists, capture it as that work's requirement, naming the lock it owes, so the run
  that builds it installs it.
- **A personal lean the person states as reaching beyond this artifact, with a reason**, is
  drafted as a Taste entry for their yes, the way `TASTE_ON_REVERSAL.md` describes — read it
  then — whether or not it reverses a call this run made. A lean with no stated reason is captured only.

When it is unclear whether a reaction reaches past the draft, capture it and do not lock it or
draft a Taste entry: a missed lock costs one later correction, while a wrong one binds every later
contributor to a rule nobody meant.

Three reactions to a dashboard draft:

- "Go with B, but less dense." Direction only: the Manifest records B at lower density as the
  person's call and the real dashboard's gate builds to it. No lock, no Taste entry.
- "These totals have to match the ledger to the cent — we've been burned before." A requirement on
  the real work: captured as a gate on the real dashboard, and locked at the strongest rung that
  holds it — here an invariant test that the totals reconcile with the ledger — once the real code
  exists.
- "In anything you mock up for me, put the numbers first — I scan for them before anything else."
  A personal lean with a reason, reaching past this draft: captured in the Manifest as the
  person's call and drafted as a Taste entry for their yes. No lock.

## Comments in touched code

These hold for code the change touches. A comment that only a fix on the way or a repair passes
joins only as `../SKILL.md` → *What holds for every gate* says.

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
`../SKILL.md` → *What holds for every gate* defines it — lock hits, a reshape, a constraint to
encode, harness friction other than run time, or a drifting recipe whose fix is a project of its
own — with why; new suppressions; and ask-first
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
  listing the same items, one line each — what, where, why it was left — whether anyone is
  watching or not. It is the record any runner can read later; the execution log stays on this
  machine. Never cite personal principles, private per-repo surfaces, or local home-directory paths
  anywhere in the pull request description or Debt list; state technical grounds in plain prose
  instead. Any run friction or blockers encountered, the issues fixed on the way (each its own
  commit), and any test removed as useless or tautological (with why) go near the bottom beside
  it, never ahead of what changed and its proof.
