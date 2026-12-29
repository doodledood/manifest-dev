# Manifest Mode

Encode what the conversation settled as a slim Delta Manifest at
`~/.manifest-dev/manifests/manifest-<ts>.md` (create the dir; fall back to a writable temp path only if
home is not writable). The Manifest is the single complete contract of everything that would make its
owner reject the finished work. It is the contract of one change, not the project's lasting spec or
record of direction.

Clarity of outcome and exact source authority win over brevity or speed: cut scaffolding, never a real
requirement, whose it is, an exclusion, a criterion pinned by a reaction, or a line of the intended
experience.

## Before you encode

Before encoding a new Manifest for work in a project, read what earlier work left on it — logs and
Manifests for this repository, open Tickets on the work's paths, and pull requests' "Debt left"
sections — by `../../figure-out/references/RECALL.md`, and check
`~/.manifest-dev/projects/<repo-key>/mode.md` per `../../setup-project/references/PRIVATE_SURFACES.md`
(in `private` mode only, private surfaces there fill gaps and committed repository surfaces stay
authoritative; in `no-repo-writes` mode, read committed surfaces only). For a project not opted out via
`mode.md` (`no-repo-writes` or `private`), a surfaces version in its context file on disk that is
missing or older than setup-project's newest goes into the digest and an `ASM-*`; never stop to update.
Each offer flagged upstream gets its own `ASM-*`, so the completion report names it.

## What the conversation settles, and what stays open

- **Approval covers changes to the request.** From the first question through the digest, a
  new name alone is information unless they kept the naming choice or it has a practical effect.
- **The way belongs to the agent that does the work.** Settle only what the Manifest needs, as working
  choices, and name the debatable ones in the digest. A way they let go of becomes a non-binding note, and what it was for
  joins the Outcome; one they keep is required, and its gate's Authority says that they kept it, so no
  later run asks again.
- **An amendment or a next version** asks about the outcome only where it changes it, as faults do that
  share a quality nobody stated, and raises an earlier way only where the change would bind it again. A
  babysit run asks nothing.
- **Unattended, or once they say to go ahead,** what they asked for and nobody let go of stays hard, and
  an `(auto)` `ASM-*` names each way that waits for their word and what else nobody confirmed.
- **Reasons travel, as reasoning that holds now.** A prior Read's rationale, circumstances,
  trade-offs and uncertainties go into Intent, gates and `Assumptions & Notes`; retained decisions and
  other limits on who decides go into gates.
- **Their reaction to something concrete** (a mock, a reference, a chosen direction) pins a gate on
  the real work. For a draft, a `User's call:` entry in Known Assumptions credits the whole choice,
  qualifications included, to the person. It can point to the gate by ID.
- **A call they reverse with a reason** that another user could want the opposite of, and that is no
  behavior every session owes, earns an offer to keep it, before the handoff: `TASTE_ON_REVERSAL.md`. An
  unattended session makes no offer. A reaction to a disposable draft — a throwaway rendering made only
  to get that reaction — is about that draft's direction, not such a reversal, unless the user states it
  as reaching beyond that artifact.

**Saved page or feature specs.** When this work creates, reworks, adds to, or removes a
user-facing page or feature — screen or screenless, such as a command or email — read this skill's
`references/SAVED_GOAL.md` before designing or encoding for the one-home, `## Goal` /
`## What must hold` / `## Non-goals`, work-kind, delegation, and confirmation rules. Stay quiet
and do not read it on a bug fix, a wording or spacing tweak, a refactor, a disposable draft or
throwaway work, a session with no project, or a project with nothing people use; never backfill
untouched pages or features.

## What every Manifest carries where it applies

Each is one compact gate, without a matrix of dimensions or a pasted list. The first three are skipped on
a disposable draft kept outside project files, and narrowed where a scope override, a project rule or a
Taste entry does; one repository's Taste entry narrows nothing in another.

- **Scope ceiling** (`INV`, hard, Judgment gate): the work added stays within what this Manifest
  authorizes and its Appetite, plus the bounded mandatory build work met on the path (pre-existing
  fixes, the other places and the design that a bug's fix takes in, applied Medium+ review repairs,
  required rule sweeps). The gate itself says that a diff
  which was there before, such as a `--babysit` pull request's or a merged base branch, is not judged
  again as excess.
- **Project checks, real use and a cold review** (one or two gates, by the surfaces touched). Whole-tree
  checks (lint, types, tests, build) and touched verification recipes pass. Of a runnable feature that
  people meet, the new or reworked path runs end-to-end, and on journeys the evaluator derives
  (`../tasks/FEATURE.md`). A cold
  review of the finished change leaves no unresolved demonstrated defect, broken promise or saved spec,
  unchosen departure from a principle, or material quality cost in supported use or maintenance. Grades
  inform that judgment, and a substantive failure that arrives as Low is graded again from its evidence;
  a severity threshold applies only where a hard rule sets one. Name only the review skills the surfaces
  need: `review-code` (with defect-repair coverage on a bug fix), rendered `review-design` for visual
  UI, `review-prompt` — or its standard when unavailable — plus `review-code` `focus=change-intent` for
  prompts, skills and agents, and `review-writing` with `Register:` for standalone prose.
- **GitHub pull request shipping (`../tasks/PR_LIFECYCLE.md`)**, for each modified project repository
  whose `origin` points at `github.com`, unless opted out: two independent gates, the self-contained
  **PR Proof** and the **PR Lifecycle**, each naming the live pull request, read fresh from GitHub, as
  its `Subject:`. Whatever drops `check-pr` drops only the second.
- **An override in plain words.** What narrows a default bar — a draft outside project files, a branch
  pushed without a pull request, no `check-pr` in a repository without CI, leave to merge onto `main`, a
  severity policy somebody requires — stands in `Intent` or `## 2. Invariants`, never implied.
- **What would be unsafe or irreversible** is a Global Invariant, never dropped because it resists
  checking: gate the part within reach and record the rest in an `ASM-*`.
- **A recorded check still to be built.** Search the project's decision records for `Enforced by` lines
  reading `not yet`. Where the work implements or touches such a decision, a gate holds that the named
  check exists, fails when the decision is reversed and cites the record in a comment, and that the
  record's line names the check in place of `not yet` (in `no-repo-writes` or `private` mode, skip
  editing repository-committed records' `Enforced by` lines, update only private records in `private`
  mode, and report the check's name for the others).

## Deliverables

- **Each is a slice somebody can use end-to-end,** put in front of its real use, so its criteria judge
  whether it works. A slice cut along a layer ("the data model", "the sources") can only be checked for
  existing. Cut it again, keep its scope and record that as an `(auto)` choice. A boundary they
  deliberately required stays: make the work exercisable inside it, and raise a real conflict. A
  numbered list alone is no such requirement. Least proven first, within real dependencies.
- **Make the change easy first.** Where a change crosses a function boundary and the area resists it (a
  value threaded through layers,
  state with more than one writer, a missing seam, a workaround it would extend), a
  behavior-preserving Deliverable comes before it: scoped to what this change needs, pinned by existing
  or characterization tests, able to land as its own pull request. Recorded debt on the work's path that
  still stands in the current code joins it, offered to a person who is there and decided within the
  delegation otherwise. Debt off the path stays.
- **Verification comes before the work it checks.** The project-surfaces section of its context file
  names how the project checks its work: a verification harness, one command with a recipe for each
  thing it checks (`../../setup-project/references/VERIFICATION_HARNESS.md`), or its own way. A harness
  on disk with no such line counts as chosen, and an `ASM-*` suggests recording it. The harness is the
  project's choice, never the run's. Building is the choice's; keeping sound is every run's: a check the
  work meets that is broken, drifting or not fit to trust
  (`../../setup-project/references/VERIFICATION_HARNESS.md` → *Fit to trust*) is repaired in its own
  form, ahead of the work that relies on it.
  - Where that is a check the work relies on, or the harness lacks what the work needs, or what the
    project has cannot directly observe or diagnose what the work changes, building or repairing it,
    scoped to what the change touches, is Deliverable 1, ahead of any preparatory slice, unattended too. With no harness it adds the check in the project's own form, and no gate or
    Deliverable builds a harness the project did not choose.
  - A frozen suite stays as it is: never cut Deliverable 1 to edit a frozen scoring, grading, or
    measurement suite. Build a diagnostic view beside it and name what the scorer hides. The run cleans up on contact, so general harness
    clutter stays outside Deliverable-1 gating.
  - Updating and running touched recipes belongs to the project-checks gate. An `ask-first` recipe run
    they approved, or a proof they require, gets a gate of its own.
  - With no such line, verify by the tests, scripts and checklists the project keeps (in `private` mode,
    `~/.manifest-dev/projects/<repo-key>/VERIFICATION.md` where the repository has no commands of its
    own). With no harness on disk either, and no `mode.md` opting out, recommend one in an `ASM-*`,
    never as work. In `no-repo-writes` or `private` mode, cut no harness or surface write in the
    repository.

## Gates

- **A claim that finished work could be seen to fail, and its Authority:** `hard` with the actual source,
  or `working` with the interpretation and the result it serves, marked part by part where one claim
  carries both, never as twin gates. This schema and a derived proxy make nothing hard, and neither does
  a figure, a limit or a detail that you proposed and they only went along with. That is `working` and
  says whose proposal it was; going past a limit still takes their word.
- **`Check:` / `Evidence:` is optional.** Leave it out where the claim shows its own proof; the executor
  chooses how and reports what it saw. Include it only where a source requires a method, where the seam
  or `Subject:` is not obvious (a live pull request, a fixture or reference file, a render setup), or
  where the gate activates a review or lifecycle skill. A method that somebody requires stands in the
  hard claim itself. A claim that a command could decide gets one where practical; one that resists
  becomes a judgment gate naming what an evaluator would see.
- **Every gate ends with `Judgment gate.` or `Deterministic gate.`**, never inferred; a command mixed
  with a judgment is a `Judgment gate.`.
- **It binds the outcome.** Put the test in `SKILL.md` → *What fails it* to every line, the Outcome and
  one worded as a feeling too, and stop where what the work leaves behind can judge it.
- **It ranges over the region, not an inventory.** For *no X anywhere in R*, the evaluator enumerates R.
  Where nobody can look at all of it, name a closed set, its source and its limits.
- **All gates can hold together** within the stated scope and conditions.
- **A fix by guard, fallback, wrapper or threshold** that they asked for is checked against the code and
  its history first. Where earlier fixes rest on the same assumption, it stays owed until they let it
  go, and the design that would take its place (`SKILL.md` → *What fails it*) is raised to the owner, or
  among the user's calls in the digest.
- **Assumptions are sorted.** One that would only redo work goes to an `ASM-*`; one that would sink the
  approach is settled now. A criterion nobody can check and nobody required is sharpened or dropped with
  an `ASM-*`; one they required becomes a judgment gate.

## Task files

Once the outcome is settled (after any interview or prototypes finish), load only the files from
`../tasks/` whose contract rules apply. They supply the rejection bars, gates and overrides for that
kind of work.

| Domain | Indicators | File |
|---|---|---|
| Coding | Code changes: compact checks/review bar, E2E routing, verification-first observability | `CODING.md` |
| Feature | New functionality, APIs, enhancements (behavioral exercise, evaluator-derived journeys, `Bounded growth`, saved-spec binding) | `FEATURE.md` |
| Bug | Defects, regressions (repro seam, defect-class repair coverage) | `BUG.md` |
| Refactor | Restructuring without behavior change (exact preserved behavior contract) | `REFACTOR.md` |
| UI | Anything a person sees and judges (*Intended Experience*, rendered `review-design`, `design` `Notes:` lead, reaction-pinned fidelity) | `UI.md` |
| PR lifecycle | Self-contained GitHub PR Proof + independent `check-pr` lifecycle, overrides (push-only, skip `check-pr`, merge authority), or `--babysit` | `PR_LIFECYCLE.md` |
| Prompting | LLM prompts, skills, agents (`review-prompt` + change-intent check, shared-protocol scratch modeling, blind behavior checks) | `PROMPTING.md` |
| Prose floor | Standalone prose deliverables (`review-writing`, accuracy, audience fit, conditional `AUTHOR_VOICE.md`) | `PROSE_FLOOR.md` |
| Writing | Human-voice register (`Register: voice`, readability) | `WRITING.md` |
| Document | Documentation register (`Register: docs`, required structure, external consistency, scope clarity) | `DOCUMENT.md` |
| Tech design | Design docs consolidating finished understanding | `TECH_DESIGN.md` |
| Measurement | Results kept or claimed because they measured better (base for `PERF` / `HILLCLIMB`) | `MEASURE.md` |
| Performance | Latency, throughput, memory, or cost claims | `PERF.md` |
| Hill-climb | Improving an existing artifact round after round toward a goal (`Climb:` in Intent) | `HILLCLIMB.md` |
| Research | Investigations, analyses, comparisons | `research/RESEARCH.md` |
| Blog | Blog posts, articles, tutorials | `BLOG.md` |
| Marketing | Landing pages, launch posts, ads, pricing and positioning copy | `MARKETING.md` |

FEATURE/BUG/REFACTOR/PERF compose onto `CODING.md` when code changes, adding `UI.md` where the
change touches something seen; `UI.md` stands alone for a non-code visual artifact. PERF and
HILLCLIMB compose onto `MEASURE.md`; HILLCLIMB also onto the artifact's own file, whose contract
floors every kept version holds. Text sets `Register: voice` (`WRITING.md`, with `BLOG`/`MARKETING`)
or `Register: docs` (`DOCUMENT.md`, with `TECH_DESIGN`) beside `PROSE_FLOOR.md` — **the two registers
never compose together.** `research/RESEARCH.md` composes with its sources.

- **Encoding specialized task-file Defaults.** Each applicable line of a `## Defaults` section
  (`MEASURE.md`, `PERF.md`, `HILLCLIMB.md`, `MARKETING.md`, `TECH_DESIGN.md`, `research/RESEARCH.md`,
  `research/sources/SOURCE_WEB.md`) goes into the gate that owns it (`working`, or a `hard` Global
  Invariant where violating it is unsafe or permanent), into a plain scope override (such as
  `../tasks/HILLCLIMB.md`'s *Push only when asked*), or into non-binding `Notes` where it only advises.
- **Baselines and selectable gates.** Baselines hold whenever their subject exists; leave out a
  selectable gate, with the reason, where the question and the stakes clearly do not call for it.
- **Review gates activate a skill.** The claim about quality is the body; the skill, with any `focus=`
  or `register=`, is the `Check:`/`Evidence:`. The skill owns classification; the Manifest owns what
  fails. A reviewer's grades and recommendations are evidence, and no condition of their own unless a
  hard claim requires that policy or approval. `Check:`/`Evidence:` never prescribes how the review
  runs — reviewers, passes or contexts, calls per focus area, grouping, or re-review after repairs;
  when a review is done is `/do`'s rule. A source that requires a review procedure makes it a hard
  claim.
- Task files carry encoder data only: figure-out's own probe files are a separate set this skill never
  reads, and any `tasks/**/references/*.md` is gate-evaluation lookup data, not loaded here.

A disposable draft made only to get a person's reaction loads no task file — no Quality Gate and
no Default — because that reaction is its check. In Intent, mark it disposable and outside project
files, and describe what they asked to see and try. For this draft the result owed is a chance
to decide. Its Deliverable owes only the handoff: the draft reaches them with its question.
No gate grades its contents, behavior or finish. Hard limits on making and sharing it still
bind. Nothing reviews, tests or checks the draft's quality or opens a PR for it.
Where other Deliverables cover real work, keep the draft's
Deliverable outside their gates.

**Encoding loaded principles.** `../../setup-project/references/PRINCIPLES_SKILLS.md` → *Using one* has
the rest:
- **Task-bearing principles bind directly.** One that constrains this task's architecture, boundaries or
  risky calls becomes a `hard` claim, or a cited `hard` part of the gate that owns it, naming the skill, so
  `/do` builds to it from the start. Never cite personal principles or private surfaces in shared or
  pull-request gates; they apply only on local work nobody shares, for areas the repository does not
  cover, and yield silently to its rules.
- **Touched-area principle coverage:** Include every touched repository principles skill inside the
  Manifest's compact cold-review gate (artifact areas ride their review skill; any other gets a bounded
  check there or its own review gate, never an unbounded `"until none remain"` loop).
- **Clean dispositions on conflicts and yields.** A principle is met by following the line, showing on
  evidence beyond your say-so that it yields, recording a departure that a person with authority chose
  (an `ASM-*` naming the principle and why), or settling a real principle-vs-principle trade-off
  explicitly: first a shape that satisfies both; otherwise ask which governs, or unattended take the
  stronger or more specific line, with the tension first in the digest and an `(auto)` `ASM-*`. A
  request that a principle rules out, unattended, is encoded on the principle's side, with what was
  asked in an `(auto)` `ASM-*`.

## Finishing

**One review in a fresh context,** for every new Manifest and every amendment, attended or not, before
the digest. Its brief is `REVIEW.md`. Hand over the paths of that file, `../SKILL.md`, this file
(`MANIFEST.md`), `OUTCOME.md`, `DIRECTION.md`, the task files and other references of this skill that
this session loaded, the project context file, any principles skills this session loaded, any saved page or feature specs this session found, any
loaded memory file holding Taste entries, and the Manifest; the session record — the path of the
figure-out log when one exists, and of the transcript where the host keeps one the fresh context can
read, else the conversation itself, word for word; and any model of the design this session built or the
recall found. For an amendment, also `AMENDMENT.md`, the Manifest as it stood before (or a diff — never
a description of the change), and the steering or decision it encodes. Where no fresh context is to be
had, review against that brief yourself and say in the digest that you graded it yourself.

Settle every finding in one pass, and no second review follows: fix it, or reject it and name it with
the reason in the digest. Close every hole whose gate or decision serves the stated Intent, and settle
an ambiguity by writing one reading into the gate. A fix that changes Intent, scope, the Outcome or a
hard requirement needs its source's word: ask, or unattended leave it, with what shows it. Unattended,
a new Manifest records each rejected or unapplied finding in an `(auto)` `ASM-*`; an amendment lists
them as open items of its digest.

**The digest** is all that the person judges the Manifest by, in one reading. What this file
sends to it and what is listed below always stays: group it, and cut the words around it. Cut anything else that would not change their yes.
It reads like talking to a colleague: no codes, no schema words. It opens with what needs the person,
set apart from the rest and never left for the end. Whatever waits for their yes, such as the text of a
saved spec, stands there in full. In this order:
1. a conflict with a principle or a saved spec, then any agent-set `## Goal`, then the user's calls, each
   as `DIRECTION.md` says. When you picked a design in their absence, lead those calls with the
   direction they can still change and one you passed over. Put any hold on going live beside it;
2. a line `Task: <a task that person does>`, then a table with a Before row, the pain, and an After row,
   the intended result, each saying, from that person's side, what they do and what they get or notice.
   Only they can confirm the pain, and an invented Problem shows here. The After row claims only what
   the Manifest supports, and a made-up example is marked as one;
3. what they want and what would make them turn the result down, with each guess of yours marked as
   one, also about a fact, a limit or an approval; and, where you worked out what the thing is for, that,
   with your reason and where it is weakest;
4. what else is theirs to confirm or veto, each with its reason in a few words: every change to what they asked for, any saved page or feature spec
   text and path to write or revise, what a rework or removal takes away from people or the spec,
   and in plain words what stays out of bounds, and every number, fixed rule, method or likeness that a
   gate holds the work to.

Then, in a few lines, what the work will consist of, the debatable choices left to the agent, any check
or override that is not obvious, each finding of the review that you rejected, with the reason, and each
hole it found that touched something they said or would notice, with how it was settled. A review that
found none is no proof that the Manifest is sound. How the work is cut stays in the Manifest.

Wait for a yes, unless the caller is unattended or this is an amendment that leaves the Outcome as it
was. Then emit the handoff (`<manifest-path>` is the absolute path you wrote):

```text
Manifest complete: <manifest-path>

To execute: /do <manifest-path>
For unattended execution, invoke /do <manifest-path> as the execution entrypoint. /do reads the manifest and owns the manifest-completion contract: it sets that completion contract when the active harness exposes a goal-setting or continuation capability, or prints the manual copy-paste contract when not. /define does not set a separate /do goal.
```

Then stop. A yes approves the Manifest, not its execution: /do runs only when the user or a
calling workflow invokes it, so the lines above are for them, never an instruction to you.

## Manifest Schema

The slim 4-section schema (`## 1. Intent`, optional `## 2. Invariants`, `## 3. Deliverables`, optional
`## 4. Assumptions & Notes`). It states only what holds now, after an amendment as on the first draft: no
date of a decision or a change, nothing about what an item used to say; that belongs in the logs. Each
requirement, threshold, list and method has one home, the gate that owns it, and the rest names that
gate by its ID. Only the Outcome says the whole result again, in its own terms.

````markdown
# Definition: [Title]

## 1. Intent
- **Outcome:** [The result owed, for whom and in what circumstances, in the request's own meaning. Your
  own interpretation goes in a working gate: a detail does not become hard by standing here. A
  required way of assessing it, or a retained acceptance, only where the source has one or the proof seam
  is not obvious; no routine owner
  sign-off.]
- **Problem:** [One specific story of what breaks or grates today, the baseline this work improves on.
  With no pain to name, stop: go back to figure-out, or conclude that nothing is worth building.]
- **Appetite:** [The size of change this problem is worth, in complexity and surface. It never counts
  effort an agent controls (building, testing), so it never cuts the right solution for that alone.
  Revisable prospectively within the executor's delegation.]
- **Out of bounds:** [Explicit exclusions, or IDs of `INV-*` stating them; each once]
- **Expected outcome & check:** [Optional, product bets only — predicted observable signal, exact
  source, observation window, and kill or revisit threshold, as non-binding product intent here rather
  than as a delivery gate; delivery closes at landing.]
- **Repos:** [Optional, multi-repo only — name → absolute-path map]
- **PR:** [Optional, `--babysit` only — target GitHub PR URL]
- **Branch:** [Optional, multi-repo or `--babysit` — target branch name]
- **Register:** [Optional, prose deliverables only — `docs` or `voice`]
- **Climb:** [Optional, hill-climbs only — `quick` or `thorough`, why, and record path]

## 2. Invariants
*Optional — omit when no cross-cutting obligation, exclusion, safety or authority bound, or scope
override applies.*

### INV-G1 — [Title: the headline requirement, summarized and never extended]

Authority: [hard — source obligation; or working — interpretation and outcome served; or marked part by part.]

[Body: falsifiable claim, threshold, and any source-required method.]

Check: [Optional — non-obvious seam, `Subject:`, or required method. For a review gate, what to review, never how the review runs.]

Why: [Optional non-binding context — omit where the body already carries it]

[Judgment | Deterministic] gate.

## 3. Deliverables
*Ordered least-proven-first within dependency constraints; Deliverable numbers are stable IDs.
`/do` may resequence when execution changes what the order was built on, recording the deviation.*

- **Order rationale:** [Omit when there is only one Deliverable]

### Deliverable 1: [Name]

*What it is, and how it is exercised end-to-end:* [One line — the slice, and the real situation it is
put in front of.]

#### AC-1.1 — [Title]

Authority: [as above]

[Body: concrete observable outcome and threshold.]

Check: [Optional, as above]

[Judgment | Deterministic] gate.

## 4. Assumptions & Notes
*Optional — omit when empty. `ASM-*` records real unknowns, people's draft choices and `(auto)` user's
calls. It cannot waive the Outcome or a hard requirement, or repeat a gate's Authority.*

- [ASM-1] [What was assumed] | Default: [chosen value] | Impact if wrong: [consequence]
- **Notes:** [Optional non-binding leads, dead ends, or user-released ideas — zero `Architecture:`
  slot and zero deviation-logging duty.]
````

The Outcome is owed beside the gates and gets its own verdict under the ID `OUTCOME`; passing the chosen
checks alone does not establish it. A verdict is **PASS**, **FAIL**, or **BLOCKED** (waiting on something
outside); `/do` owns what each leads to. A criterion that waits on something outside (a deploy, an
approval, CI in flight) stays an AC, so the wait shows until it clears.
