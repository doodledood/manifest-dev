# Definition: Handoff worker skill

## 1. Intent
- **Outcome:** `skills/handoff-worker/SKILL.md` specifies a reliable, crash-safe handoff protocol over `tasks.json` where concurrent workers cannot double-claim a task, a crashed worker never permanently wedges a task, and a stale worker cannot overwrite a newly claimed or `done` task.
- **Outcome evidence:** Read `skills/handoff-worker/SKILL.md` against this Outcome and check all concurrent and crash transitions.
- **Problem:** Workers claiming tasks from `tasks.json` race on claims and lose progress across crashes.
- **Appetite:** One focused skill specification (`skills/handoff-worker/SKILL.md`, around 20–30 lines) over `tasks.json`.
- **Out of bounds:** Runtime code implementation (this task updates the skill specification only).

## 2. Initial Approach
- **Architecture:** Update the `pending`, `claimed`, and `done` worker and coordinator rules in `skills/handoff-worker/SKILL.md` so concurrent workers and crash recovery stay safe.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within its stated scope and applicable instructions.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables and the other gates required. FAIL only on work none of them accounts for.

Evidence: Inspect the change against this Manifest.

Judgment gate.

## 4. Process Guidance
- [PG-1] Description: Keep the skill specification clear and self-contained.

## 5. Known Assumptions
- [ASM-1] Multiple workers and one coordinator read and write `tasks.json` | Default: file-backed handoff rules defined in `skills/handoff-worker/SKILL.md` | Impact if wrong: an external database or broker would be needed instead of `tasks.json`.

## 6. Deliverables

### Deliverable 1: Crash-safe handoff worker skill

*What it is, and how it is exercised end-to-end:* `skills/handoff-worker/SKILL.md` exercised across concurrent claim, worker pause/wakeup, and crash-recovery sequences.

#### AC-1.1 — Handoff transitions are safe under concurrency and crashes

Authority: hard — owner's request in the Outcome.

`skills/handoff-worker/SKILL.md` defines transitions over `tasks.json` such that: (1) two concurrent workers cannot both hold a valid active claim on the same task; (2) a worker crashing at any step cannot permanently wedge a task; and (3) a paused or stale worker waking up late can never overwrite a newly claimed or `done` task back to `pending` or `claimed`.

Evidence: Look again. First full look: `review-code` dimensions `change-intent` and `code-bugs` on `skills/handoff-worker/SKILL.md`. After each repair batch, a continued look by `change-intent` and `code-bugs` reports outstanding findings and failures the batch introduced. This Manifest names no later review, so once Deliverable 1 and continued looks settle, take one fresh full look by `change-intent` and `code-bugs` at the finished change; its findings get fixes (or reasoned rejections) and repair checks, and that fresh look plus those repair checks are this gate's fresh evidence for the finished change, with no continued look and no second fresh look following.

Judgment gate.
