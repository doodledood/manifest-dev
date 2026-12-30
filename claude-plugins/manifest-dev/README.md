# manifest-dev

Hand your agent a task. Get back work you can trust. This plugin is the workflow: your agent works out what you mean, writes down what done means, and requires evidence that the intended result and current checks hold. Use an individual skill, finish defined work, or coordinate an assigned project outcome within the decisions you delegate.

[See it explained →](https://doodledood.github.io/manifest-dev/) Each part works on its own, and nobody else on your team has to use it.

In Claude Code:

```text
/plugin marketplace add doodledood/manifest-dev
/plugin install manifest-dev@manifest-dev
```

In Cursor, install **Manifest Dev** from the [Cursor Marketplace](https://cursor.com/marketplace) once it is listed, or copy this folder into `~/.cursor/plugins/local/manifest-dev` and run **Developer: Reload Window**. The [Cursor install guide](https://github.com/doodledood/manifest-dev/blob/main/dist/cursor/README.md) has the steps and the listing status.

> **Migration notice (v17.0.0, surfaces v52):** Single-contract slim Delta Manifests restore universal rejection bars (scope ceiling, project checks and user-facing exercise/journeys, substantive cold review, and self-contained PR Proof plus independent PR Lifecycle) directly inside the 4-section Manifest (`Intent`, optional `Invariants`, `Deliverables`, optional `Assumptions & Notes`), returning `/do` to a thin execution loop (retiring `STANDING_REVIEWS.md`, `PR_SHIPPING.md`, and `/do`'s hidden standing completion ledger while keeping permanent GitHub runtime safety and `Repos:` traversal) and collapsing `review-code` into 3 standalone outcome-first files (`SKILL.md` + conditional `references/state-machines.md` and `references/defect-class.md`, retiring `Bearer Test`). Regenerate any in-flight `16.0.0` or earlier Manifest with `/define`, and run `/setup-project` to upgrade project surfaces to `v52` (`code.md` test-seam and `operations.md` production-diagnosability starter principles).

Review defaults assess the promised result and its supported use and maintenance. Findings are
evidence, while deliberately required review policies remain binding. Execution keeps supported
dispositions through recovery and finishes only with valid evidence and required build work settled.

## Choose an entry point

Start with `/figure-out` when you are not sure. Bring it a question, a fault or an idea: it works out what you need and names the next step. Otherwise choose what you need; there is no required sequence:

- **Understand a question** — `/figure-out` investigates and recommends. It does not start implementation. Product questions can explore what people are trying to accomplish, what they use today, and what would make them try or keep using a solution.
- **Finish defined work** — `/define` makes a Manifest, a finite contract stating the work and its acceptance checks; `/do` executes it. `/auto` combines understanding, definition, and execution when that is the assignment.
- **Prepare a project (or personal setup)** — `/setup-project` connects a repository's direction, words, decisions, and checks, and offers principles skills started from shipped starter principles; `/setup-project --user` installs portable personal principles skills across projects without touching any repository, and `/setup-project --private` configures `no-repo-writes` (writing no surfaces anywhere) or out-of-repo private surfaces when a team rejects shared commits. It resolves coordination settings only when you want them, and starts no work.
- **Track or work one job** — `/ticket-up` writes a Question Ticket for inquiry or a Shaped Ticket ready for delivery; `/next-ticket` selects one; `/run-ticket` works that exact Ticket. An inquiry can go directly from `/figure-out` to `/ticket-up` without a Manifest.
- **Coordinate work** — `/orchestrate` proposes a queue plan or pursues an explicitly assigned outcome. `--autonomous` acts within that assignment and its limits.

## One piece of work

Four skills cover one piece of work, and each is useful on its own:

| Skill | What it does |
|-------|--------------|
| `/figure-out` | Works out what you mean. It reads your code and what your project has written down, such as past decisions, finds the question that decides the work, and asks only what you alone can answer, with its recommended answer first. You say what you want and what would make you turn the result down; it digs for the second part, since most of that goes unsaid. It works out the rest, including what a page or feature is for, and says which choices are its own. When you ask for a particular method or feature and much depends on it, it tells you once what that costs and what it would do instead, and your answer stands. For a new design it shows you two or three prototypes that each get you what you want in a different way, recommends one, and you pick. It checks the beliefs your aims rest on, and for a bug it looks for the whole class first. Ask it to interview you, and it only draws out what you want and plays it back. It holds a position under pushback and changes it on evidence. Useful on its own, whether or not anything gets built after. |
| `/define` | Writes the intended Outcome, Deliverables, hard requirements and revisable working claims, with explicit `Check:`/`Evidence:` where a source requires a method or the proof seam is non-obvious. Calls `/figure-out` first if the work isn't understood yet, and asks in rounds until the result you want is precise. Before you see it, a fresh context checks it against the session and the rules it was written under. You judge it by its summary, which takes one reading and lists every number the work will be held to; the Manifest itself is for the agent that does the work. Pass `--goal` (`/define --goal`) when you want a copyable standalone goal of at most 4,000 characters to paste into a goal field without `/do`. In `--goal` mode, it reads project rules without editing files, leaves making two or three visual prototypes to the agent that builds the work, and offers cuts or a direct upgrade to a full Manifest if the work outgrows 4,000 characters. |
| `/do` | Thin execution loop that establishes the Outcome and every current Acceptance Criterion and Global Invariant on fresh evidence while keeping permanent GitHub runtime safety and `Repos:` traversal. Revises working claims through evidenced amendment while preserving hard requirements. |
| `/auto` | Runs all three in one go, without stopping for approval between them: `/auto <task>`. It asks nothing along the way; what needs you comes back as a blocker or in its report. |

Asking `/figure-out`, `/define` or `/auto` to make an existing artifact as good as it can be for its goal — a hill-climb — loads climb guidance. That guidance proves the measure before the first round, keeps a change only on a confirmed gain, tries changes the way the cost of measuring allows, and stops when rounds bring no confirmed gain. `/hillclimb` in the tools plugin (install `manifest-dev-tools`) starts one directly with the same guidance: use it when you want a climb without phrasing the request yourself.

`/do` assumes you are away for the whole run, even after you send it a steering message. It decides without asking and reports the decisions it made for you and why. It raises a blocker as soon as it finds one — including a hard requirement its measurements show is out of reach, which needs your decision — and carries on with work that doesn't depend on the answer. Before broader work starts, it may grow the planned change when that serves your outcome; your intended result and hard requirements stay protected. Agent-selected claims and checks may change on evidence, with the revision reported and affected evidence refreshed.

It consults the standards its checks refer to before making the choices they constrain, and
carries applicable evidence and finding dispositions into continued reviews. External comments
receive substantive judgment: a correct but optional nit can be declined with a reason. Required
checks and approvals still have to clear; a local rejection does not make a pull request mergeable.

Before it builds, `/do` points the host's goal-setting or continuation capability at the Manifest, so an interrupted run resumes against the same file. Where the host has neither, it prints the same completion contract for you to apply.

It finishes through `done`, which reports the work, or `escalate`, which hands unresolved blockers to you once no useful independent work remains. Neither is invoked by hand. When the work ships as a pull request, its top reads in about a minute: what changed and why, the change shown working, and the decisions made for you. Near the bottom sit the debt left — what the run could not fix there, such as a problem that is a project of its own or a paid check it did not run — along with any run friction or blockers encountered and the old problems the run fixed on the way.

## A project that remembers

One skill sets the project up:

| Skill | What it does |
|-------|--------------|
| `/setup-project` | Gives the project a North Star — what it is for and for whom, how it measures progress, and what it never does — plus a glossary, decision-record conventions, principles skills for the areas it works in — started from shipped starter principles you can take, change or strike — and one command that checks the project still works, with the wiring that makes every session read them. It seeds them from the project's history where there is any. Run again on a set-up project, it audits the whole setup and offers each gap. Pass `--user` to configure portable user-level principles skills (`personal-<area>-principles`) across hosts with zero repository edits, or `--private` to opt a repository into `no-repo-writes` or out-of-repo private surfaces under `~/.manifest-dev/projects/<repo-key>/`. `/figure-out` offers it when the setup is behind, so you rarely type it. |

The check command is recommended, not required. A project that verifies its own way opts out, and runs then use the project's own tests and scripts and never add the command. Where it is kept, it reads one recipe — a short file saying how to exercise one thing — per feature, skill, document, eval suite, and the checks run across the whole tree. A check that costs money, quota, or effects outside the repository asks first.

In shared setup, all of these are plain files committed with the project. By default the North Star is `NORTH_STAR.md`, the glossary `CONTEXT.md`, decision records live in `docs/adr/`, the check command is `scripts/verify` with its recipes in `verification/recipes/`, and principles skills sit in the project's skills folder for its host; the project's context file points every session at them. With `--user`, personal principles skills write only to your host's user skills directory and user context file; with `--private`, mode and optional private surfaces live strictly outside the repository under `~/.manifest-dev/projects/<repo-key>/`. A run's own log stays outside the repository, and the debt it leaves is listed in its pull request and on its Ticket.

The same commands keep the codebase easier to change, with nothing extra to run:

- **Design before code** — `/figure-out` sketches the shape of a change, compares a second one, and screens both for patterns the next agent would copy; `/define` puts a behavior-preserving restructuring first when the area resists the change.
- **Bugs are solved where they come from** — at every bug, `/figure-out`, `/define`, and `/do` look for what lets it happen and fix it in every place it sits. When a kind of bug comes back, a design in which it can't happen replaces the earlier fixes. A type, lint, or test covers only what no design can hold, and your project's own rules win.
- **Debt stays visible** — a run fixes the old problems it meets in its own pull request; what it cannot or should not there — a project of its own, named with the design that would end it, something that needs you, or an unrelated problem the project's own rules keep out of the pull request — is listed when it finishes and in the pull request, and the next change on that path is offered the fix.
- **Earlier work is not lost** — sessions on a repository start from what earlier ones ruled and found, and runs keep the glossary, decisions, and checks current where their work touches them.

## A shared queue

Two skills write and pick the work:

| Skill | What it does |
|-------|--------------|
| `/ticket-up` | Writes work as Tickets — from a finished Manifest, a direct request, an open question, or findings from other work — into GitHub Issues, files in the repository, or a tracker you describe. A Ticket carries everything a person or an agent needs to do one piece of work and know it's done. |
| `/next-ticket` | Compares the cost of waiting under any limits you give. Claims one Ticket and explains the pick, or leaves work free if you can't make useful progress and a claim would block someone else. |

## Coordinate an outcome or run a queue

`/orchestrate lending` proposes a plan over the lending effort's ready Tickets and waits for approval by default. `/orchestrate lending --autonomous` runs within the assignment without those plan approvals. A finite queue assignment ends when its work is exhausted; the flag does not turn it into ongoing project operation.

For outcome coordination, give the outcome, relevant evidence, and limits. For example:

```text
/orchestrate help readers get the next available book without volunteer chasing.
Use the lending report and support cases. You may investigate and propose work.
I retain product direction, final acceptance, sending, and spending. Work this round only.
```

The coordinator can commission inquiry or delivery, read results, and continue, wait, ask, or finish. Every independently managed job gets a Ticket before dispatch. Related source messages can form one case; routine reasoning needs no separate Tickets. Completed code is delivery evidence. Whether people use it and achieve the intended result is a separate question.

**Auto** on a Ticket lets an unattended worker land it within the grant and repository rules. Without Auto, a person must merge or grant that authority. The worker fixes failing checks, including failures on the target branch. For a required review or decision, it waits in the same thread. Answer the coordinator there. It relays your answer to the worker, which stays until the pull request merges or closes with the reason recorded on the Ticket. `--autonomous` skips plan approvals only. It grants no merge rights.

Find `Status page:` on the effort's tracking issue or in `tickets/<effort>/README.md`. The page shows progress, what needs you and why, and the next step. For an outcome wait, check that step for a scheduled wake. If none is available, return to the same conversation with the requested evidence or decision and ask the coordinator to resume the assignment. manifest-dev adds no scheduler.

## Decide what to delegate

An **assignment** says what to do now: investigate, review, build, or coordinate. **Delegation** says which decisions it may make inside that work. Existing skill defaults remain; you only need to state adjustments. `/setup-project` reads existing instructions and shows the exact shared or personal text before saving new choices. When you accept coordination, it asks which decisions you keep. A run with no person present flags those offers and writes nothing. Shared rules live in the project's context file or a reachable companion; personal rules stay in your private instructions.

You can delegate visual direction and still retain acceptance of the rendered result. Accepting a version does not accept a materially changed version. Technical delegation also preserves a team's required review. A worker keeps the intent, evidence, and current authority through handoffs and stops dependent work at a retained decision.

Isolated checks can expose instruction defects; reliable sustained project progress, and autonomous business operation in particular, remain to be established through actual use.

## Review and verification

Manifest gates call these when the work touches their surface; you can also invoke them directly:

| Skill | What it does |
|-------|--------------|
| `/review-code` | Standalone outcome-first code review anchored on repository principles, saved feature specs, context-file rules, cross-site/contract/intent/type proof checks, and a concise inline craft floor, with conditional `references/state-machines.md` and `references/defect-class.md` and optional `focus=` narrowing (`focus=change-intent`, `defect-class`, `state-machines`, or any named concern). How it reviews is its own call; Manifest gates say what to accept. |
| `/review-writing` | Reviews prose against this project's writing standards, in whichever register the text is in. |
| `/review-design` | Reviews artifacts using the delivered medium, applicable access and fidelity standards, bounded machine checks, and exercised behavior. Covers UX and usability as well as visual design, judged first against the intended experience, what the artifact is meant to give its audience, written down with each line marked `stated`, `stated (delegated)`, or `inferred`. Reports findings and unavailable verification. Findings that share one cause are reported once under it, and a project rule the evidence shows harming people gets a finding of its own, for its owner to decide; style defaults alone are not failures. Manifest gates call it when a change alters something a person sees, and `/review-pr` calls it on pull requests too. |
| `/check-pr` | Inspects a pull request's state and reports whether it's ready. Read-only; never merges. |
| `/audit-state-machines` | Finds every state machine in a codebase — a status, or flags that act as states, explicit or implicit — rebuilds each from all its writers, checks every state against every event, and reports each bug it confirms on the real code, with the fix. Changes no code, and offers to turn the findings into Tickets. `/review-code`'s `references/state-machines.md` applies the same check to a change. |
| `/create-principles-skill` | Creates or refreshes one area's principles skill — a project skill (`<area>-principles`), or with `--user` a portable user-level skill (`personal-<area>-principles`) that works across repositories without writing inside any repository — holding how the team or you want that area's work done, each line a principle with its reason and when it yields, starting from shipped starter principles and written only on a person's yes. With no area named, it offers the areas worth one. |

## First-principles design

`/design` supplies standalone art direction, information design, and interaction design from the person an artifact is for, the moment they meet it in, and its subject. The moment sets the feeling and how strong it should be — a first glance, a meeting, a working day each want something different — and the subject and the audience's world supply the visual idea, palette, type, and texture instead of a house style. A request that names the intensity it wants overrides the moment's default.

Before a new composition or substantial redesign, `/design` infers artifact uses and creative directions from the brief, honoring explicit choices. It selects concise guides from two linked indexes: [artifacts](skills/design/references/artifacts/index.md), organized by how people use the work, and [creative directions](skills/design/references/directions/index.md), organized by the feeling it should create. For substantial work, it briefly states the approach and why. Where the outcome is open it asks what the work must give people and what would make you reject it; then it shows two or three prototypes that each reach that outcome in a different way, recommends one, and builds the one you pick. It settles the details itself and names the ones you might change. Both repertoires allow combinations and approaches beyond the listed examples. App guidance covers coherence across screens; individual screen guides address their particular uses.

For example, a cinematic landing page combines the cinematic direction with landing-page guidance. An editorial collection can add playful discovery, while a reference tool can combine precision with interactive exploration. Naming a direction selects it without requiring a separate skill. Narrow refinements keep their scope.

For a concrete design question, `/design` also exposes [optional instruments](skills/design/references/instruments/index.md): local analysis of supplied images, HTML, text, and structured observations. The agent obtains artifacts and interaction evidence using the tools available in its environment. The model chooses what applies and keeps judgment over the result. There is no required suite, universal score, or fixed refinement loop. Coverage and limits travel with the observations; better numbers can still make a design worse. Dependencies and examples are in the instrument usage guide.

Technical implementation stays with the invoking agent; `/review-design` evaluates the result. The design skill has no dependency on the evaluator.

```text
/design explain these experiment results to a PM as a compact visual ELI5 page
/design turn this outline into clean HTML slides with purposeful motion
```

## Conversation

These run `/figure-out`'s deliberation with people who can't share one session:

| Skill | What it does |
|-------|--------------|
| `/figure-out-team` | Runs the same deliberation in a Slack channel or thread, for people who can't all sit in one session. Start it from your own session with `/figure-out-team <topic>`; it infers the channel or thread and who takes part, or asks you once. It needs Slack access in your host, such as a Slack connector or MCP server you set up there first; with it, it posts each question to the team with its recommended answer, lets the owner named by Slack handle overrule, and posts a wrap-up there when the deliberation lands. |
| `poll-slack` | Reports what's new in a channel or thread since a cursor. Called by `/figure-out-team` rather than invoked by hand. |

## Help

One skill answers questions about manifest-dev itself:

| Skill | What it does |
|-------|--------------|
| `/manifest-dev-help` | Explains manifest-dev in plain, simplified English: what it is for, the workflow, the independent paths from one skill to outcome coordination, every term you meet with why it exists, and good practice. Ask it what a recipe, a gate, or a Lock is, or point it at a Manifest or a pull request and ask what something means. |

## How it fits together

A Manifest states the intended **Outcome**, deliverables and every acceptance claim that would make you reject the finished work. Hard claims preserve explicit requirements; working claims describe the agent's current interpretation. Checking methods are optional unless required by a source or non-obvious, and remain revisable unless stated in a hard claim. `/do` owes fresh evidence for the Outcome and every current gate. Overall plan approval does not freeze the agent's chosen metrics or methods.

The Manifest is the source of truth for a run. Feedback during `/do`, or after it finishes, amends the Manifest rather than being applied straight to the code.

## Manifest sections

A Manifest has up to four sections (only `Intent` and `Deliverables` are always present):

| Section | Purpose | IDs |
|---------|---------|-----|
| `## 1. Intent` | The **Outcome** `/do` owes and **Out of bounds** exclusions (binding), the **Problem** and revisable **Appetite**, plus optional fields (`Expected outcome & check` — non-binding product intent — `Repos:`, `PR:`, `Branch:`, `Register:`, `Climb:`) | `OUTCOME` |
| `## 2. Invariants` *(optional)* | Cross-cutting obligations, compact scope ceiling, project checks and substantive cold review bars, hard exclusions, and safety/authority bounds | `INV-G{N}` |
| `## 3. Deliverables` | Work items, each exercised end to end, with their Acceptance Criteria as gates (including runnable user-facing exercise, self-contained PR Proof, and independent PR Lifecycle where applicable); the least-proven come first so a wrong direction shows early | `AC-{D}.{N}` |
| `## 4. Assumptions & Notes` *(optional)* | Unresolved assumptions and `(auto)` user's calls (`ASM-{N}`), plus optional non-binding `Notes:` leads (such as the UI `design` skill lead). They bind nothing and never waive the Outcome or a hard claim | `ASM-{N}` |

The gates are the Global Invariants and each Deliverable's Acceptance Criteria. Each gate states its explicit authority (`hard` or `working`), falsifiable claim, optional `Check:`/`Evidence:` (omitted when obvious from the claim, included for source-required methods or non-obvious proof seams), and required kind (`Judgment gate.` or `Deterministic gate.`). Every rejection bar lives directly in the Manifest, while `/do` stays a thin execution loop enforcing permanent GitHub safety and multi-repo `Repos:` traversal.

## Example manifest

An abbreviated Manifest for adding authentication:

````markdown
# Definition: User Authentication

## 1. Intent
- **Outcome:** People sign in to access their own data; unauthenticated callers cannot read it.
- **Problem:** Anyone with the app URL reads every user's data — there is
  no login at all.
- **Appetite:** Session auth over the existing endpoints, not an identity
  subsystem.
- **Out of bounds:** OAuth providers, account recovery, role permissions.

## 2. Invariants

### INV-G1 — Passwords are never stored in plaintext

Authority: hard — the application's security rules prohibit storing plaintext passwords.

Stored credentials contain password hashes, never plaintext passwords.

Why: a plaintext password in the store is unrecoverable once shipped — every other auth
control is downstream of this one.

Judgment gate.

## 3. Deliverables

### Deliverable 1: Login round-trip

*What it is, and how it is exercised end-to-end:* signing in from the browser and reaching a
protected page — the credential check, the cookie, and the redirect exercised together.

#### AC-1.1 — POST /login returns a session for valid credentials

Authority: hard — the request requires a working login for valid credentials.

Valid credentials establish a session the protected routes accept.

Check: Run the login integration test and follow its session into a protected route.

Deterministic gate.

#### AC-1.2 — Invalid credentials fail cleanly

Authority: working — reject invalid credentials without an internal error or data exposure.

Invalid credentials are rejected cleanly and never grant access.

Judgment gate.

## 4. Assumptions & Notes
- **Notes:** Middleware-based auth with signed httpOnly session cookies fits the existing Express endpoints.
````
