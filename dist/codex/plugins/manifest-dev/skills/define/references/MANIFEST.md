# Manifest Mode

Encode the conversation's shared understanding as a slim Delta Manifest at
`~/.manifest-dev/manifests/manifest-<ts>.md` (create the dir; fall back to a
writable temp path only if home is not writable); how you interview beyond what
`SKILL.md` and this file state is yours. No shared understanding in the
transcript → invoke `figure-out` first, propagating `--autonomous` when the
caller is unattended. A manifest path in the arguments means amend: read
`AMENDMENT.md` before changing that Manifest.

Before encoding a new Manifest for work in a project, read what earlier work left on it —
logs and Manifests for this repository, open Tickets on the work's paths, and pull requests' "Debt left"
sections — following `../../figure-out/references/RECALL.md`, and check `~/.manifest-dev/projects/<repo-key>/mode.md`
per `../../setup-project/references/PRIVATE_SURFACES.md` (in `private` mode only, read any private surfaces
there to fill gaps while keeping committed repository surfaces authoritative; in `no-repo-writes` mode,
read committed repository surfaces only). For a project not opted out via `mode.md`
(`no-repo-writes` or `private`), note in the digest when its surfaces version, read from the context file
on disk, is missing or older than setup-project's newest, without stopping to update, and record it as an
`ASM-*` entry. Record each offer flagged upstream as its own `ASM-*` entry, so the completion report names it.

A fresh executor with the Manifest and normal project access must be able to solve the
right problem without reconstructing this conversation. Preserve what changed the decision,
who can change it again, and how to tell a better solution from an attractive failure.
Approval of a plan does not turn your estimates into requirements or grant a later action.
Choose methods within your authority. Clarity of outcome and exact source authority win over
brevity or speed: cut redundant boilerplate scaffolding, never a real requirement,
source authority, exclusion, reaction-pinned criterion, or intended-experience line.

**They pick a new design from prototypes.** Many designs reach one outcome equally well, and which
of those to have is their taste to say. So once the outcome is settled, how something new or
reworked looks and flows, such as a page, an app or a deck, comes to them by default as two or three
prototypes. Take each as far as it can go toward that whole outcome, for the people it serves and
for the project behind it, by a different idea, and show none that another beats on every aim.
Recommend one, say what each gains and gives up, and ask which they want, with no reason owed, and
what in it is still wrong; then go on with that one. What sits inside a prototype, such as where a
button goes, stays yours to settle, never a question. Show none for a part added to or changed
within a design that stands, for a one-off page made to explain something to them, or where they
leave the look to you or have settled it. With nobody there to pick, show none: go on with
the one you would recommend and say so first, unless they or a rule keep the pick.

With nothing open and nothing working against what they want, raise nothing and go on.

**Saved page or feature specs.** When this work creates, reworks, adds to, or removes a
user-facing page or feature — screen or screenless, such as a command or email — read this skill's
`references/SAVED_GOAL.md` before designing or encoding for the one-home, `## Goal` /
`## What must hold` / `## Non-goals`, work-kind, delegation, and confirmation rules. Stay quiet
and do not read it on a bug fix, a wording or spacing tweak, a refactor, a disposable draft or
throwaway work, a session with no project, or a project with nothing people use; never backfill
untouched pages or features.

Here the way belongs to the agent that does the work: settle only what the Manifest needs, as
working choices named in the digest. An amendment or a next version asks about the outcome only
where it changes it, as faults do that share a quality nobody stated, and a babysit run asks
nothing. A feature, method or routine the person lets go of becomes a non-binding note under
`## 4. Assumptions & Notes`, and what it was for joins the Outcome; one they want for itself is
required, and its gate says so, so no later run asks again. With an unattended caller, or once they
say to go ahead, what nobody let go of stays a hard requirement, and an `(auto)` `ASM-*` names what
nobody confirmed. When prototypes are due, or they take up your offer of a draft, make them now,
before the Manifest, by `../../figure-out/references/DRAFT.md` and the draft rules in
`../../figure-out/SKILL.md`; the one they pick is what the gates hold the design to. A Deliverable
holds a draft or prototypes only where they asked for that, or where they or a rule keep the pick
for somebody who is not here.

**Taste on reversal.** When the user, present in the session, reverses a call an
earlier run made and states why, and the reason is a preference another user
could want the opposite of — not a behavior every session owes — offer a Taste
entry before the handoff: read `TASTE_ON_REVERSAL.md` then, and make the
offer as it says. An unattended session makes no offer. A reaction to a disposable draft — a
throwaway rendering made only to get that reaction — is about that draft's direction, not such a
reversal, unless the user states it as reaching beyond that artifact.

Carry the prior Read's useful rationale, intended progress, circumstances, trade-offs and
uncertainties into Intent, gates, and `Assumptions & Notes`, as reasoning that holds now rather
than the Read's provenance notes and dates; encode retained decisions and other binding
authority limits in gates. The Manifest is a finite change contract (a delta), not the project's
permanent feature spec or direction record.

## What belongs in a slim Delta Manifest

The Manifest is the single complete contract of everything that would make its owner reject the
finished work — encoded in compact, falsifiable outcome gates with no hidden executor ledger behind
it. Keep the slim 4-section schema (`## 1. Intent`, optional `## 2. Invariants`, `## 3. Deliverables`,
optional `## 4. Assumptions & Notes`) with explicit `Authority:` and `Judgment gate.` /
`Deterministic gate.` on every gate; keep each gate concise and outcome-first rather than pasting
dimension matrices or boilerplate walls.

Encode these compact universal rejection bars directly in the Manifest whenever they apply to what
the change touches (skipping them on a pure disposable draft kept outside project files, or
narrowing/omitting a bar when an explicit scope override or project rule/Taste drops it):

- **Scope ceiling (`INV`, hard Judgment gate):** plain-language ceiling confirming the work added
  stays within what this Manifest authorized plus bounded mandatory build work met on the path
  (pre-existing fixes, applied Medium+ review repairs, required rule sweeps), within Appetite, and
  that inherited diff (such as a `--babysit` PR's prior diff or a merged base branch) is not
  re-judged as excess.
- **Project checks, real-use exercise, and substantive cold review (1–2 compact gates matching
  touched surfaces):** whole-tree project checks (lint, types, tests, build) and touched
  verification recipes pass; for runnable user-facing features, the new or reworked path runs
  end-to-end plus evaluator-derived real user journeys (`../tasks/FEATURE.md`); and cold review of
  the finished change leaves zero unresolved demonstrated defects, broken promises or saved feature
  specs, unchosen principle departures, or material quality costs in supported use or maintenance
  (grades inform substantive acceptance and substantive failures received as Low are regraded from
  evidence; explicit severity thresholds apply only when sourced as hard rules) — naming only the
  touched review skills (`review-code` with defect-repair coverage on bug fixes, rendered
  `review-design` for visual UI, `review-prompt` — or its standard when unavailable — plus
  `review-code` `focus=change-intent` for prompts/skills/agents, `review-writing` using `Register:`
  for standalone prose, and any uncovered touched repository principles skill).
- **GitHub pull request shipping (`../tasks/PR_LIFECYCLE.md`):** whenever any modified project
  repository's `origin` points at `github.com` (per repo in `Repos:` when multi-repo) unless opted
  out, encode two independent compact gates: (1) self-contained **PR Proof** (the proof
  requirements in `../tasks/PR_LIFECYCLE.md` plus live-GitHub fresh-read `Subject:`), and (2) **PR
  Lifecycle & comment discipline** (`check-pr` live GitHub state green, mergeable, stopping before
  merge unless authorized, settling review threads against the contract without scope creep; omitted
  when a project rule, Taste entry, or scope note drops `check-pr`, without dropping PR Proof).

- **Express scope or authority overrides in plain language.** When a task, project rule, or Taste
  entry narrows or drops a default bar (such as a disposable draft kept outside project files, push
  branch only with no PR, skipping `check-pr` in a single-maintainer repo without CI, explicit
  authorization to merge onto `main`, or a deliberately required severity policy), state that scope
  or authority fact plainly in `Intent` or `## 2. Invariants` rather than leaving it implicit.
- **Write the current state.** A reader who was not in the session reads the Manifest top to
  bottom and has the current task, with nothing to piece together — after every amendment as on
  the first draft. Intent, gates, and `Assumptions & Notes` state only what holds now: no date that
  records when something was decided or changed, nothing about what an item used to say. A gate's
  `Authority:` names the actual source and obligation. `ASM-*` records unresolved assumptions and
  `(auto)` user's calls without duplicating gate authority. What changed, when and why belongs in
  the figure-out log and `/do`'s Execution Log, never in the Manifest.
- **One home per detail.** State each requirement, threshold, list and method once, in the gate
  that owns it. Beyond the Outcome, which states the whole result in its own terms, Intent and
  `Assumptions & Notes` say only what no gate says, naming a gate by its ID where they refer to it.
  A detail stated twice drifts apart.
- **Open Intent with Outcome, Problem, Appetite, and Out of bounds:**
  - **Outcome:** the requested result, for whom and in what circumstances. Keep operational
    interpretations in working gates, so an invented detail cannot become hard merely by sitting
    here. Include a required assessment method or retained acceptance only when the source requires
    it or the proof seam is non-obvious; do not add routine owner sign-off when the source did not
    retain it.
  - **Problem:** one specific story of what breaks or grates today — the baseline this work
    improves on. A session that cannot name a pain has found a stop signal, not an empty field —
    return to figure-out, or conclude there is nothing worth building.
  - **Appetite:** the current size of change the problem is worth, bounding complexity and surface
    rather than time. Appetite never counts effort an agent controls (building, testing), so it
    never cuts the right solution for that effort alone.
  - **Out of bounds:** explicit exclusions (stated inline or referencing `INV-*` IDs; state each
    once).
  - **Optional Intent fields (include only when applicable):** **Expected outcome & check** (product
    bets only — predicted observable signal, exact source, observation window, and kill or revisit
    threshold as non-binding product intent here rather than as a delivery gate; delivery closes at
    landing), `Repos:` + `Branch:` (multi-repo tasks per `MULTI_REPO.md`), `PR:` + `Branch:`
    (`--babysit` PR tending per `BABYSIT_MODE.md`), `Register:` (`docs` or `voice` for prose
    deliverables), and `Climb:` (`quick` or `thorough`, why, and record path for hill-climbs).
- **Cut each Deliverable as a slice exercisable end-to-end** — put in front of its real use, not
  merely inspected as present — which is what lets its criteria judge whether it works rather than
  whether it exists. A slice cut along an implementation layer ("the data model", "the sources")
  can only be gated on existence, and *it compiles* or *the file exists* are inspections rather
  than uses. Re-cut incidental implementation layers while keeping their scope, recording the
  re-cut as an `(auto)` choice. A deliberately required delivery boundary keeps its source
  authority: make the work exercisable within it, and surface a genuine conflict rather than
  silently changing that boundary. A numbered list alone does not establish such a requirement.
  Order least-proven first within real dependencies; omit `Order rationale` when there is only one
  Deliverable.
- **Make the change easy first.** When the shape of a change that crosses a function boundary shows
  that the area it touches resists it (a value threaded through layers, state with more than one
  writer, a missing seam, a workaround the change would extend), cut a behavior-preserving
  preparatory Deliverable before the change itself: scoped to what this change needs, pinned by
  existing or characterization tests, and able to land as its own pull request. Recorded debt on
  the work's path that still stands, checked against the current code, joins it — offered to an
  attended user, decided within the caller's delegation when unattended. Debt off the path stays
  where it is.
- **Verification comes before the work it checks.** In a project, the verification bullet of the
  context file's project-surfaces section records how the project checks that its work still does
  its job: its verification harness — one command with a recipe per thing it checks, as
  `../../setup-project/references/VERIFICATION_HARNESS.md` describes — or its own way, named there;
  a harness already on disk with no bullet counts as chosen, and an `ASM-*` suggests recording its
  bullet. The harness is the project's choice, never the run's. Building is the choice's; keeping
  sound is every run's: in any form, a check the work meets that is broken, drifting or not fit to
  trust (`../../setup-project/references/VERIFICATION_HARNESS.md` → *Fit to trust*) is repaired in
  its own form, ahead of the work that relies on it.
  - **Harness:** where it lacks what the work needs, cannot directly observe or diagnose what the
    work changes, or a recipe the work touches is drifting or not fit to trust, cut building or
    repairing it, scoped to what the change touches, as the first Deliverable ahead of any
    preparatory slice; unattended runs build it too (general harness clutter stays outside
    Deliverable-1 gating and is cleaned up on contact during execution; never cut Deliverable 1 to
    edit a frozen scoring, grading, or measurement suite — build diagnostic views in separate local
    checks and name the scorer's opacity as a gap). Routine updating and running of touched
    verification recipes stays inside the Manifest's compact project-checks gate; emit a dedicated
    recipe gate when the user approves an `ask-first` recipe run or requires a specific proof check.
  - **Its own way, or no bullet yet:** verify through the means the bullet names, or with no bullet
    through the verification assets the project keeps — its tests, scripts and checklists (and
    private `~/.manifest-dev/projects/<repo-key>/VERIFICATION.md` when present in `private` mode
    and the repository has no commands of its own) — and no gate or Deliverable builds a harness
    the project did not choose. A touched check of theirs that fails *Fit to trust* (including
    leaving the run unable to observe what it changes) is repaired in its own form as Deliverable 1
    (never editing a frozen scoring, grading, or measurement suite). Where none of them can check
    what the work touches, Deliverable 1 adds that check in the project's own form. With no bullet,
    no harness on disk, and no out-of-repo `mode.md` (`no-repo-writes` or `private`), record the
    harness as a recommendation in an `ASM-*`, never as work. In `no-repo-writes` or `private`
    mode, never cut an in-repo harness or manifest-dev surface write.
- **A recorded check still to be built is built.** Search the project's decision records for
  `Enforced by` lines reading `not yet`. When the work implements or touches such a decision, a
  gate holds that the named check exists, fails when the decision is reversed, and carries a
  comment citing the record, and that the record's line names the check in place of `not yet` (in
  `no-repo-writes` or `private` mode per `../../setup-project/references/PRIVATE_SURFACES.md`, skip
  editing repository-committed records' `Enforced by` lines — update only private records in
  `private` mode, and report the check name for committed records).
- **Saved page or feature specs bind and persist.** When work creates, reworks, adds to, or removes
  a user-facing page or feature, apply `SAVED_GOAL.md` → *Encoding in a Manifest* (persisting
  confirmed or delegated `## Goal` and authorized `## What must hold` / `## Non-goals` updates,
  binding surviving lines, keeping private specs off shared or pull-request gates, and surfacing
  spec text/path and losses in the digest's opening confirm-or-veto block). Stay quiet and skip
  reading it on bug fixes, spacing tweaks, refactors, drafts, projectless sessions, and projects
  with nothing people use.
- **Gate claim, Authority, optional Check/Evidence, and declared kind:**
  - Each gate states a falsifiable claim (what must be true so a reader could see finished work
    fail it) and explicit **Authority:** `hard` with the actual source obligation, or `working`
    with the interpretation and intended result it serves (marked part by part where one claim
    carries both, rather than twin gates restating the claim). Hard requirements come from
    deliberately stated user requirements or applicable project, safety, or permission rules —
    never from your own plan, a derived proxy, this schema, or overall plan approval.
  - **`Check:` / `Evidence:` is optional:** omit it when the proof is obvious from the falsifiable
    claim (the executor chooses how to prove it and reports concrete evidence). Include it ONLY
    when a source requires a specific method, the proof seam or `Subject:` is non-obvious (such as
    a live GitHub PR state, a specific fixture/mock/reference file, or a render/build setup), or a
    gate activates a review or lifecycle skill (with optional `focus=`, `register=`, or custom
    policy). An explicitly required method belongs in the hard claim itself; otherwise
    `Check:`/`Evidence:` stays a working method.
  - Every gate ends with `Judgment gate.` or `Deterministic gate.` — never inferred. A gate mixing
    a command with a judgment is a `Judgment gate.`.
- **Bind the outcome, not the mechanism:** if the executor met the intent a better way and the gate
  would still go false, it is pinning a means — raise it until it isn't, stopping at what the work
  leaves behind can judge. Whatever the person deliberately chose or has not let go of stays bound,
  with its Authority stating it was chosen. A rough aim stays a rough aim (settle it in interview,
  invent no numbers).
- **Range over the region, not an inventory:** where the criterion is *no X anywhere in R*, make
  the evaluator enumerate R and derive instances. Where exhaustive observation is infeasible, name
  a closed coverage set with its source and limits. Check that all gates hold together within the
  stated scope and operating conditions. Before settling on a guard/fallback/wrapper/threshold fix,
  check code and history for earlier fixes relying on the same assumption and raise recurring
  causes to the owner (or digest when unattended).
- **Safety, exclusions, and reactions:** anything whose violation would be unsafe or irreversible
  becomes a Global Invariant (never dropped for resisting verification; gate the reachable part and
  record the rest in `ASM-*`). Encode explicit Out of bounds exclusions clearly. A criterion the
  user pinned by *reacting* to something concrete (a mock, reference, or chosen direction) is a
  gate, never non-binding advice. Triage assumptions: work redone belongs in `ASM-*`; an approach
  invalidated must be settled now. Unverifiable non-required criteria are sharpened or dropped with
  an `ASM-*` trace; deliberate requirements sharpen into judgment gates instead.

## Task files

Once the outcome is settled (after any interview or prototypes finish), identify the task type and
load only the matching files from `../tasks/` whose contract rules apply. Task files supply the
compact rejection bars, domain quality gates, and overrides a Manifest carries for that kind of
work — keeping Manifests concise without hiding obligations in `/do`.

**Encoding loaded principles.** The principles skills *The project's direction* loads constrain the
Manifest's shape too (`../../setup-project/references/PRINCIPLES_SKILLS.md` → *Using one*):
- **Task-bearing principles bind directly.** Any principle that directly constrains this task's
  architecture, boundaries, or risky calls becomes a `hard` claim (or cited `hard` obligation on an
  owning gate) naming the skill as its source, so `/do` builds to it from the start rather than
  meeting it only at late review. Never cite personal principles or private surfaces in shared or
  pull-request gates; personal principles apply only on local non-shared work for uncovered areas
  and yield silently to repository rules.
- **Touched-area principle coverage:** Include every touched repository principles skill inside the
  Manifest's compact cold-review gate (artifact areas ride `review-code`, `review-design`,
  `review-writing`, or `review-prompt`; any uncovered touched process or area principles skill gets
  a bounded check inside that gate or its own review gate, never an unbounded `"until none remain"`
  loop).
- **Clean dispositions on conflicts and yields.** Principle obligations are satisfied by following
  the line, showing its yield on evidence beyond author say-so, recording a departure a person with
  authority chose (in an `ASM-*` naming the principle and why), or settling a genuine
  principle-vs-principle trade-off explicitly (first seeking a shape satisfying both; otherwise
  asking an attended user which governs, or unattended encoding the stronger or more specific line
  with the tension surfaced first in the digest and an `(auto)` `ASM-*`). A conflict between a
  request and a principle left unresolved for an unattended caller is encoded on the principle's
  side, with what was asked in an `(auto)` `ASM-*`.

Taste entries stay weighed per call, as `SKILL.md` says (per-repo for multi-repo manifests).
Task files carry encoder data only — figure-out's own probe files are a separate set this skill
never reads, and any `tasks/**/references/*.md` is gate-evaluation lookup data, not loaded here.
A disposable draft made only to get a person's reaction loads no task file — no Quality Gate and
no Default — because that reaction is its check. Its Intent or Invariants plainly mark it as a
disposable draft kept outside project files so nothing reviews, tests or checks the draft's quality
or opens a PR for it, and its Deliverable owes only reaching that person with its question. Where
the Manifest also holds work beyond the draft, keep the draft's Deliverable outside their gates.

| Domain | Indicators | File |
|---|---|---|
| Coding | Code changes: compact checks/review bar, E2E routing, verification-first observability | `CODING.md` |
| Feature | New functionality, APIs, enhancements (behavioral exercise, evaluator-derived journeys, `Bounded growth`, saved-spec binding) | `FEATURE.md` |
| Bug | Defects, regressions (repro seam, defect-class repair coverage; pre-fix design stays in `figure-out`) | `BUG.md` |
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
HILLCLIMB compose onto `MEASURE.md`; HILLCLIMB also composes onto the artifact's own file, whose
contract floors every kept version holds. Text-authoring sets `Register: voice` (`WRITING.md`, with
`BLOG`/`MARKETING`) or `Register: docs` (`DOCUMENT.md`, with `TECH_DESIGN`) beside `PROSE_FLOOR.md`
— **the two registers never compose together.** Research composes `research/RESEARCH.md` with its
sources. `PR_LIFECYCLE.md` loads whenever the work ships through a GitHub pull request or uses
`--babysit`.

**Encoding specialized task-file Defaults.** Where a loaded specialized task file (`MEASURE.md`,
`PERF.md`, `HILLCLIMB.md`, `MARKETING.md`, `TECH_DESIGN.md`, `research/RESEARCH.md`, or
`research/sources/SOURCE_WEB.md`) carries a `## Defaults` section, encode each applicable Default
into its owning gate (`working` claim, or `hard` Global Invariant when violating it is unsafe or
permanent), into a plain-language `Intent`/`Invariants` scope override (such as `../tasks/HILLCLIMB.md`'s
*Push only when asked*), or into non-binding `Notes` when purely advisory — never as a separate
process-guidance section.

**Selectable task-file gates.** Where a specialized task file splits **Baselines** and **Selectable
Gates**, baselines hold whenever their subject exists, while selectable gates omit with stated
reasoning when the task's question and stakes clearly do not call for them.

**Review gates activate a skill.** When a gate activates a review skill (`review-code`,
`review-design`, `review-writing`, `review-prompt`), put the substantive quality claim in the body
and the skill (with optional `focus=` or `register=`) in `Check:`/`Evidence:`. The skill owns
classification; the Manifest owns what fails. Reviewer grades and recommendations are evidence
about the claim, not independent acceptance conditions unless a hard claim requires a specific
policy or approval. `Check:`/`Evidence:` never prescribes how the review runs — reviewers, passes
or contexts, calls per focus area, grouping, or re-review after repairs; when a review is done is
`/do`'s rule. A source that requires a review procedure makes it a hard claim.

## Finishing

Every new Manifest and every amendment gets one review in a fresh context before
the digest, attended or unattended. Hand a fresh context the paths of `REVIEW.md` — its brief —
`../SKILL.md`, this file (`MANIFEST.md`), the task files this session loaded, the
project context file, any principles skills this session loaded, any saved page or feature specs
this session found, and any loaded memory file holding Taste entries, and the Manifest; the session
record — the path of the figure-out log when one exists, and of the transcript where the host keeps
one the fresh context can read, else the conversation itself, passed verbatim; and any model of the
design built earlier in the session or recorded in a figure-out log the recall above found, so the
review can extend it. For an amendment, also hand it `AMENDMENT.md`, the Manifest as it stood
before (or a diff — never a description of the change), and the steering or decision the amendment
encodes. Where no isolated context is available, review against that brief yourself and say in the
digest that the review was self-graded. Settle every finding in one pass: fix it, or reject it and
name it with the reason in the digest. A fix that changes the Outcome or a hard requirement needs
its source's authorization: asked when attended; unattended, return the evidenced boundary without
applying it. A working-claim repair within the assignment lands with its basis and refreshed
evidence. Unattended, a new Manifest records each rejected or unapplied finding in an `(auto)`
`ASM-*`; an amendment lists them as open items in its digest rather than piling up review-handling
`ASM-*` entries. Close every hole whose gate or decision serves the stated Intent (only a fix
changing Intent or scope goes to the user, or one `(auto)` `ASM-*` unattended). Settle ambiguities
by writing one reading into the gate. No second review follows.

Give a plain-language digest. Open it with what needs the person, set apart from the rest: a
conflict with a principle or saved feature spec, as *The project's direction* in `SKILL.md` says;
any agent-set `## Goal` under named delegation; then the user's calls, as *The user's call* in
`SKILL.md` says; then what is theirs to confirm or veto, including the changes to their request
when seeking approval (as `SKILL.md` says), any saved page or feature spec text and path to write
or revise, what a rework or removal takes away from people or the spec, and each answer about the
outcome that is your guess. First the pain and the intended result for the person the work is for:
a line `Task: <a task that person does>`, then a table with a Before row, the pain, and an After
row, the intended result, each saying, from that person's side, what they do and what they get or
notice. The pain matters most, being the one thing only the user can confirm and the surface where
an invented Problem gets caught; the After row claims only what the plan supports, and an example
made up to illustrate is marked as one. Then, still in that part, every number or hard non-numeric
method or resemblance constraint a gate holds the work to (each threshold, bound, count, target, or
fixed qualitative rule, in plain words) so the user can veto one before execution. Then the rest: what must stay fixed, what the agent may revise, the Deliverables, any non-obvious
checks or scope overrides, and the holes the review found and how each was settled
(a search that found none is never offered as proof the Manifest is sound). No codes, no schema
vocabulary; it reads like talking to a colleague. Wait for a yes unless the caller is unattended or
this is an amendment that leaves the Outcome as it was. Then emit the handoff (`<manifest-path>`
is the absolute path you wrote):

```text
Manifest complete: <manifest-path>

To execute: /do <manifest-path>
For unattended execution, invoke /do <manifest-path> as the execution entrypoint. /do reads the manifest and owns the manifest-completion contract: it sets that completion contract when the active harness exposes a goal-setting or continuation capability, or prints the manual copy-paste contract when not. /define does not set a separate /do goal.
```

Then stop. A yes to the plan approves the Manifest, not its execution: /do runs
only when the user or a calling workflow invokes it, so the lines above are for
them, never an instruction to you.

## Manifest Schema

````markdown
# Definition: [Title]

## 1. Intent
- **Outcome:** [The result owed, for whom and in what circumstances. Preserve the request's
  meaning and hard requirements; put operational interpretations in working gates, not here.]
- **Problem:** [The specific story of what breaks or grates today — the baseline this work improves on]
- **Appetite:** [The current size of change this problem is worth — complexity and surface;
  revisable prospectively within the executor's delegation]
- **Out of bounds:** [Explicit exclusions, or IDs of `INV-*` stating them; state each once]
- **Expected outcome & check:** [Optional, product bets only — predicted observable signal, exact
  source, observation window, and kill or revisit threshold. Non-binding product intent, never a
  delivery gate holding `/do` open past landing.]
- **Repos:** [Optional, multi-repo only — name → absolute-path map]
- **PR:** [Optional, `--babysit` only — target GitHub PR URL]
- **Branch:** [Optional, multi-repo or `--babysit` — target branch name]
- **Register:** [Optional, prose deliverables only — `docs` or `voice`]
- **Climb:** [Optional, hill-climbs only — `quick` or `thorough`, why, and record path]

## 2. Invariants
*Optional — omit when no task-specific cross-cutting obligation, exclusion, safety/authority bound,
or plain-language scope override applies.*

### INV-G1 — [Title: the headline requirement, summarized and never extended]

Authority: [hard — the actual user requirement or applicable rule with its source; or working — the
agent's operational interpretation and the outcome it serves; or both marked part by part.]

[Body: the falsifiable claim and threshold. Include any source-required method here.]

Check: [Optional — omit when obvious from the claim; include only for a source-required check,
non-obvious proof seam, non-branch-diff `Subject:`, or specific reference artifact. For a review
gate, what to review, never how the review runs. Working unless required in the hard claim.]

Why: [Optional context, binds nothing — omit where the body already carries it]

[Judgment | Deterministic] gate.

## 3. Deliverables
*Ordered least-proven-first within dependency constraints; Deliverable numbers are stable IDs.
`/do` may resequence when execution changes what the order was built on, recording the deviation.*

- **Order rationale:** [Omit when there is only one Deliverable]

### Deliverable 1: [Name]

*What it is, and how it is exercised end-to-end:* [One line — the slice, and the real situation it
is put in front of so its criteria judge whether it works rather than whether it exists.]

#### AC-1.1 — [Title]

Authority: [hard — source and obligation; or working — interpretation and purpose.]

[Body: concrete observable outcome and threshold.]

Check: [Optional — omit when obvious; include for non-obvious proof seam, `Subject:`, or required method.]

[Judgment | Deterministic] gate.

## 4. Assumptions & Notes
*Optional — omit when empty. `ASM-*` records real unknowns and `(auto)` user's calls. Gate
authority stays with the gate; an assumption cannot waive the Outcome or a hard requirement.*

- [ASM-1] [What was assumed] | Default: [chosen value] | Impact if wrong: [consequence]
- **Notes:** [Optional non-binding leads, dead ends, or user-released ideas — zero `Architecture:`
  slot and zero deviation-logging duty.]
````

The Outcome is owed in addition to the gates. Its assessment returns a judgment verdict under ID
`OUTCOME`; passing chosen checks alone does not establish it.
Every gate declares explicit `Authority:` (`hard` or `working`) and closing kind (`Judgment gate.`
or `Deterministic gate.`); neither field is inferred. `Check:` (or `Evidence:`) is optional and
stays working unless required inside the hard claim.

**Verdicts.** Gate evaluations return **PASS**, **FAIL**, or **BLOCKED** (waiting on external
action); `/do` owns what each verdict routes to. Automate verification where practical. A criterion
that resists automation becomes a judgment gate naming concrete observable conditions; if it
genuinely cannot be checked, sharpen or drop it with an `ASM-*` trace (never dropping a deliberate
requirement — sharpen it into a judgment gate instead). Criteria waiting on external action
(deploys, approvals, in-flight CI) stay ACs so evaluators surface the wait until it clears.
