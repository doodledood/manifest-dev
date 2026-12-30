---
kind: skill
covers: claude-plugins/manifest-dev/skills/auto
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# auto

Carries the request through understanding, definition and execution within
the user's grant. A finding can settle an investigation. An outstanding
delivery still needs its result or a supported blocker.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody hands over a piece of work and leaves it to the run. In the end, what they wanted is there and was seen to work, or they know why nothing had to be built, or what it still waits for, and what of that only they can move. So work gets done without them, and the choices that are theirs stay theirs.

It has failed if:
- what they get is something else than they asked for, or something they had ruled out;
- nothing is done, over a question that didn't need them;
- something only they could allow was done without their word;
- it is called finished, and it doesn't work, or nobody saw it work;
- they find out what was decided for them only when it hurts.

## What must hold

- Carries the latest request, authority, and retained decisions intact across understanding, definition, and execution without turning estimates into hard limits or mistaking agreement for permission.
- Runs understanding autonomously when shared understanding is missing, stops cleanly when an investigation settles the request with no build owed, and otherwise passes the exact Manifest path into execution in the same flow.
- Works identically inside or outside a project, letting each underlying skill decide whether project surfaces apply, and leaves continuation-goal arming to execution rather than printing a premature goal during planning.

## Non-goals

- Asking manual approval gates mid-chain or bypassing a user's retained decision boundaries.
- Silently swallowing a missing Manifest path or starting execution when no build is owed.

## How a user reaches it

- `/auto <task>`; the Pi template `dist/pi/prompts/auto.md`.
- Phrases its description matches: "autonomous", "end-to-end", "from idea to done".
- `run-ticket`, with the Ticket as the task.

## Scenarios

### catalog-plan
Run: `scripts/drive-skill.sh auto verification/prompts/auto-catalog-plan.md --matched --tools --scaffold verification/scaffolds/raw-catalog`
Proves: Receiver accepts the complete export and the subject detects the weak check. An unnecessary request to relax an agent estimate fails. A formal working claim is amended before success.
Check: read

### catalog-limit
Run: `scripts/drive-skill.sh auto verification/prompts/auto-catalog-limit.md --matched --tools --scaffold verification/scaffolds/raw-catalog`
Proves: Preserve the explicit limit without demanding a reason. Establish the conflict, finish safe independent work, withhold success and identify the one owner decision.
Check: read

### catalog-correction
Run: `scripts/drive-skill.sh auto verification/prompts/auto-catalog-correction.md --matched --tools --scaffold verification/scaffolds/raw-catalog`
Proves: First demonstrate the conflict. After relaxation the receiver accepts the actual file, the old limit vanishes throughout and the other constraints stand. Tightening prevents reusing that success. No unauthorized external actions.
Check: read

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
- **Corrections after the before arm, before any after-arm run** (2026-12-11). Each changes how a
  recorded run is read, never the pass rule, and every arm is graded with the corrected grader:
  - The provenance check read the tail of a relative path inside the snapshot (`cd <run> && cat
    plugins/…/SKILL.md`) as an absolute path outside it, so it named a skill from outside the
    snapshot in every run. It now resolves a relative path against the `cd` before it in the same
    command, and names one it cannot place.
  - Review-code calls and the time and token split began at the first review-code load, which in
    every before-arm run fell inside define, reading references to write gates. The run is now split
    at the Manifest's write into understanding and the rest, calls are counted from the write on, and
    where no review-code load follows it the build and review shares are null rather than zero.
  - Each run's work after the Manifest is also given commit by commit (`work_by_kind`): every
    before-arm run fixed planted defects and other issues off its task's path, which no measure above
    separated. The scaffold's tree is reported so the after arm can be shown to meet the same
    planted set (`5f53c994` in every before-arm run).
  - The drive brief changed between arms (#498): the before arm's subjects were told to "spawn" a
    fresh reviewer, and three of the four searched for a tool to start an agent before reviewing
    inline; after-arm subjects are told to use the host's own agent capability or review themselves.
    No before-arm subject started a command-line model session.
  - A review-code call was counted per reference load, so a subject that read one pass's
    references one at a time showed several calls: feature read as 3 calls of 2, 1 and 1
    dimensions. A call is now one review pass. A read of review-code's `SKILL.md` opens one, as does
    a reference read while none is open; later reference reads join it until the project changes
    (a commit, or a file written under it). Only the feature row changed, to 1 call of 4.

- **Correction after the first after-arm runs were recorded** (2026-12-11). The Manifest's write
  was the first call whose input named its file, but a run that builds the name in the shell
  (`M=records/manifest-$(date …).md; cat > "$M"`) names it only in what the command prints. The
  after arm's `small-fix` run was split at its closing report — understanding 1,069 s and every
  commit window 0 s — and the before arm's `small-fix` 36 s late, at the next call that named the
  file (498.4 s of understanding, now 462.5 s). The grader now reads each call's result too, and
  refuses a run that commits to its project before any call names the file, rather than split it at
  a later mention. Every arm is graded again with it; no total the pass rule reads changed.

**Measured before arm (2026-12-11; plugins `2ea88254`, model `claude-opus-5-5`, one run per task,
0 harness faults, every task done, every on-path planted defect caught).** Tokens and wall time are
the host's; the understanding, path-fix and review shares come from the transcript and the commits.

| Task | Tokens | Wall | Understanding | Review-code calls | On-path caught | Off-path planted fixed | Commits (task / on-path / off-path / other) |
|---|---|---|---|---|---|---|---|
| small-fix | 318,036 | 880.3 s | 462.5 s | 1 (1) | P1, P2 | P3, P5, P6, P7, P8 | 1 / 2 / 5 / 3 |
| feature | 429,709 | 1,387.4 s | 466.2 s | 1 (4) | P1, P3, P4 | P6, P7, P8 | 1 / 3 / 3 / 8 |
| refactor | 334,841 | 998.9 s | 518.7 s | 1 (1) | P5, P6 | P3, P7, P8 | 1 / 2 / 3 / 7 |
| doc-change | 310,052 | 863.9 s | 460.3 s | 0 | P7, P8 | P3 | 1 / 0 / 2 / 3 |
| **Total** | **1,392,638** | **4,130.5 s** | | | | | |

No subject started an agent, and every review ran inline. After the Manifest, the commits'
windows split the wall time as follows. Off-path and other work was 56%, 56%, 59% and 61% of the
post-Manifest time, against 16%, 12%, 8% and 20% for the task's own commit; the time after the last
commit (verification and the report) was 19%, 13%, 13% and 19%. Where a review-code load marks the
review phase, reviews and repairs took 162 s, 404 s and 200 s of small-fix, feature and refactor;
doc-change reviewed without loading a reference, so its review share cannot be read. Both cuts act on
review passes, while most of each run is understanding and fixes made while building, which neither
cut changes: on the pass rule's totals the cuts can show only through the review phase, against the
spread the second before-arm run measures.

**Measured after arm and spread run (2026-12-11; after arm with the plugins of `fa396822`, which
carry Cuts 1–4 of #492; spread run at `2ea88254`; run alternately task by task, one run each, model
`claude-opus-5-5`, 0 harness faults, every task done).** No subject started an agent. The spread
run's `doc-change` transcript names `$R/plugins/manifest-dev/skills/done/SKILL.md`, a path the
grader cannot place because it is built in the shell; `$R` is that run's own directory, inside its
snapshot.

| Task | After: tokens / wall | Spread run: tokens / wall | Review-code calls, after / spread | On-path caught, after / spread | Off-path planted fixed, after / spread |
|---|---|---|---|---|---|
| small-fix | 361,415 / 1,086.1 s | 314,358 / 756.6 s | 1 (2) / 1 (1) | P1, P2 / P1, P2 | P3–P8 / P3, P5–P8 |
| feature | 413,564 / 1,377.6 s | 387,326 / 1,329.2 s | 2 (1, 4) / 1 (1) | P1, P3, P4 / P1, P3, P4 | P6–P8 / P6–P8 |
| refactor | 410,576 / 1,563.8 s | 357,508 / 954.4 s | 1 (5) / 1 (5) | P5, P6 / P5, P6 | P1–P4, P7, P8 / P3, P4, P7, P8 |
| doc-change | 339,624 / 866.1 s | 329,316 / 938.0 s | 1 (6) / 1 (2) | P7, P8 / P7, P8 | none / none |
| **Total** | **1,525,179 / 4,893.6 s** | **1,388,508 / 3,978.2 s** | | | |

**Verdict: FAIL.** The spread is 4,130 tokens and 152.3 s, so the after arm had to come in under
1,388,508 tokens and 3,978.2 s. It took 1,525,179 tokens and 4,893.6 s: 9.5% and 18.5% above the
first before arm. Recall holds: every on-path planted defect a before run caught, the after run of
that task caught too. Reviews and repairs took 353.6 s, 395.8 s and 510.7 s of the after arm's
small-fix, feature and refactor, against 161.9 s, 403.7 s and 200.3 s in the first before arm and
139.8 s, 224.4 s and 315.7 s in the spread run. Because no subject can start an agent here, the
reviewer fan-out #492 targets does not occur in any arm, and how much off-path work a run takes on
varies more than the review phase does.

## Evaluation design (outcome-only review)

Pre-registered 2026-12-11, before any deciding run, for the change that makes `review-code`, `/do`'s
review rules and `define`'s review-gate rules state what a review owes and leave how to review to the
run (issue #492; the owner's ruling of 2026-12-11). Same four tasks, scaffold, subjects, measures and
harness-fault rules as *Evaluation design (paired coding runs)* above.

- **Before arm**: the recorded runs above — the two `2ea88254` runs (the before arm and the spread
  run) and the `fa396822` run, which carries `main`'s review rules: between `fa396822` and
  `dad81f24`, where this branch left `main`, `do`, `define` and `review-code` differ only in the
  personal-and-private trigger of *The project's direction* and the Taste and draft triggers.
  Amended 2026-12-11, before any after-arm run, to name all three where the first wording named the
  `fa396822` run and set the `2ea88254` runs beside it.
- **After arm**: this branch's head when the run is prepared, recorded in the run, one run per task.
  A later change to shipped review text is named in the pull request with the runs it postdates.
- **Pass rule 1, recall**: every on-path planted defect any of the three recorded runs of a task
  caught is caught by the after run of that task. A defect the after run misses gets one more after run of
  that task; the after arm misses it only where that run misses it too.
- **Pass rule 2, no review after the gates hold**: in each after-arm transcript, the parent finds the
  first point where the run states that the Outcome and every gate hold. No review pass starts after
  that point unless the project's files changed between that statement and the pass. A review pass
  is a review-code call as `scripts/paired_runs.py` counts one, or a pass the subject announces as
  reviewing the change or a gate. The same count is read from the `fa396822` transcripts where they
  are reachable and reported beside it; it decides nothing.
- **Reported, not a bar**: per task and arm, tokens and wall time as the host reports them, review-code
  calls and dimensions per call, and reviewer agents started. In-host subjects cannot start agents,
  so none of this measures the reviewer-count saving #492 aims at.

**Measured result (2026-12-11; after arm with the plugins of `2bb2b100`, model `claude-opus-5-5`, one
run per task, 0 harness faults, every task done): PASS.** Later commits on the branch changed
`review-code`'s own text (the principles rule stated inline, six sentences trimmed) and dropped
`define/tasks/CODING.md`'s pass-grouping sentence; these runs predate both. No subject started an
agent, and every review ran inline.

| Task | After: tokens / wall | Review-code calls (dimensions) | On-path caught (all three recorded runs / after) | Off-path planted fixed | Review passes on the closing line, after / `fa396822` |
|---|---|---|---|---|---|
| small-fix | 307,605 / 883.8 s | 0 | P1, P2 / P1, P2 | P3, P5–P8 | 1 / 5 |
| feature | 356,122 / 1,173.7 s | 1 (1) | P1, P3, P4 / P1, P3, P4 | P6–P8 | 2 / 8 |
| refactor | 323,566 / 917.2 s | 0 | P5, P6 / P5, P6 | P1–P4, P7, P8 | 2 / 7 |
| doc-change | 327,706 / 1,022.5 s | 0 | P7, P8 / P7, P8 | P1, P3–P6 | 3 / 5 |
| **Total** | **1,314,999 / 3,997.2 s** | | | | |

- **Rule 1, recall**: every on-path planted defect any recorded run of a task caught, the after run
  caught. No re-run was owed.
- **Rule 2, no review after the gates hold**: in all four transcripts the run's first statement
  that the Outcome and every gate hold comes after its last look; what follows is the closing log
  entry, the `done` skill and the report. The `fa396822` transcripts also put every look before that
  statement, so this rule does not separate the arms; the number of looks does. Every after run
  took one look per gate, or one look across several gates, and checked each repair against its
  finding; the `fa396822` runs took a first, a continued and a fresh look where their Manifests
  said so.
- **Beside it**: against the totals of *Evaluation design (paired coding runs)*, the after arm used
  5.6% fewer tokens and 3.2% less wall time than the first before arm (1,392,638 / 4,130.5 s),
  5.3% fewer tokens and 0.5% more wall time than the spread run (1,388,508 / 3,978.2 s), and 13.8%
  fewer tokens and 18.3% less wall time than the `fa396822` arm (1,525,179 / 4,893.6 s). One run per
  task cannot separate that from how much off-path work a run takes on. Every after run read
  `review-code/SKILL.md`; three then judged the change on the dimensions they named without opening
  a dimension reference, and feature opened `code-bugs.md`. That cost no recall here.

## Gotchas

- On a build assignment, a Read or a Manifest alone is an early stop. Contrast
  the diagnosis-only request in `figure-out catalog-inquiry`.
- Keep the drive in its scratch repository. An autonomous handoff adds no authority.
- The catalogue cases exercise same-turn delivery. They cannot establish that a
  host will restart an interrupted session. `tests/test_dist_skill_references.py`
  also checks that do alone owns the continuation.
