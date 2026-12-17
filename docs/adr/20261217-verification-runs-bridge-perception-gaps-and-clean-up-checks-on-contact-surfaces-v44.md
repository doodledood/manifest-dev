# ADR: Runs bridge verification perception gaps in Fit to trust and clean up checks on contact (surfaces v44)

## Status
Accepted

## Area
define / do

## Decided by
An agent in an unattended run, with no review, under the user's explicit `/auto` execution delegation (including explicit advance yes to upgrade this repository's surfaces in this run, bounded by the user's rulings that normal sessions — including plain chats in repositories with installed project surfaces — should automatically extend verification tooling with reusable model-readable views when a change cannot directly perceive or test what it touches, keep generated outputs uncommitted, fold reusable probes into the harness while deleting throwaways, clean up overlapping or obsolete checks on contact, and include a `working-practice` starter principle alongside the Verification surface and workflow skills), for the exact wording, the boundary keeping clutter hygiene outside *Fit to trust*, the single-concern split across `working-practice.md`, the `v44` upgrade segmentation, property tests, and behavior drive designs.

## Context
Normal runs already build and maintain a project's verification harness on the path of work (`20261013-runs-build-and-maintain-a-project-verification-surface`, `20261015-runs-keep-the-harness-fit-for-speed-control-and-diagnosis`). In live plain chats inside set-up repositories, three concrete gaps remained:

1. **Perception blind spots were framed around crashes and logs, not diagnostic views.** *Fit to trust* in `VERIFICATION_HARNESS.md` asked for `observed` and failed-run `logs or traces`, and `do/references/HARVEST.md` (*Friction becomes a command*) named only hand-starts and added prints (`control` or `logs:` commands). When nothing crashed — for example, when improving motion, 3D geometry, audio, timing, or complex state where an existing passing check left the model unable to perceive the behavior it was changing — nothing prompted the model to extend verification tooling with reusable, model-readable views and stats (such as keyframe breakdowns, multi-angle captures, or telemetry) while stating what those views still cannot prove.
2. **Verification cleanup and consolidation did not exist.** Models wrote ad-hoc debug or inspection scripts outside the harness and left them behind instead of folding reusable probes in and deleting throwaways, and over repeated sessions harnesses accumulated overlapping, redundant, or obsolete recipes, commands, scenarios, and flags.
3. **Plain chats did not receive the upkeep obligation.** The harness-form `Verification` bullet emitted into `CLAUDE.md`/`AGENTS.md` (`NORTH_STAR_FORMAT.md`) and `verify.mts` `--help` said only that a change needing a check no recipe has adds one — omitting observability extension, repair, and cleanup — and `starter-principles/working-practice.md` had no line triggering plain chats' `v40`/`v43` cold pre-done check or traveling through `setup-project --user` into repositories without shared setup.

## Decision
Extend existing concern owners across emitted surfaces (`surfaces v44`) and workflow skills without adding a new skill, scheduled maintenance pass, or `verify` subcommand:

- **Emitted plain-chat verification surfaces (`surfaces v44`):**
  - `setup-project/references/NORTH_STAR_FORMAT.md`: widen the harness-form `Verification` bullet concisely (plain standalone English, delegating detail to `<command> --help`) and widen the self-contained own-way `Verification` bullet with explicit bounds (reusable model-readable views naming what a view or summary still cannot prove, generated captures kept uncommitted, throwaway scripts deleted, broken/flaky/slow/obsolete checks repaired or cleaned without weakening coverage or editing frozen scoring suites, reporting overhauls that are projects of their own or unrelated edits barred by project rules instead).
  - `setup-project/references/harness/verify.mts` (synced to `scripts/verify.mts` and current-version eval scaffolds): add one standalone, plain-English `Keeping checks useful:` paragraph to `--help` right after `When to run it:` (keeping `Adding a recipe:` purely mechanical, with zero internal workflow jargon), protecting real coverage and frozen grading or eval suites.
- **Working-practice starter principles (`starter-principles/working-practice.md`):**
  - Add one single-concern line (**Leave verification able to observe what you changed.**) covering reusable model-readable views when a change exposes a perception, diagnosis, or testing gap (naming what any view or summary still cannot prove and keeping generated captures uncommitted), yielding for frozen scoring or grading surfaces or a tooling rebuild that is a project of its own.
  - Sharpen **Automate repetitive work.** in place to fold reusable check scripts into project verification tooling and delete one-off throwaways after use.
  - Sharpen **Fix problems met on the way.** (Default side of the Choice) in place to include redundant or obsolete checks and stray verification scripts met on the way without weakening coverage or editing frozen scoring suites, preserving coherence with **Keep changes to one subject.** and `--user` team repositories.
- **Preserve the *Fit to trust* boundary (`VERIFICATION_HARNESS.md`, `CONTEXT.md`, `manifest-dev-help/references/GLOSSARY.md`):**
  - Widen *Fit to trust* (**Controllable** and **A failure explains itself**) strictly for model-readable observability when direct perception falls short, explicitly yielding for frozen scoring, grading, or measurement suites (keeping `20261031-time-lines-are-removed-and-run-time-is-only-reported`'s boundary intact: *Fit to trust* governs whether a check's PASS can be trusted).
  - Place harness cleanup and consolidation outside *Fit to trust* — in `VERIFICATION_HARNESS.md` → *Build on what exists* and *Keeping the harness clean* beside *Run time*, and under **Verification Harness** in `CONTEXT.md` (with synced STE entries in `manifest-dev-help/references/GLOSSARY.md`).
- **Workflow skill alignment (`figure-out`, `define`, `do`):**
  - Update the mirror pair `figure-out/tasks/CODING.md` ↔ `define/tasks/CODING.md` (*The verification harness* / *Trust the check before relying on it*, *Drivable and debuggable* / *Make failure visible and the result drivable*, and *Build the lever* folding reusable proof scripts into verification tooling and deleting throwaways).
  - Update `define/SKILL.md` (*Verification comes before the work it checks*) to include observability blind spots under *Fit to trust* while keeping general clutter outside Deliverable-1 gating and protecting frozen scoring, grading, or measurement suites.
  - Split `/do` ownership once: `do/SKILL.md` widens the `references/VERIFICATION.md` load trigger for observability gaps and redundant or obsolete harness checks or stray scripts; `do/references/VERIFICATION.md` points to `VERIFICATION_HARNESS.md` → *Fit to trust* and *Keeping the harness clean* while owning `/do`-specific semantics (blocker vs debt, anti-proxy evidence validity, hill-climb's frozen measure); and `do/references/HARVEST.md` (*Friction becomes a command*) owns post-friction harvest and all-change throwaway/check cleanup across both harness and own-way forms with single-subject, gigantic, frozen-grader, and `PRIVATE_SURFACES.md` (`no-repo-writes`/`private`) guards. `review-design` stays untouched as a read-only inspection skill.
- **Segmented `v44` upgrade (`changes/v44.md`, `upgrades/v43-to-current.md`):** offer `verify.mts` only to harness projects (preserving local paths, edits, and ports), match `NORTH_STAR_FORMAT.md` to harness vs own-way form, and offer `working-practice.md` updates to shared projects and `--user` `personal-working-practice-principles` cleanly across both sides of the Choice with zero repository writes under `--user`.

## Alternatives Considered
- **Keep the rule strictly in the Verification surface and workflow skills without adding a `working-practice` starter principle:** rejected by the user — passive lines in `CLAUDE.md`/`AGENTS.md` and `verify --help` miss plain chats' `v40`/`v43` cold pre-done check, are not enforced as project principles during reviews, and do not travel through `setup-project --user` into team repositories without shared setup.
- **Place harness clutter/cleanup inside *Fit to trust*:** rejected — corrupts the trust boundary established by `20261031-time-lines-are-removed-and-run-time-is-only-reported`, forcing `/define` to cut redundant-flag cleanup as Deliverable 1 ahead of feature work and turning maintenance hygiene into a proof blocker.
- **Stack observability, throwaway deletion, and pre-existing check pruning into one starter line:** rejected — produces partial yields and contradicts **Keep changes to one subject.** inside `working-practice.md`, risking unsolicited test refactors in single-subject and `--user` team repositories.
- **Add a dedicated harness-maintenance skill, scheduled cleanup pass, or `verify` subcommand:** rejected under `20261013-runs-build-and-maintain-a-project-verification-surface` and `architecture-principles` (*Extend the existing concern owner*, *Widen or compose before adding concepts*).

## Consequences

### Positive
- Plain chats and full workflow runs bridge perception and testing blind spots into reusable, uncommitted-output verification tooling without waiting for manual prompting, while staying explicit about what views or summaries still cannot prove.
- Stray debug scripts and overlapping or obsolete checks are cleaned up on contact without weakening coverage, editing frozen scoring suites, or violating single-subject PR rules.
- `working-practice-principles` adds one single-concern line (13 → 14 lines) with zero cross-set contradictions against `evaluation.md` or `code.md`.

### Negative
- Emitted `AGENTS.md`/`CLAUDE.md` Verification bullets grow (+59 words on the harness form, 130 → 189; +61 words on the own-way form, 73 → 134) and `verify --help` grows by one paragraph; existing set-up repositories receive a `v44` update offer.
- Historical `figure-out` and `define` eval suite measurements (including `54`, `55`, `d23`, `d24`) remain stale until a full suite runs.

## Enforced by
partly — `tests/test_verification_upkeep_v44.py` pins the `v44` observability, uncommitted-outputs, throwaway-cleanup, non-weakening, frozen-grader, and clutter-outside-fit-to-trust clauses across `NORTH_STAR_FORMAT.md`, `verify.mts`, `working-practice.md`, `VERIFICATION_HARNESS.md`, `figure-out`, `define`, and `do`; `tests/test_setup_project_versions.py`, `tests/test_emitted_surfaces.py`, `tests/test_starter_principles.py`, `tests/test_verify.py`, `tests/test_harness_optional.py`, `tests/test_manifest_dev_help_skill.py`, and `tests/test_adr_index.py` enforce surfaces digest, emitted templates, starter shape, tool parity, optional-harness boundaries, glossary parity, and ADR index parity. Live behavioral adherence stays judgment, checked on demand by pre-registered paired and single-arm host-owned general-agent drives in `verification/recipes/{setup-project,figure-out,define,do}.md`.

## Revisit when
Adopting projects repeatedly strike **Leave verification able to observe what you changed.**, pull requests or plain chats show unsolicited churn on unrelated tests, weakened checks, or edits to frozen scorers, or blind-spot runs still guess without extending verification tooling despite `v44` surfaces (read in `doodledood/manifest-dev` GitHub issues, pull request review feedback, and committed drive results in `verification/recipes/{setup-project,figure-out,define,do}.md`).

## Source
- Amends 20261015-runs-keep-the-harness-fit-for-speed-control-and-diagnosis
- Related: 20261013-runs-build-and-maintain-a-project-verification-surface, 20261015-the-verification-harness-controls-what-it-checks, 20261015-the-verification-harness-is-optional, 20261028-every-pull-request-fixes-what-its-work-meets-and-verification-converges, 20261031-time-lines-are-removed-and-run-time-is-only-reported, 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40, 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43
