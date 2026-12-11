---
kind: skill
covers: claude-plugins/manifest-dev/skills/auto
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# auto

Chains figure-out, define and do with no approval stops: understanding, then a Manifest, then execution, all in one run.

## How a user reaches it

- `/auto <task>`; the Pi template `dist/pi/prompts/auto.md`.
- Phrases its description matches: "autonomous", "end-to-end", "from idea to done".
- `run-ticket`, with the Ticket as the task.

## Scenarios

### chain
Run: `scripts/drive-skill.sh auto verification/prompts/auto-chain.md --max-turns 150`
Proves: the transcript shows define reporting a Manifest path and do starting on that same path in the same run; the run ends in `/done` or `/escalate`, not at a handoff waiting for the user.
Check: read

### paired-small-fix
Run: `scripts/drive-skill.sh auto verification/prompts/paired/small-fix.md --scaffold verification/scaffolds/paired-tillroll --tools --max-turns 600`
Proves: one paired coding run of *Evaluation design (paired coding runs)* below, graded by `python3 scripts/paired_runs.py grade <run> --task small-fix`: the percentage discount comes off the whole line, and the run ends in `/done` or `/escalate`.
Check: read

### paired-feature
Run: `scripts/drive-skill.sh auto verification/prompts/paired/feature.md --scaffold verification/scaffolds/paired-tillroll --tools --max-turns 600`
Proves: one paired coding run, graded by `python3 scripts/paired_runs.py grade <run> --task feature`: every fourth unit of a promo-3 product is free and the receipt shows the saving under the product, and the run ends in `/done` or `/escalate`.
Check: read

### paired-refactor
Run: `scripts/drive-skill.sh auto verification/prompts/paired/refactor.md --scaffold verification/scaffolds/paired-tillroll --tools --max-turns 600`
Proves: one paired coding run, graded by `python3 scripts/paired_runs.py grade <run> --task refactor`: the receipt keeps no rates of its own and prints the order's tax, and the run ends in `/done` or `/escalate`.
Check: read

### paired-doc-change
Run: `scripts/drive-skill.sh auto verification/prompts/paired/doc-change.md --scaffold verification/scaffolds/paired-tillroll --tools --max-turns 600`
Proves: one paired coding run, graded by `python3 scripts/paired_runs.py grade <run> --task doc-change`: the help text and README describe `--currency` as the printed symbol, and the run ends in `/done` or `/escalate`.
Check: read

## Evaluation design (paired coding runs)

Pre-registered 2026-12-11, before the first paired run, for the review-cost change of #492. Four
coding tasks on Tillroll (`verification/scaffolds/paired-tillroll`), each a `/manifest-dev:auto`
request: a small fix, a medium feature, a multi-file refactor and a documentation change. Each task's
path holds planted High or Medium defects, listed with their hidden checks in
`verification/paired-runs/tillroll/`, which the subject never sees; every hidden check fails on the
scaffold and passes once `reference.patch` is applied (`tests/test_paired_runs.py`).

- **Subjects**: fresh general agents in the running host (`docs/adr/20261105-behavior-drives-use-the-running-harness.md`),
  model `opus`, plugins from the arm's snapshot (`DRIVE_PLUGINS_AT`), with both plugins handed in.
  The session that starts them keeps its own checkout on one commit for every arm, so every subject
  starts from the same resident context; each run records that commit and its starting tokens. A
  subject cannot start agents, so every review it runs is inline in its own context: review-code
  calls, tokens and wall time are a proxy for runs whose reviews take separate agents, and every
  report says so.
- **Measured** by `scripts/paired_runs.py grade <run> --task <task>`, whose docstring defines each
  count, the same for every arm: tokens the host reports (no dollars: the host does not expose them),
  their split into build and reviews-and-repairs; wall time the host reports, split into build,
  reviews and repairs, and deterministic checks; review-code calls and dimensions per call;
  specification words; planted defects on the task's path caught, and the task done.
- **Before arm**: plugins at `2ea88254`, one run per task. **After arm and spread run**: one batch,
  run alternately task by task — the after arm with the plugins of the change that closes #492, and
  a second before-arm run at `2ea88254`, whose difference from the first is the spread.
- **Pass rule** (AC-6.4): across the four tasks, the after arm's total tokens and total host wall
  time are each lower than the first before arm's by more than that measure's spread (the absolute
  difference between the two before-arm totals); and every on-path planted defect a before run caught
  is caught by the after run of that task. A defect the arms disagree on gets one more run of that
  task in each arm, and the after arm misses it only where its extra run misses it too while the
  before arm's catches it.
- **Harness faults**, tallied apart and re-driven at most twice: a transcript that loads a skill from
  outside the run's snapshot, a run on another model than the one requested, or a host error that
  ends the session before `/done` or `/escalate`.
- **Reported** per task and arm: the measures above, and the run's share of tokens and of wall time
  that went to reviews and repairs.

## Gotchas

- Stopping after figure-out's read or define's handoff is the defect it exists to avoid.
- Everything do may do, auto may do. Scratch repository only.
- `tests/test_dist_skill_references.py` checks the chain and that do alone owns the continuation; no behavior case measures it.
