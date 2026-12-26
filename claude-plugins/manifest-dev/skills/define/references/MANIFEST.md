# Manifest Mode

Encode the conversation's shared understanding as a Manifest at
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
Choose methods within your authority.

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

**Saved page or feature goals.** When this work creates, reworks, adds to, or removes a
user-facing page or feature — screen or screenless, such as a command or email — read this skill's
`references/SAVED_GOAL.md` before designing or encoding for the one-home, work-kind, and
confirmation rules. Stay quiet and do not read it on a bug fix, a wording or spacing tweak, a
refactor, a disposable draft or throwaway work, a session with no project, or a project with
nothing people use; never backfill untouched pages or features.

Here the way belongs to the agent that does the work: settle only what the Manifest needs, as
working choices named in the digest. An amendment or a next version asks about the outcome only
where it changes it, as faults do that share a quality nobody stated, and a babysit run asks
nothing. A feature, method or routine the person lets go of becomes a suggestion in the Initial
Approach, and what it was for joins the Outcome; one they want for itself is required, and its gate
says so, so no later run asks again. With an unattended caller, or once they say to go ahead, what
nobody let go of stays a hard requirement, and an `(auto)` `ASM-*` names what nobody confirmed. When
prototypes are due, or they take up your offer of a draft, make them now, before the Manifest, by
`../../figure-out/references/DRAFT.md` and the draft rules in `../../figure-out/SKILL.md`; the one they
pick is what the gates hold the design to. A Deliverable holds a draft or prototypes only where they
asked for that, or where they or a rule keep the pick for somebody who is not here.

**Taste on reversal.** When the user, present in the session, reverses a call an
earlier run made and states why, and the reason is a preference another user
could want the opposite of — not a behavior every session owes — offer a Taste
entry before the handoff: read `TASTE_ON_REVERSAL.md` then, and make the
offer as it says. An unattended session makes no offer. A reaction to a disposable draft — a
throwaway rendering made only to get that reaction — is about that draft's direction, not such a
reversal, unless the user states it as reaching beyond that artifact.

Carry the prior Read's useful rationale, intended progress, circumstances, trade-offs and
uncertainties into Intent, Approach and Assumptions, as reasoning that holds now rather than the
Read's provenance notes and dates; encode retained decisions and other binding
authority limits in gates. The Manifest is finite work, not the project's permanent direction record.

The Manifest is the acceptance contract — what the user accepts as "I'd ship the
outcome of executing this" — and `/do` executes it later with none of this
conversation's context. Its Outcome states the result owed; its gates state the current
acceptance claims, each with its source authority and a separate evidence method.
That gives a floor that isn't ceremony:

- Follow the *Manifest Schema* below exactly — it is what the executor
  parses, and it carries the ceiling invariant every manifest ships verbatim.
- **Write the current state.** A reader who was not in the session reads the Manifest top to
  bottom and has the current task, with nothing to piece together — after every amendment as on
  the first draft. Gates, Intent, Initial Approach and Process Guidance state only what holds
  now: no date that records when something was decided or changed, nothing about what an item
  used to say. A gate's Authority names the actual source and obligation. Known Assumptions
  records unresolved assumptions and material choices without duplicating that authority;
  an `(auto)` mark points to a choice made without asking. What changed, when and
  why belongs in the figure-out log and `/do`'s Execution Log, never in the Manifest.
- **One home per detail.** State each requirement, threshold, list and method once, in the
  gate that owns it. Beyond the Outcome, which states the whole result in its own terms, Intent,
  the Initial Approach, Process Guidance and Known Assumptions say only what no gate says,
  naming a gate by its ID where they refer to it. A detail stated twice is two texts that drift
  apart, and an amendment that changes one leaves the other standing. The principle that agent
  effort is free governs the quality of the solution, never the length of the Manifest or how
  many agents its Evidence starts: carry every requirement with its source and evidence, and say
  each thing once.
- Open Intent with the **Outcome**: the requested result, for whom and in what circumstances.
  Keep operational interpretations in working gates, so an invented detail cannot become hard
  merely by being placed here. State how the whole result will be assessed, using the person's
  observable use or chosen references and any retained acceptance. An agent-selected assessment
  method remains revisable; do not add routine owner sign-off when the source did not retain it.
  Then name the **Problem**: one specific story of what breaks or grates
  today, the baseline everything else is pitched against. A session that cannot
  name a pain has found a stop signal, not an empty field — return to figure-out,
  or conclude there is nothing worth building. When the work is a product bet
  carrying a post-ship prediction, capture its **Expected outcome & check**
  (predicted observable signal, exact source, observation window, and kill or
  revisit threshold) as non-binding product intent here rather than as a
  delivery gate, so delivery closes at landing while downstream ticketing can
  pair it with a deferred post-ship check-back Question Ticket. Appetite follows: the size of
  change the problem is worth, bounding complexity and surface rather than time.
  Appetite never counts effort an agent controls, such as building and
  testing, so it never cuts the right solution for that effort alone.
- Cut each **Deliverable** as a slice that can be finished on its own and
  exercised end-to-end — put in front of its real use, not merely inspected as
  present — which is what lets its criteria judge whether it works rather than
  whether it exists. A slice cut along a layer ("the data model", "the sources")
  can only be gated on existence, and *it compiles* or *the file exists* are
  inspections rather than uses. Re-cut incidental implementation layers while keeping
  their scope, recording the re-cut as an `(auto)` choice. A deliberately required delivery
  boundary keeps its source authority: make the work exercisable within it, and surface a
  genuine conflict rather than silently changing that boundary. A numbered list alone
  does not establish such a requirement. Order least-proven first within real
  dependencies, so an unworkable direction surfaces while there is room to turn.
- **Make the change easy first.** When the shape of a change that crosses a function
  boundary — figure-out's sketch, or one drawn here for a direct request — shows that the area
  it touches resists it (a value threaded through layers, state with more than one writer, a
  missing seam, a workaround the change would extend), cut a behavior-preserving preparatory
  Deliverable before the change itself: scoped to what this change needs, pinned by existing or characterization
  tests, and able to land as its own pull request. Recorded debt on the work's path that
  still stands, checked against the current code, joins it — offered to an attended user,
  decided within the caller's delegation when unattended. Debt off the path stays where it is.
- **Verification comes before the work it checks.** In a project, the verification bullet of the
  context file's project-surfaces section records how the project checks that its work still does
  its job: its verification harness — one command with a recipe per thing it checks, as
  `../../setup-project/references/VERIFICATION_HARNESS.md` describes — or its own way, named there; a
  harness already on disk with no bullet counts as chosen, and an `ASM-*` suggests recording its
  bullet. The harness is the project's choice,
  never the run's. Building is the choice's; keeping sound is every run's: in any form, a check the
  work meets that is broken, drifting or not fit to trust (`../../setup-project/references/VERIFICATION_HARNESS.md`
  → *Fit to trust*) is repaired in its own form, ahead of the work that relies on it.
  - **Harness:** where it lacks what the work needs, cannot directly observe or diagnose what the
    work changes, or a recipe the work touches is drifting or not fit to trust, cut building or
    repairing it, scoped to what the change touches, as the first Deliverable, ahead of
    any preparatory slice; unattended runs build it too (general harness clutter stays outside
    Deliverable-1 gating and is cleaned up on contact during execution; never cut Deliverable 1 to
    edit a frozen scoring, grading, or measurement suite — build diagnostic views in separate local
    checks and name the scorer's opacity as a gap). A Manifest that touches anything a recipe
    covers, or a path one should cover but does not, carries a gate that each touched recipe is
    added or updated and run, and what it found reported. A recipe marked ask-first is run only where
    the project's setting or the user allows — a user who approves a Manifest whose gate runs it has
    agreed; otherwise its gate holds that the recipe is updated and that the run it still owes is
    named in the report.
  - **Its own way, or no bullet yet:** gates verify through the means the bullet names, or with no
    bullet through the verification assets the project keeps — its tests, scripts and checklists (and
    private `~/.manifest-dev/projects/<repo-key>/VERIFICATION.md` when present in `private` mode and
    the repository has no commands of its own) —
    and no gate or Deliverable builds a harness the project did not choose. A touched check of
    theirs that fails *Fit to trust* (including leaving the run unable to observe what it changes)
    is repaired in its own form, cut as the first Deliverable like a
    harness repair (never editing a frozen scoring, grading, or measurement suite; build diagnostic
    views in separate local checks and name the scorer's opacity as a gap). Where none of them can check what the work touches, the first Deliverable adds
    that check in the project's own form. With no bullet, no harness on disk, and no out-of-repo
    `mode.md` (`no-repo-writes` or `private`), record the harness as a recommendation the report carries, as an `ASM-*`,
    never as work. In `no-repo-writes` or `private` mode, never cut an in-repo harness or manifest-dev
    surface write.
- **A recorded check still to be built is built.** Search the project's decision records for
  `Enforced by` lines reading `not yet`. When the work implements or touches such a decision, a
  gate holds that the named check exists, fails when the decision is reversed, and carries a
  comment citing the record, and that the record's line names the check in place of `not yet`
  (in `no-repo-writes` or `private` mode per `../../setup-project/references/PRIVATE_SURFACES.md`, skip
  editing repository-committed records' `Enforced by` lines — update only private records in
  `private` mode, and report the check name for committed records).
- **Saved page or feature goals bind and persist.** When work creates, reworks, adds to, or
  removes a user-facing page or feature, apply `SAVED_GOAL.md` → *Encoding in a
  Manifest* (persisting confirmed goals as `hard` obligations, binding touched lines of confirmed
  goals, keeping private goals off shared or pull-request gates, and surfacing goal text/path and
  losses in the digest's opening confirm-or-veto block). Stay quiet and skip reading it on bug
  fixes, spacing tweaks, refactors, drafts, projectless sessions, and projects with nothing people
  use.
- Each gate separates its claim from the **Evidence** used to assess it. The body states
  the claim and threshold; **Authority** says `hard` with the actual source obligation, or
  `working` with the interpretation and intended result it serves. Where one claim carries
  hard requirements beside revisable working details, its Authority marks which part is which,
  rather than twin gates restating the claim. The title adds nothing the body omits; optional
  rationale binds nothing. A hard claim can have a working evidence method. An explicitly
  required method belongs in the hard claim itself, so replacing the test cannot waive it.
- Every specific in a gate or Deliverable has a source or a stated working rationale.
  Hard requirements are deliberately stated by the user or imposed by applicable project,
  safety or permission rules. They stay hard without a rationale. Overall approval of a
  plan does not harden the agent's selected metrics, methods or assumptions. Do not cite
  your own plan or the schema as the source of a hard requirement. When the source is
  ambiguous and the distinction matters, resolve it rather than inventing authority.
- A rough aim stays a rough aim: settle what it means through the interview in `SKILL.md`, and invent no
  number for it. An exact user requirement stays hard even when feasibility
  is unknown; record the uncertainty. Where the user left the assessment open, prefer the
  stated behavior over an invented numeric floor. An operational target can be useful as a
  working claim or evidence choice, revisable when later evidence better serves the Outcome.
- Every gate declares "Judgment gate." or "Deterministic gate." — never
  inferred; an executor handed an undeclared kind is broken by it. A gate mixing
  a command with a judgment is a judgment gate.
- Bind the **outcome**, not the mechanism that serves it: if the executor met the
  intent a better way and the gate would still go false, it is pinning a means —
  raise it until it isn't, stopping at what the work leaves behind can judge.
  A mechanism deliberately chosen as the thing that must hold, and whatever the
  person asked for and has not let go of, stays bound: never raise it away, and say
  in the gate's Authority that it was chosen, so a later reader can tell it from an
  incidental means.
- For work others will use or extend, include ease of doing that correctly in the
  existing quality gates or relevant Acceptance Criteria. Judge concrete burdens
  the work creates or perpetuates, proportionate to its useful life and explicit
  bounds; sound existing structure needs no redesign.
- Write a gate so it ranges over its **region**, not an inventory: where the
  criterion is *no X anywhere in R*, the body makes the evaluator enumerate R and
  derive the instances, so tomorrow's instance is caught too. Make the procedure
  exact rather than the list. An Acceptance Criterion's region is its
  Deliverable's surface; a Global Invariant's is the Manifest's, bounded by
  Appetite. Distinguish the property owed across that region from the evidence
  sufficient to accept it: where exhaustive observation is infeasible, the gate
  names a closed coverage set — a list or a count, never "at least these, plus
  any others" — sourced like any other chosen specific; state its limits, and
  share evidence across gates that inspect the same surface. Representative evidence never turns an explicit
  universal requirement into a sampled one.
- The agreement fails if a result can pass every listed check and still miss the user's
  purpose. Ground the Outcome evidence in actual use. When a plausible alternative would
  serve that purpose better, leave it open unless the source rules it out. This is a test
  of the agreement, never a demand to build two solutions.
  Before settling on a fix such as a guard, fallback, wrapper or threshold change,
  look in the project's code and history for earlier fixes that rely on the same
  assumption, even if each passed. Where one fault keeps recurring, check whether a
  mechanism already in use would remove its cause while preserving the required behavior.
  If the choice belongs to the owner, raise it once with the evidence, any decision it
  would reopen and any added cost or uncertainty. When unattended, put the choice in the
  digest and stay within the authority granted.
- Check that the gates can hold **together** within the stated scope and operating
  conditions. Settle open-ended horizons and competing resource or performance
  demands before handoff, with proposed bounds grounded in the intended use and
  recorded as proposals.
  Surface unresolved tradeoffs for the owner (or return a blocker outside an
  unattended caller's delegation); preserve the ambition and explicit requirements
  until that decision authorizes a change. Completion uses the agreed evidence and
  thresholds; a new preference changes the contract rather than reopening a
  satisfied gate.
- Anything whose violation would be unsafe or irreversible becomes a Global
  Invariant — never Process Guidance, never dropped for resisting verification.
  Where only part of it is judgable from the artifacts, gate that part and record
  the rest as an `ASM-*` naming what enforces it instead.
- Encode every explicit Out of bounds exclusion once as a Global Invariant;
  anticipated omissions that may change belong in the advisory plan.
- A criterion the user pinned by *reacting* to something concrete — a mock, a
  reference, a chosen direction — is a success criterion, not flavor. Encode it
  as a gate, judged against what the reaction named. Never route one to the
  advisory layer, where it can be weighed away.
- Triage Known Assumptions by what being wrong would cost: work redone is an
  assumption and belongs in `ASM-*`; an approach invalidated is not — settle that
  gap now, as a gate where it must not be departed from or as Initial Approach
  direction where it is guidance. Left as an assumption it surfaces mid-run,
  where a stalled unattended execution costs far more.
- A criterion nothing can check is sharpened or dropped as *Verdicts* below states;
  the Outcome and current gates bind.

A gate body is a prompt the moment an evaluator follows it: write each as a concrete,
checkable claim with its threshold, one a reader could find false, never an aspiration that
reads well and checks nothing.

## Task files

Once the outcome is settled (after any interview or prototypes finish), identify the task type and
load the matching file(s) from `../tasks/`. Their **Quality Gates** supply the qualities to encode
as `INV-G*`/`AC-*` and their **Defaults** as `PG-*`; a Default whose violation would be unsafe or
irreversible routes to a Global Invariant instead. A rule the user has stated — in the session or
in a context file — or a convention the project states or documents overrides a conflicting
Default: omit or adjust the Default. Every Default of a loaded file ends up carried, adjusted or
omitted — carrying one changed in a `PG-*` is adjusting it. Each one a user or project rule
overrides or adjusts, and each one set aside or weakened where it would normally apply, is named in
an `ASM-*` with why, so a reader can tell a Default set aside on purpose from one lost; a Default
clearly inapplicable to this work is omitted without an entry. The context file's outcome rules —
naming, structure, architecture — also constrain the shape the Manifest specifies, not only which
Defaults it drops.

**Encoding loaded principles.** The principles skills *The project's direction* loads constrain the
Manifest's shape too and outrank a conflicting Default (`../../setup-project/references/PRINCIPLES_SKILLS.md`
→ *Using one*):
- **Task-bearing principles bind directly.** Any principle that directly constrains this task's
  architecture, boundaries, or risky calls becomes a `hard` claim (or cited `hard` obligation on an
  owning gate) naming the skill as its source, so `/do` builds to it from the start rather than
  meeting it only at late review. Never cite personal principles or private surfaces in shared or
  pull-request gates; personal principles apply only on local non-shared work for uncovered areas
  and yield silently to repository rules.
- **Full touched-area coverage without redundant loops.** Every touched principles skill has
  explicit gate coverage: artifact-level skills ride activated review skills (`review-code`,
  `review-design`, `review-writing`, or `review-prompt` when installed — never a vague
  `"diff review"` that activates no reviewer), and an area principles skill those gates do not cover — such as process principles
  on how measurements or work are run — gets a review gate of its own naming what to review (never
  an unbounded re-sweep such as `"until none remain"`, letting `/do`'s own review-completion rule
  end it).
- **Clean dispositions on conflicts and yields.** Principle gates are satisfied by following the
  line, showing its yield on evidence beyond author say-so, recording a departure a person with
  authority chose (in an `ASM-*` naming the principle and why), or settling a genuine
  principle-vs-principle trade-off explicitly (first seeking a shape satisfying both; otherwise
  asking an attended user which governs, or unattended encoding the stronger or more specific line
  with the tension surfaced first in the digest and an `(auto)` `ASM-*`). A conflict between a
  request and a principle left unresolved for an unattended caller is encoded on the principle's
  side, with what was asked in an `(auto)` `ASM-*`.

Taste entries stay weighed per call, as `SKILL.md` says. Per-repo for multi-repo manifests.
State what must be true for the artifact's actual users, operators,
readers and maintainers over its useful life. Keep the task files' applicable review coverage;
several concerns may share a claim and its Evidence when they judge the same result. A review
dimension is not a reason for a separate gate. Task files carry encoder data only —
figure-out's own probe files are a separate set this skill never reads, and any
`tasks/**/references/*.md` is gate-evaluation lookup data, not loaded here.
A disposable draft made only to get a person's reaction loads no task file — no
Quality Gate and no Default — because that reaction is its check. Its
Deliverable owes only that the draft, kept outside the project's files, reaches
that person with the question it poses; nothing reviews, tests or checks the
draft's quality. Where the Manifest also holds work beyond the draft, load task
files for that work as usual and keep the draft's Deliverable outside their
gates.

| Domain | Indicators | File |
|---|---|---|
| Coding | Any code change; base review dimensions for intent, bugs, operational readiness, design, tests, docs, context adherence | `CODING.md` |
| Feature | New functionality, APIs, enhancements | `FEATURE.md` |
| Bug | Defects, errors, regressions, "broken" | `BUG.md` |
| Refactor | Restructuring, cleanup, pattern changes | `REFACTOR.md` |
| UI | Anything a person sees and judges rather than calls — screens, decks, rendered documents, emails, games | `UI.md` |
| PR lifecycle | Shipping a change through a GitHub pull request — its proof, CI, review, approvals | `PR_LIFECYCLE.md` |
| Prompting | LLM prompts, skills, agents, system instructions | `PROMPTING.md` |
| Prose floor | Any prose deliverable — the rules holding in both registers (base) | `PROSE_FLOOR.md` |
| Writing | Human-voice register: prose, articles, copy, social, creative | `WRITING.md` |
| Document | Documentation register: specs, proposals, reports, formal docs | `DOCUMENT.md` |
| Tech design | Design docs consolidating finished understanding | `TECH_DESIGN.md` |
| Measurement | A result kept or claimed because it measured better — a number, a suite's pass rate, a verdict between two versions (base) | `MEASURE.md` |
| Performance | A number is the point — latency, throughput, memory, cost — or a change claims to move one | `PERF.md` |
| Hill-climb | Improving an existing artifact round after round toward a goal, keeping a change only when it measures better | `HILLCLIMB.md` |
| Research | Investigations, analyses, comparisons | `research/RESEARCH.md` |
| Blog | Blog posts, articles, tutorials | `BLOG.md` |
| Marketing | Landing pages, launch posts, ads, pricing and positioning copy | `MARKETING.md` |

FEATURE/BUG/REFACTOR/PERF compose onto `CODING.md` when code changes, adding `UI.md` where the change
touches something seen; `UI.md` stands alone for a non-code visual artifact.
PERF and HILLCLIMB compose onto `MEASURE.md`; HILLCLIMB also composes onto the artifact's own
file, whose gates become floors every kept version holds.
Text-authoring composes `PROSE_FLOOR.md` with exactly one register — `WRITING.md`
(BLOG, MARKETING compose onto it) or `DOCUMENT.md` (TECH_DESIGN composes onto
it). **The two registers never compose together:** their rules contradict each
other by design, so a deliverable takes the register of its dominant body and the
other's gates do not apply. Research composes `research/RESEARCH.md` with its
sources. `PR_LIFECYCLE.md` composes where the output ships through a GitHub pull
request. `PROMPTING.md` does not compose with `CODING.md` unless executable code
also changes.

**The omission valve.** A task-file quality concern is omitted only with stated
reasoning, on one of two grounds: it is clearly inapplicable, or — advisory-tier
concerns only — it fails the **bearer test**. Each advisory dimension protects some
future activity (modification, regression-catching, reading, operating, the next
contributor); omit its assessment only where that activity will not occur on this
manifest's surface within the artifact's life, and record the omission as an
`ASM-*` whose assumption is the missing bearer, stated as a fact — "no future
reader exists", never "unlikely to find much" — and whose impact if wrong names
what goes unreviewed. Weigh surface
and stakes together, never size alone: a one-line change on a payment path keeps
the full sweep. The full set is the default and doubt includes. Never eligible:
defect-finding dimensions, deterministic project gates, safety-critical Global
Invariants, and the ceiling. Where a task file splits its Quality Gates into
**Baselines** and **Selectable Gates**, encode both; the labels say only how far
this valve reaches. A baseline holds for every task of that type and is omitted
only where the thing it judges is absent from this work. A selectable gate is a
degree of rigor some tasks of that type do not call for, so it may also be
omitted, with that reasoning stated, where this task's question and stakes
clearly do not call for it.

**Specialized gates activate a skill.** Put the substantive quality claim in the body and
the assessment in Evidence: activate the named skill with the claim, relevant source obligations
and its dimension or register. The skill owns classification;
the Manifest owns what fails. Reviewer grades and recommendations are evidence about the claim,
not independent acceptance conditions. A finding must show a concrete failure or material cost
in the artifact's supported use or maintenance; a preferred shape alone does not establish one.
Keep a deliberately required severity policy, assessment or approval in the claim with its
source authority. An agent-selected reviewer or threshold does not become hard by insertion.
Evidence never prescribes how the review runs — reviewers, passes or contexts, calls per dimension,
grouping, or re-review after repairs; when a review is done is `/do`'s rule. A source that requires a
review procedure makes it a hard claim.

## Finishing

Every new Manifest and every amendment gets one review in a fresh context before
the digest, attended or unattended. The context that wrote the gates reads them
as it meant them, which is how an invented number, a dropped point, two gates
that cannot both hold, or a note an amendment left behind survive the reread
above. Hand a fresh context the paths of `REVIEW.md` — its brief —
`../SKILL.md`, this file (`MANIFEST.md`), the task files this session loaded, the
project context file, any principles skills this session loaded, any saved page or feature goals
this session found, and any loaded memory file
holding Taste entries, and the
Manifest; the session record — the path of the figure-out log when one exists,
and of the transcript where the host keeps one the fresh context can read, else
the conversation itself, passed verbatim; and any model of the design built
earlier in the session or recorded in a figure-out log the recall above found,
so the review can extend it. For an amendment, also hand it `AMENDMENT.md`,
the Manifest as it
stood before, or a diff of the file — never a description of the change — and
the steering or decision the amendment encodes. Where no isolated context is
available, review against that brief yourself and say in the digest that the
review was self-graded. Settle every finding in one pass: fix it, or reject it
and name it with the reason in the digest. A fix that changes the Outcome or a hard requirement
needs its source's authorization: asked when attended; unattended, return the evidenced
boundary without applying it. A working-claim repair within the assignment lands with its
basis and refreshed evidence. Any other fix lands wherever its fault sits: in a touched gate, in
non-binding text, or — where it changes no requirement, such as removing a
note — in an untouched gate. Unattended,
a new Manifest also records each rejected or unapplied finding in an `(auto)`
`ASM-*`. An amendment adds no Known Assumption that only records how a review finding
was handled, so such entries do not pile up with each amendment; its digest
lists each rejected or unapplied finding as an open item, for the caller to name
in its own report. A hole is a result the stated Intent
already rejects, so close each one whose gate or design decision serves that
Intent, attended or unattended; only a fix that would change the Intent or the
scope is the user's to settle, and unattended one `(auto)` `ASM-*` names the hole as
still open, replaced rather than repeated by a later amendment. An entry that
merely accepts a hole the Intent rejects does not settle it. Settle each
ambiguity by writing one reading into the gate. No second review follows.

Give a plain-language digest. Open it with what needs the person, set apart from the rest: a
conflict with a principle or confirmed saved goal, as *The project's direction* in `SKILL.md` says; then the user's calls, as *The user's call*
in `SKILL.md` says; then what is theirs to confirm or veto, including the changes to their request when seeking approval (as `SKILL.md` says), any saved page or feature goal text and path to write or revise, what a rework or removal takes away from people or the goal, and each answer about the outcome that is your guess. First the pain and the intended result for the
person the work is for: a line `Task: <a task that person does>`, then a table with a Before row,
the pain, and an After row, the intended result, each saying, from that person's side, what they
do and what they get or notice. The pain matters most, being the one thing only the user can
confirm and the surface where an invented Problem gets caught; the After row claims only what the
plan supports, and an example made up to illustrate is marked as one. Then, still in that part, every number or hard non-numeric method or resemblance constraint a gate holds the work to (each threshold, bound, count, target, or fixed qualitative rule, in plain words) so the user can veto one before execution. Then the rest: what must stay fixed, what the agent may
revise, the plan, how it is verified, and the holes the review found and how each was settled (a
search that found none is never offered as proof the Manifest is sound). No codes, no schema
vocabulary; it reads like talking to a colleague. Wait for a yes unless the caller is unattended
or this is an amendment that leaves the Outcome as it was. Then emit the handoff (`<manifest-path>` is the absolute path you wrote):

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
  meaning and hard requirements; put operational interpretations in gates, not here.]
- **Outcome evidence:** [How the finished result is judged against that outcome, including
  who decides any retained acceptance. This is a working method unless explicitly required.]
- **Problem:** [The specific story of what breaks or grates today — the baseline this work improves on]
- **Expected outcome & check:** [Optional, product bets only — predicted observable signal, exact
  source, observation window, and kill or revisit threshold. Non-binding product intent for
  downstream post-ship ticketing; never a delivery gate holding `/do` open past landing.]
- **Appetite:** [The current size of change this problem is worth — complexity and surface;
  revisable prospectively within the executor's delegation]
- **Out of bounds:** [IDs of the Global Invariants stating explicit exclusions; state each
  exclusion only in its invariant.]

## 2. Initial Approach (Complex Tasks Only)
*Initial direction, not rigid plan. Expect adjustment when reality diverges.*

- **Architecture:** [High-level HOW — starting direction. Summarize the shape and name gates by
  ID; restate no threshold, list or method a gate owns.]

## 3. Global Invariants
*Claims that apply to the entire execution. Each must hold until validly amended.*

### INV-G1 — [Title: the headline requirement, summarized and never extended]

Authority: [hard — the actual user requirement or applicable rule, stated here with its source;
or working — the agent's operational interpretation and the outcome it serves; or, where one
claim carries both, which part is hard and on what source, and which part is working.]

[Body: the claim and its acceptance threshold. Include any explicitly required procedure here.]

Evidence: [The current method for assessing the claim: observations, commands, artifacts or a
skill and dimension; for a review gate, what to review, never how the review runs. This method is
revisable; it cannot silently add or weaken a requirement.]

Why: [optional context, binds nothing — omit where the body already carries it]

[Judgment | Deterministic] gate.

## 4. Process Guidance
*Advisory recommendations on how to work. The Outcome and current gates are owed; guidance
is not. Explain departures in the report and execution log when kept. Following the
same advice by an equivalent technique is not a departure. A required method belongs
in a gate with its source.*

- [PG-1] Description: ...

## 5. Known Assumptions
*Unresolved assumptions and material choices, with the alternative, reason and impact if wrong.
An `(auto)` mark points to a choice made without asking. Gate authority stays with the gate;
do not repeat it here or use an assumption to waive the Outcome or a hard requirement.*

- [ASM-1] [What was assumed] | Default: [chosen value] | Impact if wrong: [consequence]

## 6. Deliverables
*Ordered least-proven-first within dependency constraints; list order is the execution order, and Deliverable numbers are stable IDs rather than positions. Plan, not contract — /do may resequence when execution changes what the order was built on, recording the deviation.*

- **Order rationale:** [why this order; omit when there is only one Deliverable]

### Deliverable 1: [Name]

*What it is, and how it is exercised end-to-end:* [one line — the slice, and the situation it is
put in front of so its criteria judge whether it works rather than whether it exists; a build,
test, or existence result is an inspection rather than a situation]

#### AC-1.1 — [Title]

Authority: [hard — source and obligation; or working — interpretation and purpose.]

[Body, on the same terms as a Global Invariant's.]

Evidence: [Current assessment method.]

Why: [optional context, binds nothing — omit where the body already carries it]

[Judgment | Deterministic] gate.
````

The Outcome is owed in addition to the gates. Its assessment returns a judgment verdict under
the ID `OUTCOME`; passing chosen checks alone does not establish it. It states the requested
result, not an opportunity to invent additional obligations during review.

**Authority.** A hard claim comes from a deliberately stated user requirement or an applicable
project, safety or permission obligation. Its source must be specific enough to recover the
actual obligation without the original conversation. A reason is useful but not required.
An agent's choice, a derived proxy, this schema, and overall approval of a plan are not sources
of hard authority. A working claim is the agent's current operational interpretation; it remains
owed until amended on evidence that the replacement better serves the unchanged Outcome and
hard requirements. Difficulty or a failed check alone is not that evidence. Unclear authority
is resolved from the source before changing the claim, never guessed into permission.

Evidence methods are working choices unless the claim itself carries a source-backed requirement
to use that method. This keeps a hard promise separate from an agent-selected test. A material
revision replaces the old text, is reported, and invalidates affected evidence. An evaluator
judges the current contract and reports a mistaken working claim for amendment, never waives it.

Every gate declares its authority and its kind (`Judgment gate.` or `Deterministic gate.`).
The closing line carries kind; neither field is inferred. IDs are stable and independent of position.

**Verdicts.** Gate evaluations return **PASS**, **FAIL**, or **BLOCKED** (waiting on external action); `/do` owns what each verdict routes to. Automate verification. A criterion that resists it becomes a judgment-based gate whose body names the concrete evidence the evaluator checks against — not a Process Guidance entry; if it genuinely cannot be written as a gate, sharpen or drop it — a criterion nothing checks is not a criterion. A drop leaves a trace: record it as an `ASM-*` entry naming what was dropped, why it resisted gating, and the impact if that judgment is wrong, so nothing the user cared about disappears unrecorded. Nothing deliberately chosen as the thing that must hold may be dropped. Those sharpen into a judgment-based gate instead; the drop is for criteria that were never verifiable to begin with. Where only part of such a criterion is reachable, gate the reachable part and record the rest as an `ASM-*`, naming what is not gated and what enforces it instead. Criteria that wait on human or external action (deploys, approvals, in-flight CI) stay ACs — the evaluator surfaces the wait per its own contract, as BLOCKED or as a FAIL carrying a wait finding, until it clears.

## The ceiling invariant

Every manifest carries this Global Invariant verbatim — the one bound on the other side:

````markdown
### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Read this Manifest. This is a conformance check: take its intent as given, and do not judge
whether the work was necessary, motivated, or worthwhile.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables, Acceptance Criteria, and
Global Invariants — this one excluded — required, and nothing that nominally serves one of
them while far exceeding the surface the Appetite allows.

Read Outcome, Problem, Appetite, and Out of bounds as the intent. Read the Outcome, Deliverables and the other
gates as what the work owes. Read the Initial Approach and Process Guidance as mechanisms that
were *authorized rather than owed* — the ones expected, never the only ones permitted, so work
reaching a Deliverable by a route this Manifest does not name is required by that Deliverable.

Required although no criterion names it: work inherited rather than added — the artifact this
Manifest was synthesized over, and anything arriving from outside the run such as a base branch
merged into the head — the fixes every run owes on its pull request — a pre-existing issue the
work met whose fix is not a project of its own and that the project's own rules do not keep out,
and a below-bar finding of Medium or above applied because it improves the work — and work discharging what a criterion required, including
sweeping a changed rule into every copy and surface that holds it.

FAIL only on work none of the above accounts for. Treat an unclear case as required work, and
leave small, incidental, or imperfect changes inside an artifact already in scope alone.

Evidence: Inspect the change against this Manifest and the applicable assignment.

Why: every other gate states a floor, so a contract bounded on one side only gives an executor
disposed to thoroughness nothing to read as a limit.

Judgment gate.
````
