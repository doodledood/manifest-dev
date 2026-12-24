# ADR: Match decision rule to payoff shape and tighten figure-out assumption and framing checks (surfaces v50)

## Status
Accepted

## Area
Project context

## Decided by
The user, for the scope and content rulings: (1) adding one balancing strategy starter principle (**Match the decision rule to the payoff shape.**) to `starter-principles/strategy.md`; (2) tightening `figure-out/SKILL.md` (provisional opening-menu framing and auditing assumptions inside the agent's own recommendation or validation test against cheap live ground truth with explicit epistemic standing) and `figure-out/tasks/DECISION.md` (*Decision rule* payoff-shape check); (3) not adding a standalone `/first-principles` skill; and (4) rolling surfaces `v50` out across downstream repositories after this release merges. An agent under the user's explicit `/auto` execution delegation, with no review, for the exact yield and prompt wording, `v49 → v50` release ceremony (`CHANGES.md`, `changes/v50.md`, `upgrades/v49-to-current.md`, `NORTH_STAR_FORMAT.md`, plugin version `15.66.0`, packaging sync, eval scaffold moves), pinning property tests, paired behavior drives, and updating this repository's own project surfaces to `v50`.

## Context
Strategic investigations revealed three recurring failure modes that existing principles and `figure-out` prose did not close cleanly:

1. **Median-base-rate bias on bounded right-tailed bets.** `starter-principles/strategy.md` carries **Anchor projections to outside base rates.** and **Rule out ruin before weighing upside.**, which protect against wishful forecasts and ruinous bets. Without a balancing principle for payoff shape, sessions applied median base rates to dismiss cheap, bounded, zero-ruin bets whose upside is right-tailed (where expected value and least regret, not the median outcome, govern).
2. **Locking onto the agent's own opening menu.** `figure-out/SKILL.md` instructs runs not to re-litigate constraints the user has established. When the user selected an option from the agent's own early multiple-choice framing, later turns treated that menu choice as a hard constraint rather than a provisional starting point to re-frame once evidence or payoff shape clarified.
3. **Unchecked assumptions inside the agent's own recommendation and stale local docs.** Even with `figure-out/SKILL.md`'s joint assumptions-and-principles critique, assumptions hidden inside the agent's own proposed next step or validation bar — and live runtime/external facts summarized in older local docs — slipped through without cheap live verification or explicit standing (`stands`, `narrows`, `stays unverified`, or `breaks`).

This sits inside `NORTH_STAR.md`'s *Purpose*: keeping strategic inquiry honest and avoiding avoidable reopenings without adding a separate standalone workflow skill.

## Decision
Ship `surfaces v50` (`manifest-dev` `15.66.0`) with three targeted prompt changes, release ceremony, tests, and drives:

- **`starter-principles/strategy.md`:** add **Match the decision rule to the payoff shape.** beside **Anchor projections to outside base rates.**, checking whether an uncertain bet's payoff is symmetric or right-tailed (bounded, non-ruinous downside with asymmetric upside) and weighing bounded zero-ruin swings by expected value and least regret rather than median outcome, yielding when the downside carries ruin, high irreversible cost, or permanent ownership drag.
- **`figure-out/SKILL.md`:**
  - Under constraint classification (*What holds throughout*), distinguish an option picked from the agent's own opening framing as a provisional starting point rather than an established constraint, surfacing a re-frame when later evidence or a cleaner payoff shape opens a better frame.
  - Under the pre-read assumption critique, include assumptions inside the agent's own proposed recommendation or validation test, verify cheap live ground truth for external, runtime, or document claims instead of trusting prior docs or summaries at face value (treating doc claims about live state as unverified premises), and in the critique classify each load-bearing assumption as standing, narrowed, unverified, or broken — dropping broken premises before naming the read, recording the breakdown in the log when kept, and surfacing in the read only surviving unverified or narrowed assumptions plus any broken premise the user's framing relied on without repeating verified facts.
- **`figure-out/tasks/DECISION.md`:** tighten *Decision rule* in place to check symmetric/recurring versus right-tailed payoff shape before applying median base rates, pairing bounded zero-ruin asymmetric swings with expected value and least regret.
- **Release ceremony, tests, and own surfaces:** add `changes/v50.md` with emitted digest, append `v50` to `CHANGES.md`, advance `NORTH_STAR_FORMAT.md` to `v50`, add `upgrades/v49-to-current.md` (covering shared projects and `--user` `personal-strategy-principles` with zero repository writes), bump `manifest-dev` to `15.66.0` across all manifests and sync `dist/codex`, move the seven current-setup eval scaffolds to `v50`, replace `53-update-offer-from-v48` with `53-update-offer-from-v49` (Shelfnote at `v49` with `Fixing a fault` and `strategy-principles`), update `evals/README.md` and `evals/define/README.md`, add pinning tests in `tests/test_principles_skills.py`, add pre-registered drives in `verification/recipes/{setup-project,figure-out}.md`, and advance this repository's `CLAUDE.md` and `.claude/skills/strategy-principles/SKILL.md` to `v50`.

## Alternatives Considered
- **Create a standalone `/first-principles` skill:** rejected — duplicates `figure-out`'s crux, constraint-classification, and pre-read critique spine, splitting attention across two overlapping entrypoints instead of fixing the shared spine and strategy starter set.
- **Fold the full payoff-shape principle into `Anchor projections to outside base rates.`:** rejected — stacking two distinct rules (preventing inside-view optimism versus choosing expected value/least regret on right-tailed bets) with different triggers and yields violates single-concern principle design (`prompt-principles`: **Keep each rule to one concern and one clean yield.**).
- **Mandate a fixed 4-column assumption table on every `figure-out` read:** rejected — adds boilerplate to routine reads and conflicts with `prompt-principles` (**Name what to weigh, not brittle stand-ins.**); stating explicit standing inside the existing bounded pre-read check keeps routine calls exempt.

## Consequences

### Positive
- Strategy reviews and `figure-out` investigations carry an explicit counterweight to median-only dismissal of cheap right-tailed bets while keeping ruin and ownership-drag guards intact.
- `figure-out` checks live ground truth against stale docs, audits its own recommended next step, and escapes menu-induced framing lock-in without adding a new skill or burdening small local calls.

### Negative
- Projects at `v49` keeping a strategy principles skill receive one targeted `v50` offer.
- `figure-out/SKILL.md` grows by two sentences (~85 words) inside existing bullets.

## Enforced by
partly — `tests/test_principles_skills.py::test_v50_payoff_shape_starter_and_figure_out_tightenings_are_pinned`, `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`, `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`, `tests/test_adr_index.py::test_adr_index_equals_a_rebuild_from_the_records`, and `scripts/sync_dist.py --check` pin the starter line, `v50` digest, `v49-to-current.md` markers, `figure-out` clauses across source and `dist/codex`, and ADR index parity. Behavioral catch, stay-quiet, and `v49 → v50` update filtering stay judgment, checked by pre-registered host-owned drives in `verification/recipes/{setup-project,figure-out}.md`.

## Revisit when
Paired drives or real sessions repeatedly use **Match the decision rule to the payoff shape.** to justify ruinous or high-drag bets, or `figure-out` still accepts stale local docs or its own unexamined recommendation assumptions without checking live ground truth (read in `doodledood/manifest-dev` GitHub Issues and drive records in `verification/recipes/{setup-project,figure-out}.md`).

## Source
- Amends: 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42, 20261019-figure-out-probes-decisions-and-plans-under-uncertain-futures, 20261221-figure-out-attacks-unspoken-assumptions-and-records-operating-bounds
- Session: owner rulings on payoff-shape strategy principle and `figure-out` assumption/framing tightenings, 2026-12-24.
- Related: 20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46, 20261224-setup-offers-the-step-before-a-fix-for-the-file-every-session-reads-surfaces-v49
