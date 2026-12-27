# ADR: Four-layer acyclic skill call graph

## Status
Accepted

## Area
Prompt architecture

## Decided by
The user, for enforcing a strict four-layer acyclic call graph across `manifest-dev` and `manifest-dev-tools` (`Thin wrappers` → `Orchestrators` → `Leaf judges & sensors` → `Pure standards`) so stateless leaf judges and sensors never invoke `figure-out` or `auto`. An agent in an unattended run, with no review, for the automated property lock covering all six leaf judges and sensors.

## Context
As the plugin marketplace grew across `manifest-dev` and `manifest-dev-tools`, skills accumulated overlapping orchestration duties: review skills began carrying caller-workflow awareness, and discussion of simplifying code reviews raised whether a review skill could wrap `figure-out` or `auto` internally. Allowing a leaf inspection skill to invoke an orchestrator creates cycles (`define` / `do` / `auto` → `review-*` → `figure-out` / `auto`), leaks caller workflow state into stateless judges, and violates `architecture-principles` (*Keep inspection skills blind to caller workflows* and *Keep entry points thin wrappers*).

## Decision
Organize shipped skills across `manifest-dev` and `manifest-dev-tools` into four strict downward-only layers with no upward calls:

1. **Layer 1 — Thin wrappers (`audit-*`, `hillclimb`, `babysit-pr`, `run-ticket`, `auto`):** Thin entry points that wire a goal, target, or task domain into Layer 2 without duplicating orchestration or review loops.
2. **Layer 2 — Orchestrators (`figure-out` | `define` + thin `/do`, `orchestrate`):** Stateful inquiry, contract authoring, and autonomous execution loops that coordinate Layer 3 inspections and consult Layer 4 standards.
3. **Layer 3 — Stateless leaf judges & sensors (`review-code`, `review-design`, `review-writing`, `review-prompt`, `check-pr`, `poll-slack`):** Read-only evaluators and state readers that classify evidence against a standard and return structured findings without invoking `figure-out`, `define`, `do`, `auto`, or other orchestrators.
4. **Layer 4 — Pure standards (`*-principles`, `starter-principles/`, `design`, `prompt-engineering`, saved feature specs):** Reusable domain principles, craft guidance, and lasting feature specifications consulted by any upper layer without owning workflow state.

## Alternatives Considered
- **Let `review-code` wrap `figure-out` or `auto` internally:** Rejected — creates a cycle whenever `do` or `auto` invokes `review-code`, breaks standalone `npx skills add` usability, and forces leaf judges to know caller workflow modes.
- **Collapse Layer 1 wrappers directly into Layer 2 orchestrators:** Rejected — mixes domain-specific entry defaults (such as PR tending in `babysit-pr` or state-machine discovery in `audit-state-machines`) into always-loaded orchestrator prompts, violating `prompt-principles` (*Disclose mode bulk progressively*).

## Consequences

### Positive
- Eliminates upward call cycles across `manifest-dev` and `manifest-dev-tools`.
- Keeps every leaf judge and sensor stateless, standalone, and reusable outside `manifest-dev`'s full workflow.
- Clarifies where new capabilities belong: a reusable read-only check lands in Layer 3; a domain entry flow lands in Layer 1 wrapping Layer 2.

### Negative
- Any workflow that needs interactive follow-up or multi-step repair after an inspection (such as `audit-state-machines`) must stay a Layer 1 wrapper calling Layer 2 rather than living inside a Layer 3 judge.

## Enforced by
partly — `tests/test_slim_manifest_and_standing_ledger.py::test_review_code_is_standalone_three_files_and_four_layer_leaf_judges_stay_acyclic` locks that none of the six Layer 3 leaf judges and sensors (`review-code`, `review-design`, `review-writing`, `review-prompt`, `check-pr`, `poll-slack`) invokes `figure-out` or `auto` across source and Codex copies; adherence to Layer 1 thin-wrapper discipline across the remaining skills stays judgment.

## Revisit when
A Layer 3 judge requires interactive multi-turn orchestration that cannot cleanly be supplied by a Layer 1 wrapper invoking Layer 2, read in skill design reviews or follow-up issues in `doodledood/manifest-dev`.

## Source
- Related: 20261227-single-contract-manifests-and-thin-do
- Related: 20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test
- Related: 20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52
- Related: 20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines
- Related: 20261211-review-prompts-state-outcomes-and-the-model-chooses-how
