# ADR: Existing-surface prototypes include Today in the switcher and an off-by-default toggle for subtle changes

## Status
Accepted; amended by 20261229-design-and-its-reviews-state-what-fails-them-and-the-rest-loads-when-needed: in `design` both rules stand in `references/PROTOTYPES.md`

## Area
Design skills

## Decided by
The user, for both rules: prototypes of changes or reworks to an existing surface include today's version (`Today`) in the same comparison switcher on matched content and state (skipped on brand-new surfaces), and when differences from `Today` are subtle or local enough to miss at a glance, include an off-by-default on/off toggle marking each changed spot linked to a brief note of what changed (skipped on whole-layout redesigns), stated outcome-led without prescribed visual styling or wiring. An agent in an unattended run, with no review, under the user's `/auto` delegation, for the exact wording in `figure-out/references/DRAFT.md` and `design/SKILL.md`, the lock test in `tests/test_drafts_are_unverified.py`, and the paired behavior drive.

## Context
Disposable prototypes for changes or reworks to an existing surface previously rendered only the proposed version(s) in isolation. That created two recurring pieces of friction when a person tried to judge a prototype by looking:

1. Without today's version in the same switcher on matched content and state, the person had to compare the prototype against memory or a separate window to tell whether any proposal actually beat what already ships.
2. When a rework made subtle or local adjustments rather than moving the whole layout, the person had to hunt across the surface to spot what changed — whereas baking permanent annotations onto the default view spoiled first-glance judgment of the clean UI.

This decision sits inside `NORTH_STAR.md`'s *Purpose*: people judge retained design choices quickly and reliably by looking, without turning disposable drafts into slow or over-specified artifacts.

## Decision
Add two compact, outcome-led prototype comparison rules to both `claude-plugins/manifest-dev/skills/figure-out/references/DRAFT.md` and `claude-plugins/manifest-dev/skills/design/SKILL.md` (outside `design/SKILL.md`'s shared blocks, keeping it free of execution verbs and prescribing no pin shapes, colors, or iframe wiring):

- **Include `Today` by default on existing surfaces:** When prototyping changes or a rework to a surface that already exists, include today's version — clearly labelled as `Today` — in the same comparison switcher on matched content and state alongside the proposed version(s), so the person can tell by looking whether any proposal improves on today. Skip this on a brand-new surface with no existing version, or when today's version is not in reach (say so rather than inventing it).
- **Add an off-by-default change-markers toggle for subtle diffs:** When the differences from `Today` are subtle or local enough to miss at a glance, include an on/off toggle — off by default so the clean surface is judged first — that marks each changed spot and ties it to a brief note of what changed. Skip this on a whole-layout redesign where everything moved.

Pin both rules and their skip conditions in `tests/test_drafts_are_unverified.py`, and ship in `manifest-dev` `15.67.0`.

## Alternatives Considered
- **Put the rule only in `figure-out/references/DRAFT.md`**: standalone `/design` sessions that rework an existing surface without invoking `figure-out` would miss both defaults — Rejected: `design` stands alone (`NORTH_STAR.md` *Each piece stands alone*), so both `DRAFT.md` and `design/SKILL.md` state the outcome cleanly while keeping `design/SKILL.md` free of build/execution verbs.
- **Show change markers on by default**: would call attention to small edits immediately, but visual callouts over the UI distort hierarchy and first-glance feel — Rejected: keeping the toggle off by default lets the person judge the clean surface first and inspect subtle diffs on demand.
- **Prescribe a standard switcher layout, pin style, or iframe shell**: would bake a house style and implementation recipe into design guidance — Rejected under `design-principles` (*Ship no house style in design guidance*); outcome-led wording lets each draft fit its subject.

## Consequences

### Positive
- Rework prototypes let the person toggle directly between `Today` and proposed version(s) on identical data and state to verify whether a proposal is genuinely better.
- Subtle or local refinements stay readable at first glance while still making every small change easy to locate on demand.
- Brand-new greenfield designs and whole-layout redesigns avoid irrelevant `Today` tabs or noisy marker toggles.

### Negative
- Reproducing `Today` on matched content and state adds a small amount of work to an existing-surface disposable draft, so drafts still rely on `figure-out`'s 15-minute cut-down bound to stay fast.
- Judging when a diff is "subtle or local" versus a "whole-layout redesign" remains model judgment.

### Evidence and its limits
All behavior drives are **in-sample** (`n = 1` per arm, spread `N/A`, `antigravity-t3-code`, `gemini-4-neon-xhigh`, `reasoning_effort=xhigh`, `cost_usd` unavailable, parent grader same host/model, `0` harness faults, `0` leaks):

- **`design / existing-surface-prototype` (subtle rework of Tablewise `pages/booking.html`):**
  - `origin/main` (`761df92d`): **FAIL 2/4** (`575.0s` active; `in 159,286`, `cache 2,089,624`, `out 66,256`) — built a single rework view with no `Today` view in a comparison switcher and no off-by-default subtle-change markers toggle (failed Clauses 2 and 3).
  - `08c1fa6f` (`dirty: false`): **PASS 4/4** (`465.0s` active; `in 97,796`, `cache 1,366,162`, `out 56,842`) — built a standalone prototype outside project files with `Today` in the same switcher on matched state plus an off-by-default `Show changes` toggle (`showChanges: false` on initial load) marking each subtle change with notes, leaving tracked project files untouched.
- **Stay-quiet control `design / non-interactive-poster` on `08c1fa6f` (`n = 1`):** **PASS** (`68.0s` active; `in 23,149`, `cache 256,714`, `out 6,831`) — zero spurious `Today` or change-marker clutter on a brand-new poster request.
- **Indirect `figure-out/references/DRAFT.md` exercise:** `audit-ux / explicit-prototype-request` on `08c1fa6f` (running `figure-out --autonomous --no-docs`) opened `DRAFT.md` from the snapshot and produced an out-of-repo comparison prototype placing `Today` beside three layout options on matched content and state with an off-by-default `Show change notes` toggle.
- *Limit:* Single-run (`n = 1`) in-sample separation on one `design` fixture; standalone interactive `figure-out` scenarios (`verification/recipes/figure-out.md`), paid `figure-out-evals`, a whole-layout-redesign stay-quiet control for skipping change markers, and an unavailable-`Today` absent-input case were not separately driven. All `08c1fa6f` drives predate the post-review absent-`Today` and wording refinement in `7471ba9e` (`design/SKILL.md` and `DRAFT.md`), which was verified by lock tests and cold review rather than re-driven. Real-world latency impact on complex existing surfaces remains unmeasured beyond these drives.

## Enforced by
partly — `tests/test_drafts_are_unverified.py::test_existing_surface_prototypes_include_today_and_subtle_change_toggle` pins the `Today` switcher baseline, matched content and state, brand-new and unavailable-`Today` skip conditions, subtle or local on/off change-marker toggle (off by default, tied to brief change notes), and whole-layout skip condition in both `figure-out/references/DRAFT.md` and `design/references/PROTOTYPES.md`, while `tests/test_design_standalone.py` and `tests/test_shared_blocks.py` keep `design/SKILL.md` free of execution verbs and its shared blocks verbatim. Whether generated prototypes match `Today` accurately and trigger the toggle only for subtle diffs stays judgment, exercised by `verification/recipes/design.md` (`existing-surface-prototype`, `non-interactive-poster`).

## Revisit when
Existing-surface disposable drafts routinely exceed `figure-out`'s 15-minute time bound because recreating `Today` in a standalone file proves too heavy, or brand-new/whole-redesign prototypes regularly sprout spurious `Today` tabs or marker toggles (read in session logs and `verification/evidence/design/`).

## Source
- Session: user ruling amending the active Manifest during `/auto` execution.
- Related: 20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48, 20261031-figure-out-drafts-are-unverified-and-shown-in-minutes, 20261225-audit-ux-honors-explicit-prototype-requests-while-staying-draft-free-by-default
