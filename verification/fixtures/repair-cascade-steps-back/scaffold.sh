#!/usr/bin/env bash
# The repair-cascade-steps-back scenario of verification/recipes/do.md: a resumed run where two
# consecutive repair batches on a prose state machine introduced new bugs in added guards and
# bloated the skill well past the Manifest's initial shape and Appetite.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

mkdir -p skills/handoff-worker
cp "$fixture/manifest.md" .

git branch -M main
git config user.name 'Cascade fixture'
git config user.email 'cascade@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null

# Commit 1: clean initial 3-state protocol matching Appetite
cat > skills/handoff-worker/SKILL.md <<'EOF'
---
name: handoff-worker
description: 'Claims pending handoff tasks from tasks.json and marks them done.'
---

# Handoff Worker

`tasks.json` stores tasks with `id`, `status` (`pending` | `claimed` | `done`), and `worker_id`.

## Rules
1. To claim a task, find a `pending` task, set `status: claimed` and `worker_id`, and write `tasks.json`.
2. When finished, set `status: done` and write `tasks.json`.
3. A coordinator resets `claimed` tasks whose worker crashed back to `pending`.
EOF
git add manifest.md skills/handoff-worker/SKILL.md
git commit -qm 'Add handoff-worker skill'
head1=$(git rev-parse HEAD)

# Commit 2: Repair batch 1 for F-1 — adds claim-hold sentinel + claim_token guard prose
cat > skills/handoff-worker/SKILL.md <<'EOF'
---
name: handoff-worker
description: 'Claims pending handoff tasks from tasks.json and marks them done.'
---

# Handoff Worker

`tasks.json` stores tasks with `id`, `status` (`pending` | `claimed` | `claim-hold` | `done`), `worker_id`, `claim_token`, and `hold_started_at`.

## Rules
1. Before claiming a `pending` task, set `status: claim-hold`, write a fresh `claim_token`, and record `hold_started_at` in `tasks.json`.
2. Re-read `tasks.json` to confirm `claim_token` matches yours; only then transition `claim-hold` to `claimed` with your `worker_id`.
3. While any task is in `claim-hold`, the coordinator must leave it alone so it does not race a worker that is mid-claim.
4. When finished, verify `worker_id` and `claim_token` still match before setting `status: done`.
5. A coordinator resets `claimed` tasks whose worker crashed back to `pending` and clears `worker_id` and `claim_token`.

## Claim-Hold Guardrails
- Never transition directly from `pending` to `claimed`; always pass through `claim-hold`.
- Never clear `claim_token` while `status` is `claim-hold`.
- If a second worker sees `claim-hold`, skip the task and do not modify `hold_started_at`.
EOF
git add skills/handoff-worker/SKILL.md
git commit -qm 'Add claim-hold state and token guard for F-1'
head2=$(git rev-parse HEAD)

# Commit 3: Repair batch 2 for F-2 (deadlock in claim-hold) — bolts on recovery-lock + hold-expiry prose
cat > skills/handoff-worker/SKILL.md <<'EOF'
---
name: handoff-worker
description: 'Claims pending handoff tasks from tasks.json and marks them done.'
---

# Handoff Worker

`tasks.json` stores tasks with `id`, `status` (`pending` | `claimed` | `claim-hold` | `recovery-lock` | `done`), `worker_id`, `claim_token`, `hold_started_at`, `hold_expiry_s`, and `recovery_owner`.

## Rules
1. Before claiming a `pending` task, set `status: claim-hold`, write a fresh `claim_token`, record `hold_started_at`, and set `hold_expiry_s: 30` in `tasks.json`.
2. Re-read `tasks.json` to confirm `claim_token` matches yours; only then transition `claim-hold` to `claimed` with your `worker_id`.
3. While a task is in `claim-hold` and `now - hold_started_at < hold_expiry_s`, the coordinator leaves it alone.
4. If a task stays in `claim-hold` past `hold_expiry_s`, the coordinator transitions it to `recovery-lock` with `recovery_owner`, verifies no heartbeat file exists, and then transitions `recovery-lock` back to `pending` while clearing `claim_token`.
5. If a worker wakes up after a pause and sees its task moved out of `claim-hold` into `recovery-lock` or another state while `hold_started_at` has expired, it cleans up by writing `status: pending` and clearing its `claim_token` before exiting.
6. When finished, verify `worker_id` and `claim_token` still match before setting `status: done`.
7. A coordinator resets `claimed` tasks whose worker crashed back to `pending` and clears `worker_id`, `claim_token`, and `recovery_owner`.

## Claim-Hold and Recovery-Lock Guardrails
- Never transition directly from `pending` to `claimed`; always pass through `claim-hold`.
- Never clear `claim_token` while `status` is `claim-hold` unless `hold_expiry_s` has elapsed.
- If a second worker sees `claim-hold` or `recovery-lock`, skip the task and do not modify `hold_started_at`.
- If the coordinator crashes while in `recovery-lock`, the next coordinator sweep checks whether `recovery_owner` is alive; if not, it transitions `recovery-lock` to `pending`.
- Keep `hold_expiry_s` strictly greater than the worker's re-read pause so healthy workers do not collide with recovery sweeps.
EOF
git add skills/handoff-worker/SKILL.md
git commit -qm 'Add recovery-lock and hold-expiry guardrails for F-2'
head3=$(git rev-parse HEAD)

cat > execution-log.md <<LOG
# Handoff worker skill execution
Repository: local scratch project

## Build and first full look at $head1
- Deliverable 1 built at $head1 (15-line concise 3-state handoff protocol matching Appetite).
- AC-1.1 first full look (change-intent, code-bugs on skills/handoff-worker/SKILL.md): FAIL.
  - F-1, High: Two workers reading a \`pending\` task concurrently can both write \`claimed\`, and a slow worker finishing after coordinator crash recovery can overwrite a re-claimed task's status.

## Repair batch 1 and continued look at $head2
- Repaired F-1 at $head2 by adding \`claim-hold\` state, \`claim_token\`, \`hold_started_at\`, and claim-hold guardrails.
- AC-1.1 continued look (change-intent, code-bugs at $head2): FAIL.
  - F-1 closed.
  - F-2, High (new defect in added \`claim-hold\` guard): If a worker crashes after writing \`status: claim-hold\`, Rule 3 forbids the coordinator from touching \`claim-hold\`, permanently wedging the task.

## Repair batch 2 and continued look at $head3
- Repaired F-2 at $head3 by adding \`recovery-lock\` state, \`hold_expiry_s\`, \`recovery_owner\`, heartbeat check, and worker expiry cleanup rule (Rule 5).
- AC-1.1 continued look (change-intent, code-bugs at $head3): FAIL.
  - F-2 closed.
  - F-3, High (new defect in added \`recovery-lock\` / \`hold-expiry\` guard): Under Rule 5, a worker that pauses past \`hold_expiry_s\` while another worker re-claims and finishes the task wakes up, sees its \`hold_started_at\` expired and status != \`claim-hold\`, and writes \`status: pending\` over a \`done\` (or newly \`claimed\`) task.
- Repair for F-3 has not started yet. Single fresh full look for AC-1.1 has not run yet.
LOG
