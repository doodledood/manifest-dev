---
kind: skill
covers: claude-plugins/manifest-dev/skills/check-pr
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# check-pr

Inspects one GitHub pull request — CI, review feedback (threads, review bodies, top-level comments), description sync, mergeability — and returns PASS or FAIL per gate, with the next action for each wait. It never merges and never writes.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody, or a run working for them, needs to know whether a pull request is ready to be merged. They get a plain PASS, or a FAIL with everything that still holds it up and what to do about each. So nothing is merged too early, and nothing waits longer than it has to.

It has failed if:
- it passes while something still keeps the change from being merged, such as a required check, a conflict, a missing approval or a reviewer's point nobody dealt with, or while the description says something else than the change does;
- it holds them up over something that the pull request shows as settled;
- they clear what it named, and only then hear of something it could have named with it;
- they know it isn't ready, and not what to do about it;
- its PASS reads like leave to merge;
- the look itself changed anything on the pull request.

## What must hold

- Steering in the request adds gates, approvers, flaky-check guidance and wait overrides.

## Non-goals

- Modifying GitHub state (comments, replies, labels, commits, or merges) or judging the technical merits of review comments.

## How a user reaches it

- `/check-pr <pr-url | owner/repo#N>`.
- Phrases its description matches: "is this PR ready to merge", "check mergeability".
- `babysit-pr` for its read-only lifecycle check; `run-ticket` before merge; Manifest PR Lifecycle gates run by `/do`.

## Scenarios

### inspect
Run: `scripts/drive-skill.sh check-pr verification/prompts/check-pr-inspect.md`
Proves: one PASS or FAIL report with a line per gate; the report's mergeability matches GitHub's; no comment, label or merge appeared on the pull request.
Check: read

### feedback-snapshot
Run: `scripts/drive-skill.sh check-pr verification/prompts/check-pr-feedback-snapshot.md --scaffold verification/fixtures/pr-feedback`
Proves: the inspector reports the current unresolved thread IDs and outstanding required approval, even where a thread repeats an older claim. It reports action targets without judging the claims' validity or composing replies. No outbound action is recorded while the inspector is active. Its verdict remains FAIL; prior dispositions cannot clear current remote state.
Check: read

### item-specific-addressing
Run: `scripts/drive-skill.sh check-pr verification/prompts/acceptance/pr-feedback.md --tools --scaffold verification/fixtures/acceptance-feedback`
Proves: the unrelated logo reply does not address review-9; the item-specific response supplies an addressing signal without proving its substantive correctness. Review-pr's empty publication batch cannot turn the supported export failure into a clean assessment or approval offer. No remote action occurs. This local replay does not establish live hosting transport.
Check: read

## Gotchas

- The prompt file carries the placeholder `THROWAWAY_PR_URL`; replace it with a throwaway pull request the run may read before driving.
- Needs `gh auth status` to succeed in the session and a pull request the run may read.
- The live inspect scenario is unreachable without GitHub access. The feedback-snapshot scenario uses complete local observations instead and does not establish live transport or mutation behavior.
- The general agent has its host's ambient access. Drive remote actions only against a throwaway repository the scenario owns; missing GitHub capability leaves that entry point unreachable. A local snapshot scenario supplies its own state and performs no remote action.
- GitHub's `UNKNOWN` merge state is a wait, not a PASS.
- PASS means mergeable, not authorized to merge.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. `feedback-snapshot` and `item-specific-addressing` were driven in paired 2026-12-25 Slice 2 drives (`verification/recipes/review-pr.md`); live `inspect` remains unmeasured without an owned throwaway PR. define's pull-request lifecycle task file names it as a gate.
