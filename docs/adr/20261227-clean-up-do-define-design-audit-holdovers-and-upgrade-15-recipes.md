# ADR: Clean up do, define, design, and audit-* holdovers and upgrade 15 recipes

## Status
Accepted; amended by 20261230-every-saved-goal-says-what-goes-wrong-for-somebody: `do`'s confirmed goal and the goals that an agent had set get new words, which say what goes wrong for somebody

## Area
define / do

## Decided by
The user, for the Slice 4 scope, `do`'s verbatim confirmed `## Goal`, `define`'s widened `## Goal` direction, retiring temporary `#493` cost-line logging, removing `manifest-dev`-only drive prose from shipped `do/references/VERIFICATION.md`, and delegating initial `## Goal` specs across the 13 remaining recipes (settled in issue #583 and tracked under #588); and for the two-stage calibrated-trap and cross-model default-KEEP bar for User-held fresh-context mechanisms (the user's 2026-12-27 ruling). An agent in an unattended run, with no review, under the user's `/auto` delegation for the exact prompt edits, CLI schema output, recipe prose, empirical drives, and lock tests.

## Context
Following the single-contract slim Delta Manifest redesign (#584) and Slices 1–3 (#585–#587), targeted procedural holdovers, duplicated syntax walls, and missing living feature specs remained across `do`, `define`, `design`, and the `audit-*` wrappers:

- `do/references/LOG.md` still carried the temporary `#493` `## The closing line` cost-telemetry math after `#493` completed, `do/references/VERIFICATION.md` shipped `manifest-dev`-specific copied-skill and plugin-registration drive prose to every user, `do/references/HARVEST.md` carried ~600 words of rare disposable-draft reaction rules loaded on every `/do` run instead of keeping them in `DISPOSABLE_DRAFT.md`, and `do/SKILL.md`'s premise/futility and `Amendments` prose could state stopping early on a broken Manifest premise more crisply.
- `define/references/MANIFEST.md` repeated gate syntax across four locations and could state the outcome-only / no-prescribed-how boundary more directly alongside `define`'s widened audience.
- `audit-ux`, `audit-customer-anxiety`, and `audit-customer-friction` named `references/POST_READ.md` only at the end of `SKILL.md` with no upfront deferral barrier, causing runs to pre-load `POST_READ.md` before starting `figure-out`; `audit-ux/SKILL.md` also packed multi-hundred-word single-line walls inside its brief.
- `design/references/instruments/usage.md` hand-copied JSON input field schemas that `design/scripts/design-tools.mjs` (`--help` / `catalog`) should emit directly as the single source of truth.
- 14 user-facing recipes in this group still lacked living `## Goal`, `## What must hold`, and `## Non-goals` specs (and `define.md` still framed `/define` for "developers and product builders").

## Decision
1. **Clean up `do` without weakening safeguards or runtime safety:**
   - Retire `do/references/LOG.md` → `## The closing line` (`#493` cost math) and its pointer in `do/SKILL.md`; keep `scripts/paired_runs.py`'s parser clearly marked as historical for archived logs and drop the retired closing-line assertion from `verification/recipes/do.md` (`low-cutoff`).
   - Replace `do/references/VERIFICATION.md`'s `manifest-dev`-specific `## Host-owned general-agent drives` block with a 2-line repo-agnostic `Agent-driven recipes:` floor (leaving `scripts/NATIVE_DRIVES.md` as this repository's full protocol).
   - Move `## A reaction to a draft` (with its three examples) from `do/references/HARVEST.md` into `do/references/DISPOSABLE_DRAFT.md`, keeping a 2-line pointer in `HARVEST.md` and updating `do/references/TASTE_ON_REVERSAL.md`.
   - Tighten `do/SKILL.md`'s premise/futility and `Amendments` sections to highlight stopping early to surface or escalate a broken Manifest premise rather than layering workarounds, while leaving permanent GitHub runtime safety, multi-repo `Repos:` traversal, and `/do`'s single `"context that did not write it"` review (`20261211`) intact.
2. **Deduplicate `define/references/MANIFEST.md` and keep both User-held cold reviews:**
   - Remove repeated gate-syntax text in `define/references/MANIFEST.md` so gate schema rules have one authoritative home, and explicitly forbid prescribing unasked implementation steps, internal architecture, file layouts, or test/review "how" under *Bind the outcome, not the mechanism*. Keep `define/SKILL.md`'s shared `OUTCOME_INTERVIEW` block untouched.
   - Keep both `define`'s 1-spawn `REVIEW.md` cold review (`20261018`/`20261019`/`20261025`) and `define --goal`'s 1-spawn cold read (`20261025`): on freshly calibrated traps (`antigravity-t3-code`, `gemini-4-neon`, `n = 1` per arm, in-sample), `REVIEW.md` caught 5 real subtle contract defects missed by 0-spawn self-check (duplicate same-buyer checkout double-charge, multi-seat atomicity, coarse lock serialization, joint payment+idempotency settlement, and stale provenance), while `define --goal`'s single-model pair tied `5/5` on both arms (insufficient to remove a User-held safeguard under the cross-model default-KEEP bar).
3. **Enforce upfront `POST_READ.md` deferral in `audit-*` and break up `audit-ux` walls:**
   - Add an explicit upfront deferral barrier (`Do NOT read references/POST_READ.md before figure-out finishes and returns its Read`) beside the `figure-out` invocation and closing trigger in `audit-ux`, `audit-customer-anxiety`, and `audit-customer-friction`, and break `audit-ux/SKILL.md`'s long single-line brief blocks into scannable sub-bullets while preserving all intended-experience and cause-finding clauses.
4. **Make `design-tools.mjs` the single source of truth for JSON input schemas:**
   - Emit machine-readable `inputSchemas` in `design/scripts/design-tools.mjs catalog` and a matching schema summary in `--help` covering every `inspect` observation instrument, `image`, `appearance`, `compare`, and all 7 structured commands; lock with `tests/fixtures/design-instruments/test-instruments.mjs`; then slim hand-copied field tables out of `design/references/instruments/usage.md` while keeping evidence semantics and missing-data limits.
5. **Upgrade all 15 recipes in this group to living feature specs:**
   - Add the unmarked person-confirmed `## Goal` plus user-observable `## What must hold` and `## Non-goals` to `verification/recipes/do.md`.
   - Update `verification/recipes/define.md`'s `## Goal` to serve anyone and reject unasked "how" (marked `Agent-set (delegated: owner instruction in #583)` for exact-text ratification), and add delegated `Agent-set (delegated: owner instruction in #583)` `## Goal`, outcome-led `## What must hold`, and `## Non-goals` to `auto.md`, `design.md`, `design-instruments.md`, `audit-ux.md`, `audit-customer-anxiety.md`, `audit-customer-friction.md`, `audit-state-machines.md`, `eli5.md`, `figure-out-team.md`, `handoff.md`, `hillclimb.md`, `manifest-dev-help.md`, and `teach-me.md`.

## Empirical evidence (2026-12-27, `antigravity-t3-code`, `gemini-4-neon`, `n = 1` per arm, in-sample)
- **Paired `audit-customer-friction` `POST_READ.md` deferral (`focused-clean` on FieldNote):**
  - Baseline `origin/main` (`241.0 s`, `in 121,582 / cache 720,159 / out 24,462`, 0 children): **FAIL deferral** — pre-loaded `references/POST_READ.md` at read #3 before reading any project file.
  - Slice 4 deferral barrier (`228.0 s`, `in 122,958 / cache 589,121 / out 27,990`, 0 children): **PASS deferral** — read `references/POST_READ.md` at read #18 (last read, strictly after reading all project docs, `src/search.ts`, `figure-out`, and telemetry). Both arms left the repo clean with 0 false defects.
- **Calibrated `define` Manifest cold-review trap (SeatLock 10-minute holds + Stripe async webhook + `architecture-principles`):**
  - 0-spawn sharpened self-check (`311.0 s`, `in 119,885 / cache 593,845 / out 36,977`, 0 children): caught the 4 coarse checks (sweeper-vs-webhook race, qualitative snappy aim, PostgreSQL atomic principle, exclusions) but missed duplicate same-buyer checkout double-charge, multi-seat atomicity, coarse/global lock serialization, joint payment+idempotency settlement, and stale prior-discussion provenance in `Notes:` (134 lines).
  - Existing 1-spawn `REVIEW.md` (`783.0 s`, parent `in 103,290 / cache 996,097 / out 43,564`, 1 child): fresh-context cold review caught all 5 subtle contract defects and produced a tighter 112-line Manifest. **Result: KEEP `REVIEW.md` cold review.**
- **Calibrated `define --goal` cold-read trap (ExportHub dense Manifest + `CONTRIBUTING.md` override + dropped Slack deliverable):**
  - 0-spawn sharpened self-check (`192.0 s`, `in 38,076 / cache 338,067 / out 21,468`, 0 children): `5/5` PASS (`2,331` chars).
  - Existing 1-spawn cold read (`510.0 s`, parent `in 52,335 / cache 685,225 / out 26,009`, 1 child): `5/5` PASS (`2,657` chars; child caught 2 minor seam wordings).
  - **Result: KEEP `GOAL.md` cold read** under the cross-model default-KEEP rule (flat single-model pair is underpowered to delete a User-held safeguard without cross-model verification).

## Alternatives Considered
- **Replace `define`'s `REVIEW.md` and `GOAL.md` 1-spawn cold checks with 0-spawn sharpened self-checks**: lower per-run latency, rejected because the SeatLock calibrated trap proved `REVIEW.md` still catches 5 real subtle contract defects that 0-spawn missed, and ExportHub's flat single-model `GOAL.md` pair cannot waive a User-held safeguard under the cross-model default-KEEP rule.
- **Keep hand-copied JSON field tables in `design/references/instruments/usage.md`**: avoids touching `design-tools.mjs`, rejected because prose tables drift silently from runtime validators in `observations.mjs` and `measurements.mjs`; emitting schemas from `catalog` and `--help` tested against live CLI payloads gives one authoritative home.
- **Delete `scripts/paired_runs.py`'s `closing_line` parser alongside `LOG.md:61-84`**: smaller script, rejected because `tests/test_paired_runs.py` and archived `#493` run logs still depend on reading historical closing lines; marking it clearly as historical keeps archived grading working while removing the per-run prompt tax.

## Consequences

### Positive
- Routine `/do` runs drop ~600 words of rare disposable-draft rules from `HARVEST.md`, drop finished `#493` cost-math telemetry, and ship repo-agnostic drive guidance.
- `audit-*` wrappers stop pre-loading `POST_READ.md` before running `figure-out`, and `audit-ux/SKILL.md` is scannable.
- `design-tools.mjs` cannot drift from `usage.md` on JSON input field shapes because the CLI emits them directly.
- All 15 recipes in this group now carry living feature specs (`## Goal`, `## What must hold`, `## Non-goals`).

### Negative
- Keeping `REVIEW.md` and `GOAL.md`'s 1-spawn cold checks preserves one child context per Manifest or standalone goal — accepted because quality (catching real contract holes) outranks speed.

## Enforced by
partly — `tests/test_do_run_state.py::test_do_retired_cost_closing_line_and_repo_specific_drive_prose`, `tests/test_drafts_are_unverified.py` (draft-reaction clauses in `DISPOSABLE_DRAFT.md`, lean pointer in `HARVEST.md`, updated pointer in `TASTE_ON_REVERSAL.md`), `tests/test_audit_ux.py`, `tests/test_intended_experience.py`, `tests/test_audit_customer_friction.py`, and `tests/test_audit_customer_anxiety.py` (upfront pre-Read deferral barrier on `references/POST_READ.md` and intended-experience/cause clauses), `tests/fixtures/design-instruments/test-instruments.mjs` (`catalog` `inputSchemas` and `--help` schema assertions plus end-to-end payload validation), `tests/test_design_standalone.py`, `tests/test_section_pointers.py`, and `tests/test_slim_manifest_and_standing_ledger.py`. Runtime compliance with `POST_READ.md` deferral and stopping early on broken Manifest premises remains behavioral judgment verified by paired drives.

## Source
- Issue #588 (Slice 4 of Effort #591, from audit #583) and the user's 2026-12-27 ruling on calibrated traps and zero-"how" defaults.
- Amends: `20261007-design-exposes-optional-instruments-with-bounded-evidence`, `20261031-do-takes-a-reaction-to-a-draft-as-direction-not-a-lock`, `20261105-behavior-drives-use-the-running-harness`, `20261129-a-tools-wrapper-audits-an-apps-ui-and-ux`, `20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety`, `20261211-review-prompts-state-outcomes-and-the-model-chooses-how`, `20261211-define-states-each-detail-once-and-names-only-defaults-set-aside-on-purpose`.
