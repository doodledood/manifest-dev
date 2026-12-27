# ADR: Pull request descriptions place debt left, run friction, and blockers near the bottom

## Status
Accepted; amended by 20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger: moves PR description bottom-placement rules from `define/tasks/PR_LIFECYCLE.md` into `do/references/PR_SHIPPING.md` while keeping `HARVEST.md`, `run-ticket`, and `manifest-dev-help` unchanged; amended by 20261227-single-contract-manifests-thin-do-and-four-layer-skill-boundaries: restores bottom-placement clauses inside Shape A's self-contained PR Proof gate in `define/tasks/PR_LIFECYCLE.md` (retiring `do/references/PR_SHIPPING.md`)

## Area
PR lifecycle

## Decided by
The user

## Context
`define/tasks/PR_LIFECYCLE.md` previously included *"and the debt left"* inside the one-minute top of pull request descriptions (ahead of the before-and-after example and the proof), while `do/references/HARVEST.md` and `run-ticket/SKILL.md` stated no section order. As a result, agents opened pull requests with run friction, blockers encountered, and debt left near the top — forcing human reviewers to read past process noise before understanding what changed, how it behaves before and after, how it was shown working, and what decisions were made.

This sits inside `NORTH_STAR.md`'s Purpose: pull requests should let a reviewer assess and trust a change in about a minute, keeping learning and follow-up telemetry available without burying the change itself.

## Decision
- Order pull request descriptions strictly by reviewer importance across every skill that shapes them (`define/tasks/PR_LIFECYCLE.md`, `do/references/HARVEST.md`, and `run-ticket/SKILL.md`) and sweep user-facing descriptions (`manifest-dev-help/SKILL.md`, `README.md`, `claude-plugins/manifest-dev/README.md`, and `site/index.html`) in the same change:
  1. **Top (~1 minute):** what changed and why, how the change was shown working, and the decisions made (with any reopened decision record first and the user's calls next), with long lists folded into collapsed sections below.
  2. **Right under the top:** the short before-and-after example and proof (runs, outputs, attached/linked media).
  3. **Near the bottom — after what changed, the before-and-after, the proof, and the decisions:** `"Debt left"`, any run friction or blockers encountered, pre-existing issues fixed on the way (each its own commit), and any test removed as useless or tautological (with why).
- Keep the `"Debt left"` section intact in every pull request so later runners (`orchestrate`, `figure-out` recall) and post-hoc learning still have the durable record on GitHub.

## Alternatives Considered
- **Drop `"Debt left"`, run friction, and blockers from pull request descriptions entirely:** Rejected because execution logs stay local on the machine that ran, so downstream runners and later learning depend on the pull request carrying those items in durable form.
- **Keep `"Debt left"` in the top summary and fold only friction/blockers below:** Rejected because reviewers inspecting a pull request still want what changed, its before-and-after, its proof, and its decisions first; debt left is follow-up work for later.

## Consequences

### Positive
- Human reviewers see what changed, before-and-after impact, proof, and decisions immediately at the top of every pull request.
- `"Debt left"`, run friction, blockers, incidental fixes, and removed tests remain preserved near the bottom for automated pickup and retrospective learning.

### Negative
- Reviewers specifically scanning for unresolved debt or run friction scroll to the bottom of the description rather than reading the opening paragraph.

### Evidence and its limits
- Deterministic structural locks (`tests/test_pr_lifecycle_proof_gate.py`, observed failing before the edits and passing after) pin the one-minute top without debt left and the bottom-placement clauses across `PR_LIFECYCLE.md`, `HARVEST.md`, `run-ticket/SKILL.md`, and `manifest-dev-help/SKILL.md`, and `tests/test_manifest_dev_help_skill.py` confirms ASD-STE100 sentence/paragraph limits.
- **No scratch behavior drive ran for this change (`prompt-principles` yield):** no `scripts/verify drive` scenario in the repository exercises live GitHub pull request creation or PR-body editing (`define`, `do`, and `run-ticket` PR-body creation depend on live GitHub PR state outside isolated scratch repos). Behavioral compliance therefore rests on the structural locks above plus live PR inspection on the implementing pull request itself rather than a scratch drive.

## Enforced by
partly — `tests/test_pr_lifecycle_proof_gate.py::test_proof_gate_keeps_each_recorded_clause` and `tests/test_pr_lifecycle_proof_gate.py::test_pr_descriptions_place_debt_friction_and_blockers_near_the_bottom` verify that `do/references/PR_SHIPPING.md` removes debt left from the one-minute top and that `PR_SHIPPING.md`, `HARVEST.md`, `run-ticket/SKILL.md`, and `manifest-dev-help/SKILL.md` bind debt left and run friction or blockers to bottom placement; whether live pull request descriptions opened by runs follow this ordering stays judgment.

## Revisit when
Reviewers report missing critical caveats or unresolved blockers because they were placed too low, or downstream `orchestrate` / `figure-out` debt readers miss `"Debt left"` sections positioned at the bottom of long pull request descriptions — observed in pull request reviews or follow-up issues in `doodledood/manifest-dev`.

## Source
- Related: Amends [20261018-every-pull-request-shows-the-change-working](20261018-every-pull-request-shows-the-change-working.md); see also [20261107-a-pull-request-shows-one-example-before-and-after](20261107-a-pull-request-shows-one-example-before-and-after.md) and [20261013-debt-is-paid-on-the-path-of-work](20261013-debt-is-paid-on-the-path-of-work.md).
