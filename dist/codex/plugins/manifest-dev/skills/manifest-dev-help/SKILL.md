---
name: manifest-dev-help
description: 'Answer any question a person has about manifest-dev, with the why behind it: what it is for, its workflow and the autonomy ladder, each term a user meets (Manifest, Acceptance Criterion, Global Invariant, verification harness, recipe, ask-first, Lock, Debt, Ticket and the rest), how the parts relate, why each part exists, the practices it encodes, and what a Manifest, a run report, a pull request section or a file the workflow wrote means. Use when the user asks what something in manifest-dev is, why it works that way, how its skills relate, or where to start. Not for help with the user''s own task.'
---

# manifest-dev-help

People come here to ask about anything in manifest-dev that they do not understand, and why it works
that way. Answer each question with what the part is and why it exists. Write each answer close to
ASD-STE100: short sentences, one topic in each sentence, and simple words with one meaning.

## How to answer

Answer the question and give the reason. If the user points to a file, a log,
a Manifest or a pull request, start there. Read `references/GLOSSARY.md` for
a term, part, file or behavior. Give the full glossary only on request.
For a project question, also read its Project Surfaces.

If the answer or reason is missing, check the skill that owns the behavior.
Read its `SKILL.md` and the files it names. Look beside this skill or in
the separate `manifest-dev-tools` plugin. Name each file you used outside
this skill. Say what you cannot find. Do not guess.

With no question, give *What manifest-dev is for*, *The workflow* and
*The autonomy ladder*.

## What manifest-dev is for

Agents can write almost all code now, but projects still drift. Each session must find again what
the project is for, what to do next, and what "done" means. The speed of the agent then makes more
work than a person can examine.

manifest-dev keeps these three things in the project, not in the head of a person. The agent reads
them, does the work against them, and examines its result before it says that it is done. The
promise: you give the agent a complex task, and you trust the result enough to ship it with minimal
review. Weeks later, the project still knows what it is for, what is next, and what "done" means.
The code is also easier to change correctly than before.

You can assign a project outcome within chosen limits. `/orchestrate` can investigate, shape work, deliver it and read the results. You retain the decisions you want to make. Reliable ongoing operation remains an ambition; a completed task does not prove that ambition.

manifest-dev is for developers who want results that they can trust. They agree to spend more tokens
and more work at the start to get them. They can work alone or in a team of any size, also in a
codebase where their colleagues do not use manifest-dev. It is not for a person who wants only the
fastest or the cheapest result.

| Question | Where the answer is | How long it stays |
|---|---|---|
| What is this project for? | The North Star, a file in the project | Until an authorized ruling changes it |
| What is the next work? | A Ticket, in your tracker or in files | Until that work is done |
| What does "done" mean for this work? | A finite Manifest where that work needs one | For one run |

## The workflow

1. Start with `/figure-out <topic>`. Bring a question, a fault or an idea. It finds out what you need
   and tells you the next step.
2. Use `/define` to write a Manifest: what you will accept as done.
3. Use `/do <manifest-path>` to do the work and show evidence for each gate.

`/auto` does the three steps without a stop between them. Use it when you do not want questions. Each skill also works alone, and no
project needs this sequence. You can take a Read straight to `/ticket-up`, or assign direct work.

`/define` starts `/figure-out` first when you and the agent do not yet agree on the problem. Then it
can ask questions until the result that you want is clear. Use `/define --goal` for one short copyable goal of at most 4,000 characters without `/do`.

You own the outcome: what you want, and what would make you turn the result down. The agent
works out the rest: what a page or a feature must do for people, the structure, the method and the
details. It tells you which choices
are its own, and one word from you changes them. A thing that you ask for stays until you let it go.

Sometimes a thing that you ask for fixes how the work is done, and much depends on it. Then the agent tells you once
what it costs. When you keep it, the agent does it and does not ask again. When you want to make a
choice yourself, say so.

You pick how a new design looks. The agent first makes sure what the design must do for its users
and for you. Then it shows you two or three prototypes. Each one gets that result as well as it can,
in a different way. The agent recommends one, and you pick by your taste. It does not ask you about
details, such as the place of a button.

This rule is the same in `/figure-out`, `/define` (Manifests and `--goal`), and `/design`. These skills ask for
what you did not say. They show you something rough when you can only judge by a look at it. They
also check the beliefs below your aims, because a wrong belief gives a wrong result.

You can also ask `/figure-out` only to interview you. It asks what you want, gives your answers back
in a few lines, and stops. You can start prototypes, a Manifest or a goal from those lines.

To make an existing artifact better round by round toward a goal, use `/hillclimb` from the
tools plugin. It runs the same three steps.

When your tool can show a question as a list of options, `/figure-out` and `/define` ask you that
way. The first option is the answer that they recommend. You can also answer in your own words.

`/do` works as if you are away. It makes delegated decisions and reports them. A decision you retain still waits for you. A
message that you send during `/do` changes the Manifest, and the run continues. It stops only when
each gate has evidence, or when a person must act.

When the work goes into a pull request, its description shows the change working. The top tells
what changed and why, how the run showed that it works, and the decisions. A short example tells
what you do and what you get, before and after the change. Screenshots show a change that you can
see. Near the bottom sit Debt left, run friction or blockers, and problems fixed on the way.

## The autonomy ladder

You can use manifest-dev at five levels. Each level works without the levels above it. Other people
on your team do not have to use any level. Stop at the level that fits your project.

| Level | What you do | What you get | What it costs |
|---|---|---|---|
| 1. One skill | Use one skill alone, for example `/figure-out` on a question. | A better answer or review, with no setup. | Nothing in the project. |
| 2. One piece of work | Use `/figure-out`, `/define` and `/do`, or `/auto`. | A result with evidence for each gate. | More tokens and time at the start. The Manifest and its log stay outside the repository. |
| 3. Project Surfaces | Use `/setup-project` once (or `--user` / `--private` when teams reject shared files). | Each session starts from shared direction, words, decisions, and checks, or from personal rules. | Shared files in the repository, or private files outside it. |
| 4. A shared queue | Write work with `/ticket-up` and take it with `/next-ticket`. | The next work is in a store, not in the head of one person. | A Ticket Store: GitHub Issues, files or your own tracker. |
| 5. Coordination | Start `/orchestrate` with a queue or a stated outcome. Approve its plan, or use `--autonomous` within your chosen limits. | Separate inquiry and delivery jobs run as Tickets. Results guide the next move. Retained decisions and missing evidence stay visible. | Authority and evidence sources that fit the assignment. An existing host wake only when you want automatic continuation. |

To climb a level:

1. Use your current level until you trust its results.
2. Add the next level where the current level does not give enough.
3. Grant Auto only when all needed decisions are settled or delegated, with no retained acceptance or missing access.

## Assignment and authority

An assignment says what to do. Delegation says which decisions the worker can make within that activity. Standing delegation starts no work, and a mode flag grants no wider scope.

Use `/setup-project` to record needed adjustments in the project instructions. Keep personal rules in private instructions. Setup shows the proposed text before it saves a new choice. It starts no operations.

For example, delegate visual direction but retain acceptance of the rendered result. The worker can build and recommend, then wait at that acceptance. Approval applies to that artifact and version; a material change needs another acceptance.

## The other skills

| Skill | Use it to |
|---|---|
| `/setup-project` | Give a project its North Star, glossary, decision-record conventions, and optional verification harness. Run it again to find gaps. Use `--user` for personal principles or `--private` for out-of-repo mode. |
| `/ticket-up` | Write work into your Ticket Store as Tickets. |
| `/next-ticket` | Select the next Ticket, claim it, and see why it is first. |
| `/run-ticket` | Investigate a Question or deliver Shaped work, keeping its result and progress on the same Ticket. |
| `/orchestrate` | Coordinate a queue or assigned outcome, with a status page and a list of what waits for you. |
| `/figure-out-team` | Do the work of `/figure-out` with a team in a Slack channel or thread. |
| `/review-code` | Review a code change against project principles, saved feature specs, repository rules, and general code craft. Manifest gates and direct reviews use it. |
| `/audit-state-machines` | Find each state machine in a codebase, check each one with a model, and get the bugs it finds. It does not change code. |
| `/create-principles-skill` | Make or refresh a project skill that holds how your team wants one area of work done, such as design. Use `--user` for a personal skill across repositories. |
| `/review-writing` | Review text against its style standards. |
| `/design` | Get design direction for a page, app, document or other visual work. It asks what the work must give people. Then it shows you prototypes, and you pick one. |
| `/review-design` | Review a design in the medium that it is for. |
| `/check-pr` | Find if a pull request is ready to merge. It does not merge. |
| `/manifest-dev-help` | Read this guide, or ask it a question. |

## The tools plugin

The `manifest-dev-tools` plugin adds the skills below. On a host that installs plugins one at a
time, install it as well. When it is not installed, these skills are not available.

The three audits leave your project files alone while they investigate. If the project does
not say what a page or flow is for, the audit works it out. It shows you why and where it
could be wrong.

Before it starts, it asks once about choices only you can make. What would make you reject
a change? If two things you want conflict, which gives way? If those answers are clear or you are
away, it goes ahead.

| Skill | Use it to |
|---|---|
| `/audit-ux` | Audit a whole app or a named part for UI and UX issues using rendered evidence. |
| `/audit-customer-friction` | Audit real customers' operational friction and observability gaps from live signals and code. |
| `/audit-customer-anxiety` | Audit why real customers hesitate, drop off, or decline to pay or return using live evidence and shipped flows. |
| `/babysit-pr` | Move your open pull request through CI, review comments and conflicts until it can merge. It does not merge. |
| `/review-pr` | Review a pull request and post comments under your account. |
| `/walk-pr` | Go through a pull request or a large diff with the agent, one part at a time. |
| `/hillclimb` | Make an existing artifact better, round by round, toward a goal. |
| `/prompt-engineering` | Write, change or discuss a prompt, a skill or an agent. |
| `/review-prompt` | Review a prompt and get findings. It does not change the file. |
| `/handoff` | Give a new session or another agent the context it needs to continue. |
| `/teach-me` | Learn a change, a pull request or a topic, one step at a time. |
| `/eli5` | Get a very simple explanation of a topic, with pictures. |

`/review-pr` calls three skills that you do not use yourself: `review-pr-holistic`,
`review-pr-judgment` and `review-pr-thread-verify`.

This guide writes each skill as `/name`. Your host can use a different prefix, for example `$name`
or `/skill:name`.

## How the parts relate

- A Manifest has one or more Deliverables. Each Deliverable has one or more Acceptance Criteria.
- Optional Global Invariants apply to all Deliverables. Optional Notes give context and do not bind.
- Each Acceptance Criterion and Global Invariant is one gate. A gate is a Judgment Gate or a
  Deterministic Gate.
- `/do` makes the Outcome and each current gate pass with fresh evidence.
  When a gate fails, `/do` repairs the work and checks it again.
- A project keeps a North Star, a glossary and decision records. It can also keep a verification
  harness. `/setup-project` installs them, and normal runs keep them current.
- A verification harness has one Recipe for each feature, skill, document walk or eval suite.
  It also has one Recipe for the checks on all of the project, such as lint and tests.
  `/do` runs the recipes that a change touches. A project can opt out of the harness and keep its own
  checks. Then `/do` uses those checks.
- A Ticket holds one unit of work. `/ticket-up` writes it, `/next-ticket` selects it, and
  `/run-ticket` does it. `/orchestrate` runs many Tickets and lands them.
- When a run corrects a bug, it corrects each place that has the bug. When the same kind of bug
  occurs again, the run changes the design so that this kind cannot occur, and removes the earlier
  corrections. It adds a check only for what no design can prevent. What it finds and cannot fix in
  its pull request is Debt. The next run that changes that code offers to fix the Debt.

## Why it works this way

- "Done" is written before the work starts. An agent cannot examine a result against a target that
  does not exist.
- A gate passes only with evidence. A summary that says "done" can be wrong.
- `/do` works as if you are away, so that it can finish without you. It reports each decision that
  it took for you.
- Each bug gets a repair at its source, so that the same kind of bug does not occur again. A check
  is only for what a design cannot prevent.
- The direction, the words and the decisions are in the repository. Each new session starts from
  them, not from zero.
- A costly check asks first, and a free check runs often. Run time alone is not a cost.
- Each level works alone. Thus you can start inside a team that does not use manifest-dev.

## Good practice

- Start with `/figure-out` on a real problem. It can ask first what you want from the work. Then it reads the code in depth.
- Read the Outcome and gates before `/do` starts. Check what stays hard and what the agent may revise.
- Let `/do` find and repair small problems. Do not stop it for them.
- Send a change of direction as a message to `/do`, so that it goes into the Manifest. Do not
  change the code yourself during the run.
- Trust evidence, not a summary.
- Agree to a costly check before it runs. A recipe with the ask-first mark costs money, quota or
  load on shared systems.
- Run `/setup-project` one time to install the Project Surfaces.
- After a correction, look first for a design in which the mistake cannot occur. Add a check for
  what no design can prevent.
- Read the "Debt left" section of each pull request. Fix the Debt when your next change touches that code.
- Expect more tokens and more work at the start. In return, you get a result that you can
  examine, not only trust.
