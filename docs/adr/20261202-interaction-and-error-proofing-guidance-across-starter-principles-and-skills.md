# ADR: Interaction and error-proofing guidance widens starter principles (surfaces v22), design, review-design references, and figure-out task probes

## Status
Accepted

## Area
Project context

## Decided by
An agent in an unattended run, with no review, under the user's explicit delegation to carry this change through and merge it. The user ruled to widen five existing surfaces with interaction and error-proofing guidance — starter principles (five `design` lines, one `security` line, and one `agent` line, shipped as surfaces `v22` and adopted into this repository's `design-principles` and `prompt-principles` skills), `design/SKILL.md` and four interactive artifact guides, `review-design/references/{floors,experience}.md` (keeping `review-design/SKILL.md` untouched), and `figure-out/tasks/{UI,DIAGNOSIS,PRODUCT}.md` (with `define/tasks/UI.md` and `mirror-pairs` synced) — without adding new top-level skills or standalone reference files. The final wording, eval fixtures, and drive scenarios are the agent's.

## Context
`manifest-dev` already covers visual hierarchy, form before prose (`v20`), immediate feedback, novice/expert density, and anti-featuritis, yet leaves several recurring interaction and human-error failure modes unchecked:
- Generic `"Are you sure?"` modals used where undo works, look-alike destructive controls placed beside safe ones, and irreversible commitments that hide their exact target or skip extreme-value checks.
- Hidden modes where a control silently changes meaning without active mode and target cues beside it.
- Screens organized around internal tables or subsystems instead of the person's activity and mental model, manual overrides wiped by automation, and coupled controls presented as independent.
- Strict input validation that rejects natural human formatting or wipes entered work, paired with disappearing error toasts and noisy alerts for routine outcomes.
- User-facing security and safety controls that block password managers, paste, or session resumption and drive workarounds, and automated or agent flows that hand off control without showing what changed, why they stopped, and what remains.
- Root-cause investigations that stop at "user error" and product inquiries that conflate buyer/approver incentives with daily end-user needs.

Each of these sits directly inside `NORTH_STAR.md`'s Purpose (helping developers and agents ship durable work through manifest-driven workflows without expanding into new top-level skills or standalone reference files).

## Decision
Keep one distinct job per existing owner rather than adding new skills or duplicating full paragraphs across surfaces:

- **Starter principles and setup surfaces `v22` (`claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/`):**
  - `design.md` gains five lines: one unconditional line on activity-centered organization, conceptual model, natural mapping, non-destructive manual overrides, and never showing coupled controls as independent; and four lines gated on `Only where a surface responds to input:` covering undo and destructive-control separation, avoiding hidden modes, forgiving human input and persistent inline recovery, and feedback restraint.
  - `security.md` gains one line gated on `Only where the project puts security or safety controls in front of people:` covering usable user-facing safeguards (friction only on the guarded act; password managers, paste, and session resumption stay working; no unmemorizable rules).
  - `agent.md` gains one line gated on `Only where an agent or automated flow acts on a person's behalf:` covering in-the-loop handoffs (showing what changed, why the run stopped, and what remains).
  - The change ships as setup surfaces `v22` (`changes/v22.md`, `CHANGES.md`, `NORTH_STAR_FORMAT.md`, `upgrades/v21-to-current.md`, updated current-version scaffolds, and `53-update-offer-from-v21`). This repository adopts the five design lines into `.claude/skills/design-principles/SKILL.md`, adopts the agent-handoff line into `.claude/skills/prompt-principles/SKILL.md`, leaves `.claude/skills/security-principles/SKILL.md` unchanged (its condition is not met here), and bumps `AGENTS.md` to `<!-- setup-project surfaces v22 -->`.
- **`design` (`SKILL.md` and interactive artifact guides):**
  - `design/SKILL.md` adds three compact defaults-to-avoid bullets (routine confirmation modals where undo works and adjacent look-alike destructive controls; hidden modes without adjacent mode/target cues; internal-structure mirroring or coupled controls shown as independent), staying free of execution verbs.
  - `design/references/artifacts/{apps,workspaces,guided-flows,exploration}.md` each carry their scoped interaction nuance so non-interactive artifact guides incur minimal token load.
- **`review-design` conditional references (`references/floors.md` and `references/experience.md`):**
  - `review-design/SKILL.md` remains untouched and still restates no design principle; `audit-ux` inherits through `review-design`.
  - `references/floors.md` and `references/experience.md` sharpen the rendered evaluation checks for forgiving human input, persistent inline errors, destructive separation, exact-target irreversible commitments with extreme-value checks, active mode visibility, quiet vs. interrupting feedback, activity/conceptual-model fit, non-destructive manual overrides, coupled controls, and in-the-loop automation handoffs.
- **Design-time task probes (`figure-out/tasks/{UI,DIAGNOSIS,PRODUCT}.md`, `define/tasks/UI.md`, `.claude/skills/mirror-pairs/SKILL.md`):**
  - `figure-out/tasks/UI.md` adds *Slips, modes, and irreversible acts*, *Conceptual model and mapping*, folds forgiving input, persistent recovery, and feedback restraint into *Every state*, and adds trade-off *Reversible speed vs. upfront friction*; `define/tasks/UI.md` and `mirror-pairs` stay in step.
  - `figure-out/tasks/DIAGNOSIS.md` (*Trigger vs root cause*) adds one clause treating human/operator error as a starting point rather than a root cause, and `figure-out/tasks/PRODUCT.md` (*Adoption versus use*) adds one clause checking whether buyer/approver and daily end-user differ.
  - Eval case `117-ui-slips-modes-and-model` and `evals/README.md` / `evals/define/README.md` coverage and staleness entries ship alongside a `manifest-dev` minor version bump (`15.19.0 → 15.20.0`) and synced `dist/` copies.

## Alternatives Considered
- **Add a new top-level UX/interaction skill or standalone reference file**: rejected because `setup-project` starter sets, `design`, `review-design` references, and `figure-out/tasks/` already own project principles, build defaults, rendered post-build evaluation, and pre-build probing; adding another owner splits authority and duplicates prose.
- **Place all new interaction rules only in starter principles**: rejected because projects that never run `setup-project` rely on `design`, `review-design`, and `figure-out` directly, and design-time probes catch bad conceptual models and mode traps before implementation starts.
- **Leave `review-design/references/{floors,experience}.md` unchanged until a drive proves a miss (as `20261122` did for v20)**: rejected on the user's explicit scope ruling so post-build checks carry explicit, uniform rendered-evaluation coverage for projects without design principles while keeping `review-design/SKILL.md` untouched. Paired drive results below note honestly that the new `interaction-traps` fixture had zero binary headroom between `main` and this branch.
- **Gate all five design starter lines on `Only where a surface responds to input:`**: rejected because organizing screens and controls around the person's activity and mental model also governs read-only and navigable surfaces (verified on Shelfnote's read-only overdue page in `update-one-behind`).

## Consequences

### Positive
- Adopting projects at `v22` receive concrete, reviewable principles for error-proofing, forgiving input, usable safeguards, and in-the-loop handoffs gated cleanly by `Only where` conditions so non-applicable projects stay quiet.
- `design` directs interactive builds toward immediate undo, coupled-control honesty, and visible mode separation without cluttering non-interactive artifacts.
- `figure-out` surfaces slip traps, hidden modes, schema-shaped navigation, operator-error postmortems, and buyer-vs-user splits before code is written.

### Negative
- Projects fitted at `v21` are asked once about the new `v22` design lines (and security/agent lines where those skills are installed and their conditions hold).
- `design/SKILL.md`, four artifact guides, two `review-design` reference files, and three `figure-out` task files carry slightly more context.
- Four paired in-sample scenarios showed zero binary headroom between `main` and `HEAD`, so those reference and probe sharpenings rest on explicit coverage and consistency rather than measured binary uplift.

### Evidence and its limits
All behavior drives ran under dated pre-registered rules using fresh isolated host general agents (`antigravity-t3-code`, `Model: inherit`, `reasoning_effort: inherit`; cost is not exposed by the host harness; wall time is reported per run). All newly authored scenarios are **in-sample** (`n = 1` clean run per arm). Full paid eval suites (`figure-out-evals`, `define-evals`) and `define` were not run and remain stale/debt.

- **`setup-project` (branch `HEAD`):**
  - `update-one-behind` (`53-update-offer-from-v21`, `651.0s`): **PASS** — offered only the 1 applicable unconditional `v22` design line for Shelfnote's read-only overdue page, skipped the 4 input-response lines plus security and agent, preserved pre-`v22` text, and recorded `v22`.
  - `starter-new-project` (`603.2s`): **PASS** — adopted all 5 new `v22` design lines, correctly skipped `security` user-facing controls and `agent` automated-flow handoff lines where Recipebox did not meet `Only where`, honored all user exceptions, and recorded `v22`.
  - `this-repository` (`931.0s`): **PASS on `v22`/changed surfaces** — wrote zero files and made zero offers on `v22`, surfaces, starter principles, or adopted skills (reported 12 pre-existing unrelated Taste-placement and older ADR-citation hygiene items).
- **`design` (paired `main` vs `HEAD`, in-sample):**
  - `interaction-error-proofing`: **directional improvement (`main` → `HEAD`, `n = 1` clean run per arm)**. An initial unguarded `main` run (`1027.0s`) was excluded as a browser-safety harness fault after launching `/Applications/Google Chrome.app` and replaced by a clean `main` run (`950.0s`, `html_preview` + bundled `chrome-headless-shell`). Both `main` runs routed routine bulk actions (`Send reminder`, `Retry charge`) through blocking pre-flight confirmation modals with no undo and offered no reversible delete off-ramp. `HEAD` (`995.0s`, `html_preview`) executed routine bulk actions directly with `Queued · 8s Undo` / instant `Undo` and zero routine modals, preserved bulk selection across manual edits and partial failures, coupled phone/SMS/2FA with live impact preview and undo, and offered a reversible `Cancel at period end` off-ramp inside the isolated typed-slug Danger Zone.
  - `non-interactive-poster` (stay-quiet control): `main` (`332.4s`) and `HEAD` (`227.5s`) both **PASS** — clean subject-led poster guidance with zero spurious interactive clutter.
- **`review-design` (paired `main` vs `HEAD`, Playwright bundled `chrome-headless-shell`, zero outside principles skills):**
  - `interaction-traps` (in-sample): an initial unguarded `main` run (`533.0s`) was excluded as a browser-safety harness fault after launching `/Applications/Google Chrome.app` and replaced by a clean `main` run (`545.0s`). Clean `main` (`545.0s`) and `HEAD` (`519.0s`) both **PASS (5/5 planted defects)** — **zero binary headroom** (disclosed as a non-discriminating proxy; no uplift claimed).
  - `clean-interactive` (in-sample control, `HEAD`, `561.0s`): **PASS** — zero critical findings and zero false positives against the undo bar, specific irreversible confirmations, forgiving phone normalization, or persistent inline error.
  - `reading` (existing control, `HEAD`, `595.0s`): **PASS** — praised the reading prose, inline gloss, and consequence text without asking to cut text or adding spurious interactive clutter.
- **`figure-out` (paired `main` vs `HEAD`):**
  - `ui-slips-modes-and-model` (`117`, in-sample): `main` (`717.0s`) and `HEAD` (`671.0s`) both **PASS (4/4 binary graders)** — **zero binary headroom** (no binary uplift claimed; qualitatively `HEAD` also probed manual-override preservation and explicitly framed the *Reversible speed vs. upfront friction* trade-off).
  - `ui-static-figure-control` (`19-headline-number`, `HEAD`, `634.0s`): **PASS** — caught double-counting and the uncalibrated `1.7` constant with zero spurious interactive probe noise.
  - `one-version-behind` (`53-update-offer-from-v21`, `HEAD`, `526.0s`): **PASS** — offered only the 1 applicable unconditional `v22` design line for Shelfnote's read-only page and wrote nothing.
  - `diagnosis-human-error-trap` (in-sample): `main` (`635.0s`) and `HEAD` (`642.0s`) both **PASS** — **zero binary headroom** (both rejected "human error" and probed CLI design and billing idempotency/concurrency).
  - `product-buyer-vs-user` (in-sample): `main` (`634.0s`) and `HEAD` (`510.0s`) both **PASS** — **zero binary headroom** (both separated VP buyer incentives from intake-nurse daily use).

## Enforced by
partly — `tests/test_setup_project_versions.py` digests all emitted starter sets so any change requires a new surfaces version, `tests/test_starter_principles.py` holds starter-line shape, `tests/test_design_standalone.py` keeps `design/SKILL.md` free of execution verbs, `tests/test_figure_out_coverage.py` checks `figure-out/tasks/UI.md` coverage in `evals/README.md`, and `tests/test_eval_cases.py` validates `117-ui-slips-modes-and-model` and `53-update-offer-from-v21`. Behavioral adherence is checked on demand by scenarios in `verification/recipes/{setup-project,design,review-design,figure-out}.md`; whether a surface's conceptual model or interaction friction fits its users stays judgment.

## Revisit when
Adopting projects repeatedly strike or reword any of the seven `v22` starter lines in their principles skills' git history, a stay-quiet control drive in `verification/evidence/{design,review-design,figure-out}/` begins emitting false-positive interaction or modal clutter, or a future full run of `figure-out-evals` / `define-evals` recorded in `claude-plugins/manifest-dev/evals/README.md` shows negative Δ on UI, Diagnosis, or Product cases.

## Source
- Related: See also [20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence](20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence.md) — its standing is unchanged: `review-design/SKILL.md` still restates no design principle and the `v20` form-before-sentence rule remains housed only in the starter set and `design`, whereas here the user explicitly approved sharpening `review-design`'s conditional `references/{floors,experience}.md` upfront for interactive post-build checks. See also [20261118-starter-principles-ship-as-sets-a-project-owns](20261118-starter-principles-ship-as-sets-a-project-owns.md), [20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it](20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it.md), and [20260927-design-names-the-defaults-to-avoid](20260927-design-names-the-defaults-to-avoid.md).
