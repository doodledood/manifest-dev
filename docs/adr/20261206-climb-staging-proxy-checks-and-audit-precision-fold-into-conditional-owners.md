# ADR: Climb staging, pre-run proxy checks, rubric boundary cases, and audit precision fold into existing conditional owners

## Status
Accepted

## Area
Task guidance

## Decided by
The user, for folding all five scoped gap themes into existing conditional owners without adding new skills. An agent in an unattended run, with no review, for keeping Taste entries case-free with bounded boundary cases in `prompt-engineering`, exact conditional wording across task files and references, and eval/drive fixtures under the user's `/auto` execution assignment.

## Context
Existing conditional task files and audit skills already cover paired guard metrics, held-out tuning sets, interaction error-proofing (`v22`), and intended-experience design audits (`v28`). Four conditional guidance gaps remained across measurement, iterative climbs, planning/standing-rule offers, product experiments, and live/design audits:

1. **Evaluation and climb staging:** `MEASURE.md` did not isolate frozen measures/tests/inputs from candidate write access or pair noise floor with sample power; `HILLCLIMB.md` lacked explicit guidance for scoring multi-step structural rewrites once coherent, starting from a distinct base on plateau, routing human-caught judge misses into held-out checks outside the proposer's reach, and probing for intermediate spend/round checkpoints on long budgets; `PROMPTING.md` did not test always-loaded context or generated overviews against a with-versus-without cost comparison; and `prompt-engineering` did not pair failure normalization with a valid stop/abstain exit for check-gated tasks.
2. **Pre-run qualitative proxies, standing-rule fidelity, and slippery rubrics:** `figure-out/SKILL.md` and `define/SKILL.md` surfaced numeric bounds for user veto while allowing casually stated non-numeric method or resemblance stand-ins to lock hard; Taste and principles-skill offer surfaces omitted the person's exact quoted words beside generalized drafts; and `prompt-engineering` lacked guidance on small bounded boundary-case sets for high-ambiguity classifiers/rubrics (distinct from generative/climb judges).
3. **Product experiment power and feature-cutting discipline:** `figure-out/tasks/PRODUCT.md` kill-bar probes did not check sample power (or direct observation when underpowered), and low-use feature assessments did not check per-segment core use and discoverability before declaring a feature unneeded.
4. **Live-audit and screen-research precision:** `audit-customer-friction` missed self-blamed slip telemetry (zero-result searches, rapid clear-and-retype, immediate undos, repeated taps/submissions); `audit-customer-anxiety` lacked episode-anchored conflict reconciliation between customer words and telemetry; and `review-design` / `guided-flows.md` missed intended-audience surface-only comprehension checks, headless/mobile unverified limits, ambiguous normalized input read-back, distinct empty/failure causes with one-click recovery, narrow-viewport update visibility, touch-at-rest signifiers, active/inert sibling distinction and false proximity, unambiguous toggles, genuinely erasable undo, in-flight double-submit guards, postcompletion wrap-up timing, and filter persistence across back/tab discard.

## Decision
Fold every correction into its existing conditional skill, task file, or reference without adding a new skill, mode, or Taste case line:

- **Measurement, climb, product, and prompting task files (`figure-out/tasks/`, `define/tasks/`, `.claude/skills/mirror-pairs/SKILL.md`):**
  - `MEASURE.md` pair: isolate frozen measure, tests, and inputs from candidate write reach; pair noise floor with sample power so underpowered flat reads stay inconclusive.
  - `HILLCLIMB.md` pair: route human-caught judge misses into a held-out check outside the proposer's reach; score multi-step structural moves once coherent and start from a distinct base on plateau (`define/tasks/HILLCLIMB.md` preserves outcome-only wording per `20261107-climb-guidance-states-outcomes-and-rulings-not-steps` and preserves `"An AI judge is shown no example version to imitate"` per `20261106-an-ai-judge-decides-between-two-versions-and-each-climb-proves-its-own`); `figure-out/tasks/HILLCLIMB.md` adds the conditional long-budget checkpoint probe.
  - `figure-out/tasks/PRODUCT.md`: add sample-power / direct-observation check on kill bars (*Falsifiable prediction and kill bar*) and per-segment core use + discoverability check before declaring a low-use feature unneeded (*Observed choice*).
  - `figure-out/tasks/PROMPTING.md`: add with-versus-without cost comparison for always-loaded context, new skills, or generated overviews (*How it gets checked*).
- **Pre-run proxies, exact-word quoting, and rubric boundary cases:**
  - `figure-out/SKILL.md` distinguishes qualitative stand-ins (resemblance rules) from desired results; `define/SKILL.md` surfaces hard non-numeric method/resemblance constraints beside numeric bounds in the pre-execution digest for user veto.
  - `figure-out/references/TASTE.md`, `define/references/TASTE_ON_REVERSAL.md`, `do/SKILL.md` (with `done/SKILL.md` and `escalate/SKILL.md` carry-through), `setup-project/references/MINING.md`, and `setup-project/references/PRINCIPLES_SKILLS.md` (*Writing, growing and pruning*) quote the person's exact words (where stated) beside drafted generalized lines while keeping Taste entries case-free per `20261102-taste-entry-form-is-chosen-by-a-test`.
  - `prompt-engineering/SKILL.md` adds a valid stop/abstain path for check-gated tasks and bounded judged boundary cases for slippery rubrics/classifiers, explicitly carving out generative and hill-climb judges.
- **Audit and screen-research references:**
  - `audit-customer-friction/SKILL.md` adds self-blamed slip telemetry; `audit-customer-anxiety/SKILL.md` adds episode-anchored conflict reconciliation.
  - `review-design/SKILL.md` checks what the rendered surface alone communicates to its intended audience without filling in repo/internal gaps unless that audience brings them; `review-design/references/{floors,experience}.md` and `design/references/artifacts/guided-flows.md` carry the scoped screen-research checks.

## Alternatives Considered
- **Reopen `20261102-taste-entry-form-is-chosen-by-a-test` to add case lines to general Taste entries or add example versions to `HILLCLIMB.md` judges:** rejected because always-loaded Taste bulk pays per-run context cost without demonstrated uplift and `20261106-an-ai-judge-decides-between-two-versions-and-each-climb-proves-its-own` pins no example versions on climb judges.
- **Add a compulsory mid-climb outside-check gate to `define/tasks/HILLCLIMB.md`:** rejected without evidence that the existing two-flat-round stop rule fails to cap runaways (`NORTH_STAR.md`'s *Quality decides*); kept as a conditional `figure-out` probe for long budgets.
- **Ship a separate screen-research or eval-integrity skill:** rejected because existing conditional owners (`review-design`, `guided-flows`, `MEASURE.md`, `HILLCLIMB.md`, `PRODUCT.md`, `audit-customer-*`) already load for those exact shapes of work.

## Consequences

### Positive
- Conditional skills and task references check and probe for underpowered kill bars, qualitative proxy lock-in, half-built structural climb rejections, self-blamed slip telemetry, and screen-usability traps while keeping default prompt weight small.

### Negative
- Touched prompt and reference files gain targeted sentences each; historical `figure-out` and `define` eval suite numbers remain stale until a future suite run.

## Enforced by
partly — `tests/test_hillclimb.py::test_the_judge_is_proven_sees_no_examples_and_ships_no_reference` pins the no-example climb-judge invariant; `tests/test_figure_out_coverage.py::test_every_figure_out_unit_has_a_coverage_row` keeps `evals/README.md`'s Coverage table aligned with `figure-out` probes; `tests/test_skill_frontmatter.py` and `tests/test_dist_skill_references.py::test_codex_copy_matches_source` hold host neutrality and packaging sync; behavioral adherence is checked on demand via host-owned general-agent drives in `verification/recipes/{figure-out,define,do,prompt-engineering,audit-customer-friction,audit-customer-anxiety,review-design}.md` (recorded in `claude-plugins/manifest-dev/evals/README.md`), while judgment of prompt and audit substance remains judgment.

## Revisit when
Stay-quiet behavior drives show false-positive firing from any added probe or check (read in `verification/evidence/{figure-out,define,prompt-engineering,audit-customer-friction,audit-customer-anxiety,review-design}/`), or a full eval suite run shows net negative Δ on any touched case (read in `claude-plugins/manifest-dev/evals/README.md`).

## Source
- Related: See also [20261102-taste-entry-form-is-chosen-by-a-test](20261102-taste-entry-form-is-chosen-by-a-test.md), [20261106-an-ai-judge-decides-between-two-versions-and-each-climb-proves-its-own](20261106-an-ai-judge-decides-between-two-versions-and-each-climb-proves-its-own.md), [20261107-climb-guidance-states-outcomes-and-rulings-not-steps](20261107-climb-guidance-states-outcomes-and-rulings-not-steps.md), [20261126-climb-proposals-target-highest-value-gap-and-switch-approach-on-stall](20261126-climb-proposals-target-highest-value-gap-and-switch-approach-on-stall.md), [20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills](20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills.md), [20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31](20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31.md), and [20261206-independent-first-looks-pool-without-a-second-adjudicator](20261206-independent-first-looks-pool-without-a-second-adjudicator.md).
