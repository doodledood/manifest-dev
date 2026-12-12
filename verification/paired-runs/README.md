# Reading the cost of a recorded task

Run `python3 scripts/paired_runs.py grade RUN_DIRECTORY`, adding `--task feature`
or another Tillroll task only for that fixture. Keep the raw report private. It
includes file provenance and the writer's closing line. Share only sanitized
observations or aggregates. A verdict about a planted fault means the artifact
passes its hidden check. It cannot tell who found the fault.

Compare the same assignment and input tree, capabilities, model, effort and
host. Record the exact plugin revision and the one intentional difference.
The `comparison` block lists recorded inputs and holes. Even two empty lists of
holes require checking that the values match. The workflow source digest
covers the sorted file-to-hash map in the request. Two dirty trees on one
commit can differ. An unidentified revision or missing source map leaves
the corresponding comparison input unknown. A requested setting of `inherit`
does not identify the model that answered. Report clean runs separately from
runs that had adjacent faults to repair.

## What evidence counts

- `host_duration_seconds` is the elapsed time the host supplied. `tokens` is
  the host's raw count. Neither can be recovered from a partial transcript.
- `observed` uses only host measurements. For hosts that expose them, include
  the fields below in the existing private `records/host-usage.json`. Use a
  stable per-activity ID, and elapsed milliseconds from the run's origin.
  Map verified starts only, across all descendants, one row per context, with
  **exclusive** token use. A child can be a `reviewer`, `other` or unknown.
  An inline review has an interval and no child. Include checks, external waits,
  required repairs including those encountered, and repeats only where the
  host trace identifies them. Never ask the subject to reconstruct this data.
- `reference_estimate_v1` retains the December 11 transcript convention. It
  estimates a phase from a reference path, even a failed or echoed command.
  Missing usage makes the corresponding totals unknown, including per-commit
  totals. A missing, malformed or unsupported trace cannot establish zero
  reads. Independent host measurements remain usable. An agent call there
  is an attempt, irrespective of role. This historical estimate cannot
  establish review or repair. Within the same `tool_use` event format,
  `exec_command.cmd` now counts like `Bash.command` for references,
  commits and checks. Reproducing the original Bash and Read runs
  still uses the original convention. A raw transcript from a different
  host still needs supported events before assigning any phase.
- `self_report` is the original closing statement under its own clock and
  definitions. Commit windows describe work that landed, including incidental
  changes. Neither classifies time spent on necessary work versus waste.

### Complete example

```json
{"duration_ms":600000,"tokens":900,"host":"fixture","model":"example","reasoning_effort":"high","tools":["run"],"independent_review":true,"fixture_sha256":"digest","activity":{
  "token_scope":"whole_run","children_complete":true,"intervals_complete":true,
  "children":[{"id":"a","role":"reviewer","tokens":100},{"id":"b","role":"reviewer","tokens":50}],
  "intervals":[
    {"id":"1","kind":"build","start_ms":0,"end_ms":400000},
    {"id":"2","kind":"review","start_ms":400000,"end_ms":500000},
    {"id":"3","kind":"review","start_ms":450000,"end_ms":510000},
    {"id":"4","kind":"check","start_ms":490000,"end_ms":600000},
    {"id":"5","kind":"adjacent_repair","start_ms":500000,"end_ms":530000}
  ]}}
```

This run takes 600 seconds. Two reviewers use 150 of 900 tokens. Review
occupies 110 seconds, review with repairs 130, checks 110. The intervals
overlap. Never sum the columns. With `parent_only` the same 900 plus the
children would give 1,050 tokens. Dollar cost needs separate whole-run
billing evidence. The two other interval kinds are `wait` and `repeat`,
and `repair` describes repairs on the original task.

### Partial example

```json
{"duration_ms":600000,"activity":{"intervals":[{"id":"r","kind":"review","start_ms":1000,"end_ms":5000}]}}
```

The same wall time is known. Four seconds of review were observed. Total
review time, number of reviewers, child usage, tokens and money remain
unknown. Missing completeness flags mean partial coverage. A complete
interval list must account for all occurrences of the categories in the
run, including interleaving. Omit it where the host cannot establish that.
A completeness flag requires the actual list, even if empty. A complete
participant list with no children is `"children": [], "children_complete": true`.
Use `whole_run_usd` only for a metered total, never a token conversion.
A missing or unsupported transcript leaves the historical estimate and skill
exposure unknown. The report still shows supported host observations. Per-commit
attribution for the Tillroll study requires its original transcript format.

### Reading these two reports together

These are the results of `grade` with the receipts above, synthetic source and
request hashes, no transcript and no closing statement. A dash means unknown.

| Report field | Complete | Partial |
| --- | ---: | ---: |
| Host seconds | 600 | 600 |
| Recorded build / check seconds | 400 / 110 | — / — |
| Recorded review / adjacent repair seconds | 110 / 30 | 4 / — |
| Recorded other repair / repeat / wait seconds | 0 / 0 / 0 | — / — / — |
| Review and repair seconds, overlaps counted once | 130 | — |
| Reviewers started | 2 | — |
| Reviewer / whole-run tokens | 150 / 900 | — / — |
| Amount billed | — | — |
| Historical reference estimate / self-report | — / — | — / — |

Equal elapsed time does not make the runs comparable. The second report lacks
the host, model, effort, tools, independent review capability and fixture.
Even the complete one cannot say whether an adjacent repair was avoidable.

The deterministic cases in `tests/test_paired_runs.py` exercise both forms
and the early and late reference estimates through the report command.

## Real observation window

For https://github.com/doodledood/manifest-dev/issues/515 use only the first
five chronological moderate Opus execution runs on core 15.41.0. Establish
the actual loaded revision from authorized installation and run records.
Classify scope before looking at counts. A typical candidate changes a
working behavior with several review concerns. Exclude trivial edits and
program-wide migrations, documenting uncertain eligibility. Keep each slot
even if a receipt is missing. A later release or a synthetic run cannot fill it.

Match each closing line to confirmed reviewer starts and coverage. Record
the wall share and resource share separately where supported. Check later
repairs and missed defects. A run above four reviewers or spending most of
its cost in review and repair triggers the existing decision's reconsideration.
An unknown split cannot clear that trigger. Record the supported answer and
its limits for maintainer acceptance. Do not change review policy from this
measurement or publish private logs.

### December 12 observation

The first review revision was [69acef00](https://github.com/doodledood/manifest-dev/commit/69acef00).
It was current on main for 15 minutes and 37 seconds. Installed copies could
persist longer. The authorized installation history and available execution
records did not establish any qualifying run on that revision. A later installed
version is visible. Slots 1 through 5 each have unknown eligibility, reviewer
count, elapsed share, usage share, repair scope and missed defects. No per-run
prediction or trigger can be decided. The window remains open for original
records. If those records cannot be recovered, only the owner can accept an
inconclusive outcome. Neither synthetic comparisons nor future releases fill it.

The [transfer protocol](transfer.md) covers decision quality and execution across
the full workflow.

See the [December 12 matched exercises](december-12.md) for observed behavior,
resource receipts, negative results and remaining limits.
