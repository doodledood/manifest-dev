<p align="center">
  <img src="assets/logo.png" alt="manifest-dev logo" width="140">
</p>

# manifest-dev

Hand your agent a task. Get back work you can trust.

manifest-dev is a set of free, open-source skills for coding agents. With it, your agent works out what you mean, writes down what done means, and requires evidence that the intended result and current checks hold. Use one skill, finish a defined task, or assign a project outcome while keeping the decisions you care about.

**[See it explained →](https://doodledood.github.io/manifest-dev/)** — the available paths, one scene at a time.

## Install

Claude Code is the primary target. Inside a Claude Code session, run:

```text
/plugin marketplace add doodledood/manifest-dev
/plugin install manifest-dev@manifest-dev
```

Codex, Pi, OpenCode, and Cursor (and with it Grok Bot) install it too ([other CLIs](#other-clis)). Every skill also works on its own: `npx skills add doodledood/manifest-dev --skill figure-out` installs just one.

## Start with one real question

In the repository you want to work on:

```text
/figure-out why do half my background jobs silently stall?
```

Ask about the bug you keep putting off. When a term or a step is unclear, ask `/manifest-dev-help`: it answers any question about manifest-dev in plain, simple English, with the reason behind each part.

## One piece of work

**First, it works out what you mean.** Ask `/figure-out` why something happens, and it digs into it and answers. Ask it to make or improve something, and it first says what it takes the thing to be for, or asks what you want from it when nothing in the project tells it. Then it asks what would make you turn the result down. It reads your code and what your project has written down, such as past decisions, and asks only what you alone can answer, with its likely answer first. When you ask for a particular method or feature and much depends on it, it tells you once what that costs and what it would do instead, and your answer stands. For a new page or screen, it then shows you two or three prototypes that each get you what you want in a different way, recommends one, and you pick. The details inside are its to settle, and it tells you which choices it made.

**Then you agree what done means.** `/define` writes a Manifest: the intended result (Outcome), pieces of work (Deliverables), their acceptance claims (Acceptance Criteria), and rules across the work (Global Invariants). It separates your hard requirements from the agent's working targets and methods. Pass `--goal` (`/define --goal`) when you want a standalone copyable goal of at most 4,000 characters without `/do`.

**It builds toward the agreed result.** `/do` requires fresh evidence for the Outcome and every current check. It can correct its own working targets on evidence, reporting the change; your hard requirements need your authorization to change. `/do` assumes you are away: it decides without asking, reports the decisions it made for you, and raises a blocker as soon as it finds one.

`/auto` runs all three steps in one go.

**What you review: a pull request that shows the change working.** When the work ships as a pull request, its top reads in about a minute. It says what changed and why, shows the change working with screenshots or command output, and lists the decisions it made for you. Near the bottom sit any run friction or blockers encountered, the old problems the run fixed on the way, and the debt it left: what it could not fix there, such as a problem that is a project of its own, an unrelated one the project's own rules keep out of the pull request, or a paid check it did not run.

## A project that remembers

`/setup-project`, run once, gives your project a **North Star**: one file that says what the project is for and for whom, how it measures progress, and what it never does. The choices made along the way go in decision records. Every session reads it before it decides what's worth doing.

It also keeps the project's words, decisions, and checks: a glossary of its terms, a record of each decision and why it was made, and one command that checks the project still works. That command is recommended, not required: a project that already verifies its own way keeps doing so. Every run keeps these current where its work touches them. When the same kind of mistake comes back, a run looks for the design in which it can't happen, and adds a check only where no design can hold it. It fixes the old problems its work runs into in the same pull request; only one that is a project of its own is left, and offered to the next change through that code. When a team repository rejects committing shared setup, `/setup-project --user` installs portable personal principles skills — rules for one area of work, such as code or design, named `personal-<area>-principles` — that yield silently to repository rules and stay off pull requests. For repository-specific notes, `/setup-project --private` opts the repository into zero repo writes or an out-of-repo private store for glossary, decisions, direction, and verification notes.

## A shared queue

**Work waits as Tickets anyone can pick up.** A Ticket carries all a person or an agent needs to do one piece of work and know it's done. `/ticket-up` writes them into GitHub Issues, files in the repository, or a tracker you describe. `/next-ticket` chooses what to start by comparing what the project loses while other work waits. You can tell it how much time or budget you have and whether work can resume.

## Coordinate an outcome or run a queue

`/orchestrate lending` proposes a plan over the lending effort's ready Tickets and waits for approval by default. `--autonomous` runs within the assignment without those plan approvals. A finite queue assignment ends when its work is exhausted; the flag does not turn it into ongoing project operation.

For outcome coordination, give the outcome, relevant evidence, and limits. For example:

```text
/orchestrate help readers get the next available book without volunteer chasing.
Use the lending report and support cases. You may investigate and propose work.
I retain product direction, final acceptance, sending, and spending. Work this round only.
```

The coordinator can commission inquiry or delivery, read results, and continue, wait, ask, or finish. Every independently managed job gets a Ticket before dispatch. Related source messages can form one case; routine reasoning needs no separate Tickets. Completed code is delivery evidence. Whether people use it and achieve the intended result is a separate question.

One status page shows progress, evidence waits, and what needs you. A wait names its recommendation, evidence, risk, and next step. Continuation uses an available host wake or a manual resume; manifest-dev adds no scheduler. Missing evidence or access gets a concrete acquisition step or ask.

## Decide what to delegate

Review looks broadly for defects and material costs in using or maintaining the result. By
default, findings and severity labels are evidence about those requirements; the executor can
reject a finding with supported reasoning. A deliberately required review threshold or approval
still binds. Real failures and missing necessary evidence prevent completion, and supported
review decisions survive a restart unless new evidence changes them.

An **assignment** says what to do now: investigate, review, build, or coordinate. **Delegation** says which decisions it may make inside that work. Existing skill defaults remain; you only need to state adjustments. `/setup-project` reads existing instructions and shows the exact shared or personal text before saving new choices. When you accept coordination, it asks which decisions you keep. A run with no person present flags those offers and writes nothing. Shared rules live in the project's context file or a reachable companion; personal rules stay in your private instructions.

You can delegate visual direction and still retain acceptance of the rendered result. Accepting a version does not accept a materially changed version. Technical delegation also preserves a team's required review. A worker keeps the intent, evidence, and current authority through handoffs and stops dependent work at a retained decision.

**Auto** on a Ticket permits full completion under its grant and repository rules. Without Auto, a worker can still investigate a Question or prepare a pull request for a person. It fixes failing checks, including failures on the target branch. It waits in the same thread for any required approval and stays until the pull request merges or closes with the reason recorded on the Ticket. The flag, a tool, a source message, or a new Ticket never supplies wider authority.

Isolated checks can expose instruction defects; reliable sustained project progress, and autonomous business operation in particular, remain to be established through actual use.

## Choose an entry point

Start with `/figure-out` when you are not sure. Bring it a question, a fault or an idea: it works out what you need and names the next step. Otherwise choose what you need; there is no required sequence:

- **Understand a question** — `/figure-out` investigates and recommends. It does not start implementation. Product questions can explore what people are trying to accomplish, what they use today, and what would make them try or keep using a solution.
- **Finish defined work** — `/define` makes a finite Manifest; `/do` executes it. `/auto` combines understanding, definition, and execution when that is the assignment.
- **Prepare a project (or personal setup)** — `/setup-project` connects a repository's direction, words, decisions, and checks, and offers principles skills started from shipped starter principles; `/setup-project --user` sets up portable personal principles skills across projects, and `/setup-project --private` configures `no-repo-writes` (writing no surfaces anywhere) or out-of-repo private surfaces when a team rejects shared commits. `/setup-project` resolves coordination settings only when you want them, and starts no work. `/create-principles-skill` (with `--user` for personal scope) adds or refreshes one area later.
- **Track or work one job** — `/ticket-up` writes a Question Ticket for inquiry or a Shaped Ticket ready for delivery; `/next-ticket` selects one; `/run-ticket` works that exact Ticket. An inquiry can go directly from `/figure-out` to `/ticket-up` without a Manifest.
- **Coordinate work** — `/orchestrate` proposes a queue plan or pursues an explicitly assigned outcome. `--autonomous` acts within that assignment and its limits.

Each choice works on its own, including inside a team that does not use manifest-dev. The [plugin README](claude-plugins/manifest-dev/README.md) explains each skill.

## What it costs

More effort up front, less checking after. manifest-dev is free and open source (MIT). It spends more tokens and time before building than prompting an agent directly, and unattended runs spend them on work you may still turn down. It's built for experienced developers who would rather put the effort in before building than review afterwards. If shipping fastest is all that matters, a plain agent fits better.

## What's in it

Two plugins ship from this repository:

| Plugin | What it covers |
|--------|----------------|
| [`manifest-dev`](claude-plugins/manifest-dev) | Standalone inquiry, finite work (Manifests with `/define` and standalone copyable goals with `/define --goal`), optional outcome coordination, project setup, ticket authoring and execution, first-principles design with composable guides and optional measurement tools (`/design`), artifact review, a state-machine audit of existing code (`/audit-state-machines`), per-area principles skills a team's agents load before design, product or architecture work (`/create-principles-skill`), and the review skills the criteria call on |
| [`manifest-dev-tools`](claude-plugins/manifest-dev-tools) | Pull-request collaboration, hill-climbing an existing artifact toward a goal (`/hillclimb`), UI/UX auditing across an app or subsystem (`/audit-ux`), live customer operational friction (`/audit-customer-friction`) and Jobs-to-be-Done trust and conversion anxiety (`/audit-customer-anxiety`) audits, prompt work, teaching, explaining, and handoff between sessions |

> **Migration notice (`manifest-dev` v17.0.0, `manifest-dev-tools` v11.0.0, OpenCode v17.0.0, Pi package v16.0.0, surfaces v52):** Single-contract slim Delta Manifests restore universal rejection bars (scope ceiling, project checks and runnable user-facing exercise/journeys, substantive cold review, and self-contained PR Proof plus independent PR Lifecycle) directly inside Manifests, returning `/do` to a thin execution loop (retiring `STANDING_REVIEWS.md`, `PR_SHIPPING.md`, and `/do`'s hidden standing completion ledger while preserving permanent GitHub safety and `Repos:` traversal) and collapsing `review-code` into a 3-file standalone outcome-first reviewer retiring the `Bearer Test`. Regenerate any in-flight `16.0.0` or earlier Manifest with `/define`, and run `/setup-project` to upgrade project surfaces to `v52` (two new starter principles: test seams on failure risk in `code.md` and production failure diagnosability in `operations.md`). Earlier (`manifest-dev-tools` v9.0.0, Pi v14.0.0): `/write-goal` was retired with no alias — use `/define --goal` instead.

Each plugin's README lists what it ships.

## Other CLIs

The Claude Code plugins are the source, and the same skill text serves every host: Antigravity, OpenCode, Pi and Cursor read it from the source tree, and Codex installs a generated copy under `dist/`.

| CLI | Install |
|-----|---------|
| Claude Code | `/plugin marketplace add doodledood/manifest-dev`, then `/plugin install manifest-dev@manifest-dev` — [above](#install) |
| Codex CLI | `codex plugin marketplace add doodledood/manifest-dev` — [details](dist/codex/README.md) |
| Pi | `pi install git:github.com/doodledood/manifest-dev@main` — [details](dist/pi/README.md) |
| Antigravity | install both local plugin folders — [details](dist/antigravity/README.md) |
| OpenCode | clone, then add one path to your config — [details](dist/opencode/README.md) |
| Cursor, Grok Bot | copy the two plugin folders into `~/.cursor/plugins/local`; from the Cursor Marketplace, and so in Grok Bot, once it is listed — [details](dist/cursor/README.md) |

Individual skills install into many other agents through `npx skills add doodledood/manifest-dev --skill <name>`.

Decisions behind the multi-CLI design are indexed in [`docs/adr/`](docs/adr/README.md).

## Development

Setup needs Python 3.10+ and Node 22.18+, and Java 11+ only for the ticket protocol model
(`scripts/verify drive ticket-protocol-model`).

```bash
./scripts/setup.sh
source .venv/bin/activate

scripts/check.sh --fix                # lint and format, typecheck, test while iterating
scripts/verify affected               # list the recipes the diff needs
scripts/verify drive property-suite   # core checks on every change, no browser needed
scripts/verify drive browser-fixtures # when affected, requires Chromium
```

See the [pull request process](CONTRIBUTING.md#pull-request-process) for the other affected
recipes and browser setup. Run `python3 scripts/sync_dist.py` after changing plugin components
to keep generated copies in sync.

## Contributing

This is built for its author's own projects and shared as it's used. See [CONTRIBUTING.md](./CONTRIBUTING.md) for how the plugins are put together.

## License

MIT
