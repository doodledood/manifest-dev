# ADR: User-level working-practice triggers, wrapper audit, and migration deletion sharpening (surfaces v45)

## Status
Accepted

## Area
Project context

## Decided by
The user, via GitHub issue #557 (adding user-level all-change wording for change-making skills such as `personal-working-practice-principles`, extending `setup-project --user` audits to compare installed wrappers and already-wired `## Personal principles` headers and pointers, and sharpening `starter-principles/working-practice.md`'s **Delete and simplify before optimizing or automating.** line in place for replacing and migrating as `surfaces v45`, while keeping `starter-principles/operations.md` and `figure-out/tasks/RESEARCH.md` unchanged and adding no standalone requirement-questioning starter line). An agent in an unattended run, with no review, under the user's explicit `/auto` execution delegation, for the exact reference wording, property tests, `v45` upgrade segmentation, permanent regression drive fixtures, and self-upgrade of this repository's own surfaces.

## Context
Three concrete gaps surfaced around user-level principles discovery, `--user` upkeep, and replacement/migration planning:

1. **User-level working-practice skills emitted `"Working practice work"` triggers that models skipped.** In `setup-project/references/PRINCIPLES_SKILLS.md`, *The shape* explicitly gave project-level change-making skills (`working-practice-principles`) all-change wording in both frontmatter `description` (`Use before deciding on or making any change in this project`) and context-file pointer lines (loading before deciding on or changing anything in the project). `## User-level principles skills` omitted that rule, so `setup-project --user` emitted `"Working practice work"` in `personal-working-practice-principles/SKILL.md` and under `## Personal principles`. On ordinary architecture, migration, or coding prompts, models failed to recognize `"Working practice work"` as applying, so `personal-working-practice-principles` never loaded on Turn 1.
2. **`setup-project --user` never audited drifted wrappers or already-wired pointers.** `setup-project/references/UPDATE.md` (*User-level principles update*) checked starter lines, new areas, pruning, missing pointers, and symlinks, while `setup-project/SKILL.md` described `--user` auditing narrowly as "for starter updates". An installed `personal-working-practice-principles` skill carrying drifted `"Working practice work"` wrapper or pointer wording therefore stayed stale across `--user` refreshes even after the template was fixed.
3. **Migration and replacement planning slipped past "Delete and simplify before optimizing or automating."** `starter-principles/working-practice.md` triggered deletion/simplification before "speeding up, scaling, or building standing automation", omitting "replacing" and "migrating" — allowing legacy-system replacements to carry unnecessary steps forward instead of testing whether they can be deleted first.

## Decision
Ship `surfaces v45` across `setup-project` references, starter principles, release/eval scaffolding, and verification recipes without widening `emitted_digest()` to user-level sections:

- **User-level all-change wording (`PRINCIPLES_SKILLS.md` → *User-level principles skills*):** specify that a user-level skill about how any change is made (such as `personal-working-practice-principles`) opens its frontmatter `description` with how the user wants any change done across projects and ends `Use before deciding on or making any change when the repository has no principles skill covering this area.`, sets its closing check to `before calling any change done locally`, and wires its `## Personal principles` pointer as `- **Any work** — load the \`personal-working-practice-principles\` skill (\`<path to its SKILL.md>\`) before deciding on or changing anything when the repository has no principles skill covering this area.` (substituting the area name when named differently). Cross-reference *The shape* for naming concrete loading moments on other areas. Preserve `20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos` (Decision 5) by keeping `## User-level principles skills` outside `tests/test_setup_project_versions.py`'s `emitted_digest()`.
- **User-level wrapper and pointer drift audit (`UPDATE.md` → *User-level principles update*, `setup-project/SKILL.md`):** extend `--user` audits to compare every installed `personal-<area>-principles/SKILL.md`'s wrapper (frontmatter `description`, `Edit rule:`, `Scope and deference:`, and closing check) and already-wired `## Personal principles` header and pointer line against `PRINCIPLES_SKILLS.md` → *User-level principles skills*, offering in-place repairs for drifted wrapper or pointer text without overwriting customized user principle lines, alongside starter-line offers. Align `setup-project/SKILL.md`'s `--user` summary accordingly.
- **In-place migration/replacement sharpening (`starter-principles/working-practice.md`):** sharpen **Delete and simplify before optimizing or automating.** in place (zero added lines, same handle and yield) to open: `Before replacing, migrating, speeding up, scaling, or building standing automation around an existing step, process, or component, test whether it can be deleted or simplified away — carrying over, optimizing, or automating unnecessary work locks in permanent complexity and preserves or speeds up the wrong thing.`
- **Segmented `v45` release mechanics (`CHANGES.md`, `changes/v45.md`, `upgrades/v44-to-current.md`, `NORTH_STAR_FORMAT.md`, eval scaffolds):** shared projects keeping a working-practice skill (matched by purpose) receive only the `Delete and simplify` sharpening; shared projects with no working-practice skill receive no `v45` working-practice items; and `--user` installs receive both the sharpening and drifted wrapper/pointer repair with zero repository writes. Move current-setup eval scaffolds to `v45` and replace `53-update-offer-from-v43` with `53-update-offer-from-v44` (`v44` harness + no-working-practice stay-quiet).
- **Permanent regression drives (`verification/recipes/setup-project.md`):** lock in paired `#557` user-level setup + Turn-1 discovery, drifted-`v44` `--user` repair + sibling stay-quiet, `starter-lines-decide` migration catch + external-contract yield stay-quiet, and `53-update-offer-from-v44`.

## Alternatives Considered
- **Add a standalone `Question the requirement before designing` line to `starter-principles/working-practice.md`:** rejected — duplicates `figure-out`'s standing-cost discipline (`20261116-figure-out-presses-on-need-by-what-rests-on-it`), `product.md`, and the sharpened `Delete and simplify` line while adding permanent always-loaded attention drag.
- **Widen `tests/test_setup_project_versions.py`'s `emitted_digest()` to hash `## User-level principles skills`:** rejected — violates `20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos` (Decision 5) and would force shared-project surface bumps on future user-only edits that touch zero shared project files.

## Consequences

### Positive
- Fresh `setup-project --user` installs emit all-change triggers for `personal-working-practice-principles`, fixing Turn-1 discovery on non-working-practice tasks.
- Existing `--user` installs carrying drifted `"Working practice work"` wrappers or pointers are repaired in place on update without touching customized personal lines or any team repository.
- Replacement and migration plans test whether legacy steps can be deleted or simplified away before carrying them over, with zero added starter lines.

### Negative
- Existing set-up repositories keeping a working-practice skill receive a one-line `v45` sharpening offer; repositories without one see only a version advance (`v44` → `v45`) from the `v45` delta.

## Enforced by
partly — `tests/test_principles_skills.py::test_user_level_any_change_wording_and_migration_sharpening_are_pinned`, `tests/test_personal_principles_and_private_surfaces.py::test_user_level_update_audits_drifted_wrappers_and_pointers`, `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`, `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`, and `tests/test_adr_index.py` enforce the reference clauses, `dist/codex` parity, `v45` digest, starter-line shape, and ADR index parity. Live `--user` discovery, wrapper repair, and migration reasoning stay judgment, checked on demand by pre-registered host-owned general-agent drives in `verification/recipes/setup-project.md`.

## Revisit when
User-level `personal-working-practice-principles` still fails to load on Turn 1 of non-working-practice tasks, or `--user` updates clobber customized lines or nag already-conforming sibling skills (read in `doodledood/manifest-dev` GitHub Issues and committed drive records in `verification/recipes/setup-project.md`).

## Source
- Issue: #557
- Amends 20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos
- Amends 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42
- Related: 20261118-starter-principles-ship-as-sets-a-project-owns, 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40, 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43, 20261217-verification-runs-bridge-perception-gaps-and-clean-up-checks-on-contact-surfaces-v44, 20261220-figure-out-stays-unmodified-for-issue-558-with-regression-drives
