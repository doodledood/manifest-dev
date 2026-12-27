---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/babysit-pr
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# babysit-pr

Tends the user's own pull request through CI, review threads, description sync and mergeability, fixing what it can, with or without an existing Manifest.

## What must hold

- With no URL it takes the current branch's only open pull request. `--manifest <path>` uses that slim Delta Manifest (rejecting legacy Manifests fail-closed); otherwise it resumes the newest Manifest path its journal records (also rejecting an existing legacy Manifest fail-closed rather than silently dropping custom gates), and only when no recorded Manifest file still exists runs `define --babysit <url> --autonomous`; then `do`.
- Its journal is append-only at `~/.manifest-dev/logs/babysit-<owner>-<repo>-<N>.md`; `--no-log` turns it off.
- Its outer `gate-clause` tracks `OUTCOME`, Manifest gates, and `/do`'s triggered standing obligations (`SCOPE`, project checks, triggered reviews, and PR shipping) and preserves settled review evidence only for fixes checked against a finding of a judgment gate's done review (never for work added afterward).

## How a user reaches it

- `/babysit-pr [pr-url] [--manifest <path>] [--ci] [--no-log]`; the Pi template `dist/pi/prompts/babysit-pr.md`.
- Phrases its description matches: "babysit my PR", "get this PR through CI and reviews".
- No other skill calls it.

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
