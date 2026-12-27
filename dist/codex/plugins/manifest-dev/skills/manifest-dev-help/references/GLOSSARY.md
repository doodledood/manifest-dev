# Glossary

Each entry says what the term is and why it exists. The entries are in groups that follow the work:
the Manifest, the run, the investigation of a problem, the project, verification, Tickets, and pull
requests.

## The Manifest and its gates

### Manifest
<!-- context: 8e05ca6cfaac -->
A Manifest is the finite acceptance contract that `/define` writes for one piece of work. It has up to four sections: Intent, optional Invariants, Deliverables, and optional Assumptions and Notes. Each gate states its explicit Authority, claim, optional Check, and declared kind. Hard claims preserve explicit requirements. Working claims may change on evidence while the Outcome and hard requirements stay protected. Routine scope, whole-tree checks, triggered reviews, and PR proof live inside `/do`'s built-in standing checks instead of the Manifest.

### Outcome
<!-- context: 8a1947a60761 -->
The Outcome is the result a Manifest owes, for the people and circumstances it names. `/do` checks it directly alongside the gates and its built-in standing checks. Passing a chosen measure alone does not prove the result. The Outcome keeps the requested meaning; agent-selected targets belong in working gates. Its checking method is omitted when obvious and may change unless required.

### Deliverable
<!-- context: 82b80e1e5a45 -->
A Deliverable is one part of the work in a Manifest. It is a slice that you can complete alone and
use from end to end. A layer such as "the data model" is not a Deliverable, because you can only see
that it exists. Because you can use a Deliverable, its Acceptance Criteria can show that it works.

### Acceptance Criterion
<!-- context: 5d2896084ea1 -->
An Acceptance Criterion is a gate for one Deliverable. It says what "done" means for that
Deliverable and which evidence shows it. `/do` cannot finish while one Acceptance Criterion has no
evidence that it passes. It exists so that each Deliverable has its own measure of "done".

### Global Invariant
<!-- context: e6b12288a208 -->
A Global Invariant is a gate that applies to all Deliverables in a Manifest. It holds a rule that
the whole change must obey, for example "no test becomes weaker". A rule whose violation is unsafe
or permanent always becomes a Global Invariant, so that it binds.

### Gate
<!-- context: 07070630505c -->
A gate is an Acceptance Criterion or a Global Invariant. Each current gate must pass on evidence before the work is done. Its Authority says hard or working, part by part when one claim has both. A hard claim needs its source's permission to change. A working claim may change on evidence that preserves the Outcome and hard requirements. The declared kind says judgment or deterministic.

### Gate Text
<!-- context: 2ac7734de13e -->
Gate Text is what the author, reviewer and evaluator all read. It has a title, Authority, claim body, optional Check or Evidence, optional why, and declared kind. The body states the claim and its threshold. Authority gives the source and whether the claim is hard or working. Check or Evidence is omitted when obvious from the claim. A required method belongs in the hard claim; the title and why add no requirement.

### Gate Extension
<!-- context: 10b8e7251d4a -->
Gate Extension is how many items a gate examines. An open gate tells the evaluator to find all items
in an area, so it also finds an item that is new tomorrow. A closed gate examines a list that its
author wrote. `/define` sets it when it writes the gate.

### Judgment Gate
<!-- context: 779fbeb37877 -->
A Judgment Gate is a gate that a model decides by judgment, for example a code review. A new
evaluation can find new findings, also when nothing changed. For this reason, `/do` examines it
again with the Ratchet.

### Deterministic Gate
<!-- context: 46b64bda2413 -->
A Deterministic Gate is a gate that a command decides, for example tests, a build or a type check.
The same files always give the same result. `/do` runs it again in full each time that it examines
the gate. Its result does not change by chance, so it needs no Ratchet.

### Ratchet
<!-- context: 21b686b9ea38 -->
The Ratchet is how `/do` examines a Judgment Gate again after a repair. The first evaluation reads
the full change. Later evaluations check open findings and problems caused or exposed by the new
changes. They carry the earlier criteria, subject state, and finding results. When the gate's
criteria change, the next evaluation reads the full change again, so a wider gate cannot keep an
old pass. New external evidence can still
show a real failure in material already reviewed.

### Review Ending
<!-- context: 9fcb7d63afa9 -->
A Judgment Gate's review is done when one look at the finished change finds nothing open at the
gate's bar. A context that did not write the change does that look. If the host has no other
context, the run does the look and says so. Each finding is fixed and the fix checked, or the
finding is rejected with a reason. Then the review stops: more reviews of settled work find only
taste, and a run that does them does not stop. For every review gate, the run, not the gate,
chooses how many reviewers, passes or contexts to use and which dimensions go together.

### Known Assumption
<!-- context: ba4d7c87a275 -->
A Known Assumption (`ASM-*`) sits in Assumptions and Notes in the Manifest. It records an unresolved assumption, a material `(auto)` choice, or a bearer-test omission of an advisory review. It gives the reason, alternative and result if wrong. The gate itself records its source authority. An assumption cannot waive the Outcome or a hard requirement. The Manifest states current understanding; the execution log keeps its change history.

### Appetite
<!-- context: 5bdd44488603 -->
Appetite is the size of change that a problem is worth. It limits complexity and the size of the
area that changes, not time or tokens. `/do` can increase it before broader work starts, but only
when the benefit to your result is larger than the added complexity. An increase never changes your
exclusions or the requirements that bind. It exists so that a run does not grow the change past what
the problem is worth.

### Quality Gate
<!-- context: 895f534bbf19 -->
A Quality Gate is a specialized requirement that a Task File gives to `/define`. It covers checks beyond `/do`'s built-in standing checks, such as hill-climb stop rules or prose accuracy. `/define` adds it to the Manifest as an Acceptance Criterion or a Global Invariant. It exists so specialized work keeps its domain bars without stamping routine boilerplate.

### Default
<!-- context: fe31949bf1d9 -->
A Default is a domain practice in a specialized `/define` Task File, such as hill-climb or measurement. `/define` turns it into a gate, a plain-language scope override, or a non-binding note. When a violation is unsafe or permanent, the Default becomes a Global Invariant so that it binds. Routine craft checks live inside `/do`, not inside each Manifest.

### Task File
<!-- context: 44b1d1537288 -->
A Task File is a file of hints for one kind of work, such as a bug, a feature or a document. The Task Files of `/figure-out` give questions to ask. The Task Files of `/define` give specialized contract rules, overrides, and domain gates beyond `/do`'s built-in checks. The two sets are separate, so each skill can work alone.

### Bearer Test
<!-- context: 8c20b39a9b05 -->
The Bearer Test decides when `/define` can omit an advisory standing review or advisory task concern. Each advisory dimension protects a future activity, for example a later change or a later reader. `/define` omits it only when that activity will not occur during the life of the work. It records that fact as a Known Assumption.

## The run

### Do/Verify Loop
<!-- context: 5834290d0d2a -->
The Do/Verify Loop is the work that `/do` repeats until the Manifest is complete. It builds, checks the Outcome, current gates, and its built-in standing checks, and repairs failures. Standing checks cover scope, whole-tree checks, triggered reviews, user journeys, and PR proof. Evidence may support an amendment to a working claim, while hard requirements stay protected. Completion needs fresh passing evidence for the Outcome, every gate, and every triggered standing check.

### Execution Log
<!-- context: 1f095572ae2c -->
The Execution Log is a file that `/do` keeps outside the repository for each Manifest. It records Deliverable-order changes, material decisions, working revisions, dead ends, and gate or standing-check verdicts. Its name comes from the Manifest, so a new run finds it and continues from it. The option `--no-log` disables it.

### Hill-climb
<!-- context: 710d3897f141 -->
A Hill-climb makes an artifact that already exists better, round by round, for the people it
serves. The artifact can be a page, a prompt, a document, slow code or a simulation. Each round
tries changes and measures them. The climb keeps a change only when the gain is larger than the
noise of the measure. Before the first round, the climb shows that its measure can tell a worse
version from a better one. The climb stops when rounds give no more confirmed gains, or at a limit
that you set.

By default a climb is quick: it checks its measure one time and stops at the first round with no
gain. It is thorough when you ask, or when a wrong result costs much. Start one with `/hillclimb`, from the
manifest-dev-tools plugin.
It is a Manifest like all others, so `/do` runs it. Its record stays in the Execution Log, or in a
file in your project that you name.
Why: without a measure and a stop rule, a run makes one pass and grades its own work.

### Steering Message
<!-- context: b9812c57bb2e -->
A Steering Message is a message that you send to `/do` while it works. `/do` changes the Manifest to
include it, and the run continues. It does not wait for more conversation. Thus you can give a new
direction and then leave again.

### Host Continuation Backstop
<!-- context: f68fc8d2c161 -->
A Host Continuation Backstop is a feature of your agent host that keeps a run active until a goal is
complete. `/do` sets it, with the path of the Manifest in the goal. When the host has no such
feature, `/do` prints the goal for you. It keeps the run tied to the Outcome and current gates.

### Phase Checkpoint
<!-- context: edb861149c1f -->
A Phase Checkpoint is a condition that must be true before the next phase of a workflow starts. It
is not the end of the work, unless that phase makes the final result. It exists so that one phase
does not give an incomplete result to the next phase.

### User's Call
<!-- context: 2354a496ab3f -->
A User's Call is a decision where careful people with the same evidence could disagree in a way that matters to you. Confidence does not decide who has authority. The run honors Retained Decisions and applicable Delegation, then follows the line of the project's rules, Principles Skills or Decision Records that applies. Then it weighs relevant Taste entries. It reports each material choice with its alternative and with what decided it: the line or the entry that it followed, or that none applied. Thus a project rule that gives the answer decides the choice, and you do not get the question.

### Taste
<!-- context: 47ed0b3ecae0 -->
A Taste entry is a personal preference that you approved, kept in a memory file of your host. It has
three parts: the preference, the reason, and when it does not apply.

A skill offers an entry when you state a preference that you want to keep. It also offers one when
you give the same correction again, or reverse one of its decisions and give a reason. It writes the
entry only when you say yes to that text. It exists so that a skill can apply your preference when
you are not present, but only a preference that you approved. A preference for one area goes to
that area's Principles Skill: `<area>-principles` for a project, or `personal-<area>-principles` for
personal scope.

### Principles Skill
<!-- context: dc191b9b754a -->
A Principles Skill is a project skill named `<area>-principles`, or a personal user skill named
`personal-<area>-principles`. It holds how the team or you want one area of work done. Each line is
a principle, with its reason and when it does not apply. Lines come from what people said, past
failures, or chosen defaults. A line is written only when a person says yes.

A pointer line in the Project Context File or your user context file tells each agent when to load
the skill. This works also for agents without manifest-dev. A project skill for an area replaces
your personal skill for that area. Personal lines yield silently to repository rules and apply only
to local work. Pull requests and shared outputs never cite personal skills or local paths.

A review holds work to the principles that apply. A departure counts against the work unless
evidence shows its exception or an authorized person chose it. Writing the change does not give that
authority. A record the change adds is not that choice and does not show the exception. Local
reviews hold uncovered areas to personal skills, labeled personal. Pull request reviews enforce only
repository rules.

### Starter Principles
<!-- context: 4bb6de2d80c3 -->
Starter Principles are general lines that manifest-dev supplies for one area of work, such as code
or design. There is one set for each area. `/setup-project`, `/setup-project --user`, and
`/create-principles-skill` show a set word for word to start a Principles Skill. Some lines are a
choice between two sides with one recommended side. Project history can sharpen, add, or replace
lines in shared projects. A line is written only on a yes, and then belongs to the project or user.

They exist because a new project or personal setup starts with no history. Without them, agents
start each area with no stated principles, or with principles that only a plugin knows.

### Skill
<!-- context: f891c4003d65 -->
A skill is a set of instructions that adds a capability to an agent. The manifest-dev skills use the
same text on Claude Code, Codex, OpenCode and Pi, because each of these hosts reads skills. A skill
can start other skills.

### Agent
<!-- context: 694c2fb9a211 -->
An Agent is an AI model that does work for a person, such as code, documents and analysis. A Ticket
is written so that a person or an Agent can do it. `/figure-out` prices the work of an Agent by what
the Agent cannot control, such as your decisions and your reviews. Your host can also run an Agent
in a separate execution context. A skill can then do part of its work there, apart from the main
conversation. manifest-dev starts a separate Agent only through your host.

## The investigation of a problem

### Read
<!-- context: 54d8792a6498 -->
A Read is the result of a `/figure-out` session. It is a conclusion with a name, a confidence, the
evidence that it rests on, and what would change it. It exists so that you know how much to trust
the conclusion, not only what it is. A Read that implies making something also shows, under the
conclusion, a task line, a Before row and an After row. Each row tells what the person who uses it
does and gets, so you see what the change means before work starts.

When material bounds, exclusions, or unverified assumptions apply, the Read adds a short
`Assumptions & bounds` block. This block separates settled bounds and explicit exclusions from
unverified assumptions.

### Evidence Ledger
<!-- context: dee726286415 -->
The Evidence Ledger is the short list of claims that a Read rests on. Each claim shows its source,
and if it is a fact, an inference or a guess. Thus you can examine each claim and see which claims
the conclusion depends on.

### Fog
<!-- context: c4babc364999 -->
Fog is an area that seems important, but that nobody can state as a question yet. `/figure-out` does
not force it into a question. The area becomes clear when a parent question gets an answer, or when
new evidence arrives. A clear question that nobody can answer yet is an open thread, not Fog.

### Parent-before-child Crux Priority
<!-- context: fe9f4a15f456 -->
Parent-before-child Crux Priority is the rule that `/figure-out` obeys when it selects its next
question. It answers the highest open question first, before the details below it. An answer at the
higher level can make the details unnecessary.

### Intended Experience
<!-- context: f66f5d96957d -->
The Intended Experience is a short note about the people that a surface serves. For each journey, it says who the person is and how they arrive. It also says what they came for and what the product wants from them at each step. It says how each moment must feel, and how strongly. It also says what each surface does for the business or the project.

Each line is "stated", "stated (delegated)", or "inferred". A stated line names the project direction behind it, such as a saved feature spec (`## Goal`, `## What must hold`, `## Non-goals`). A delegated goal is marked "stated (delegated)". An inferred line names what it rests on, such as copy or an unconfirmed goal. If nothing states a line, rebuild it from the promises of the product and what the project states. Never take a line from a general idea or from the reviewed surface.

`audit-ux` and `review-design` write the note before they judge, and their reports show it before the findings. `audit-ux` writes it for each kind of person on each journey. They judge each finding against the note first and against general standards second. A critical failure of function or access, lost work and promises that mislead are always problems, whatever the note says. A stated line always wins over an inferred line.

It exists because a surface can pass every general standard and still fail the people it is for. The owner can correct one wrong line of the note and see what each finding depends on.

## The project

### Autonomy Ladder
<!-- context: ab238c3510bd -->
The Autonomy Ladder describes ways to use manifest-dev. Each part works alone, also inside a team that does not use it.

1. Use one skill on a question or review.
2. Define and verify a finite piece of work.
3. Keep shared direction, words, decisions, and checks in Project Surfaces.
4. Track separate jobs in a Ticket Store.
5. Assign Orchestrate a queue or an outcome, within your chosen authority limits.

These are choices, not a required sequence. You retain the decisions you want to make. The workflow asks when it lacks a required decision, knowledge, or access.

### Projectless Session
<!-- context: 46edcba74847 -->
A Projectless Session is a session with no project behind its topic. Examples are a chat with no
workspace, a home or temporary folder, or a folder with one finished file. In such a session, the
skills offer and build no project surface, and they still do the full work. A project is a folder
with work that later sessions will change, also when it is new. Small work inside a project is still
project work. This exists so that the skills work without a project, and add no project files to a
folder that is not one.

### Project Context File
<!-- context: 3f1af2381d85 -->
The Project Context File is the instruction file that your host reads at the start of each session
in a project. For example, it is `CLAUDE.md` on Claude Code, and `AGENTS.md` on Codex and OpenCode.
The skills find it by detection, not by a fixed name. It connects each session to the Project
Surfaces.

### Project Surfaces
<!-- context: 41edd917c771 -->
The Project Surfaces are the files a project keeps for each session and contributor. They are its
North Star, Glossary, Decision Records, ADR Conventions, optional Verification Harness, and
Principles Skills. The Project Context File points each session to them and records the Surfaces
Version. `/setup-project` installs them, and normal runs keep them current. They keep project
direction, words, and decisions in the repository.

When a team repository rejects shared commits, `/setup-project --private` saves a mode under
`~/.manifest-dev/projects/<repo-key>/`, using a stable repository key. In `no-repo-writes` mode,
skills write no surfaces anywhere. In `private` mode, optional private surfaces fill gaps while
committed repository rules always win. The team repository stays completely untouched.

### North Star
<!-- context: dea968b8ee61 -->
The North Star says what the project is for and whom it serves. Its purpose starts with the progress those people want. It names the goal, principles, measures, bets, and open questions.

A Decision Record holds each chosen option. The North Star lists the titles of current Strategy choices, with their Signposts.

Each position has a dated state: evidence, hypothesis, ruled, or empty. It informs decisions but is not a binding work contract. An authorized ruling changes a position, and a Decision Record remembers who decided and why. Explicit Delegation can cover specified changes. Ends and bounds that the owner retains stay with the owner.

### Product Reality Surface
<!-- context: 44e43fbbdf62 -->
A Product Reality Surface is an optional file, `docs/PRODUCT_REALITY.md`, for product and strategy work. Setup never installs it by default, and the Project Context File never loads it automatically.

It keeps three bounded parts separated by how fast they change. A Sources map names where live metrics and support data live. A dated bottleneck snapshot names the current constraint with an `as-of` date and its source, treated as a stale lead past its window. A bounded Bet ledger compares predicted and observed outcomes, rolling older rows off to closed check-back Question Tickets.

It exists so agents base product bets on live evidence and past bet outcomes instead of guessing from code. Code-only projects do not carry it.

### Glossary
<!-- context: 34518718d381 -->
The Glossary is the vocabulary file of the project, `CONTEXT.md` by default. Each session reads it,
because the Project Context File loads it. It defines each term that the project agreed, so that no
session reads a term with the wrong meaning. A term goes into it when the project agrees on that
term.

### Decision Record
<!-- context: 5f6a851ef65d -->
A Decision Record is one file that records a decision with a large effect on later work. It is also
called an ADR. It gives the context, the alternatives, the results, who decided, and the check that
enforces the decision. After it is published, nobody changes its decision. A newer record replaces
or amends it, and the old record says so. It exists so that a later session sees why the project
decided before it decides again.

A Decision Record gives reasons, not a ban. A person can reopen the choice at any time. A record
belongs to a person when a person decided it. A record of a person's rejection and a Strategy record
also belong to a person. This is also true when the `Decided by` line is missing. It is also true
when that line does not clearly say that an agent decided with no review.

With no person present, a run does not reopen a record that belongs to a person. It can only send
the choice to that person, with the record, when something important changed. This is so that a
choice that a person made stays with that person. The only exception is a task that gives the run
that decision by name.

A record that belongs to a person binds its reason and the trade-off that it settled. The record can
name a detail, such as a position, an order, a color, or a word, as one way to get that reason. That
detail does not bind a run, and the run can change it while the reason stays true. The run then
names the record and the reason that it kept in its report. But when the person chose the detail
itself, the detail stays with the person. A rejection and a Strategy record bind completely.

A run with no person present can reopen a record that an agent decided with no review. It does this
when a fact that the record rests on is no longer true. It also does this when a need that the
record did not weigh makes sense. The run then lists that record first in its report. When a person
rejects a proposal, a record keeps that rejection, so that later runs do not propose it again.

### Signpost
<!-- context: 78a970f14952 -->
A Signpost is a `Revisit when` line. It names an observable condition and where to read it. On a Decision Record, it names what would reopen the choice. On a deferred Ticket, it names what the work waits for.

A reader checks the condition at its source. A deferred Ticket becomes ready only when that condition holds.

A met condition is one reason to look at the choice again, but not the only reason. It does not give permission to change the choice. On a record that belongs to a person, such as a Strategy choice, reconsideration needs an Assignment and authority that cover it. Otherwise, the reader brings a recommendation to that person. An unreadable source stays visible as a missing input.

### ADR Conventions
<!-- context: 141f2d9e39ab -->
ADR Conventions is a file in the project that says which decisions get a Decision Record, and how to
write one. A reader can obey it without a tool. Where it exists, it has priority over the default
that the skills ship. Only the time when a skill offers a record stays with the skill.

### Derived Index
<!-- context: b8c119008c14 -->
A Derived Index is the list of the Decision Records, made again from the records each time that one
changes. It says nothing that the records do not say. When it is out of date, you make it again, and
no information is lost.

### Source Surface
<!-- context: fa11287d5ae5 -->
A Source Surface is a project file that people maintain and that is the authority, not an output
that a tool makes. It exists so that the skills know which file is true when a copy disagrees with
it.

### Seed
<!-- context: ecaf90560e16 -->
A Seed is the first version of the Glossary and the Decision Records that `/setup-project` makes
from the history of a project. It also offers a few Taste entries, but only where the owner already
gave the reason. It is small on purpose, and it names what it could not find. It is a start, not a
full record.

### Surfaces Version
<!-- context: eeab9a79f0bc -->
The Surfaces Version is a number that the Project Context File records. It shows which version of
the `/setup-project` setup the project has. Only `/setup-project` writes it. When the number is
older than the newest version, `/figure-out` offers the changes since that version. If the user
says no, `/figure-out` writes a different note, so it does not offer the same changes again.

The number stays the same after that answer, so a later `/setup-project` run still shows those
changes. The Surfaces Version is not the version of the plugin.

Some changes are offered only one time. For example, v13 offers Taste entries from the project's
history. A project that records v13 does not get that offer again, so the user is not asked about it
each time.

## Verification

### Verification Harness
<!-- context: 6b13bbe1e104 -->
The Verification Harness is the one command in a project that agents and people use to find if the
work still does its job. Its `--help` says all about it. It reads one Recipe for each feature,
skill, document walk or eval suite. It also reads one Recipe for the checks that run on all of the
project, such as lint, types and tests. Thus each check that the project keeps is in one place.

While you work, you can run a check command directly. The Evidence that a change works comes from
the harness. The harness writes its Evidence on your computer, in a directory that git ignores, so
the repository keeps no Evidence. To find what a change must run, it reads the change. It can also
start, observe, reset and stop what it examines.

Runs keep the checks fast, clear, and clean during normal work, with no separate maintenance pass.
A run folds reusable check scripts into the harness, keeps generated output files out of git, and
deletes temporary scripts. A run also merges or removes duplicate or old checks without making real
checks weaker or changing frozen measurement suites. A slow check is a problem to repair. A run
never stops, fails or makes a Ticket because of the time that a check takes.

It exists because without it each session must find again how to test the project, and a test that
nobody runs becomes stale.

A harness is optional, but we recommend it. `/setup-project` adds it unless you opt out. A project
can keep its own way to examine its work. The verification line of the Project Context File records
the choice. A harness that is already in the project counts as a choice.

When a project keeps its own way, runs use that way. When a project did not record a choice, runs
use the checks that it has, and their reports offer a harness. Runs never add a harness that the
project did not select. But runs always repair the checks that the project has, when the work
touches them. A broken test gets a repair, and so does a broken recipe.

The shape that `/setup-project` ships is a default, and you can change it to fit
your project. Each harness must give one place to learn how to examine the project. Each harness
must also give an ask-first mark that follows cost, and the Fit to Trust jobs.

### Recipe
<!-- context: 4c01f03437b9 -->
A Recipe is one Markdown file in the Verification Harness. It says what one part is, how a user reaches it, the Scenarios that exercise it, and its traps. For a page or feature that people use, it can hold a lasting plain-language feature spec above entry points. That spec has `## Goal` plus optional `## What must hold` and `## Non-goals`. A confirmed goal changes only on a person's yes or explicit trusted delegation, while standing promises update in place. Recipes exist so one place holds what a feature must do and how to test it.

A walk recipe gives a document to a new reader, who must do a task from that document alone. An
eval recipe starts a suite of behavior tests. A suite recipe runs the checks that apply to all of
the project, such as lint and tests. Each of its Scenarios calls the command that the project
already has.

### Scenario
<!-- context: 284b135f0190 -->
A Scenario is one exercise in a Recipe: an exact command and what it proves. The Verification
Harness runs it, writes its Evidence and tells you if it passed and how much time it took. That
time is the only time information that a run gives. It exists so that each claim of a
Recipe has an exact command that anyone can run again.

### Evidence
<!-- context: 85ba87b53562 -->
Evidence is what a gate result or the result of a Scenario rests on. It can be the output of a
command, the summary that a Scenario run writes on your computer, or a quoted part of a file. A pull
request shows its Evidence in its description. A summary claim is not
evidence. In a North Star, "evidence" is also a state, with the same sense: something observed, not
only said.

### Ask-first
<!-- context: dcbbcddc356f -->
Ask-first is the mark on a Recipe whose run has a cost that a person must accept. The cost is money
or quota, load on shared systems, or effects outside the repository. Run time alone is not a cost.
By default, the harness runs such a recipe only with `--yes`, after a person runs it or agrees. If
you approve a Manifest with a gate that runs the recipe, you agree to that run.

When nobody can agree, for example in an unattended run, the run leaves the recipe unrun. It names
the run that it owes in its report. The project can change this rule.

### Fit to Trust
<!-- context: 8335469b90ed -->
Fit to Trust says if you can rely on a check for what a change touches. The check can be a recipe
in a harness, or a test, a script or a checklist step of the project. The jobs that the check does
decide it, not the parts that it has. The jobs are:

- A first run of one Scenario from a clean start passes, and its Evidence stays after cleanup.
- You can examine the health of the harness.
- Each run is isolated from the other runs.
- PASS means that the real path worked.
- You can control what the change touches and read its behavior through the harness or project
  scripts without changing frozen scoring suites. You name what a view still cannot prove, and you
  keep generated output files out of git.
- A failure explains itself.
- The check failed when you made the thing that it checks wrong on purpose, and then you removed
  that change.

When a check that the work meets is not fit to trust, the run repairs it. Only a repair that is a
project of its own stays as Debt. A repair also stays as Debt if the rules of your project keep
unrelated fixes out of a pull request.

### Lock
<!-- context: 7a621bd4d564 -->
A Lock is a check that a run adds after a correction, so that the same kind of mistake fails for
each later contributor. It can be a type, a lint rule, a test, or one place that all callers go
through. It has a declared scope. The run fixes the existing violations that it finds. It reports them as
Debt only when the fix is a project of its own. It also reports them as Debt if the rules of your
project keep unrelated fixes out of a pull request.

### Debt
<!-- context: 049e1cfd4f03 -->
Debt is what a run found and could not fix in its pull request. The run fixes the old problems
that it finds. It does not fix an unrelated problem if the rules of your project keep such fixes
out of a pull request. Each review gives findings, and some are less serious than the limit of the gate.
The run uses those findings or rejects them with a reason. The run does not keep them as Debt.

Debt has these types:

- A problem that is a project of its own, for example Lock violations that need a decision about
  the architecture.
- Work that needs a person, for example an ask-first run.
- An unrelated problem that the rules of your project keep out of the pull request.
- A new suppression.

A run names its Debt in its report, in a "Debt left" section of each pull request, and on its
Ticket. A later run that changes the same code offers to fix it. `/orchestrate` also writes the Debt of
the runs that it lands as new Tickets. Thus nobody forgets the Debt.

## Tickets

### Ticket
<!-- context: b5526f43c013 -->
A Ticket is a work item that holds one unit of work that you can schedule alone. It holds all that a
person or an agent must know to start the work, do it, and decide that it is done. That person does
not have to use manifest-dev. Tickets exist so that the next work is in a store, not in the head of
a person.

### Shaped Ticket
<!-- context: f507be3c12f2 -->
A Shaped Ticket has no open product question that changes what to build or what done means. It states its result in plain words. You may still retain acceptance of the finished artifact. Readiness to work and permission to finish are separate.

### Question Ticket
<!-- context: 9975daec2734 -->
A Question Ticket assigns an inquiry whose answer needs its own owner, priority, or closure. Its result is an answer with evidence, recorded for use or acceptance. An answer that proposes implementation does not assign that implementation.

### Assignment
<!-- context: 8d778b38c693 -->
An Assignment is the activity you or an authorized caller ask for, such as inquiry, review, or delivery. Standing permission does not start it. This keeps a discussion from becoming work nobody assigned.

### Delegation
<!-- context: 10ea7a33cb85 -->
Delegation gives authority to make specified decisions within an Assignment and its scope. A caller cannot pass on authority it lacks. Current instructions, including withdrawals, govern the work.

### Retained Decision
<!-- context: ee58a4e0ec0d -->
A Retained Decision stays with a named person or role. Dependent work waits with a recommendation, evidence, and a way to continue. Acceptance names the artifact and version. Material changes need renewed acceptance.

### Auto
<!-- context: e67cea7f8c61 -->
Auto lets unattended automation complete a Ticket and perform its required landing. Every decision needed for completion must be settled or delegated. Retained acceptance or missing access keeps the grant off.

A person grants it at Ticket-up. Orchestrate in autonomous mode can grant it to agent-written work under the same rule. The run that found the work never grants it. The grant names its giver, and a withdrawal remains effective.

Without Auto, eligible automation can prepare an answer or artifact, but a person accepts or lands it. A grant never overrides team protections or narrower instructions.

### Ticket Type
<!-- context: fc28de71e25e -->
A Ticket Type is an optional name for the main kind of a Ticket. An operator uses it to select which
Tickets automation does now. A Ticket with no type never matches a type query.

### Effort
<!-- context: 441c3358d642 -->
An Effort is a named body of work in a Ticket Store. It has one destination, one front file and its
own Tickets. A store can hold more than one Effort. It exists so that one store can hold separate
goals, and each Ticket is ranked against the goal of its own Effort.

### Ticket Store
<!-- context: 3389daf479d6 -->
A Ticket Store is where the Tickets of an Effort are: files in the repository, GitHub Issues, or
your own tracker. The project selects it one time and records it. The rules for what a Ticket holds
are the same in each store, and the store only holds the Tickets.

### Venue Reference
<!-- context: f5668a2dd019 -->
A Venue Reference tells the skills how to do each Ticket operation in one store. manifest-dev ships
one for each store that it supports. For your own tracker, a skill writes one from your description.

### Ticket-up
<!-- context: 357e871e39dc -->
Ticket-up is the one place that writes Tickets: the `/ticket-up` skill. It makes Tickets from a
finished Manifest, a direct request, an open question or a follow-up. A Manifest becomes one Shaped
Ticket by default. It becomes one Ticket for each Deliverable only when you ask for that.

### Run Ticket
<!-- context: 0ec89e3e92fa -->
Run Ticket receives one exact Ticket and claims or recovers it. A Question Ticket goes to inquiry. Shaped work goes to delivery, using its finite Manifest where one exists. It records progress, authority, and results on the same Ticket.

A later attempt resumes those records. The run returns an answer or stays with its pull request. It waits for permission to merge. If it cannot finish, it closes the pull request and records why. It does not choose work from the store.

### Escalation Mark
<!-- context: 47eef5f47d48 -->
An Escalation Mark is the record on a Ticket that says that a person must act. Unattended automation
does not take a Ticket with this mark. A person can still take it. When the person answers, they
remove the mark, or `/orchestrate` records the answer and removes it. When the mark goes, a claim
that automation left on the Ticket goes too.

### Orchestrate
<!-- context: bf7edea1a93b -->
Orchestrate coordinates a finite queue or an explicitly assigned outcome. It dispatches separate jobs through Run Ticket and lands eligible work one Ticket at a time. An outcome assignment can also commission inquiry and shaping, then use results to choose the next useful move.

By default it proposes a plan and waits. Autonomous mode acts within the assignment. Neither mode grants a broader assignment. An empty queue ends queue work, but does not prove an outcome was achieved.

Tickets, git, and a compact coordination record hold recovery state. The status page is a view of those records. It shows progress, evidence waits, retained decisions, and the next step. Automatic continuation needs a capability the host already offers; manifest-dev adds no scheduler.

## Pull requests

### Babysit PR
<!-- context: 8baaaa9a130b -->
Babysit PR is a workflow for the author of a pull request. It takes the pull request through CI,
review comments, its description and merge conflicts until it can merge. It never merges. It is in
the manifest-dev-tools plugin.

### Review PR
<!-- context: 6022e96df9f5 -->
Review PR is a workflow for a reviewer of a pull request. It examines the change and replies in the
review threads. It does not take the role of the author. It is in the manifest-dev-tools plugin.

### Judgment Layer
<!-- context: 3b244bca8f93 -->
The Judgment Layer asks whether a change will help the project after its effects are considered.
It can advise against a requested change whose code is correct. Its advice uses project goals
and evidence, with uncertainty stated. It does not change contract results or decide if the
pull request may merge.

An authorized person can accept a trade-off while the reviewer still advises against it.
New evidence can reopen that discussion; the same argument is not repeated.

### PR Grounding
<!-- context: 5e11c71434fc -->
PR Grounding is the order of evidence that Babysit PR obeys when it decides if it must fix a blocker
on a pull request. Because of it, a new comment does not win over a stronger source only because it
is new.

### CI One-Shot
<!-- context: 67528e0927f6 -->
A CI One-Shot is a Babysit PR run with no person present. It does the steps that it can do now.
When it can only wait, it stops and reports that it waits. It exists so that CI can advance a
pull request when no person watches it.
