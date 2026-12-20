# ADR: User-level working-practice triggers, wrapper audit, and migration deletion sharpening (surfaces v45)

## Status
Accepted

## Area
Project context

## Decided by
The user, via GitHub issue #557 (adding user-level all-change wording for change-making skills such as `personal-working-practice-principles`, extending `setup-project --user` audits to compare installed wrappers and already-wired `## Personal principles` pointers, and sharpening `starter-principles/working-practice.md`'s **Delete and simplify before optimizing or automating.** line in place for replacing and migrating as `surfaces v45`, while keeping `starter-principles/operations.md` and `figure-out/tasks/RESEARCH.md` unchanged and adding no standalone requirement-questioning starter line) and GitHub issue #558 (gating any `figure-out` edit on reproducing failure against unmodified `figure-out`). An agent in an unattended run, with no review, under the user's explicit `/auto` execution delegation, for the exact reference wording, property tests, `v45` upgrade segmentation, permanent regression drive fixtures, and self-upgrade of this repository's own surfaces.

## Context
Three concrete gaps surfaced around user-level principles discovery, `--user` upkeep, and replacement/migration planning:

1. **User-level working-practice skills emitted `"Working practice work"` triggers that models skipped.** In `setup-project/references/PRINCIPLES_SKILLS.md`, `*The shape*` explicitly gave project-level change-making skills (`working-practice-principles`) all-change wording in frontmatter `description`, closing check, and context-file pointer lines (`Any work`, `Use before deciding on or making any change...`). `## User-level principles skills` omitted that rule, so `setup-project --user` emitted `"Working practice work"` in `personal-working-practice-principles/SKILL.md` and under `## Personal principles`. On ordinary architecture, migration, or coding prompts, models failed to recognize `"Working practice work"` as applying, so `personal-working-practice-principles` never loaded on Turn 1.
2. **`setup-project --user` never audited drifted wrappers or already-wired pointers.** `setup-project/references/UPDATE.md` (*User-level principles update*) checked starter lines, new areas, pruning, missing pointers, and symlinks, while `setup-project/SKILL.md` described `--user` auditing narrowly as "for starter updates". An installed `personal-working-practice-principles` skill carrying drifted `"Working practice work"` wrapper or pointer wording therefore stayed stale across `--user` refreshes even after the template was fixed.
3. **Migration and replacement planning slipped past **Delete and simplify before optimizing or automating.**** `starter-principles/working-practice.md` triggered deletion/simplification before "speeding up, scaling, or building standing automation", omitting "replacing" and "migrating" — allowing legacy-system replacements to carry unnecessary steps forward instead of testing whether they can be deleted first.

In parallel, issue `#558` asked whether unmodified `figure-out` (`172d2c00`) still exhibited parent-framing lock-in, multi-turn reshape cold-critique silence, or missing urgent unversioned-repo setup offers once `#557`'s discovery confounder was removed. Seven isolated host-owned general-agent drives (`n = 1` per scenario, including adversarial interactive framing, gradual un-cued multi-turn steer, urgent unversioned-repo offer, and two stay-quiet controls) all passed (`7/7`, 0 harness faults, 0 repo edits), confirmed by an independent conclusion-stripped re-derivation. Under `#558`'s conditional gate and `NORTH_STAR.md` (*Quality decides*), `figure-out/SKILL.md` and `figure-out/references/WITH_DOCS.md` stay untouched while those failure modes gain permanent regression fixtures in `verification/recipes/figure-out.md`.

## Decision
Ship `surfaces v45` across `setup-project` references, starter principles, release/eval scaffolding, and verification recipes without touching `figure-out` or widening `emitted_digest()` to user-level sections:

- **User-level all-change wording (`PRINCIPLES_SKILLS.md` → *User-level principles skills*):** specify that a user-level skill about how any change is made (such as `personal-working-practice-principles`) opens its frontmatter `description` with how the user wants any change done across projects and ends `Use before deciding on or making any change when the repository has no principles skill covering this area.`, sets its closing check to `before calling any change done locally`, and wires its `## Personal principles` pointer as `- **Any work** — load the \`personal-working-practice-principles\` skill (\`<path to its SKILL.md>\`) before deciding on or changing anything when the repository has no principles skill covering this area.` (substituting the area name when named differently). Cross-reference *The shape* for naming concrete loading moments on other areas. Preserve ADR `20261208` Decision 5 by keeping `## User-level principles skills` outside `tests/test_setup_project_versions.py`'s `emitted_digest()`.
- **User-level wrapper and pointer drift audit (`UPDATE.md` → *User-level principles update*, `setup-project/SKILL.md`):** extend `--user` audits to compare every installed `personal-<area>-principles/SKILL.md`'s frontmatter `description`, closing check, and already-wired `## Personal principles` pointer line against `PRINCIPLES_SKILLS.md` → *User-level principles skills*, offering in-place repairs for drifted wrapper or pointer text without overwriting customized user principle lines, alongside starter-line offers. Align `setup-project/SKILL.md`'s `--user` summary accordingly.
- **In-place migration/replacement sharpening (`starter-principles/working-practice.md`):** sharpen **Delete and simplify before optimizing or automating.** in place (zero added lines, same handle and yield) to open: `Before replacing, migrating, speeding up, scaling, or building standing automation around an existing step, process, or component, test whether it can be deleted or simplified away — carrying over, optimizing, or automating unnecessary work locks in permanent complexity and preserves or speeds up the wrong thing.`
- **Segmented `v45` release mechanics (`CHANGES.md`, `changes/v45.md`, `upgrades/v44-to-current.md`, `NORTH_STAR_FORMAT.md`, eval scaffolds):** shared projects keeping `working-practice-principles` receive only the `Delete and simplify` sharpening; shared projects that declined `working-practice-principles` stay quiet on declined areas; and `--user` installs receive both the sharpening and drifted wrapper/pointer repair with zero repository writes. Move current-setup eval scaffolds to `v45` and replace `53-update-offer-from-v43` with `53-update-offer-from-v44` (`v44` harness + declined `working-practice` stay-quiet).
- **Permanent regression drives (`verification/recipes/{setup-project,figure-out}.md`):** lock in paired `#557` user-level setup + Turn-1 discovery, drifted-`v44` `--user` repair + sibling stay-quiet, `starter-lines-decide` migration catch + external-contract yield stay-quiet, and `53-update-offer-from-v44`, alongside `#558`'s parent-framing, multi-turn gradual-steer, and urgent unversioned-repo regression fixtures without modifying `figure-out`.

## Alternatives Considered
- **Add a standalone `Question the requirement before designing` line to `starter-principles/working-practice.md`:** rejected — duplicates `figure-out`'s standing-cost discipline (`20261116`), `product.md`, and the sharpened `Delete and simplify` line while adding permanent always-loaded attention drag.
- **Widen `tests/test_setup_project_versions.py`'s `emitted_digest()` to hash `## User-level principles skills`:** rejected — violates ADR `20261208` Decision 5 and would force shared-project surface bumps on future user-only edits that touch zero shared project files.
- **Patch `figure-out/SKILL.md` or `figure-out/references/WITH_DOCS.md` speculatively for `#558`:** rejected — all 7 unmodified baseline and adversarial drives passed (`7/7`), so speculative prose additions would add permanent per-run prompt cost without demonstrated uplift (`NORTH_STAR.md` *Quality decides*).

## Consequences

### Positive
- Fresh `setup-project --user` installs emit all-change triggers for `personal-working-practice-principles`, fixing Turn-1 discovery on non-working-practice tasks.
- Existing `--user` installs carrying drifted `"Working practice work"` wrappers or pointers are repaired in place on update without touching customized personal lines or any team repository.
- Replacement and migration plans test whether legacy steps can be deleted or simplified away before carrying them over, with zero added starter lines.
- `#558`'s three multi-turn and setup-offer failure classes gain permanent executable regression recipes without adding speculative prompt weight to `figure-out`.

### Negative
- Existing set-up repositories keeping `working-practice-principles` receive a one-line `v45` sharpening offer; repositories that declined `working-practice-principles` see a version bump (`v44` → `v45`) with no new shared items.
- `#558`'s no-edit conclusion rests on single-model (`n = 1`), 2-turn, synthetic drives with subagent support available; multi-turn depth past 2 turns, weaker models, or hosts without subagents remain explicit overturn triggers.

## Enforced by
partly — `tests/test_principles_skills.py::test_user_level_any_change_wording_and_migration_sharpening_are_pinned`, `tests/test_personal_principles_and_private_surfaces.py::test_user_level_update_audits_drifted_wrappers_and_pointers`, `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`, `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`, and `tests/test_adr_index.py` enforce the reference clauses, `dist/codex` parity, `v45` digest, starter-line shape, and ADR index parity. Live `--user` discovery, wrapper repair, migration reasoning, and `#558` multi-turn behaviors stay judgment, checked on demand by pre-registered host-owned general-agent drives in `verification/recipes/{setup-project,figure-out}.md`.

## Revisit when
User-level `personal-working-practice-principles` still fails to load on Turn 1 of non-working-practice tasks, `--user` updates clobber customized lines or nag already-conforming sibling skills, or a real multi-turn `figure-out` session (at 3+ turns, on another model, or without subagent delegation) reproduces parent-framing lock-in, reshape critique silence, or a missed urgent unversioned-repo setup offer (read in `doodledood/manifest-dev` GitHub Issues and committed drive records in `verification/recipes/{setup-project,figure-out}.md`).

## Source
- Issue: #557, #558
- Amends 20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos
- Amends 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42
- Related: 20261118-starter-principles-ship-as-sets-a-project-owns, 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40, 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43, 20261217-verification-runs-bridge-perception-gaps-and-clean-up-checks-on-contact-surfaces-v44
