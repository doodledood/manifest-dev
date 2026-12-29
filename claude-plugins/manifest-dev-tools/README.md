# manifest-dev-tools

Tools that sit alongside the workflow: pull requests, hill-climbing an existing artifact, UI/UX and live customer auditing, prompts, teaching, and handoff.

In Claude Code:

```bash
/plugin install manifest-dev-tools@manifest-dev
```

In Cursor, install **Manifest Dev Tools** from the [Cursor Marketplace](https://cursor.com/marketplace) once it is listed, or copy this folder into `~/.cursor/plugins/local/manifest-dev-tools` and run **Developer: Reload Window**. The [Cursor install guide](https://github.com/doodledood/manifest-dev/blob/main/dist/cursor/README.md) has the steps and the listing status.

> **Migration notice (v11.0.0):** `babysit-pr` and `review-pr` align with `manifest-dev` v17.0.0's single-contract slim Delta Manifests and 3-file standalone `review-code`: `review-pr --manifest` assesses the Manifest's own gates directly (preventing self-referential `check-pr` loops and double-running `review-*` gates) while keeping its output-channel privacy boundary, and `babysit-pr` executes PR-tending Manifests carrying Scope + self-contained PR Proof + PR Lifecycle directly (rejecting pre-slim legacy Manifests without running). Regenerate any in-flight `16.0.0` or earlier Manifest with `/define`. Earlier (v9.0.0): `/write-goal` was retired with no alias — use `/define --goal` in `manifest-dev` instead.

## Pull requests

Three skills cover the two sides of a review:

| Skill | What it does |
|-------|--------------|
| `/review-pr` | Reviews a pull request on its own and posts the findings under your account — enforcing only repository-committed direction and never citing personal principles, private per-repo surfaces, or local paths — advancing existing threads rather than repeating them, and adds a rendered design review when the change alters something a person sees. A loop remembers completed reviews even when there is nothing to post. |
| `/babysit-pr` | The author's side: tends a pull request through checks, review threads, and mergeability. CI one-shot runs report pending once only waiting remains. Never presses merge. |
| `/walk-pr` | Walks a large diff with you, one piece at a time. |

Three more ship for `/review-pr` to call rather than for you to invoke — the reviewer chooses whether to run them in its current context or delegate when useful:

| Skill | Called by `/review-pr` to |
|-------|--------------------------|
| `review-pr-thread-verify` | Judge one existing review thread against the current head and return a disposition. |
| `review-pr-holistic` | Prune, deduplicate, and bound a cycle's findings into the comments that get posted. |
| `review-pr-judgment` | Give non-binding advice on whether landing the change serves the project, preserving its recommendation through follow-up. |

## Improving what exists

| Skill | What it does |
|-------|--------------|
| `/hillclimb <target> [goal and measure]` | Improves an existing artifact round after round toward a goal — a page, a prompt, a document, slow code, a simulation — keeping a change only on a confirmed gain, until rounds bring no confirmed gain. Quick by default; thorough when you ask or the stakes call for it. It runs figure-out, define and do from `manifest-dev`, which must be installed too, so the climb is an ordinary Manifest; `--autonomous` asks nothing, and nothing is pushed unless you want it. |
| `/audit-ux [scope, area, flow, or URL]` | Methodically audits an app (with no target) or a named part of a system for UI and UX — first against the intended experience, what the product means to give the people on each journey, written down ahead of the findings with each line marked `stated`, `stated (delegated)`, or `inferred`, then user flows, user goals, adherence to project design guidelines, and general UI/UX standards — using rendered evidence and marking unreachable flows `BLOCKED`. Names the design causes behind its findings, with the change at the core of each, beside the small fixes, and says of each fix what it could cost the aim of the page. Runs `figure-out` and `review-design` from `manifest-dev`, which must be installed too. Changes no files during the audit pass. Offers Tickets, fixes via `define`, a prototype round of throwaway drafts kept outside the project for each core change that reworks a layout, flow or look, and to record a line of the intended experience the person corrects, written only on their yes to its text. |
| `/audit-customer-friction [scope, flow, or window]` | Audits real customers' operational friction and visibility gaps from live signals (failure/refusal events, exceptions, dead or rage clicks, slow ops, logs, abandoned flows, and session replays cross-checked against raw events and code), marking unreachable live sources `UNOBSERVED`. Holds every fix to what the flow is for. Runs `figure-out` from `manifest-dev`, which must be installed too. Changes no files during the audit pass, and offers to turn findings and bridgeable visibility gaps into Tickets or start fixes via `define`. |
| `/audit-customer-anxiety [scope, funnel, or window]` | Audits why real customers hesitate, drop off, or decline to pay or return by triangulating live funnels, customer words (surveys, feedback, support), billing timelines, session journeys, and actual shipped copy/flows through Jobs-to-be-Done (JTBD) forces, marking unreachable live sources `UNOBSERVED`. Holds every fix to what the flow is for. Splits recommendations into safe trust/copy fixes versus product-shape, pricing, or deal calls left for a human (no unattended Auto grant). Runs `figure-out` from `manifest-dev`, which must be installed too. Changes no files during the audit pass, and offers Tickets or `define`. |

When the project leaves the purpose of a page or flow open, all three audits infer it and show
you why and where they could be wrong. They ask once before starting about what only you can
settle, such as what you would reject or which aim gives way. With those choices settled or
nobody there to answer, they go ahead.

## Prompts

Write and review prompts:

| Skill | What it does |
|-------|--------------|
| `/prompt-engineering` | Writes, revises, or discusses a prompt — a system prompt, a skill, or an agent. |
| `/review-prompt` | Reviews a prompt against the prompt-engineering principles and reports what it finds without editing anything. |

## People and sessions

Handoffs preserve the assignment, useful intent, evidence, current delegation and retained decisions, including which artifact version was accepted.

These carry context across a boundary:

| Skill | What it does |
|-------|--------------|
| `/handoff` | Packages what a session established so a fresh agent can carry on without re-deriving it. |
| `/teach-me` | Teaches a body of work — this session, a pull request, a decision record, any topic — and checks you've got it before moving on. |
| `/eli5` | Explains any topic from zero, as an HTML page of big pictures and few words. |

`/review-pr` and `/babysit-pr` can run on the same pull request at once: one applies review pressure, the other drives it toward mergeable.
