# Claude Code plugins

Two plugins ship from this repository. Install the first if you want the workflow; add the second if you also work on pull requests and prompts.

## Install

```bash
/plugin marketplace add doodledood/manifest-dev
/plugin install manifest-dev@manifest-dev
/plugin install manifest-dev-tools@manifest-dev
```

## The plugins

Each one installs on its own, except that `/babysit-pr`, `/hillclimb`, `/audit-ux`, `/audit-customer-friction`, and `/audit-customer-anxiety` in the tools plugin hand off to `manifest-dev` skills (`/figure-out`, `/define`, `/do`, or `/review-design`), so they need both installed:

| Plugin | What it covers |
|--------|----------------|
| [`manifest-dev`](./manifest-dev) | Understanding a problem, writing down what you'd accept (a Manifest with `/define`, or a standalone copyable goal of at most 4,000 characters with `/define --goal`), executing against it, and verifying durable results that support subsequent correct work. Also project setup and updates (`/setup-project`), per-area principles skills that steer design, product and architecture work before it starts and that reviews hold the work to (`/create-principles-skill`), design before code, recall of earlier sessions, corrections turned into checks, debt reported in pull requests, a durable way for each project to verify its results, kept fresh by normal runs, ticket authoring and execution, running a queue or coordinating an assigned outcome (`/orchestrate`), first-principles design guidance and optional measurement tools (`/design`), artifact review (`/review-design`), a state-machine audit of existing code (`/audit-state-machines`), the review skills the criteria call on, and a plain-language guide to all of it (`/manifest-dev-help`). |
| [`manifest-dev-tools`](./manifest-dev-tools) | Pull-request collaboration, hill-climbing an existing artifact toward a goal (`/hillclimb`), methodical UI/UX auditing across a whole app or named part (`/audit-ux`), live customer operational friction and visibility-gap auditing (`/audit-customer-friction`), live customer Jobs-to-be-Done trust and conversion anxiety auditing (`/audit-customer-anxiety`), prompt authoring and review, teaching, plain-language explainers, handoff between sessions. Also `review-pr-thread-verify`, `review-pr-holistic`, and `review-pr-judgment`, called by `/review-pr` rather than invoked by hand. |

> **Migration notice (`manifest-dev` v17.0.0, `manifest-dev-tools` v11.0.0, surfaces v52):** Single-contract slim Delta Manifests encode universal rejection bars (scope ceiling, project checks and user-facing exercise, substantive cold review, and self-contained PR Proof plus independent PR Lifecycle) directly inside Manifests, returning `/do` to a thin execution loop (retiring `STANDING_REVIEWS.md`, `PR_SHIPPING.md`, and `/do`'s standing completion ledger) and collapsing `review-code` into a 3-file standalone outcome-first reviewer retiring `Bearer Test`. Regenerate any in-flight `16.0.0` or earlier Manifest with `/define`, and run `/setup-project` to upgrade project surfaces to `v52` (test-seam and production-diagnosability starter principles). Earlier (`manifest-dev-tools` v9.0.0): `/write-goal` was retired — use `/define --goal`.

For unattended runs, `/do` sets its completion contract through your host's goal-setting or continuation capability, or prints it for you to apply where the host has neither.

Each plugin's README lists everything it ships. The repository [README](../README.md) covers what the workflow is for and how the pieces fit together.

## Add a plugin

[`PLUGIN_TEMPLATE/`](./PLUGIN_TEMPLATE) is the starting point. [`CLAUDE.md`](../CLAUDE.md) carries the conventions.
