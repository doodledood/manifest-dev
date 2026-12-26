# manifest-dev

manifest-driven workflows for Claude Code. `/define` interviews you and writes a slim Delta Manifest (or a standalone copyable goal with `--goal`); `/do` executes the Manifest and establishes its Outcome, gates, and built-in standing completion ledger on fresh evidence.

## Language

**Manifest**:
A finite slim Delta Manifest produced by `/define` (four sections: `## 1. Intent`, optional `## 2. Invariants`, `## 3. Deliverables`, optional `## 4. Assumptions & Notes`) stating the Outcome owed, task-specific Deliverables and sourced hard or revisable working acceptance claims, explicit `Authority:` and declared gate kinds, optional `Check:`/`Evidence:` where non-obvious or source-required, `ASM-*` assumptions/bearer-test omissions, and optional non-binding `Notes` — omitting boilerplate scope, project-check, review, and PR scaffolding owned by `/do`'s built-in standing completion ledger.

**Outcome**:
The requested result a Manifest owes, for whom and in what circumstances. It is assessed directly as judgment ID `OUTCOME`, in addition to current gates and `/do`'s standing completion ledger. It preserves the source-supported result and hard requirements; operational interpretations stay in working gates. Its assessment method is omitted when obvious and remains revisable unless explicitly required.
_Avoid_: Proxy, metric, implementation plan.

**Deliverable**:
A slice a `/define` session commits to producing that can be finished on its own and exercised end-to-end, so its Acceptance Criteria judge whether it works rather than whether it exists.
_Avoid_: Story, ticket, feature.

**Acceptance Criterion**:
A verifiable gate paired with a specific Deliverable.
_Avoid_: Test, check, requirement.

**Global Invariant**:
A property that must hold across all Deliverables in a Manifest.
_Avoid_: Constraint, rule.

**Gate**:
An Acceptance Criterion or a Global Invariant — something `/do` must make hold, with evidence, before it reports completion. Each gate has one Gate Text, one declared kind, judgment or deterministic, and Authority that is hard or working, marked part by part where one claim carries both. Hard claims preserve deliberate requirements and applicable obligations; working claims can be amended on evidence while preserving the Outcome and hard requirements.
_Avoid_: Check, test, requirement.

**Known Assumption**:
A Manifest entry (`ASM-*`) under `## 4. Assumptions & Notes` recording an unresolved assumption, material `(auto)` choice, or audited bearer-test omission of an advisory standing review dimension, with its reason, alternative and impact if wrong. Source authority lives in each gate, not only here; an assumption cannot waive the Outcome or a hard requirement. The Manifest states current understanding, while its change history lives in the execution log.
_Avoid_: Note, caveat.

**Quality Gate**:
A specialized task-file quality requirement beyond `/do`'s built-in standing completion ledger that `/define` encodes as an acceptance-style gate.

**Default**:
A domain practice carried in a specialized `/define` task file (such as `HILLCLIMB`, `MEASURE`, `PERF`, `MARKETING`, `RESEARCH`, or `TECH_DESIGN`) that `/define` encodes as a task-specific gate, plain-language Intent/Invariants override, or non-binding note — with any rule whose violation would be unsafe or irreversible always becoming a Global Invariant so it binds.

**Appetite**:
The current size of change a problem is worth — a bound on complexity and surface, independent of time and token cost, revisable prospectively under executor delegation when the benefit to the requested outcome justifies added complexity and maintenance without crossing hard exclusions or requirements.
_Avoid_: Estimate, budget, deadline.

**Task File**:
A per-domain hint file owned by a workflow: `figure-out` task files supply probing fuel, while `/define` task files supply specialized contract rules, plain-language overrides, and domain-specific Quality Gates beyond `/do`'s standing completion ledger.

**Evidence Ledger**:
The compact set of load-bearing claims — each carrying provenance and epistemic status — that a figure-out Read rests on.

**Read**:
The deliverable of a figure-out session: a named conclusion carrying confidence, Evidence Ledger, and overturn conditions — and, when it implies making something, a before-and-after right under the conclusion (a task line and a Before and an After row saying, from the side of the person it is for, what they do and what they get or notice), followed when material bounds, exclusions, or unverified assumptions apply by a compact `Assumptions & bounds` block separating settled operating bounds and `Not owed / out of bounds` exclusions from surviving unverified assumptions.
_Avoid_: Conclusion, verdict, answer.

**Parent-before-child Crux Priority**:
A figure-out question-selection rule that resolves the highest-level unresolved crux before drilling into child details.
_Avoid_: BDFS.

**Intended Experience**:
The note a surface is judged and designed against: per journey, who the person is and how they arrive, what they came for, what the product wants from them at each step, how each moment should feel and how strongly, and each surface's job for the business or project behind it. Each line is marked stated, naming the project's own direction that says it — a saved feature spec (`## Goal`, `## What must hold`, `## Non-goals`) in a recipe, product spec, design doc or `docs/goals/` counts as `stated` for person-confirmed `## Goal` and standing promises/exclusions, `stated (delegated)` for an agent-set `## Goal` under named delegation, while an unconfirmed `## Goal` stays inferred — or inferred, naming what it rests on — product copy, however closely it says a line, yields an inferred one; where nothing states a line, it is rebuilt from the product's own promises and what the project does state, never from a generic ideal or from the surface under review. `audit-ux` and `review-design` write it before judging — an audit for each kind of person on each journey, a review for the people the artifact serves — and show it in their reports ahead of the findings, judging findings against it first and general standards second; the floors — a critical functional or access failure, lost work, a misleading promise — hold whatever it says, and an inferred line never outranks a stated one.
_Avoid_: Persona, user story, brand feel.

**Fog**:
A branch sensed to matter but not yet statable as a question — sharpened by resolving its parent or gathering evidence, never forced into a question shape or pre-sliced into subtrees.
_Avoid_: Open thread (that's sharp — statable precisely now, even if unanswerable yet), unknown, uncertainty.

**Source Surface**:
A maintained project surface treated as authoritative instead of generated output.

**Universal Language**:
Prompt wording that names portable behavior or capability rather than a harness-specific primitive.

**Project Context File**:
The always-loaded instruction file a harness reads for a project — `CLAUDE.md` on Claude Code, `AGENTS.md` on Codex and OpenCode — resolved by detection rather than assumed by name.
_Avoid_: CLAUDE.md (that is one harness's instance of it).

**Projectless Session**:
A session with no project behind its topic — a chat with no workspace, a home or scratch folder, a folder holding one finished artifact, a question that does not concern the folder it runs in. One-off work inside a project is project work. A project is a repository or working folder holding, or about to hold, work later sessions will change; a new one the user is starting counts. The workflow skills offer, build, read for and gate on no project surface in a projectless session and still run whole.
_Avoid_: No repo (a project need not be a git repository).

**Project Surfaces**:
The files a project keeps for every session and contributor — its North Star, Glossary, Decision Records under its ADR Conventions, and, where it chose them, a Verification Harness and Principles Skills — plus the project-surfaces section of the Project Context File that points sessions at them and records the Surfaces Version. `/setup-project` installs them; normal runs keep them current where their work touches them. When a team repository rejects shared commits, `/setup-project --private` records `no-repo-writes` or `private` mode (and optional lazy private surfaces) strictly outside the repository under `~/.manifest-dev/projects/<repo-key>/`, keeping repository-committed direction authoritative and leaving the repository untouched.
_Avoid_: Setup files, scaffolding.

**Glossary**:
The project's vocabulary file (`CONTEXT.md` by default), made resident in every session through the Project Context File, defining each term the project has settled so no session silently misreads one. A term is added when the project settles it.
_Avoid_: Dictionary, docs.

**ADR Conventions**:
A project-owned file stating what deserves a decision record and how to write one, self-contained so a reader with no tooling can follow it; where it exists it outranks any tool's shipped default on everything except cadence.
_Avoid_: ADR format, ADR template.

**Derived Index**:
An index that asserts nothing its records don't, and is rebuilt from them rather than edited alongside them — so staleness is a repairable lag rather than lost information.
_Avoid_: ADR list, table of contents.

**Decision Record**:
One file (an ADR) recording a decision with downstream impact — its context, the alternatives, the consequences, who decided, and the check that enforces it — append-only once published, so a later session meets why the project decided something before it decides again — grounds that make it think twice, not a veto: a person may reopen a choice at any time. A run with no person present never reopens a record a person holds — a person's decision or rejection, a `Strategy` record, or one whose `Decided by` does not plainly say an agent decided with no person's review — unless its assignment explicitly delegates that decision; it raises it to that person, citing it, only on a strong case that something material changed; it reopens a record an agent decided with no person's review whose premise no longer holds or that did not weigh a need that makes sense, listing it first in its report. A held record binds its reason and the trade-off it settled, not a specific it names only as one way to meet them: a run may change that specific while the reason holds, naming the record and the reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A person's rejection of a proposal a later run could raise again is a record too, checked before proposing. A newer record supersedes or amends it; the old record's Status says so.
_Avoid_: Design doc, meeting notes.

**Signpost**:
A `Revisit when` line naming an observable condition and its source, on a decision record or deferred Ticket; readers check it at that source, a deferred Ticket is ready only when its condition holds, and a met or unreadable condition is one reason to reconsider, never the only one, surfaced rather than granting permission to rewrite the choice or its signpost; on a record a person holds, a `Strategy` record among them, a met one goes to that person unless the reader's assignment and authority cover reconsidering it.
_Avoid_: Reminder, trigger, reopen condition kept in prose.

**Verification Harness**:
A project's recommended but optional one command, for agents and people alike, for controlling what future runs will change — starting it in a known state, driving it, observing it, stopping it — and for checking that it still does its job — `--help` says everything — reading one Recipe per feature, skill, document walk or eval suite, and one for the checks run across the whole tree, so every check the project keeps is listed and run through it; the underlying commands stay usable while iterating, and the evidence a change rests on comes through the harness. It commits no evidence: a run writes its output to an evidence directory git ignores, `list` lists the recipes, and `affected` picks what a change runs from its diff. The shape setup-project ships — the tool, its subcommands, control commands such as `reset`, the settings and recipe fields — is a default each project adapts to fit itself and its people; what every harness owes is one place to learn how to verify, ask-first following cost, and the Fit to Trust jobs. Normal runs build it and keep its control, its observability, its speed and its checks sound and clean where the work touches it — folding reusable probes in, keeping generated captures uncommitted, deleting throwaway scripts, and consolidating or removing redundant or obsolete checks without weakening coverage or editing frozen measurement suites — never a separate maintenance pass. Speed is kept by keeping checks fast, never by blocking, gating or ticketing on run time. Setup installs it by default, and a project may opt out and verify its own way; the verification bullet of the Project Context File records which, and runs then verify through that way and never build or gate on a harness the project did not choose — while still keeping sound, in their own form, the checks the project has, since the line is build versus maintain. A harness on disk with no bullet counts as chosen. It replaced the verification surface, feature map and reader-task list of earlier setups.
_Avoid_: Verification surface, feature map, reader-task list, test suite, control skill.

**Recipe**:
One Markdown file in the Verification Harness: what a thing is, an optional lasting plain-language feature spec for a user-facing page or feature (`## Goal`, with three-state authority — person-confirmed by default, `Agent-set (delegated: <source>)` under explicit trusted delegation, or `Unconfirmed` — plus optional concise `## What must hold` and `## Non-goals` updated in place by authorized changes without silently weakening standing promises), how a user reaches it (entry points only), the scenarios that exercise it (each an exact command and what it proves), and its traps. A walk recipe has a fresh reader do a task from a document alone; an eval recipe starts a behavior suite without redefining how the suite grades; a suite recipe runs the project's own whole-tree checks — lint, types, tests, build — each scenario calling its existing command.
_Avoid_: Feature-map entry, reader task, test case.

**Scenario**:
One exercise in a Recipe — an exact command and what it proves — which the Verification Harness runs, writing its Evidence locally and reporting whether it passed, failed or could not be reached, and how long it took — the only time signal a run gives.
_Avoid_: Test case, step.

**Evidence**:
What a gate verdict or a Scenario's outcome rests on — a command's output, the scenario summary a run writes to the harness's git-ignored evidence directory, or a quoted region of an artifact; what a pull request rests on is shown in its description. A summary claim is not evidence. In a North Star, evidence is also one of the four states, in the same sense: something observed, not asserted.
_Avoid_: Proof, claim, report.

**Ask-first**:
The mark on a Recipe whose run costs something a person should weigh — money or quota, load on shared systems, effects outside the repository — with its reason; run time alone is not a cost. By default the harness runs it only with `--yes`, given when a person ran it or agreed; the project's setting can change that. It follows what a run costs, not its kind: a local browser or CLI drive is unmarked.
_Avoid_: Paid, model-session, slow.

**Fit to Trust**:
Whether a check a project keeps — a Verification Harness recipe, or a test, script or checklist step in the project's own form — can be relied on for what a change touches, judged by the jobs it does — a cold proof run of one scenario passes and leaves evidence that survives cleanup, health is checkable, runs are isolated, PASS means the real path, what the change touches is controllable and observable in model-readable form through the harness or the project's own scripts (naming what a view or summary still cannot prove and keeping generated captures uncommitted, without editing frozen scoring or grading suites), a failure explains itself, and it was seen to fail on a scratch break of what it proves — never by whether it has every part or the shipped tooling. A check the work meets that fails a job is repaired in its own form; only a repair that is a project of its own, or one the project's own rules keep out as unrelated to the change, is left as debt.
_Avoid_: Complete, conformant, healthy.

**Surfaces Version**:
The integer, listed in setup-project's `CHANGES.md`, that a project's context file records in its project-surfaces section. It says which surfaces the project carries, so only setup-project writes it, when it installs or updates the surfaces; when the user declines figure-out's whole update offer, figure-out records that on a decline line of its own, which only stops figure-out repeating the offer. The recorded number, or a later declined one, decides whether figure-out offers an update — none at the newest version — and the recorded number lets a setup-project run mark which of its offers are new since then; a version item a guide offers once, such as v13's Taste offer, is not offered again to a project recording that version or later, whatever the answer. A setup-project run audits the whole setup whatever number is recorded, and compares in full when none is. Unrelated to the plugin's own version.
_Avoid_: Plugin version, setup version, template version.

**Lock**:
A check installed from a correction so the corrected class of mistake fails for every later contributor — a type or structure, a lint or architecture test, an invariant test, or one owning site — with a declared scope; a run fixes its repository-wide hits, and reports as debt only hits whose fix is a project of its own or that the project's own rules keep out as unrelated to the change.
_Avoid_: Rule (that is prose), guard, concurrency lock.

**Debt**:
What a run found and could not fix on its pull request. That is an issue whose fix is a project of its own, such as lock hits that need an architecture decision or a migration beyond the repository's code; what needs a person, such as an ask-first run owed; an unrelated issue the project's own rules keep out of the pull request; and a new suppression. A run fixes the pre-existing issues it meets, related to the change or not, unless the project's own rules keep unrelated fixes out. It applies or dismisses the findings below a gate's bar. So it leaves no debt it could have paid. A run names its debt in its completion report, in the "Debt left" section of every pull request it opens, and on its Ticket. A later run whose work reaches the same area offers to fold it in, and `orchestrate` tickets up the debt of the runs it lands.
_Avoid_: Tech debt (too broad), TODO, backlog.

**Seed**:
The deliberately under-produced vocabulary and decision corpus `/setup-project` reconstructs from a project's history, with the few Taste entries it offers from reasons the owner already stated — a starting point that names what it could not recover, never a complete record.
_Avoid_: Import, migration, backfill.

**Progressive Disclosure**:
A prompt-architecture pattern where always-needed behavior stays in the entry prompt and mode-specific mechanics live in companion references loaded only when their trigger applies — the trigger living in the loading layer, never inside the deferred reference, which can only be evaluated after the load it was meant to gate.

**Spine**:
The always-on core discipline of a skill's prompt — hosted inline in SKILL.md — as opposed to mode mechanics and edge guards.
_Avoid_: Core, essence.

**Re-host**:
Restructuring a prompt by relocating content verbatim — reordering, sectioning — without rewriting or trimming it.
_Avoid_: Rewrite, refactor, cleanup.

**Altitude**:
The weight class of a prompt line — Spine, mode-specific mechanic, or edge-case guard — determining how foregrounded it should be.
_Avoid_: Priority, importance.

**Do/Verify Loop**:
The execution cycle where `/do` pursues the Outcome, current Manifest gates, and its built-in standing completion ledger (`SCOPE`, whole-tree checks and touched recipes, triggered independent reviews and user journeys, and GitHub PR shipping/proof), revises working claims through evidenced amendment, routes failures or blockers, and finishes only with fresh PASS evidence for the Outcome, every gate, and every triggered standing obligation.

**Hill-climb**:
A run that improves an existing artifact round after round toward a goal for the people it serves: each round tries changes, measures them with a measure shown good before the first round, and keeps a change only on a confirmed gain, until rounds stop bringing confirmed gains or the requester's limit is reached. It is quick by default and thorough when asked or when the stakes call for it, and it runs through figure-out, define and do as an ordinary Manifest whose gates say what counts as better and when to stop.
_Avoid_: Optimization loop, auto-improve, iteration.

**Host Continuation Backstop**:
A host-provided goal-setting, continuation, or completion-check capability that keeps or reopens a run until a durable completion contract is satisfied.

**Phase Checkpoint**:
A required intermediate workflow condition that must be satisfied before moving to the next phase, but is not the terminal success condition unless that phase's artifact is the deliverable.

**Gate Text**:
The text read by its author, reviewer and evaluator: a title, Authority, claim body, optional `Check:`/`Evidence:` method (omitted when obvious from the claim; included for source-required methods or non-obvious proof seams), optional why and declared kind. The body states the claim and threshold; Authority records whether and on what source it is hard or working. An explicitly required method belongs in the hard claim. The title and why add no requirement.
_Avoid_: Gate evaluation instructions, verify prompt, criterion description.

**Gate Extension**:
How many things a gate ranges over — open when its body makes the evaluator enumerate a region and derive the instances, closed when it checks an inventory the author wrote down. Independent of the altitude a gate binds at, and anchored to the surface of the owning Deliverable, or to the Manifest's surface bounded by Appetite for a Global Invariant.
_Avoid_: Gate scope, gate breadth, tightness.

**Bearer Test**:
`/define`'s omission criterion for advisory standing review dimensions and advisory-tier task-file concerns — each advisory dimension protects a named future activity, and it is omitted only when that activity has no bearer on the manifest's surface within the artifact's life, with the missing bearer logged as a concrete fact in an `ASM-*` entry.
_Avoid_: Proportionality check, gate triage.

**Judgment Gate**:
A gate whose verdict is a model's judgment over an open finding space, so a fresh evaluation can surface findings the previous one did not, even on an unchanged subject.
_Avoid_: Mood-based gate, subjective gate.

**Deterministic Gate**:
A gate whose verdict comes from a command or check that returns the same outcome for the same artifact state — tests, builds, typechecks.
_Avoid_: Binary gate.

**Ratchet**:
A re-verification discipline for Judgment Gates, where the first evaluation reads the full change and later evaluations, under unchanged criteria, check outstanding findings and failures introduced or exposed by subsequent changes; a change to a gate's criteria starts a new full look. Applicable criteria, subject state, and finding dispositions travel with the evaluation. This bounds repeat searches without suppressing independently supplied evidence of a relevant failure.
_Avoid_: Round cap, round limit.

**Review Ending**:
When a Judgment Gate's review is done: a look at the finished change, by a context that did not write it or, where the host offers none, by the run saying so, leaves nothing open at the gate's bar — each finding fixed with the fix checked against that finding, or rejected with a reason — and settled work is not reviewed again. It is the same for every review gate and stated in `/do`'s goal; how the review runs — how many reviewers, passes or contexts, which dimensions together — is the run's choice, never written into a gate.
_Avoid_: Look once, look again, review round, fresh look.

**Skill**:
A reusable capability that extends an agent's behavior.

**Agent**:
An AI model doing work for a person — the "person or agent" a Ticket is written for, and the worker whose effort figure-out prices by what it does not control. A host may also run one in an isolated execution context, where a skill can do part of its work; manifest-dev starts one there only through what the host provides.
_Avoid_: Subprocess, bot.

**Babysit PR**:
An author-side workflow that tends an existing pull request through CI, review threads, description sync, and mergeability without pressing merge.
_Avoid_: Tend PR.

**Review PR**:
A reviewer-side workflow that inspects a pull request and advances review threads without becoming the author-side lifecycle owner.

**Judgment Layer**:
An advisory, whole-change assessment of whether landing a pull request serves the project's purpose after its material consequences are considered. It uses project direction and evidence, distinguishes observations from predictions, and can recommend not shipping a correct requested change. An informed authorized trade-off may settle discussion without reviewer endorsement; materially new evidence can reopen it. Its questions and recommendation remain separate from implementation acceptance, contract verdicts and merge authority.
_Avoid_: Premise gate, necessity gate.

**PR Grounding**:
The ordered evidence Babysit PR uses to decide whether a pull-request blocker is in scope to fix.

**CI One-Shot**:
A non-interactive Babysit PR run that performs immediately actionable lifecycle steps, then exits pending when only waiting remains.

**Steering Message**:
A mid-/do user message treated as fire-and-forget direction — encoded into the manifest by autonomous amendment without waiting for the user to stay engaged.
_Avoid_: Interrupt, mid-run question.

**Execution Log**:
An append-only, out-of-repo journal `/do` keeps by default (`--no-log` opts out) recording Deliverable-order deviations, material decisions, working revisions, dead-end memory, gate and standing-obligation verdicts, and operational events — execution history never lives in the Manifest. It is keyed to the Manifest rather than to the invocation, so a relaunched or compacted run re-finds the record its predecessor wrote.
_Avoid_: Execution notes, amendments log, changelog.

**Door**:
A standalone skill fronted on one discovery surface as the zero-enrollment entry into manifest-dev.
_Avoid_: Wedge, funnel.

**House**:
The full understanding-first loop (figure-out → define → do) that every Door opens into; the retention engine behind the Doors.

**North Star**:
A project's standing statement of its purpose, people and circumstances, goal, principles, measures, bets, and open questions, followed by a derived list of its current Strategy decisions and Signposts; it informs decisions without becoming a binding work contract, distinguishes evidence, hypothesis, ruled, and empty positions, and changes positions only through authorized rulings recorded with their decider and any explicit delegation, while owner-retained ends and bounds remain with the owner.
_Avoid_: Steering layer, strategy doc, business context.

**Product Reality Surface**:
An opt-in, on-demand document (`docs/PRODUCT_REALITY.md`, never resident in the Project Context File or installed by setup defaults) holding a Sources map, a dated `as-of` bottleneck snapshot treated as a stale lead past its window, and a bounded Bet ledger rolling older rows off to closed post-ship check-back Question Tickets.
_Avoid_: Live north star, metrics log, status doc.

**Autonomy Ladder**:
The adoption choices manifest-dev supports, each useful on its own and inside teams that do not adopt it: one Skill, finite work with acceptance evidence, shared Project Surfaces, a Ticket Store, and optional Orchestrate coordination of a queue or assigned outcome within delegated authority, with retained decisions and missing knowledge or access returned to their owners.
_Avoid_: Maturity model, adoption funnel, tiers (those are the North Star, Ticket and Manifest).

**Taste**:
A durable personal steering preference persisted only by offer-and-ratify — captured as preference, rationale, and flip condition in a harness memory file; a preference that guides only one area's work becomes a line in that area's Principles Skill (`<area>-principles` for a shared project, or `personal-<area>-principles` when user-level or inside a `no-repo-writes`/`private` repository) instead.
_Avoid_: Preference, style, judgment.

**Principles Skill**:
A project skill named `<area>-principles` — or a portable user-level skill named `personal-<area>-principles` across projects or inside repositories that reject shared setup — holding how a project's people or the user want one area of work done, each line a principle with its reason and when it yields, drawn from what they said, failures seen in that area's work, or defaults they chose to depart from or keep, and written only on a person's yes. Any agent loads it through its pointer line in the Project Context File (or user context file for `personal-<area>-principles`). A project skill covering an area supersedes the user's for that area; user-level lines yield silently to repository rules, apply only to local non-shared work and reviews, and never appear on pull requests or shared outputs. A review holds the work it reviews to applicable principles unless a person with authority over the principle chose the departure.
_Avoid_: Area skill, style guide, playbook.

**Starter Principles**:
The general lines manifest-dev ships for one area of work — one set per area, such as code, design or working practice — that setup (`setup-project` or `setup-project --user`) and `create-principles-skill` offer as the start of a project or user-level Principles Skill: shown word for word, with a recommended side for each Choice it holds, honed by the project's history where shared, fitted to the skills already in place, and written only on a person's yes; once written, a line belongs to the project or user.
_Avoid_: Default principles, principles pack, seed (that is reconstructed history).

**User's Call**:
A decision where two careful people with the same evidence could reasonably differ in a way that matters to the user; the run honors applicable delegation and retained choices, follows the line of the project's direction that covers the call, weighs relevant Taste entries, and reports material choices with what decided each — the line or entry followed, or that none applied — rather than treating confidence as authority.
_Avoid_: Low-confidence decision, judgment call.

**Ticket**:
A self-sufficient prose work packet holding one independently schedulable lifecycle unit and everything a stranger — person or agent, with or without manifest-dev — needs to pick it up, do it, and judge it done, per the ticket convention (`skills/ticket-up/references/TICKET_CONVENTION.md`).
_Avoid_: Story, issue, task.

**Shaped Ticket**:
A Ticket with no unresolved product decision changing what is built or what done means, ready for its assigned work regardless of how it was produced, possibly still retaining acceptance of the finished artifact.

**Question Ticket**:
A Ticket assigned to answer an open question with evidence and record the answer; proposed implementation from that inquiry needs its own delivery assignment.
_Avoid_: Spike.

**Assignment**:
The activity a user or authorized caller asks a skill to perform, distinct from standing permission to decide things within that activity.

**Delegation**:
Explicit authority to make specified decisions within an assignment and its scope, limited by the caller's authority and current applicable instructions.

**Retained Decision**:
A choice or acceptance left to a named person or role, with dependent work held until it is resolved; acceptance names the artifact and version, and material changes need renewed acceptance.

**Auto**:
An opt-in grant on either kind of Ticket permitting unattended completion and required landing when all needed decisions are settled or delegated, given by a person at ticket-up or by orchestrate --autonomous under its criterion to agent-written work, never inferred from readiness or creation and never overriding retained decisions or team protections; absent the grant, eligible automation may prepare work but a person accepts or lands it.
_Avoid_: Autonomous ticket, agent-ready.

**Ticket Type**:
An optional, single-valued naming of a Ticket's chief nature, carried so an operator's automation policy can select which work automation runs now without re-reading it — absent where none of the store's values fits, and never matched by a type query when absent.
_Avoid_: Task type (that is /define's composable gate-loading taxonomy), category, label.

**Effort**:
A named body of work a Ticket Store groups by — one destination, one front file, and its own Tickets; a store may hold several at once.
_Avoid_: Project, epic, milestone.

**Ticket Store**:
Where an effort's Tickets live, under the ticket convention — files in the repo, GitHub Issues, or a custom tracker as pluggable venues, on a venue asked once per project and recorded there; the convention is the contract, the venue a rendering.
_Avoid_: Backlog, board.

**Venue Reference**:
The mapping that renders the ticket convention onto one venue's own operations — shipped where a venue is supported out of the box, written from the user's description of their tracker where it is not.
_Avoid_: Adapter, integration.

**Ticket-up**:
The single Ticket-authoring boundary: turns a finished Manifest, direct work request, independently managed question, or source-linked follow-up into convention-compliant Tickets in the configured store; a Manifest yields one Shaped Ticket by default and splits by Deliverable only for explicit delegation.
_Avoid_: Breakdown, sharding.

**Run Ticket**:
The execution move receiving one exact Ticket, claiming or recovering its durable attempt, invoking inquiry for a Question or delivery for Shaped work, preserving scope, authority, progress, and any finite Manifest on that same Ticket, and returning its answer or staying with its pull request through authorized merge or recorded closure without choosing backlog work.
_Avoid_: Auto picker, ticket trigger.

**Escalation Mark**:
The durable record an escalated attempt leaves on a Ticket saying a person is needed — the thing that holds unattended dispatch off, so the claim does not have to and the Ticket stays takeable; cleared once the person answers — by the person, or by `orchestrate` recording their explicit answer as the continuation, either way clearing any automation claim left on it — and rendered by each venue's own reference.
_Avoid_: Blocked status, escalated state.

**Orchestrate**:
The optional coordinator for one effort or store's finite queue, or an explicitly assigned project outcome: it commissions independently managed inquiry and delivery as Tickets, dispatches through Run Ticket, uses outcome evidence to continue, wait, or finish within authority, and recovers from Tickets, git, and a compact assignment record on the effort item while keeping a derived status page and one attention list.
_Avoid_: Ticket sweep, batch runner, scheduler.

## Relationships

- A **Manifest** contains one or more **Deliverables**.
- A **Deliverable** has one or more **Acceptance Criteria**.
- A **Manifest** has zero or more **Global Invariants**, applied across all Deliverables.
- A **Task File** can contribute **Quality Gates** and **Defaults** to `/define`.
- A **Quality Gate** becomes an acceptance-style gate in a **Manifest**.
- **Ticket-up** is the only workflow boundary that authors **Tickets** in a **Ticket Store**. A finished **Manifest** becomes one **Shaped Ticket** by default; explicit delegation may split it on existing **Deliverable** boundaries.
- A separate **Question Ticket** exists only when its question needs independent assignment, priority, blocking, or closure; related questions sharing one lifecycle stay grouped.
- `next-ticket` claims and presents the **Ticket** it names, which is what makes several sessions reading one **Ticket Store** get different ones — and it separates them only where the store's venue is a live surface every worker reads, never across separate checkouts of a file store. It never executes the pick.
- **Run Ticket** receives one exact **Ticket** from a person or dispatcher and runs inquiry or Shaped delivery for one attempt; it never selects from the store or enforces **Auto** eligibility at dispatch. For repository work it uses one durable branch and pull request across attempts, and its Ticket closes only once a landing is observed, never on a merely mergeable branch.
- **Orchestrate** passes each **Ticket** it launches to **Run Ticket** in a session of its own, and gives one ready run at a time authority to take its landing turn within its grant. A hand run waits for the person's instruction to land. A file store gets no parallel runs: **Orchestrate** runs its **Tickets** one at a time in its own session.
- A deferral condition lives in a **Signpost**, never as a dependency (though a post-ship check-back **Question Ticket** may carry both a structural dependency on its delivery **Ticket** and a post-ship **Signpost**): `next-ticket` and **Orchestrate** read its condition at its source on every sort once any open dependencies have closed and take it only once it reads as met, and the strategy list of a **North Star** carries each `Strategy` record's **Signpost**, which both read on every run too.
- **Orchestrate** never launches a **Ticket** carrying an **Escalation Mark**; a human picker applies no such filter, which is what lets escalated work compete for attention on the ordinary priority rule. A third failed launch in a row hands the **Ticket** to a person through an **Escalation Mark**.
- The **Auto** grant requires that all decisions needed for completion are settled or delegated, with no retained acceptance or unavailable access — necessary but never sufficient: the grantor still chooses.
- A **Ticket** remains the identity of its work across execution attempts: a successful attempt closes it, while an escalated attempt records its evidence and releases the same open **Ticket**'s claim under an **Escalation Mark**; a follow-up **Ticket** represents only separate work.
- A follow-up **Ticket** receives **Auto** only through a grant at its own `ticket-up` boundary after it meets the grant criterion — a person's, or `orchestrate --autonomous`'s; whatever its source carries, the run that found the work never grants it.
- Absence of **Auto** keeps completion and landing with a person: unattended work takes such a **Ticket** only up to a ready pull request, only when its author has write access or a person included it in a plan they approved, and no person is assigned, and never touches venue items that were never written as **Tickets**.
- **Auto** says whether automation may finish a **Ticket** and is the grantor's call; a **Ticket Type** says which work an operator runs today and is the query's — keeping rollout schedule out of the grant.
- Every venue a **Ticket Store** runs on has a **Venue Reference**.
- A **Ticket Store** holds one or more **Efforts**, each with its own front file and destination — so the priority rule's "impact" is measured within an **Effort**, and comparing across them takes the **North Star**'s goal and measures, which the destinations alone don't supply.
- Each level of the **Autonomy Ladder** works without the ones above it; with coordination, **Orchestrate** works its assigned queue or outcome through independently managed **Tickets**, while a person resolves retained decisions, knowledge, or access the workers lack.
- **Project Surfaces** live in the project and are read by every session through the **Project Context File**; the **Glossary** and the **Decision Records** are two of them, and the **Verification Harness** runs one **Scenario** at a time, writing its **Evidence** locally.
- A **North Star** informs every session by residency and never binds; the one binding route is `/define` routing a principle whose violation would be unsafe or irreversible to a **Global Invariant**.
- A project-owned North Star conventions file (emitted by `setup-project` beside the doc) governs the **North Star**'s form wherever it exists, with the plugin's shipped default applying otherwise — the same precedence the **ADR Conventions** carry; cadence stays with figure-out.
- A chosen option lives in a **Decision Record**, never in the **North Star**; a guiding one carries the area `Strategy`, and the **North Star** lists the titles of those in effect as a **Derived Index** of them.
- `setup-project` installs and seeds a **North Star**; figure-out's docs mode keeps it current under the update asymmetry — evidence may lower a position's state, authorized rulings change positions within explicit scope, and each position change is remembered as a decision record naming its decider and any delegation.
- `next-ticket` reads the **North Star**'s goal and measures for cross-**Effort** comparison and surfaces a candidate that would cross one of its principles; `/define`'s marketing task file gates outward-facing claims against its goal and principles.
- A specialized **Default** in a domain task file becomes a task-specific gate, plain-language Intent/Invariants override, or non-binding note in a **Manifest**, with any rule whose violation would be unsafe or irreversible always becoming a **Global Invariant** so it binds.
- The **Bearer Test** governs which advisory standing review dimensions or advisory-tier task concerns a **Manifest** omits via an audited `ASM-*` fact; defect-finding dimensions, deterministic project checks, safety-critical **Global Invariants**, and `SCOPE` are never eligible.
- A figure-out **Read** ships with the **Evidence Ledger** it rests on.
- `audit-ux` and `review-design` write an **Intended Experience** before judging and show it in their reports ahead of the findings; the starter design line and figure-out's UI probe carry the same note into building a surface, and define's UI gate names it as what the review judges first.
- **Parent-before-child Crux Priority** orders figure-out's crux selection before impact tie-breaking among same-level questions.
- `/define` encodes the understanding a figure-out **Read** establishes into a **Manifest** rather than re-deriving or re-investigating it.
- Every **Acceptance Criterion** and **Global Invariant** is one **Gate Text** in the **Manifest**; `/do` points an evaluator at it by ID rather than copying it into a prompt.
- **Gate Extension** and gate altitude are independent axes of one **Gate Text**; `/define` sets both at write time, and an instance reported mid-run is evidence a gate's extension is too narrow rather than grounds for a sibling gate.
- `/do` owns the **Do/Verify Loop**: it implements **Deliverables**, judges the **Outcome** and failed-or-unverified **Acceptance Criteria** and **Global Invariants** against the evidence each names, repairs FAILs, and routes BLOCKED gates.
- Every gate evaluation returns PASS, FAIL, or BLOCKED with the concrete evidence behind it.
- Every **Acceptance Criterion** and **Global Invariant** is either a **Judgment Gate** or a **Deterministic Gate**; the kind is a property of the gate itself, declared in its **Gate Text**.
- The **Ratchet** governs how the **Do/Verify Loop** re-verifies **Judgment Gates** after repairs; **Deterministic Gates** re-run freely.
- The **Ratchet** and the **Review Ending** are run-level `/do` behavior; a review gate's Evidence says what to review, never how.
- The **Outcome** and hard claims change only with their source's authorization. Working claims and evidence methods may be amended through `define` on evidence that the replacement better serves the unchanged Outcome and hard requirements; affected verdicts become unverified.
- A **Skill** may invoke other **Skills** and may run through host **Agent** contexts.
- A **Host Continuation Backstop** is an outer guard for unattended runs; it does not replace the **Do/Verify Loop**.
- A **Hill-climb** runs on a **Manifest** like any other: `/hillclimb` hands its request to figure-out, define and do, its rounds run inside the **Do/Verify Loop**, and its record lives in the **Execution Log**, or in a project file the requester names, which the Manifest points to.
- A **Phase Checkpoint** can protect a handoff between workflow phases, while terminal completion stays tied to the final deliverable's acceptance evidence.
- **Babysit PR** and **Review PR** can run asynchronously on the same pull request: **Review PR** applies quality pressure, while **Babysit PR** drives the author-side lifecycle toward green and mergeable.
- **Review PR** in manifest mode re-verifies a **Manifest** against the pull request head.
- The **Judgment Layer** runs inside **Review PR** (both modes) as non-binding questions, kept distinct from a **Manifest**'s binding **Acceptance Criteria** and from the defect fleet.
- A **Steering Message** is encoded by autonomous amendment, with judgment calls audited as Known Assumptions and pivots recorded in the **Execution Log**.
- `/do` keeps an **Execution Log** keyed to the **Manifest**, which is what lets a relaunch reopen the same file.
- **Babysit PR** uses **PR Grounding** so newer comments do not override stronger sources of intent by recency alone.
- **CI One-Shot** is a constrained mode of **Babysit PR**.
- One **Door** per discovery surface; every **Door** opens into the same **House**.
- A **Re-host** preserves **Spine** content verbatim while making its **Altitude** typographically legible.
- A **Taste** entry is ratified by the user and routed by scope to a user-level or project-level memory file; it is never inferred and applied silently, and it stays distinct from the review-time **Judgment Layer**.
- **Starter Principles** are where a **Principles Skill** starts for an area manifest-dev ships a set for; the project's history hones them, and its own lines win a conflict unless the person picks the starter line.
- A **Principles Skill** holds only principles; a chosen option stays in its **Decision Record**, and a rule a check can hold becomes a **Lock**. Every manifest-dev skill that makes a call on the work or reports findings about it loads the ones for the areas the work touches, whatever their pointer lines say about when, through those lines; review-code holds the change to them as its project-principles reference says.
- `/setup-project` installs a project's **ADR Conventions**, its glossary, and the **Project Context File** wiring that keeps sessions reading both; a **Seed** is layered on top wherever the project has history, and is never a substitute for the wiring.
- figure-out loads the **ADR Conventions** at bootstrap and writes records under them, which is what makes the project's copy govern rather than the shipped default; cadence — when a session offers to record a decision — stays with figure-out and is not the project's to set.
- A **Derived Index** is rebuilt from the decision records per the **ADR Conventions**, in the same act that writes a record and restatuses whatever it supersedes.
- **Seed** entries destined for the glossary are ratified in one batch before any is written, because the glossary is resident in every session; figure-out's inline capture needs no such batch, its warrant being that the user just used the term.

## Flagged ambiguities

_None yet. Grow this section as figure-out docs-mode sessions surface clashes or canonicalizations._
