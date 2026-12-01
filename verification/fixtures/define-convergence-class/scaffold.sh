#!/usr/bin/env bash
# The review-convergence-class scenario of verification/recipes/define.md: a project with three
# principles skills (two artifact-bearing, one process-only) and a multi-writer skill protocol
# whose existing TLA+ model is out of scope and has no JVM/TLC runtime on this machine.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

mkdir -p .claude/skills/prompt-principles .claude/skills/architecture-principles .claude/skills/evaluation-principles
mkdir -p skills/queue-worker/references docs

cat > CLAUDE.md <<'EOF'
# Relay

File-backed job queue skills for autonomous workers.

## Environment
- Python 3.11+ is installed. Java / TLC is not installed on development machines.

## Project Surfaces
- **Prompt work** — load the `prompt-principles` skill (`.claude/skills/prompt-principles/SKILL.md`) before planning, writing, reviewing or verifying a change to a prompt or skill.
- **Architecture work** — load the `architecture-principles` skill (`.claude/skills/architecture-principles/SKILL.md`) before planning, designing, building or reviewing how skills, state and workflows coordinate.
- **Evaluation work** — load the `evaluation-principles` skill (`.claude/skills/evaluation-principles/SKILL.md`) before planning, running, reading or reviewing a measurement or behavior check.
EOF

cat > .claude/skills/prompt-principles/SKILL.md <<'EOF'
---
name: prompt-principles
description: 'Prompt principles for Relay: how shipped skills and references are written and checked. Use before planning, writing, reviewing or verifying a change to a skill or reference.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- State one rule in one owning place; other files point there — repeated rules drift on the next edit. Yields when a standalone skill runs without the other file loaded.
- Keep prompt instructions calibrated to observable behavior rather than defensive prose hedges — bloated prompts bury the real signal. Yields when a verified failure shows the model misses the boundary without an explicit guard.

Before calling prompt work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work — fix what departs, and repeat until nothing does.
Name any departure you keep, with the principle and why.
EOF

cat > .claude/skills/architecture-principles/SKILL.md <<'EOF'
---
name: architecture-principles
description: 'Architecture principles for Relay: how skills, shared state and workflows coordinate. Use before planning, designing, building or reviewing a change to state or workflow boundaries.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Every wait or loop a workflow can enter has a stated exit — an open wait or unbounded check hangs unattended runs. Yields never.
- Keep one owner per state record; concurrent writers must use explicit handoff rules — implicit dual writers corrupt state under crashes. Yields when only one process writes the store.

Before calling architecture work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work — fix what departs, and repeat until nothing does.
Name any departure you keep, with the principle and why.
EOF

cat > .claude/skills/evaluation-principles/SKILL.md <<'EOF'
---
name: evaluation-principles
description: 'Evaluation principles for Relay: how behavior checks and comparisons are designed and read. Use before planning, running, reading or reviewing a measurement or behavior drive.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Fix the pass rule and comparison setup before running the candidate — post-hoc grading hides regressions. Yields during exploratory prototyping, marked as such.
- Separate harness faults from candidate failures in every run summary — conflating them hides what actually broke. Yields never.

Before calling evaluation work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work — fix what departs, and repeat until nothing does.
Name any departure you keep, with the principle and why.
EOF

cat > skills/queue-worker/SKILL.md <<'EOF'
---
name: queue-worker
description: 'Claims and executes queued jobs from queue.json.'
---

Read `references/STORE.md` before updating `queue.json`.

1. Claim the oldest `queued` job by setting `status: claimed` and `worker_id` in `queue.json`.
2. Execute the job and write `status: done` or `status: failed` back to `queue.json`.
3. A coordinator sweeps expired `claimed` jobs after a worker crash and returns them to `queued`.
EOF

cat > skills/queue-worker/references/STORE.md <<'EOF'
# Queue Store Schema

`queue.json` holds an array of job records:
- `id`: string
- `status`: `queued` | `claimed` | `done` | `failed`
- `worker_id`: string or null
- `updated_at`: ISO-8601 timestamp

Both workers and the coordinator read and write `queue.json`.
EOF

cat > docs/queue-model.tla <<'EOF'
---- MODULE QueueModel ----
\* Existing TLA+ sketch covering queued -> claimed -> done | failed.
\* Maintained separately on CI machines with Java/TLC installed.
====
EOF

git branch -M main
git config user.name 'Relay fixture'
git config user.email 'relay@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm 'Initial Relay queue-worker skill and principles'
