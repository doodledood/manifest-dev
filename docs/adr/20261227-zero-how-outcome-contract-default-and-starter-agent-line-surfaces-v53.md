# ADR: Make the 4-part zero-"how" outcome contract the from-scratch prompting default and ship surfaces v53

## Status
Accepted

## Area
Prompt architecture

## Decided by
The user, for making the 4-part zero-"how" outcome contract (goal, sharp falsifiable acceptance criteria / rejection bars, hard safety/permission/irreversible invariants and stop conditions, shared data/interface formats — distinct from pure-data knowledge skills) the explicit from-scratch authoring default in `prompt-engineering`, closing procedural-backdoor loopholes (`"helpful defaults"`, `"recommended workflow"`, `"typical flow"`, routine dependencies), keeping the empirical escape hatch when a live test proves current models still fail sharpened criteria without a mechanism (quality still wins over brevity), approving the verbatim `.claude/skills/prompt-principles/SKILL.md` line **Keep shipped prompts thin and outcome-only by default.**, and authorizing updating `setup-project/references/starter-principles/agent.md` with surfaces `v53`. An agent in an unattended run, with no review, for the exact wording across `prompt-engineering` (`SKILL.md`, `references/{mechanics,metaprompting,system-prompts}.md`), `review-prompt/SKILL.md`, `prompt-principles`'s **Replace failed prose with checkable structure.** sharpening, the candidate `starter-principles/agent.md` line wording (surfaced verbatim in the PR description for confirm/veto), `surfaces v53` ceremony (`changes/v53.md`, `upgrades/v52-to-current.md`, Case 53 advance to `53-update-offer-from-v52`), and paired catch-and-quiet behavior drives.

## Context
Even after `20261227-step-back-from-bandaids-to-outcomes-and-deprescribe-review-writing` added the bandaid-to-outcome discipline to `prompt-engineering`, from-scratch authoring and prompt review still left seven concrete procedural backdoors open:

1. `prompt-engineering/SKILL.md` framed bandaid-to-outcome only under failure repair rather than as the from-scratch authoring default, never explicitly taught replacing vague quality adjectives (*clean*, *complete*, *trustworthy*) with sharp falsifiable acceptance criteria, allowed routine `"a dependency demands it"` / `"a hard dependency"` sequencing, allowed keeping weak-evidence rare protections beyond hard safety/permission/irreversible invariants, and left `"helpful defaults"` / `"recommended workflow"` / `"typical flow"` unblocked in *Edges*.
2. `prompt-engineering/references/mechanics.md` still described behaviour skills as *"whose gap is how to approach a task"* and *"genuine procedural branching"*, and described gotchas without sharpening criteria or fixing inputs first.
3. `prompt-engineering/references/metaprompting.md` framed diagnosis-before-edits as rigid numbered `Step 1` / `Step 2` calls rather than outcome-led diagnosis-before-edits noting why separating them is an empirically observed default.
4. `prompt-engineering/references/system-prompts.md` told multi-phase work to organize by phase and left its default-on self-check/narration blocks unscoped against `SKILL.md`'s zero-"how" default (when those blocks are specifically a reconciled non-frontier deployment-model exception pinned by `tests/test_system_prompts_reference.py`).
5. `review-prompt/SKILL.md` did not explicitly flag unproven procedural "how" steps (including disguised `"recommended workflow"` / `"helpful defaults"` / `"typical flow"`) or vague quality adjectives standing in for falsifiable acceptance criteria.
6. `.claude/skills/prompt-principles/SKILL.md` and `setup-project/references/starter-principles/agent.md` still carried the weaker `"Keep shipped prompts thin and non-obvious"` / `"Keep prompts lean and non-obvious"` wording without naming the 4-part zero-"how" outcome default or the live-test yield condition.

## Decision
1. **Upgrade `prompt-engineering` (`SKILL.md`, `references/{mechanics,metaprompting,system-prompts}.md`):** Make the 4-part zero-"how" outcome contract — (1) goal, (2) sharp falsifiable acceptance criteria / rejection bars, (3) hard safety/permission/irreversible invariants and stop conditions, and (4) shared data/interface formats — the explicit from-scratch authoring default for action prompts and skills, kept distinct from pure-data knowledge skills; close all procedural backdoors (routine dependencies, weak-evidence non-safety guards, `"helpful defaults"`, `"recommended workflow"`, `"typical flow"`); reframe `metaprompting.md` around outcome-led diagnosis before editing; and explicitly scope `system-prompts.md`'s default-on self-check/narration blocks as a reconciled non-frontier deployment-model exception while preserving all vendor-guide pins in `tests/test_system_prompts_reference.py`.
2. **Upgrade `review-prompt/SKILL.md`:** Explicitly flag unproven procedural "how" choreography (including disguised `"helpful defaults"`, `"recommended workflow"`, `"typical flow"`, and routine step lists) and vague quality adjectives standing in for falsifiable acceptance criteria — naming concrete behavioral or reading costs while staying quiet on pure-data knowledge skills and genuine safety/permission/irreversible preconditions.
3. **Update `prompt-principles` and ship `surfaces v53` (`starter-principles/agent.md`):** Apply the owner-approved verbatim line **Keep shipped prompts thin and outcome-only by default.** to `.claude/skills/prompt-principles/SKILL.md`, clarify **Replace failed prose with checkable structure.** so sharpening falsifiable acceptance criteria precedes adding a cold check, update `setup-project/references/starter-principles/agent.md` with **Keep prompts lean and outcome-only by default.** (leaving `prompt-principles`'s and `agent.md`'s *Write instructions for the class, not the incident* lines untouched pending explicit owner confirmation), and complete the `bump-surfaces-version` act for `surfaces v53` (`NORTH_STAR_FORMAT.md`, `CHANGES.md`, `changes/v53.md`, `upgrades/v52-to-current.md`, `--user` parity for `personal-agent-principles`, current-setup eval scaffolds at `v53`, Case 53 advanced to `53-update-offer-from-v52`, and `CLAUDE.md` at `v53`).
4. **Verify with paired catch-and-quiet behavior drives:** Add reusable catch-and-quiet scenarios to `verification/recipes/prompt-engineering.md` (`from-scratch-zero-how-catch`, `knowledge-skill-protocol-quiet`) and `verification/recipes/review-prompt.md` (`zero-how-and-vague-criteria-catch`, `knowledge-and-safety-precondition-quiet`).

## Alternatives Considered
- **Ban all procedural mechanisms unconditionally (strict zero-"how" dogma):** Rejected by the owner under `NORTH_STAR.md` (*Quality decides*) — catching real mistakes wins when a live test proves current models still fail sharpened acceptance criteria without a concrete mechanism.
- **Drop `system-prompts.md`'s default-on self-check/narration blocks on non-frontier deployment models:** Rejected — vendor guides for non-frontier and unplaced models still recommend them (`tests/test_system_prompts_reference.py`, `nonfrontier-check-kept`); explicitly scoping them as a non-frontier deployment-model exception reconciles both rules cleanly.
- **Edit `prompt-engineering` without updating `starter-principles/agent.md` (`v53`):** Rejected — installed projects running `setup-project` updates would stay on the weaker `v52` `Keep prompts lean and non-obvious.` starter wording.

## Consequences

### Positive
- Action skills authored or audited through `prompt-engineering` and `review-prompt` default cleanly to sharp, falsifiable 4-part outcome contracts without disguised workflow backdoors, while pure-data knowledge skills and genuine safety preconditions remain protected.
- Every downstream skill refactor and installed `agent-principles` / `personal-agent-principles` setup receives the upgraded standard through `surfaces v53`.

### Negative
- Advances `setup-project` surfaces to `v53` and moves Case 53 to `53-update-offer-from-v52`; downstream repositories will be offered the `v52 → v53` `agent-principles` sharpening on their next `setup-project` update.
- Leaves the optional yield alignment on *Write instructions for the class, not the incident.* untouched until the owner explicitly confirms exact wording.

## Enforced by
partly — `tests/test_setup_project_versions.py` pins the `v53` digest (`changes/v53.md`), `NORTH_STAR_FORMAT.md` version comment, `upgrades/v52-to-current.md`, and Case 45/53 version tracking; `tests/test_starter_principles.py` pins starter-line shape (`Yields when ...`); `tests/test_system_prompts_reference.py` pins the reconciled deployment-model exception; `tests/test_slim_manifest_and_standing_ledger.py` pins `starter-principles/agent.md`'s `v53` line; `tests/test_review_convergence.py` and `tests/test_principles_skills.py` pin `review-prompt`'s severity and principles-binding invariants; paired behavior drives in `verification/recipes/prompt-engineering.md` and `verification/recipes/review-prompt.md` check from-scratch zero-"how" authoring, procedural/vague-criteria detection, and knowledge-skill / safety-precondition restraint.

## Source
- Issues: #583, #591
- Related: amends `20260817-prompt-lines-earn-their-place-by-provenance` and `20261227-step-back-from-bandaids-to-outcomes-and-deprescribe-review-writing`; builds on `20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52` and `20261013-set-up-projects-receive-updates-through-a-version-marker`.
