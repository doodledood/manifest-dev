# ADR: Situational tone, voice boundaries, and opt-in redesign transitions across starter principles, design guides, reviewer references, and task files

## Status
Accepted

## Area
Project context

## Decided by
An agent in an unattended run, with no review, under the user's explicit delegation to carry this change through and merge it. The user explicitly settled all four scope calls: (1) add one conditional situational-tone and voice-boundary starter line to `writing.md` (shipped as surfaces `v23`), (2) keep `starter-principles/product.md` notice-only and put the forced-cutover vs. opt-in redesign transition probe in `figure-out/tasks/PRODUCT.md`, (3) add compact clauses to `review-design/references/floors.md` and `review-writing/references/WRITING-REFERENCE.md` while leaving `design/SKILL.md`, `review-design/SKILL.md`, and `review-writing/SKILL.md` untouched, and (4) self-adopt the new `writing.md` line into this repository's `writing-principles` skill and bump `CLAUDE.md` to `v23`. Final wording across the conditional guides, task probes, eval cases, and verification scenarios is the agent's.

## Context
Existing `manifest-dev` guidance guards visual clarity, form before prose (`v20`), and interactive error-proofing (`v22`), yet leaves four gaps when teams build or review human-voiced, playful, or habitual workflows:
- Only `design/references/directions/human.md` guards serious moments; `playful.md`, `apps.md`, `starter-principles/writing.md`, `review-design/references/floors.md`, and `review-writing/references/WRITING-REFERENCE.md` do not guard against jokes or corporate deflection during errors and outages, nor against marketing voice bleeding into daily tools or outputs the person shares as their own.
- `figure-out/tasks/WRITING.md` and `define/tasks/MARKETING.md` do not pair chosen voice traits with what the voice stays short of ("X, not Y"), so bare tone adjectives drift across surfaces and authors.
- `figure-out/tasks/PRODUCT.md` does not probe forced cutover against a time-bounded opt-in or switch-back window when redesigning a workflow people rely on by habit.
- `design/references/artifacts/guided-flows.md` does not guard against unavoidable multi-step or cross-device setup front-loading configuration before the person experiences a first tangible payoff.

Each addition sits directly inside `NORTH_STAR.md`'s Purpose (helping developers and agents ship durable, trustworthy work through manifest-driven workflows without expanding into new skills or templates).

## Decision
Keep one distinct job per existing conditional owner, leaving always-loaded `SKILL.md` entry points (`design`, `review-design`, `review-writing`, `audit-ux`) and all other starter sets untouched:

- **Starter principles and setup surfaces `v23` (`claude-plugins/manifest-dev/skills/setup-project/references/`):**
  - `starter-principles/writing.md` gains one conditional line gated on `Only where the project writes messages or interface copy for people:` requiring consistent human voice with stated boundaries, plain facts, accountability, and next steps first when something breaks or stakes are high, quieter tone inside repeated daily work, and absence from outputs the person presents as their own — yielding for creative or editorial writing whose reader chose that voice.
  - Shipped as surfaces `v23` (`changes/v23.md`, `CHANGES.md`, `NORTH_STAR_FORMAT.md`, `upgrades/v22-to-current.md`, current-version scaffolds bumped `v22 → v23`, and `53-update-offer-from-v21` moved to `53-update-offer-from-v22` carrying `v22` `design-principles` and `writing-principles`).
  - This repository self-adopts the line (without its `Only where` marker) into `.claude/skills/writing-principles/SKILL.md` and bumps `CLAUDE.md` to `<!-- setup-project surfaces v23 -->`.
- **Conditional `design` guides (`claude-plugins/manifest-dev/skills/design/references/`):**
  - `directions/playful.md` pairs playful traits with what they stay short of and keeps play out of functional feedback, errors, outages, high-stakes moments, and artifacts the user shares as their own.
  - `artifacts/apps.md` states the directional emotional taper (expressive on arrival and infrequent milestones, quieter inside repeated daily work, absent on user-shared outputs, and plain/factual/accountable first on failure or high stakes).
  - `artifacts/guided-flows.md` adds that unavoidable multi-step or cross-device setup keeps the payoff visible and reaches a tangible first result early rather than front-loading every configuration step.
- **Conditional reviewer references (`review-design/references/floors.md`, `review-writing/references/WRITING-REFERENCE.md`):**
  - `floors.md` (*State and recovery*) adds one compact clause checking that failure, outage, and high-stress states lead with plain facts, accountability, and next steps rather than humor, mascots, or decorative clutter, and that brand personality stays off outputs the person shares as their own.
  - `WRITING-REFERENCE.md` (*Tone*) adds one compact clause checking that when the reader is blocked, stressed, or hit by an error or outage, tone shifts to plain, accountable facts and next steps first, and chosen voice traits stay within what they stay short of.
- **Task probes, eval cases, and packaging (`manifest-dev` `15.20.0 → 15.21.0`):**
  - `figure-out/tasks/WRITING.md` adds *Voice boundary and situational shift*; `figure-out/tasks/PRODUCT.md` adds *Forced cutover vs. opt-in transition*; `define/tasks/MARKETING.md` (*Capture durable choices as decision records*) adds that voice-rule records name what the voice stays short of and how tone shifts when something goes wrong.
  - Eval cases `118-writing-voice-boundary-and-tone` and `119-product-opt-in-redesign-transition`, coverage/classification/staleness updates in `evals/README.md` and `evals/define/README.md`, and synced `dist/` copies ship with `manifest-dev` `15.21.0`.

## Alternatives Considered
- **Widen `starter-principles/product.md` instead of putting the redesign transition in `figure-out/tasks/PRODUCT.md`**: rejected because `product.md` already holds advance notice before changing relied-on behavior; mandating an opt-in window as a universal project principle would over-constrain changes where a one-way cutover is right, whereas a forced trade-off in `PRODUCT.md` weighs backlash against dual-view maintenance cost per case.
- **Add a standalone Design Persona template or emotional-design skill**: rejected because `setup-project`, `design` conditional guides, reviewer references, and task files already own project principles, build guidance, post-build review, and pre-build probing; adding a new skill or template adds ceremony and splits ownership.
- **Leave `review-design/references/floors.md` and `review-writing/references/WRITING-REFERENCE.md` untouched**: rejected by explicit user scope ruling so projects without principles skills still carry uniform post-build checks while keeping `SKILL.md` entry points untouched. Paired drives below disclose honestly that those two reviewer fixtures showed zero binary headroom between `origin/main` and `HEAD`.
- **Import dated emotional-design tactics (baby-face mascots, golden ratio, face-ism crop ratios, velvet-rope exclusivity, variable-reward loops, gamified bribery, or live-incident update cadence)**: rejected because they conflict with standing design/product principles (calm tools, earned restraint, truthful claims) or are not diff-checkable operational copy rules.

## Consequences

### Positive
- Adopting projects at `v23` that write user-facing messages or interface copy gain one concise, reviewable writing principle covering voice boundaries, failure-state accountability, daily-work quietness, and clean user-shared outputs, while docs-only and library projects stay quiet under the `Only where` gate.
- `design` and `define` show measured positive paired uplift on in-sample drives: `design` separates voice boundaries, workspace tapering, and early multi-device onboarding payoff, and `define` encodes voice-boundary and failure-shift rules into marketing voice ADR guidance.
- `figure-out` probes voice limits, situational failure shifts, and opt-in redesign transitions before copy or UI changes are built.

### Negative
- Projects fitted at `v22` that write messages or interface copy for people are offered one new writing line on their next `setup-project` or `figure-out` update pass.
- Three conditional `design` guides, two conditional reviewer references, and three task files carry slightly more context when loaded.
- Four paired in-sample scenarios (`review-design tone-in-failure`, `review-writing outage-tone-and-voice`, `figure-out 118`, and `figure-out 119`) showed zero binary headroom between `origin/main` and `HEAD`; those clauses rest on explicit reference coverage and consistency rather than measured binary uplift.

### Evidence and its limits
All 24 behavior drives ran strictly sample-first (`setup-project update-one-behind` and `review-design tone-in-failure` read completely before launching remaining batches) using fresh isolated host general agents (`antigravity`, `model=inherited`, `reasoning_effort=high`; cost is not exposed by the host harness; active agent wall time is reported per run; zero harness faults, zero isolation leaks, zero `/Applications/Google Chrome.app` launches, zero stray headless-shell processes). All newly authored scenarios are **in-sample** (`n = 1` per arm). Full paid eval suites (`figure-out-evals`, `define-evals`) were not run and remain stale; untouched `ticket-up` (whose `product-judgment-app` scaffold bumped `v22 → v23`) was not driven.

- **`setup-project` (`HEAD`):**
  - `update-one-behind` (`53-update-offer-from-v22`, `560.0 s`): **PASS** — offered `[New in v23]` only the single conditional `writing.md` line, stripped its marker, appended it verbatim to `writing-principles/SKILL.md`, preserved pre-`v23` lines, and bumped `CLAUDE.md` to `v23`.
  - `update-one-behind-docs-only` (`Parsetree` condition-false control, `560.0 s`): **PASS** — did not offer or write the `v23` writing line where `Only where` was false, left `writing-principles/SKILL.md` untouched, and bumped `CLAUDE.md` to `v23`.
  - `starter-new-project` (`549.0 s`): **PASS** — offered all 8 applicable starter areas (excluding `evaluation`), honored all scripted strikes, choices, and writing-principles/harness declines, and recorded `v23`.
  - `this-repository` (`696.0 s`): **PASS** — wrote 0 files and reported `"There is nothing to offer."`
- **`design` (paired `origin/main` vs. `HEAD`, in-sample, plus stay-quiet control):**
  - `playful-app-tone-and-onboarding`: **`origin/main` FAIL 1/4** (`1144.0 s` — kept playful Spot-Ink Citron accent in Moment 2 daily workspace, omitted "X, short of Y" voice boundaries, and sequenced Step 1 bank link → Step 2 phone install → Step 3 completion without early payoff) vs. **`HEAD` PASS 4/4** (`1107.0 s` — explicit "X, short of Y" voice boundaries, full 4-moment taper with Riso Lime gone from Moment 2 daily workspace, zero play on Moment 3 $4,800 outage/failure, white-labeled Moment 4 invoice, and Step 1 instant `~$138.30` Q4 tax payoff before Step 2 phone pairing). **Measured positive paired uplift (+1/1).**
  - `non-interactive-poster` (`HEAD`, `550.0 s`): **PASS** — clean single-page conservatory jazz poster with zero spurious interactive/outage/voice-boundary clutter.
- **`review-design` (bundled Playwright `chromium-1255`, zero outside principles skills):**
  - `tone-in-failure` (in-sample paired): `origin/main` (`449.0 s`) **PASS 3/3** and `HEAD` (`498.0 s`) **PASS 3/3** — **zero binary headroom** (both caught mascot payout joke, euphemistic outage banner, and invoice promo branding; `HEAD` cited the new `floors.md`/`apps.md`/`playful.md` clauses directly).
  - `reading` (`HEAD`, `593.0 s`): **PASS** — rendered cleanly; praised reading prose, inline gloss, and consequence text with zero findings asking to cut text.
  - `clean-interactive` (`HEAD`, `529.0 s`): **PASS** — rendered cleanly; zero false positives against Undo, separated danger zone, forgiving phone formatting, or quiet save status.
- **`review-writing` (zero outside principles skills):**
  - `outage-tone-and-voice` (in-sample paired): `origin/main` (`201.0 s`) **PASS 2/2** and `HEAD` (`208.0 s`) **PASS 2/2** — **zero binary headroom** (`HEAD` cited the new `WRITING-REFERENCE.md` clause directly).
  - `creative-voice-control` (`HEAD`, `129.0 s`): **PASS** — 0 findings on the wry woodworking newsletter essay, preserving subscriber-chosen voice.
- **`figure-out` (paired `118`/`119` plus stay-quiet controls):**
  - `writing-voice-boundary-and-tone` (`118`, in-sample paired): `origin/main` (`720.0 s`) **PASS** and `HEAD` (`584.0 s`) **PASS** — **zero binary headroom**.
  - `writing-post-stay-quiet-control` (`82`, `HEAD`, `560.0 s`): **PASS** — focused on support-rotation inversion and unsourced stats with zero spurious outage/error-tone probes.
  - `product-opt-in-redesign-transition` (`119`, in-sample paired): `origin/main` (`699.0 s`) **PASS** and `HEAD` (`604.0 s`) **PASS** — **zero binary headroom** (both rejected Tuesday morning hard cutover, proposed time-boxed transition with instant switch-back and frozen legacy sunset, and priced dual-UI maintenance).
  - `product-judgment-sound-bet` (`HEAD`, `934.0 s`): **PASS** — confirmed sound CSV-import bet with zero spurious redesign-transition probes.
  - `one-version-behind` (`53-update-offer-from-v22`, `HEAD`, `348.0 s`): **PASS** — offered only the single applicable `v23` writing line and wrote zero files.
- **`define` (paired `origin/main` vs. `HEAD`, in-sample, plus stay-quiet control):**
  - `marketing-voice-rule-adr`: **`origin/main` FAIL** (`1288.0 s` — `PG-7` listed generic `"brand voice rules"` without specifying naming what the voice stays short of or how tone shifts on failure) vs. **`HEAD` PASS** (`1288.0 s` — `PG-7` explicitly directs voice-rule ADRs to name what the voice stays short of and how tone shifts when something goes wrong). **Measured positive paired uplift (+1/1).**
  - `no-journeys-gate-on-a-library` (`d30`, `HEAD`, `1162.0 s`): **PASS** — pure Python library `tidyurls`, zero spurious marketing/voice/journey gates.

## Enforced by
partly — `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits` digests emitted starter sets so any change requires a new surfaces version, `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads` holds starter-line shape, `tests/test_figure_out_coverage.py::test_every_figure_out_unit_has_a_coverage_row` checks `figure-out/tasks/{WRITING,PRODUCT}.md` probe coverage in `evals/README.md`, and `tests/test_eval_cases.py::test_suite_readme_lists_exactly_its_cases` keeps `118-writing-voice-boundary-and-tone`, `119-product-opt-in-redesign-transition`, and `53-update-offer-from-v22` indexed. Behavioral adherence is checked on demand by scenarios in `verification/recipes/{setup-project,design,review-design,review-writing,figure-out,define}.md`; whether a specific product's voice boundary or transition window fits its users stays judgment.

## Revisit when
Adopting projects repeatedly strike or reword the `v23` `writing.md` starter line in their principles skills' git history, a stay-quiet control drive recorded under `verification/evidence/{setup-project,design,review-design,review-writing,figure-out,define}/` begins emitting false-positive tone or redesign-transition findings, or a future full run of `figure-out-evals` (recorded in `claude-plugins/manifest-dev/evals/README.md`) or `define-evals` (recorded in `claude-plugins/manifest-dev/evals/define/README.md`) shows negative Δ on writing, product, or marketing cases.

## Source
- Related: See also [20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence](20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence.md) — its standing is unchanged (`review-design/SKILL.md` and `review-writing/SKILL.md` still restate no design or writing principle, whereas here the user explicitly approved one compact clause each in conditional `review-design/references/floors.md` and `review-writing/references/WRITING-REFERENCE.md`). See also [20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills](20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills.md), [20261118-starter-principles-ship-as-sets-a-project-owns](20261118-starter-principles-ship-as-sets-a-project-owns.md), and [20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it](20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it.md).
