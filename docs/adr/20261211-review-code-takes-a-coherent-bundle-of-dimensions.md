# ADR: review-code takes a coherent bundle of dimensions in one invocation

## Status
Superseded by 20261211-review-prompts-state-outcomes-and-the-model-chooses-how

## Area
Code review

## Decided by
The user, for letting one `review-code` invocation take several dimensions and for trimming the
sibling routing text (their ruling in issue #492). An agent in an unattended run, with no review,
under that delegation, for the defaults: how bundles are sized, how a bundle reports, and which
routing lines stay.

## Context
`review-code` loaded exactly one dimension reference per invocation, and its body told each
reviewer to "examine every file against every category the loaded reference lists — do not cut
corners or skip areas". A Manifest's coding gates name eleven base dimensions and up to three
conditional ones, so a run that follows those instructions literally reads the same change in
eleven to seventeen review contexts (#492).
Issue #492 reports runs that reviewed comparable changes in two to four grouped passes and still
caught their High defects. `20261024-pr-review-chooses-its-internal-contexts` already lets PR review
place related inspections in one context while each keeps its own result.

Each reference also carried a list routing a dozen concerns to sibling dimensions. Loaded together
in a bundle, those lists repeat one another, and a line saying a concern belongs to a dimension that
sits in the same bundle invites the reviewer to drop the concern.

## Decision
One invocation takes one dimension or a coherent bundle of them. The caller sizes bundles to the
diff: on a small change, one bundle of the defect-finding dimensions and one of the advisory ones;
on a large or complex change, up to two of each. The reviewer loads the reference of each dimension
given and judges each finding by the reference of the dimension that owns it. A finding two given
dimensions own is written once and counted in each. Every dimension given gets its own result, "no
findings" included, and its own verdict under a requested gate. Invocations that run in separate
contexts stay independent until the caller pools their findings. A single-dimension invocation
works as before.

The thoroughness sentence is removed. In the dimension references, a line that only points a
concern at a sibling is removed. A line that says where a dimension stops is kept: a boundary with a
close neighbour, a concern no dimension owns, the repair-adequacy boundary that
`20260926-defect-remediation-requires-justified-prevention` sets, and the pointer to project
principles. `define/tasks/CODING.md` asks for grouped passes.

## Alternatives Considered
- **Keep one dimension per invocation**: a separate reading per standard, but a full read of the
  change per dimension on every gate, which is the cost #492 targets.
- **One invocation with every dimension**: the fewest contexts, but one reader holding thirteen
  references on a large diff is the dilution #492 warns about.
- **Bundle without trimming the routing lists**: leaves the references alone, but loads routing text
  that contradicts the bundle into every pass.

## Consequences

### Positive
- A Manifest's coding gates cost a few review passes, not one per dimension.
- Every dimension still reports its own result, so per-gate verdicts and the Ratchet work as before.

### Negative
- A bundle shares one reader's attention across several standards. The paired drives in
  `verification/recipes/review-code.md` → *Evaluation design (grouped dimensions)* check that
  planted High and Medium defects are still caught, on one pair of fixtures and one model.
- A single-dimension invocation no longer carries a routing list. Its reviewer relies on the
  dimension's own scope and the skill's rule to stay inside the given dimensions.
- A bundle saves tokens and takes longer than any one of its dimensions alone. On the drives in
  that recipe, a bundle took 268 to 323 seconds against at most 162 for one dimension, so where a
  host runs one reviewer per dimension side by side, grouped passes trade wall time for tokens.

## Enforced by
partly — `tests/test_review_convergence.py::test_review_code_takes_a_bundle_and_reports_each_dimension`
pins bundle input, a result and verdict for every dimension given, independent invocations, the
removed thoroughness sentence, and grouped passes in `define/tasks/CODING.md`, in the source and
the Codex copy. Whether a bundle catches what single passes catch stays judgment, measured by the
review-code recipe's bundle scenarios.

## Source
- Issue #492, Cut 1.
- Extends 20261024-pr-review-chooses-its-internal-contexts
- Related: 20260926-defect-remediation-requires-justified-prevention
