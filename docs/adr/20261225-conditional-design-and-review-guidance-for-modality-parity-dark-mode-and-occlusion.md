# ADR: Conditional design and review guidance covers modality restraint, space-based parity, dark-mode assets, and partial control occlusion

## Status
Accepted

## Area
Design skills

## Decided by
The user, for selecting the focused conditional-guidance scope covering four cross-platform UI concerns (non-confirmation modality restraint, space-based layout adaptability with functionality parity plus scan-line alignment/indentation, semantic interactive-accent consistency and multi-theme asset adaptation, and partial control occlusion / effective hit areas) inside `design/references/artifacts/{apps,workspaces}.md` and `review-design/references/floors.md`, while keeping `setup-project`'s starter principles (`v50`) and `review-design/SKILL.md` unchanged and excluding live Apple HIG links, Apple-OS idioms, and CSS micro-recipes. An agent in an unattended run, with no review, under the user's `/auto` delegation, for the exact split across `apps.md`, `workspaces.md`, and `floors.md`, the Playwright Chromium fixture and tests, the behavior-drive scenarios, and the `manifest-dev` minor bump (`15.66.0` → `15.67.0`).

## Context
A review of cross-platform interactive UI design guidance against `design` and `review-design` showed that four recurring quality failures still had no explicit owner in the shipped conditional references:

1. **Non-confirmation modality restraint:** `design` and `review-design` already governed destructive confirmations and routine undo, but said nothing against stacking modal dialogs on top of modals, building nested multi-step flows inside a modal ("app-within-an-app"), or silently discarding unsaved edits on Escape or backdrop dismissal without asking first.
2. **Space-based layout adaptability with functionality parity and scan-line hierarchy:** Existing responsive guidance checked reflow and overflow, but did not counter hiding active toolbar/workspace actions at narrow widths without rearranging chrome into tabs or an overflow menu, nor state how dense workspaces use shared scan-line alignment for peers and indentation for subordination.
3. **Semantic interactive-accent consistency and dark-mode asset adaptation:** Existing contrast and craft rules did not explicitly guard against reusing an interactive accent color on inert text or dropping hardcoded dark-stroke icons and opaque white-ground imagery unchanged onto dark surfaces.
4. **Partial control occlusion / effective hit areas:** WCAG 2.2 AA `24×24 CSS px` bounding-box checks pass even when an adjacent sibling element overlaps half of a `44×44px` control so clicks on the covered half hit the sibling instead of the control.

This decision sits inside `NORTH_STAR.md`'s *Purpose*: developers and agents get trustworthy UI design and review checks without loading extra rules into every session or adopting a platform house style.

## Decision
Add concise, cross-platform, house-style-free clauses only in the three owning conditional reference files — leaving `setup-project/references/starter-principles/design.md` (surfaces stay `v50`), `review-design/SKILL.md`, `review-design/scripts/design-check.mjs`, and `design/references/directions/**` untouched:

- **`claude-plugins/manifest-dev/skills/design/references/artifacts/apps.md`** owns whole-app guidance for:
  - non-confirmation modality restraint (use modality only for a clear benefit; keep modal tasks short and self-contained rather than an app-within-an-app with nested navigation; never stack modal on modal; give an obvious dismissal and confirm in place before discarding unsaved edits on dismiss);
  - space-based layout adaptability with functionality parity (adapt layout to available space rather than device assumptions by rearranging chrome across sidebars, tabs, and overflow rather than dropping capabilities); and
  - semantic interactive-accent consistency (avoid reusing an interactive accent color on inert text where it implies interactivity, or on conflicting meanings) and multi-theme asset adaptation (adapt icons, imagery, and bright-ground assets across light and dark modes rather than dropping them unchanged onto dark surfaces).
- **`claude-plugins/manifest-dev/skills/design/references/artifacts/workspaces.md`** owns dense-workspace guidance for scan-line alignment (aligned edges signal peers) and indentation hierarchy (indentation signals subordination), plus workspace-loop chrome adaptation and short non-stacking detail modals, without restating `apps.md`.
- **`claude-plugins/manifest-dev/skills/review-design/references/floors.md`** owns the matching rendered-review checks: non-confirmation modality restraint (short self-contained modals, no app-within-an-app nested navigation, no stacked modal-on-modal task dialogs beyond a brief discard-edits confirmation, obvious dismissal, and unsaved-edit confirmation), partial control occlusion / effective hit areas (overlapping elements must not cover part of a control's clickable region), space-based functionality parity and scan-line alignment/indentation, multi-theme asset legibility in `Non-text contrast and color`, and consequence-scoped interactive-accent consistency under *Grouping, sizing, and media*.
- Add a headless-Chromium fixture (`verification/scaffolds/review-modality-occlusion-dark-mode`) and deterministic Playwright test (`tests/test_modality_occlusion_fixture.py`) proving all four planted defects render cleanly with zero baseline `design-check.mjs` findings at rest, and register paired behavior-drive scenarios in `verification/recipes/design.md` and `verification/recipes/review-design.md`.
- Ship in `manifest-dev` `15.67.0` with synced distribution copies.

## Alternatives Considered
- **Import Apple HIG broadly across starter principles, `design/SKILL.md`, and `review-design/SKILL.md`**: would add always-loaded prose, bump project surfaces (`v50` → `v51`), duplicate existing layout/hierarchy guidance, and risk introducing platform-specific house style — Rejected: held decisions `20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42`, `20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence`, and `20261202-visual-hierarchy-de-emphasis-destructive-restraint-and-ui-craft-defaults` keep entry points lean and fold narrower craft lessons into conditional references.
- **Link out to live Apple HIG web pages from `design` or `review-design`**: would depend on external web fetches during design work and mix Apple-OS idioms into cross-platform web guidance — Rejected: native Apple platform guidance already has one home in `review-design/references/experience.md`.
- **Add an automated occlusion probe to `review-design/scripts/design-check.mjs`**: would expand the static script with heuristic multi-point hit-testing that risks false positives on deliberate overlays — Rejected for this change; rendered Chromium inspection in `floors.md` checks effective hit areas in context first.

## Consequences

### Positive
- Interactive apps and dense workspaces gain explicit guidance and rendered review coverage for stacked modals, silent unsaved-edit discard, narrow-width capability drops, inert accent reuse, unadapted dark-mode assets, and partially occluded controls.
- Non-interactive work (printed graphics, reading pages) loads none of these conditional references, keeping always-loaded prompt weight unchanged.
- Project surfaces remain at `v50`, avoiding an unnecessary upgrade pass across adopting repositories.

### Negative
- Conditional references `apps.md`, `workspaces.md`, and `floors.md` carry slightly more text when loaded.
- Effective hit-area occlusion checks rely on reviewer inspection rather than an automated check in `design-check.mjs`.

### Evidence and its limits
All behavior drives are **in-sample** (written alongside this change), run through `scripts/verify drive` using fresh isolated host general agents (`antigravity-t3-code`, `gemini-4-neon-xhigh`, `reasoning_effort=xhigh`, `cost_usd` unavailable from host; parent grader same host/model; zero outside principles skills, zero cross-run leaks, zero system-Chrome launches, Playwright bundled Chromium only).

- **Deterministic Chromium fixture (`tests/test_modality_occlusion_fixture.py`):** 5/5 tests pass in headless Chromium with `0 finding(s)` from `design-check.mjs` at rest and zero browser console/page errors; all 7 scratch-break mutations (unstacking modal, guarding unsaved Escape, removing pin occlusion, removing inert accent reuse, fixing dark-stroke icon, adapting white-ground diagram, and restoring narrow-viewport actions) failed on their predicted Python assertions before being reverted.
- **`review-design / modality-occlusion-dark-mode` (paired `n = 2` per arm after pair-1 PASS/PASS tie; excludes `1` transient HTTP 404 harness fault on `48ff92cc` replaced cleanly):**
  - `origin/main` (`761df92d`): **1/2 PASS** (`549.0s` PASS; `493.0s` **FAIL Clause 2(a)** — missed silent loss of unsaved edits on Escape/backdrop dismiss; spread `56.0s`; `in 185,944 / 188,879`, `cache 1,759,809 / 1,878,644`, `out 66,043 / 56,465`).
  - `48ff92cc` (`dirty: false`): **2/2 PASS** (`381.0s`, `398.0s`, spread `17.0s`; `in 169,185 / 115,539`, `cache 1,572,679 / 1,229,352`, `out 50,028 / 45,856`).
  - *Limit:* In-sample `n = 2` directional separation only; not a statistically significant multi-trial uplift claim.
- **`design / modality-parity-dark-mode` (paired `n = 2` per arm after pair-1 tie; `0` harness faults):**
  - `origin/main` (`761df92d`): **2/2 PASS** (`377.0s`, `380.0s`, spread `3.0s`; `in 102,973 / 70,029`, `cache 630,563 / 685,003`, `out 39,037 / 39,099`).
  - `48ff92cc` (`dirty: false`): **2/2 PASS** (`295.0s`, `321.0s`, spread `26.0s`; `in 102,081 / 103,226`, `cache 801,925 / 872,941`, `out 32,268 / 34,796`).
  - *Limit:* **Zero binary headroom** confirmed at `n = 2`; acts as a non-discriminating coverage proxy rather than measured binary lift on current frontier models.
- **Stay-quiet controls on `48ff92cc` (`n = 1` each, `0` harness faults):** `review-design / clean-interactive` PASS (`503.0s`, 0 findings), `review-design / reading` PASS (`408.0s`, 0 text/gloss/consequence cut findings), and `design / non-interactive-poster` PASS (`78.0s`, opened only `SKILL.md` and `graphics.md`).
- *Staleness limit:* All drives above ran on `48ff92cc` and predate the post-review wording and placement refinements in `7471ba9e` (moving interactive-accent consistency from `floors.md`'s WCAG table into *Grouping, sizing, and media*, narrowing `floors.md`'s stacked-modal clause to task dialogs, softening `apps.md`'s accent wording / adding `confirm in place`, and aligning `scaffold.sh` alt text); those post-review refinements were verified by lock tests, Chromium fixture checks, and cold review rather than re-driven.

## Enforced by
partly — `tests/test_modality_occlusion_fixture.py` holds that `verification/scaffolds/review-modality-occlusion-dark-mode` renders all four planted defects cleanly in headless Chromium with zero baseline `design-check.mjs` findings at rest; `tests/test_skill_frontmatter.py` holds host-neutrality, `tests/test_design_standalone.py` holds standalone isolation and absence of execution verbs in `design/SKILL.md`, `tests/test_shared_blocks.py` holds untouched shared blocks, and `tests/test_dist_skill_references.py` holds synced distribution copies. Whether `design` and `review-design` apply these conditional clauses cleanly without false positives stays judgment, exercised by `verification/recipes/design.md` (`modality-parity-dark-mode`, `non-interactive-poster`) and `verification/recipes/review-design.md` (`modality-occlusion-dark-mode`, `clean-interactive`, `reading`).

## Revisit when
A stay-quiet control drive under `verification/recipes/{design,review-design}.md` begins raising false positives from these clauses, or repeated real-world reviews still miss partial control occlusion in Chromium — which would reopen adding an automated effective-hit-area check to `review-design/scripts/design-check.mjs` (read in review reports and `verification/evidence/review-design/`).

## Source
- Session: figure-out review of cross-platform layout and interaction design guidance and `/auto` run implementing the selected conditional-reference updates.
- Related: 20260915-design-keeps-experience-goals-and-conditional-constraints, 20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence, 20261202-visual-hierarchy-de-emphasis-destructive-restraint-and-ui-craft-defaults, 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42
