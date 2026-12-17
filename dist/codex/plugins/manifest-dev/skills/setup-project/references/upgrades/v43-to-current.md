# Upgrading a project from v43: what v44 gives it

Offer each item below only where it applies to the project's setup, preserving local configured
paths, customizations, and project-specific rules.

- **Verification tool (`../harness/verify.mts` — harness projects only):**
  - Offer this update only to a project that keeps a verification harness; a project that verifies
    its own way gets none of it.
  - Compare the project's copy with `../harness/verify.mts`, preserve its configured paths and
    local edits (or apply the same help text in its own language if it has a port), and add the
    standalone `Keeping checks useful:` paragraph to `verify --help` right after `When to run it:`.
- **Project context file (`Verification` bullet in `../NORTH_STAR_FORMAT.md`):**
  - Offer updating the context file's `Verification` bullet to match the project's recorded form
    (harness form or own-way form), preserving any project-specific verification notes: extending
    checks with reusable model-readable views when a change cannot directly observe what it
    changes, keeping generated captures uncommitted, deleting throwaway scripts, and keeping checks
    met on the way sound and clean without weakening coverage (and, on the own-way form, naming
    what a view or summary still cannot prove, protecting frozen scoring suites, and honoring
    project rules or overhauls that are projects of their own).
- **Working practice (`../starter-principles/working-practice.md` — shared projects and `--user`):**
  - Fit these changes to the project's working-practice skill (or the user's
    `personal-working-practice-principles` skill under `--user`, writing zero repository files) by
    purpose, reading the exact lines in `../starter-principles/working-practice.md`:
    - Offer adding **Leave verification able to observe what you changed.** beside **Verify on the
      real thing.** (without stacking it onto an existing line).
    - Offer sharpening **Automate repetitive work.** in place to fold reusable check scripts into
      project verification tooling and delete one-off throwaways after use.
    - Where the skill holds the Default side (**Fix problems met on the way.**), offer sharpening
      it in place to include redundant or obsolete checks and stray verification scripts met on the
      way without weakening coverage. Where the skill holds **Keep changes to one subject.**, leave
      that Choice side untouched.

Record the newest surfaces version once every applicable offer has an answer.
