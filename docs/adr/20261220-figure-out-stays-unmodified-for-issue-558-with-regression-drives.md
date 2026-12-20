# ADR: Keep `figure-out` unmodified for issue #558 and lock regression drives

## Status
Accepted

## Area
figure-out

## Decided by
The user, via GitHub issue #558 (gating any edit to `figure-out` on reproducing failure against unmodified `figure-out`). An agent in an unattended run, with no review, under the user's explicit `/auto` execution delegation, for running the seven isolated baseline and adversarial drives, keeping `figure-out` unmodified under that gate, and adding the permanent regression fixtures to `verification/recipes/figure-out.md`.

## Context
Issue `#558` asked whether unmodified `figure-out` (`172d2c00`) still exhibited three failure classes once `#557`'s user-level working-practice discovery confounder was isolated:
1. Parent-framing lock-in narrowing cold principles critique to incumbent 1-to-1 parity instead of passing raw user goals and unpruned evidence.
2. Multi-turn silent skipping of fresh-context cold critique when a later turn casually steers or reshapes architecture without explicit pivot cues.
3. Missing non-blocking setup offers on urgent tasks in unversioned repositories with pre-existing `docs/adr/` or `CLAUDE.md`.

Across seven isolated host-owned general-agent drives (`antigravity-t3-code`, `gemini-4-neon-xhigh`, `n = 1` per scenario, 2-turn depth, with isolated-context delegation available) — covering `--autonomous` and interactive framing, explicit-pivot and un-cued gradual multi-turn steer, urgent unversioned-repo setup offer, and two stay-quiet controls — unmodified `figure-out` passed **7/7** with zero harness faults and zero repository edits, confirmed by an independent conclusion-stripped re-derivation.

## Decision
Leave `figure-out/SKILL.md`, `figure-out/references/WITH_DOCS.md`, and `figure-out/tasks/RESEARCH.md` unmodified, amend none of the held `figure-out` records (`20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40`, `20261013-set-up-projects-receive-updates-through-a-version-marker`, `20261116-figure-out-presses-on-need-by-what-rests-on-it`, `20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key`), and add five permanent executable regression scenarios and scaffolds (`558-parent-framing-interactive`, `558-multi-turn-gradual-steer`, `558-multi-turn-small-local-quiet`, `558-urgent-unversioned-setup-offer`, and `558-urgent-current-setup-quiet`) to `verification/recipes/figure-out.md`.

## Alternatives Considered
- **Add defensive prose to `figure-out/SKILL.md` or `figure-out/references/WITH_DOCS.md` without a reproducing baseline failure:** rejected — every line in `figure-out` pays permanent per-run prompt cost (`20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`, `NORTH_STAR.md` *Quality decides*), and all seven baseline and adversarial drives already passed on unmodified `figure-out`.
- **Close `#558` with only an issue comment and no committed regression fixtures:** rejected — leaves future `figure-out` prompt edits without runnable checks for these three multi-turn and setup-offer shapes.

## Consequences

### Positive
- Zero speculative prompt weight added to `figure-out` on every run.
- All three failure shapes and both stay-quiet controls have committed, runnable regression scaffolds and recipes ready to re-drive on future `figure-out` changes or weaker models.

### Negative
- The no-edit conclusion is bounded to single-model (`gemini-4-neon-xhigh`), `n = 1`, 2-turn synthetic drives with isolated-context delegation available; deeper conversations (3+ turns), weaker models, or hosts where no isolated context is available remain explicit overturn triggers.

## Enforced by
partly — `scripts/verify check` and `tests/test_verify.py` verify that the five committed `558-*` regression scaffolds and recipes in `verification/recipes/figure-out.md` stay valid and runnable; the multi-turn critique and setup-offer behaviors themselves stay judgment, checked on demand by those host-owned general-agent drives.

## Revisit when
A real multi-turn `figure-out` session or regression drive (at 3+ turns, on another or weaker model, or on a host where no isolated context is available) reproduces parent-framing lock-in, silent skipping of cold critique after a gradual architectural steer, or a missed urgent unversioned-repo setup offer (read in `doodledood/manifest-dev` GitHub Issues and committed drive records in `verification/recipes/figure-out.md`).

## Source
- Issue: #558
- Related: 20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45, 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40, 20261013-set-up-projects-receive-updates-through-a-version-marker, 20261116-figure-out-presses-on-need-by-what-rests-on-it, 20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key, 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence
