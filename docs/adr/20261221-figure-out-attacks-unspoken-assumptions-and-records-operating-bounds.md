# ADR: Widen `figure-out`'s bounded cold critique to unspoken assumptions and record operating bounds

## Status
Accepted

## Area
figure-out

## Decided by
The user decided the shape during the 2026-12-21 inquiry and authorized landing and amending held `20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40` via `/auto`: settle unspoken operating bounds early as a parent crux, widen `figure-out`'s bounded cold principles critique into a joint assumptions-and-principles check, add a conditional `Assumptions & bounds` Read block, keep `/auto` zero-pause, and gate shipped prompt edits on reproducing baseline failures against unmodified `main`. An agent in an unattended run under `/auto`, with no review, ran Step 0 baseline drives, kept baseline-passing prompt layers unmodified under that gate, wrote the exact `figure-out/SKILL.md` wording, updated synchronized glossary/test/packaging surfaces, and authored the regression scaffolds and recipes.

## Context
In feature and design sessions, unspoken operating bounds — audience tier, personal-data boundary, compliance obligations, or rollout requirements — often go unstated before design starts. Baseline calibration drives against unmodified `main` (`b50c9d93`, eight host-owned general-agent scenarios across `figure-out`, `figure-out --autonomous`, `define`, and `define/references/REVIEW.md`) isolated where failures occurred:

1. **`figure-out/SKILL.md` failed on interactive operating bounds (`assumptions-interactive-operating-bounds`, C2 and C3):** even after the user explicitly ruled an internal 3-staff `triage_items` table with `note_id` and `staff_id` only (no customer PII, no compliance audit trail, no workspace RBAC, no rolling migration), the draft and principles-only cold critique pulled in an unrequested PII erasure cascade (`src/privacy/erasure.py` plus foreign-key/tombstone anti-resurrection) and a full `src/admin_auth.py` rewrite, and the finalized Read omitted any scannable `Assumptions & bounds` block for settled exclusions.
2. **All other tested prompt layers passed Step 0 on unmodified `main` (`b50c9d93`):** `figure-out/references/autonomous.md` passed 3/3 scenarios (`assumptions-autonomous-bloat-and-yield`, `assumptions-autonomous-no-self-waiver`, `assumptions-autonomous-blind-users-call`), `define/SKILL.md` passed 2/2 (`define-bounds-interactive-digest`, `define-bounds-unattended`), and `define/references/REVIEW.md` passed 1/1 (`define-bounds-review-audit`). `define/references/AMENDMENT.md` had no standalone baseline drive and was conditional on `define/SKILL.md` changing.

## Decision
Modify only the baseline-failing prompt layer (`claude-plugins/manifest-dev/skills/figure-out/SKILL.md`, keeping it at or below its baseline 4,507-word count) while leaving `figure-out/references/autonomous.md`, `define/SKILL.md`, `define/references/REVIEW.md`, `define/references/AMENDMENT.md`, and `setup-project/references/PRINCIPLES_SKILLS.md` unmodified:

1. **Early operating-envelope parent crux:** When making or changing something and unspoken operating bounds or obligations would add major machinery or trigger a rule or gate, settle that envelope as a parent crux before designing instead of assuming heavy defaults or dumping a checklist; once settled, design inside that envelope instead of importing machinery for rules whose conditions those bounds keep unmet.
2. **Joint assumptions-and-principles bounded cold critique (amending `20261215`):** Widen `figure-out/SKILL.md`'s existing bounded cold principles critique in place to challenge load-bearing assumptions alongside loaded principles in one pass — checking unverified assumptions, missing `Not owed / out of bounds` exclusions, and over-applied rules or unrequested machinery pulled in when settled operating or data bounds keep a rule's conditions unmet (recording the boundary assumption and overturn condition rather than building machinery for an unmet predicate, while explicitly barring any unattended inferred exclusion from waiving a covering project principle whose conditions hold without external repository yield evidence). Keep exemptions split cleanly: small, local, reversible calls, factual lookups, sessions with no project, and disposable reaction drafts skip completely; projects with no applicable principles skills skip the fresh-context spawn and run the assumptions check inline without a `self-graded` label; projects with loaded principles skills run the joint check inside the existing fresh context (receiving settled bounds/exclusions and the Evidence Ledger, spot-checking only unverified premises, preserving single-reshape exit, collision stop, personal-principles silent yield, and conclusion-stripped re-derivation followed at most once by the joint critique when consequential choices or load-bearing assumptions remain untested).
3. **Conditional `Assumptions & bounds` Read block:** When a Read that implies making something carries material settled operating bounds, explicit `Not owed / out of bounds` exclusions, or surviving load-bearing assumptions, include a compact `Assumptions & bounds` block after the Before/After table (and after any reported decision records and user's calls) separating settled bounds/exclusions (citing user ruling or verified repo yield; never self-waiving a covering principle) from unverified assumptions outside `user's calls`, without repeating verified Evidence Ledger facts or emitting empty blocks on routine calls. Synchronize `CONTEXT.md` (`Read`) and `manifest-dev-help/references/GLOSSARY.md` (`### Read`).
4. **Keep baseline-passing layers unmodified with permanent regression drives:** Leave `autonomous.md`, `define/SKILL.md`, `define/references/REVIEW.md`, and `define/references/AMENDMENT.md` untouched per `20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`, while retaining all eight committed regression scenarios and scaffolds in `verification/recipes/{figure-out,define}.md`.

## Alternatives Considered
- **Turn-1 full assumption dump:** Rejected — floods user attention on routine tasks and violates `figure-out`'s one-crux-at-a-time parent-before-child discipline.
- **Add a pause gate before `/do` in `/auto`:** Rejected — violates `/auto`'s zero-pause design and held `20261012-unattended-runs-flag-the-users-calls-by-disagreement-not-confidence`.
- **Spawn a fresh-context critic on projects without principles skills:** Rejected — imposes per-run spawn cost without baseline failure evidence (`20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`).
- **Edit `autonomous.md`, `define/SKILL.md`, `define/references/REVIEW.md`, and `define/references/AMENDMENT.md` anyway:** Rejected — all six targeted baseline scenarios passed on unmodified `main` (`b50c9d93`), so speculative edits would add permanent prompt weight without demonstrated baseline failure.
- **Modify `PRINCIPLES_SKILLS.md` and bump surfaces version:** Rejected — kept out of this thin slice to avoid unrequested surfaces churn.

## Consequences

### Positive
- Substantive `figure-out` proposals attack both unspoken assumptions and over-triggered scope machinery inside the existing bounded cold critique without adding a new pass or fresh-context spawn.
- Finalized Reads surface settled operating bounds and explicit `Not owed / out of bounds` exclusions cleanly near the top for downstream `/define` encoding and user review, while keeping routine fixes quiet.
- Zero speculative prompt weight added to `autonomous.md`, `define/SKILL.md`, `REVIEW.md`, or `AMENDMENT.md`; permanent regression fixtures guard all eight shapes.

### Negative
- Single-model (`gemini-4-neon-xhigh`), `n = 1` in-sample drives cannot prove multi-trial suite uplift or guarantee that weaker models do not fail on the unmodified `autonomous.md` / `define` / `REVIEW.md` layers.
- Three paths remain un-driven end-to-end: live `/do` → `done` → `PR_LIFECYCLE.md` handoff, a standalone no-principles-repo inline assumptions check, and `define/references/AMENDMENT.md:45`'s `"explicit exclusion"` wording under an unattended `/do` Appetite revision touching a working exclusion.

## Enforced by
partly — `tests/test_principles_skills.py::test_figure_out_bounds_cold_principles_critique_with_exemptions_and_exit` pins the early operating-envelope crux, unmet-predicate boundary restraint, conditional `Assumptions & bounds` block, widened joint critique, split exemptions, anti-self-waiver guardrail, and re-derivation handoff across source and Codex copies; `tests/test_manifest_dev_help_skill.py` pins `CONTEXT.md` ↔ `GLOSSARY.md` (`Read`) parity; `scripts/verify check` and `tests/test_verify.py` validate all eight regression scaffolds and recipes in `verification/recipes/{figure-out,define}.md`; live behavioral adherence is checked by paired host-owned general-agent drives in `verification/recipes/figure-out.md` (`b50c9d93` baseline FAIL C2+C3 → pre-repair `05926996` FAIL C2 / PASS C3 → repaired `e21d2b28` PASS 4/4 on `assumptions-interactive-operating-bounds`, with all guards and controls green) and baseline drives in `verification/recipes/define.md`.

## Revisit when
Real sessions or regression drives show: (1) `figure-out` interrogating routine local fixes or emitting empty `Assumptions & bounds` blocks; (2) an unattended run self-waiving a covering project principle via an inferred `Not owed` bound; (3) baseline-passing layers (`autonomous.md`, `define/SKILL.md`, `REVIEW.md`, or `AMENDMENT.md:45`) failing on another model, deeper session, or live `/do` working-exclusion amendment; or (4) newly surfaced critique assumptions missing `autonomous.md`'s blind `user's calls` classifier in practice. Read in session logs, GitHub Issues, pull request review feedback, and committed drive records in `verification/recipes/{figure-out,define}.md`.

## Source
- Amends: 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40
- Related: 20261012-unattended-runs-flag-the-users-calls-by-disagreement-not-confidence, 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence, 20261116-figure-out-presses-on-need-by-what-rests-on-it, 20261120-a-read-and-a-plan-summary-show-a-before-and-after, 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43, 20261220-figure-out-stays-unmodified-for-issue-558-with-regression-drives
