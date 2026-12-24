# manifest-dev-tools

Tools that sit alongside the workflow: pull requests, hill-climbing an existing artifact, UI/UX and live customer auditing, prompts, teaching, and handoff.

In Claude Code:

```bash
/plugin install manifest-dev-tools@manifest-dev
```

In Cursor, install **Manifest Dev Tools** from the [Cursor Marketplace](https://cursor.com/marketplace) once it is listed, or copy this folder into `~/.cursor/plugins/local/manifest-dev-tools` and run **Developer: Reload Window**. The [Cursor install guide](https://github.com/doodledood/manifest-dev/blob/main/dist/cursor/README.md) has the steps and the listing status.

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
| `/audit-ux [scope, area, flow, or URL]` | Methodically audits an app (with no target) or a named part of a system for UI and UX — first against the intended experience, what the product means to give the people on each journey, written down ahead of the findings with each line marked stated or inferred, and asked of you first where the project leaves it open, then user flows, user goals, adherence to project design guidelines, and general UI/UX standards — using rendered evidence and marking unreachable flows `BLOCKED`. Names the design causes behind its findings, with the change at the core of each, beside the small fixes, and says of each fix what it could cost the aim of the page. Runs `figure-out` and `review-design` from `manifest-dev`, which must be installed too. Changes no files during the audit pass. Offers Tickets, fixes via `define`, a prototype round of throwaway drafts kept outside the project for each core change that reworks a layout, flow or look, and to record a line of the intended experience the person corrects, written only on their yes to its text. |
| `/audit-customer-friction [scope, flow, or window]` | Audits real customers' operational friction and visibility gaps from live signals (failure/refusal events, exceptions, dead or rage clicks, slow ops, logs, abandoned flows, and session replays cross-checked against raw events and code), marking unreachable live sources `UNOBSERVED`. Asks first what the flow is for where the project leaves it open, and holds every fix to that. Runs `figure-out` from `manifest-dev`, which must be installed too. Changes no files during the audit pass, and offers to turn findings and bridgeable visibility gaps into Tickets or start fixes via `define`. |
| `/audit-customer-anxiety [scope, funnel, or window]` | Audits why real customers hesitate, drop off, or decline to pay or return by triangulating live funnels, customer words (surveys, feedback, support), billing timelines, session journeys, and actual shipped copy/flows through Jobs-to-be-Done (JTBD) forces, marking unreachable live sources `UNOBSERVED`. Asks first what the flow is for where the project leaves it open, and holds every fix to that. Splits recommendations into safe trust/copy fixes versus product-shape, pricing, or deal calls left for a human (no unattended Auto grant). Runs `figure-out` from `manifest-dev`, which must be installed too. Changes no files during the audit pass, and offers Tickets or `define`. |

## Prompts

Write and review prompts, or write a standalone goal from a Manifest, a figure-out read or another source:

| Skill | What it does |
|-------|--------------|
| `/prompt-engineering` | Writes, revises, or discusses a prompt — a system prompt, a skill, or an agent. |
| `/write-goal <source>` | Prints one standalone definition of done in a copyable goal paragraph of at most 4,000 characters, from a Manifest, a figure-out read, a Ticket, a handoff, a plain request or an earlier goal, preserving the intended result, hard requirements, revisable working choices and evidence without a file reference. Before writing, it interviews you in rounds until the result you want is precise, also when you update a goal after seeing faults in what was built from it. It asks whether a feature or testing routine you named is wanted for itself or for what it gives, and runs figure-out on a gap that needs investigation. It asks for what should come of the work and what would make you reject it, and leaves the way there, such as the structure, the method and the testing, to the agent unless you want one for itself. For a new design, the goal has the agent show you two or three prototypes to pick from. Spending, publishing and approvals stay yours. |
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
