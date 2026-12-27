# AGENTS.md — manifest-dev Workflow Context

## Overview

manifest-dev provides manifest-driven workflows for AI coding agents. The core flow is:

```
/define → manifest → /do (executes + verifies inline) → /done
```

- **/define** — Contract builder for Manifests (default, with deliverables, acceptance criteria, and global invariants for /do) and standalone copyable goals of at most 4,000 characters (`--goal`). Probes outcome, priority, and rejection lines where open.
- **/do** — Manifest executor. Reads the Manifest in full, then establishes the Outcome and every current Acceptance Criterion and Global Invariant on fresh evidence while keeping permanent GitHub runtime safety and `Repos:` traversal, preserving hard requirements while revising working choices on evidence through `/define`. Every gate declares `Authority:` (`hard` or `working`) and its kind: a deterministic gate re-runs in full, and a judgment gate takes one fresh look at the finished change and checks repairs against findings. It fixes failures, keeps a default-on execution log keyed to the Manifest, and stops via /done, /escalate, or a pending summary. Caller overlays can narrow retry cadence, e.g. CI one-shot runs report wait-only states instead of sleeping.
- **/done** — Plain-prose completion summary called by /do once every criterion holds on fresh evidence.
- **/escalate** — Structured blocker handoff for unrecoverable failures or pending external action.

Supporting workflows:
- **/auto** — End-to-end autonomous: /figure-out → /define → /do in one command. It stays goal-free through understanding and definition; /do owns the completion backstop from execution onward. An interrupted earlier phase is restarted by the caller.
- **/figure-out** — Truth-convergent thinking partner. /define auto-invokes it when the problem space is foggy.
- **/figure-out-team** — /figure-out's discipline applied to a multi-party async Slack conversation.
- **/ticket-up** — Authors convention-compliant Tickets from a Manifest, direct work, independently managed questions, or source-linked follow-ups. A Manifest stays one coherent Ticket by default; explicit delegation can split it on Deliverable boundaries.
- **/next-ticket** — Reads the Ticket store, claims the single best ready Ticket, and presents it without starting execution.
- **/run-ticket** — Claims or recovers one exact Ticket, runs /auto or resumes the Manifest its attempt record carries, and stops at a ready pull request, keeping the attempt record on that same Ticket; it lands only when told to. Backlog selection stays outside it.
- **/orchestrate** — Runs ready Tickets in parallel, each through /run-ticket in its own session; proposes a plan and waits by default, or acts on its own with `--autonomous`. Lands finished work one Ticket at a time, tickets up the debt runs leave, and keeps a status page and one list of what waits on the person. Auto Tickets, including those it grants under `--autonomous`, run end to end; others stop at a ready pull request. A person still lands a Ticket without Auto, answers escalations, grants or approves Tickets whose author lacks write access, does deep planning, and approves each plan in default mode.
- **/setup-project** — Sets a repository up with a North Star, project-owned ADR conventions, a glossary, a verification harness unless the project opts out, principles skills for its high-signal areas, and the context-file wiring that keeps sessions using them, seeding them from the project's own history where there is any. Run again on a set-up project, it audits the whole setup and offers each gap.
- **/audit-state-machines** — Finds every explicit and implicit state machine in a codebase, checks every state against every event, and reports each bug it confirms on the real code, with the fix and an offer of Tickets. Changes no code; `review-code`'s `references/state-machines.md` applies the same check to a change.
- **/create-principles-skill** — Creates or refreshes a project skill that holds one area's principles — how the team wants design, product, prompts or architecture work done, and why — from what its people already said, writing each line only on a person's yes.
- **/review-code** — Standalone outcome-first code review anchored on repository principles, saved feature specs, context-file rules, and general code craft, with conditional deep checks for state machines and defect-class repairs (`focus=` narrows when requested).
- **/check-pr** — Inspects one pull request's CI, review feedback, description and mergeability, and reports PASS or FAIL. Read-only; never merges.
- **/manifest-dev-help** — Answers questions about manifest-dev itself in plain, simplified English, with the reason behind each part.
- **/review-writing** — Reviews prose against the project's writing standards in its own register: documentation or human-voiced writing. Detects the register, applies it plus the shared floor, and reports graded findings.
- **/design** — Guides visual and interaction design from the person, their moment and the subject. The invoking workflow creates or changes the artifact; /design supplies the visual direction.
- **/review-design** — Evaluates the artifact against the brief, design system and applicable standards in its actual medium; owns the review references and HTML checker. Reports graded findings or BLOCKED where inspection is unavailable. A design gate's body activates it.
- **Tools skills** — /audit-customer-anxiety, /audit-customer-friction, /audit-ux, /babysit-pr, /eli5, /handoff, /hillclimb, /prompt-engineering, /review-pr, /review-prompt, /teach-me, and /walk-pr ship alongside the core skills under their original names. /audit-ux runs a findings-only UI/UX audit across a whole app or named part through /figure-out and /review-design; /audit-customer-friction audits real customers' operational friction and visibility gaps from live signals through /figure-out; /audit-customer-anxiety audits Jobs-to-be-Done trust, conversion, and repeat-use anxieties from live evidence and shipped flows through /figure-out; /babysit-pr is the author-side companion to /review-pr and supports CI one-shot advancement via `--ci`; /teach-me turns a body of work — the session, a PR, an ADR, or any topic — into an incremental teaching loop with mastery checks.

## Manifest Schema — Gate Text

Every Acceptance Criterion and Global Invariant is **one text**: a title, `Authority:` (`hard` or
`working` with its source), a falsifiable claim body, optional `Check:`/`Evidence:`, optional
`Why:`, and its declared kind on the closing line. The text a reviewer reads is the text that binds
— there is no separate evaluator-facing copy, and no field selecting execution topology or model.

```markdown
#### AC-1.1 — Health endpoint answers under load

Authority: hard — user reliability requirement.

`/health` returns 200 on all 50 concurrent requests, with no 5xx.

Why: the load balancer drops a node after one failed check.

Deterministic gate.
```

The title summarizes the body's headline requirement and never adds to it; `Why:` is optional and
binds nothing; `Check:`/`Evidence:` is optional and included when a source requires a method, the
proof seam/`Subject:` is non-obvious, or a gate activates a review or lifecycle skill. Where the
procedure that settles a criterion *is* what done means, it belongs in the hard claim itself.

`kind` declares what settles the gate (`Deterministic gate.` or `Judgment gate.`). A deterministic
gate re-runs in full; a judgment gate takes one look at the finished change and checks repairs
against findings. A gate mixing a command with a judgment is `Judgment gate.`. A manifest missing
`Outcome`, `Authority:`, or `kind`, or carrying retired pre-slim legacy structure (`## 2. Initial
Approach`, `## 4. Process Guidance` / `PG-*`, the retired verbatim `INV-G1` scope wall, `verify:`,
or `phase:`) is invalid — there is no migration path.

/do points an evaluator at a gate by ID, giving it the manifest path rather than a copy of the
gate's text, so nothing can reword a gate between authoring and evaluation.

Each gate evaluation returns **PASS**, **FAIL**, or **BLOCKED**. BLOCKED routes via /escalate (external action pending — deploy, human approval).

## PR Lifecycle

PR-lifecycle gate bodies activate the `check-pr` skill through `tasks/PR_LIFECYCLE.md` task guidance. `/define --babysit <pr-url>` synthesizes a lifecycle manifest from an existing PR. /babysit-pr uses manifest/PR grounding and runs the lifecycle; /do drives the PR to a mergeable state and stops — the merge button is left to a human or GitHub auto-merge.

## Code review

Quality review is the standalone **`review-code` skill** (anchored on repository principles, saved feature specs, repository rules, cross-site/contract/intent/type proof checks, and a concise general craft floor, with conditional `references/state-machines.md` and `references/defect-class.md` and optional `focus=` narrowing such as `focus=change-intent`, `defect-class`, or `state-machines`). Manifest gates state the substantive acceptance bar and name which review skills apply; `/do` chooses how to run the review.

## Agents

manifest-dev ships no agents. `/do` uses host execution contexts where the host offers them; formerly-agent capabilities ship as skills (`check-pr`, `poll-slack`, and the tools-side `review-prompt`).

## Unattended Execution

Run `/do` with a durable goal-setting/continuation backstop whose contract is the auditable all-criteria-PASS condition when you want the host CLI to keep `/do` running across turns: every manifest gate listed with fresh evidence, not a summary claim. For `/auto`, continuation begins at execution: `/do` sets the goal with the absolute Manifest path after definition. Understanding and definition have no continuation goal; when figure-out runs first, its full autonomous Read anatomy remains a checkpoint before `/define`. Use a host-native goal-setting capability when available; otherwise copy the completion contract the skill prints into your continuation mechanism.
