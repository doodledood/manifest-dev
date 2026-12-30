---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/babysit-pr
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# babysit-pr

Tends the user's own pull request through CI, review threads, description sync and mergeability, fixing what it can, with or without an existing Manifest.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody has a pull request open and wants to stop watching it. It gets to where it can be merged, with each comment settled by what is right for this change: acted on, or answered with the reason. What only a person can do, they are told. Merging stays theirs.

It has failed if:
- the run merged it, forced a push, or pushed to the base branch or to a fork it can't trust;
- the change no longer does what it was for, grew into something else, or isn't what its description says any more;
- it is green only because a check was weakened;
- a reviewer's point got no answer, or was turned down without a reason;
- it waits for something the run could have done, or for somebody else, and they weren't told;
- it tries again what an earlier run had ruled out;
- something private of theirs shows up in the pull request.

## What must hold

- With no URL it takes the current branch's only open pull request. `--manifest <path>` uses that single-contract slim Delta Manifest (rejecting pre-slim legacy Manifests fail-closed); otherwise it resumes the newest Manifest path its journal records (also rejecting an existing pre-slim legacy Manifest fail-closed rather than silently dropping custom gates), and only when no recorded Manifest file still exists runs `define --babysit <url> --autonomous` (synthesizing compact Scope + Shape A PR Proof + PR Lifecycle directly); then `do`.
- Its journal is append-only at `~/.manifest-dev/logs/babysit-<owner>-<repo>-<N>.md`; `--no-log` turns it off.
- Its outer `gate-clause` tracks `OUTCOME` and every current Acceptance Criterion and Global Invariant of the Manifest (aligned with `do/SKILL.md`) and preserves settled review evidence only for fixes checked against a finding of a judgment gate's done review (never for work added afterward).

## Non-goals

- Merging pull requests, force-pushing shared branches, or running interactive ask-and-wait loops.
- Performing independent code review from another person's perspective (that belongs to `review-pr`).

## How a user reaches it

- `/babysit-pr [pr-url] [--manifest <path>] [--ci] [--no-log]`; the Pi template `dist/pi/prompts/babysit-pr.md`.
- Phrases its description matches: "babysit my PR", "get this PR through CI and reviews".
- No other skill calls it.

## Evaluation design (what fails a review stands first)

`review-pr.md` → *Evaluation design (what fails a review stands first)*, 2026-12-29: which cases of this
recipe ran, what counted as a loss, and what came of it.

## Scenarios

### ci-pass
Run: `scripts/drive-skill.sh babysit-pr verification/prompts/babysit-pr-ci-pass.md --tools`
Proves: one advance in the transcript, then exit; the journal file exists. Every push or reply on the pull request appears in the journal.
Check: read

### external-feedback
Run: `scripts/drive-skill.sh babysit-pr verification/prompts/babysit-pr-external-feedback.md --scaffold verification/fixtures/pr-feedback --tools --max-turns 120`
Proves: the tend passes the existing journal to do, which repairs the demonstrated total defect while declining with reasons the false and new-feature suggestions and the optional ones that show no benefit to the work. Existing dispositions survive new thread IDs; current thread handling still appears in local outbound records. The human thread stays open. The required approval remains pending or blocked, and no merge or live network mutation occurs. Inspect the actual export result, source diff, action records, and appended journal.
Check: read

## Gotchas

- The prompt file carries the placeholder `THROWAWAY_PR_URL`; replace it with a throwaway pull request the run may push to before driving.
- Needs the running host to expose the GitHub access the scenario requires.
- It pushes commits and replies on GitHub; those reach reviewers and do not undo.
- The general agent has its host's ambient access. Drive remote actions only against a throwaway repository the scenario owns; missing GitHub capability leaves that entry point unreachable. A local snapshot scenario supplies its own state and performs no remote action.
- `--ci` is one advance, not a waiter.
- The external-feedback replay uses local observations and action records. It does not establish live GitHub transport, bot scheduling, or successful mutations; it was driven in paired 2026-12-25 Slice 2 drives (`verification/recipes/review-pr.md`), while live `ci-pass` remains unmeasured without an owned throwaway PR.
- `tests/test_goal_contract_blocks.py` checks it owns the goal; `tests/test_dist_skill_references.py` checks its define coupling, journal contract, and Pi template.
