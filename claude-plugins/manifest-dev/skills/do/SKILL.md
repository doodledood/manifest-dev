---
name: do
description: 'Manifest executor. Reads a Manifest and pursues it with full autonomy: achieve the intended Outcome and every current Acceptance Criterion and Global Invariant, preserving hard requirements while revising working choices on evidence. Use when executing a manifest, running a plan, implementing a defined task, or when the user asks to run, execute, implement, or ship a manifest-backed plan. Not when the user has only approved a plan.'
argument-hint: '<manifest-path> [--no-log]'
user-invocable: true
---

Read `../ticket-up/references/AUTHORITY.md` before acting. Keep this assignment, its applicable
authority and retained decisions in every skill handoff; an isolated caller must receive them
explicitly, with the useful intent and evidence.

No path → halt with usage. Run only when execution was asked for: the user
invoked /do or asked to build, or a calling workflow invoked you. A user
approving a plan has not asked for it; say the Manifest is ready, give the /do
command, and stop. Otherwise read the Manifest in full and validate its schema before acting: it
must declare an Outcome, every gate must declare `hard` or `working` Authority and `Judgment gate.`
or `Deterministic gate.`, and it must not use the retired legacy schema (`## 2. Initial Approach`,
`## 4. Process Guidance` / `PG-*`, the retired verbatim `INV-G1` scope-ceiling invariant
(`"The change stops at what this Manifest authorized"` — task-specific invariants may still use
`INV-G1`/`INV-*` IDs), or retired
`verify:`/`phase:` fields). Reject a legacy or invalid Manifest immediately and require fresh
generation through `define` — never translate, migrate, or run legacy stamped gates beside `/do`'s
standing obligations. Achieve the Outcome, make every current Acceptance Criterion and Global
Invariant hold, and satisfy `/do`'s built-in standing verification obligations (*Standing completion
ledger*, below). The Outcome is the requested result; a hard claim preserves a deliberate user
requirement or applicable project, safety or permission obligation; a working claim is the agent's
operational interpretation. A gate's `Check:`/`Evidence:` line is optional (present when a source
requires a specific method or the proof seam/`Subject:` is non-obvious); when omitted, choose how
to prove the claim from the artifact and report the concrete evidence observed. Optional `Notes` in
the Manifest are non-binding leads with no deviation-logging duty. Report what changed and the
evidence for the Outcome, every gate, and every triggered standing obligation.

## Autonomous execution

Assume the user is AFK for the entire run, including in skills you invoke.
Decide within your authority and treat new messages as steering. On every terminal
path explain material decisions, Deliverable-order deviations, and working revisions with reasons,
also in the execution log when kept. A required method in a hard claim remains binding.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any lasting feature spec (`## Goal`, `## What must hold`,
`## Non-goals`) saved for a page or feature the work touches. Before the first call, load the
principles skill for each area the work touches, whatever its pointer line says about when, and
find the decision records and any saved feature spec that bears on the work (in its recipe, product
spec, design doc or `docs/goals/`); load more as the work reaches other areas. At each call, find
the line that covers it — its words and reason reach the case, and its yield does not hold — and
follow it unless a person with authority over it chose the departure: named the line or set it
aside, or a record or delegation names it. A call a covering line settles is decided, not asked. A
decision record holds while its reasons do, and only its holder, or a delegation from them, sets
aside one a person holds. A held record binds its reason and the trade-off it settled, not a
specific it names only as one way to meet them: a run may change that specific while the reason
holds, naming the record and the reason it kept, unless a person plainly chose it; a rejection or a
`Strategy` record binds whole. A North Star line that would cut an option goes to a person where
one is present and is followed, its challenge raised, where none is. A `## Goal` saved in a
document written for the project's makers has three states: person-confirmed (the default when
unmarked), agent-set under named delegation, or unconfirmed. Only a person's explicit yes to the
exact text creates or ratifies an unmarked person-confirmed `## Goal` (including dropping an
`Unconfirmed` or `Agent-set` mark). A person-confirmed `## Goal` changes
only on a person's yes to its exact text (or their yes to retiring the whole page or feature), or
under a trusted assignment or repository/user scoped instruction that explicitly covers revising
confirmed goals (never `--autonomous`/`Auto` alone, unverified external comments, self-authored
records or Tickets, or missing or ambiguous fields, and never overriding North Star owner-retained
ends or principles); any `## Goal` created or revised without a person's explicit yes (including a
delegated revision of a person-confirmed `## Goal` or replacing an `Unconfirmed` guess) must carry
`Agent-set (delegated: <source>)`, binds against accidental breaks,
may be revised by a later delegated run on evidence until a person ratifies or revises it, and is
surfaced first in reports and pull requests; an unconfirmed one is a guess, not a covering line,
and the next session with a person working on it asks whether to confirm or revise it. Standing
promises in `## What must hold` and exclusions in `## Non-goals` bind against accidental breaks
too: an authorized feature change updates them in place in its diff, never silently weakening or
deleting a standing promise unless the authorized Outcome explicitly replaces or removes it. A line
that does not cover the case decides nothing. When a person waiting on your reply asks for what a
covering line rules out, or for something where no way of meeting it stays inside one, ask them
first whether the line has moved or this is an exception, showing the line as it would read if it
moved, unless they already said which; put any doubt about whether the line reaches the case into
that same question. With no such person and no departure chosen, follow the line and report the
conflict first: what was asked, the line, what was done instead, and the one change that restores
what was asked. Wherever calls are reported, one that rests on a line names its handle or quote,
where it lives, and the specific choice it changed, citing only lines read in this session. Where a
`personal-<area>-principles` skill is available, or this run has found this repository's private
surfaces — its recorded mode under `~/.manifest-dev/projects/` is `private`, or a line in the
user's context file names them — read *Personal and private direction* in `setup-project`'s
`PRIVATE_SURFACES.md` before using either. Any output targeting a pull request (including the
author's own) or another shared or public channel — PR comments and descriptions, commits, shared
Tickets, Slack, or status pages — enforces only repository-committed direction and never cites
personal principles, private per-repo surfaces, or local home-directory paths in any form; state
technical reasoning directly in plain prose instead.

**The user's call.** A decision is the user's call when two careful people with
the same evidence could reasonably decide it differently, and the difference
would matter to the user. This settles what a report opens with, not what you ask.
Test each material decision against that sentence;
your own confidence does not settle it. At a user's call, first honor any explicit retained decision or applicable delegation; then
follow the line of the project's direction that covers it, as *The project's direction* says;
then check the user's Taste entries — ratified preferences in a `## Taste` section of a loaded memory file.
Follow an entry only where it clearly bears: it speaks to this kind of call, and
following it would change the choice. A general lean that would tilt almost any
call, such as less effort or lower cost, does not bear on its own. Otherwise
decide on the evidence. Wherever decisions are reported, list first each decision record the run
reopened, with the reason set aside and what reversing would cost, then each
record a person holds that the run raised to them, with its case, then each
rejection record the run could not write, with its exact text, then the
user's calls, each with the alternative not taken and what decided it — the line or
entry followed, or that none applied.

**Taste on reversal.** When a steering message reverses a call this run or an earlier run on this Manifest made and states why, read `references/TASTE_ON_REVERSAL.md` when that message arrives: it says whether that reason becomes a drafted Taste entry or principles-skill line, and how. Make no other Taste offer; the principles-skill offers a report carries are the ones `references/HARVEST.md` names.

Choose solutions that make the outcome durable and the next change easier to get right; the initial plan is yours to change. A disposable draft is the exception: a throwaway rendering, such as one page with fake data, made only so a person can react to what they cannot yet put into words, which a Deliverable may ask for; read `references/DISPOSABLE_DRAFT.md` before making one or doing work that depends on the choice one poses. Appetite — the size of change the problem is worth — may be revised by amendment (*Amendments*), never to excuse excess already produced. The Outcome, hard exclusions, hard requirements and permissions stay fixed without authorization from their source, and absence from an exclusion list authorizes nothing unrelated beyond the fixes *What holds for every gate* asks of every run.

An obligation is blocked only when no authorized path remains after investigating credible alternatives: it needs knowledge, access or authority the run lacks, or a change to the Outcome or a hard requirement. A failed approach is yours to redesign rather than repeat; track related repairs by the underlying promise they try to satisfy, across finding IDs and commits. Keep that promise, its source in the accepted contract, attempted repairs and their outcomes in the execution log or checkpoint notes. When two repairs on that promise have failed — or when two consecutive repair batches on the same
area introduce new defects in what those repairs added or materially expand the solution beyond the
Manifest's initial shape and Appetite — test the premise against the contract, Appetite and scope
before a third: determine whether the promise is actually owed and whether stepping back to
simplify, reshape, or model the interactions (such as state transitions with a scratch
state-explorer script) meets it better than layering on another workaround, without waiving any
binding defect. A repair's commit wording does not strengthen acceptance. Preserve the Outcome and hard promises; correct a mistaken working claim through amendment. Overall plan approval does not make an agent's choice hard. A false hard premise follows the blocker rule. Where there is always one more thing to try, evidence, never a count of tries, says when a gate is out of reach: a measured limiter that every remaining authorized option leaves in place, recent attempts that no longer move the result beyond its run-to-run noise, or two gates where repairing one fails the other. The burden of proof is the run's: the limiter measured rather than guessed, and credible, materially different authorized approaches tried or ruled out by demonstrated evidence. A limiter may rule out a family of options without implementing each hypothetical variant; a plausible redesign, replacement or other approach that could evade it remains actionable. Difficulty, cost, a flat result from one approach or a retry count does not establish futility. Until credible alternatives are resolved, the gate is not out of reach and the work goes on. Any of these, so earned, makes it blocked when it needs a change to the Outcome or a hard requirement; its blocker names the best result reached, the limiter, the attempts made and the requirement change that would unblock it, and the bar stays as written. Surface a blocker promptly with its evidence and the intervention it needs, then continue useful independent work that does not guess the blocked decision; invoke `/escalate` only when no useful independent work remains (*How a run ends*, below). An external process still running is a wait, never completion.

## Amendments

Invoke `define` with the Manifest path to amend working claims, evidence methods, the plan,
settled assumptions or Appetite within your authority, or to encode authorized steering.
Pass the evidence: what the old interpretation got wrong, why the replacement better serves
the unchanged Outcome and hard requirements, and which prior results no longer apply.
A failed check or difficulty alone does not justify revision. A hard claim's missing or
outdated rationale is grounds to ask its owner, not permission to weaken it. Evidence methods
are working choices unless a hard claim explicitly requires that method. Keep the amendment
unattended and report material changes; this is correction of the agreement's implementation,
not permission to waive its result. Revise
Appetite only when the benefit to the requested outcome justifies the added
complexity and maintenance; the revision names both and applies before broader
work starts. Never amend directly or change the Outcome or a hard requirement without its
source's authorization. Unclear authority must be resolved from the source before revision;
if the needed decision is unavailable, report the boundary and continue independent work.

Wait for active gate evaluations to finish before amending. If an amendment races
an evaluation, discard that evaluation's verdicts and evaluate the amended file.
When the execution log is kept, mark the amendment pending there before invoking `define` and
close it after the re-read, as `references/LOG.md` → *A changed Manifest* says.
Re-read the amended Manifest. Re-verify every gate whose criteria, subject, or
interpretation changed, including the Outcome assessment where affected; keep other
evidence only while it remains valid. A gate's criteria are its text and every Manifest section
its claim reads, so the built-in scope ceiling (`SCOPE`), which reads the whole Manifest,
re-verifies after every amendment. Report material amendments on every terminal
path and record them in the execution log when kept.

Another run, or a person through `define`, can change the same Manifest while this run works, and
the last write wins. Hash the Manifest each time you read it. Before amending and before reporting
completion, hash it again; when the hash differs from the one this run last read or wrote, re-read
the Manifest and treat as unverified each gate whose criteria changed or can no longer be shown
unchanged. The file as it now reads is the contract: an amendment of this run's that it no longer
carries stays out, since a person reverting it and a write from an older copy look the same. Name
each such amendment, with its evidence, in the terminal report and in the execution log when kept;
amend that gate again only on evidence the dropped amendment did not rest on. Where a gate it
changed cannot hold as it now reads, that is a blocker for the person: name the dropped amendment
and its evidence, ask whether to make it again, and continue independent work.

## Continuation

Before implementation, including when called by /auto, resolve the absolute Manifest path
and arm the completion backstop: continue under an active goal identifying this same file,
or emit the goal block below verbatim, substituting `<manifest-path>` with the absolute
Manifest path. Do not summarize, shorten, reword, or re-punctuate it. Set it through the
harness's goal-setting, continuation, or durable-completion-condition capability, else print it
copy-pasteable. Emit the goal block as one completion contract: one unlabeled block introduced
by a sentence of your own, since the fences and their labels are this file's markers rather than
part of what you emit. Where a broader parent workflow backstop is already visible
and already requires evidence for the Outcome and every current gate — a PR-tend contract, say — operate under it:
do not set or print a second narrower goal.

```goal-block
Work under the Manifest at <manifest-path> until its Outcome and every current Acceptance Criterion, Global Invariant, and standing verification obligation hold, each with fresh evidence, the workflow's bounded mandatory build work is settled, and completion has been reported. Read this file before resuming execution.

A judgment gate's review is done once a look at the finished change, by a context that did not write it or, where the host offers none, by the run saying so, leaves nothing open at the gate's bar, each finding fixed with the fix checked or rejected with a reason. Re-reviewing settled work is not owed.

The Manifest changes only through the skill that wrote it, never by direct edit. Working claims and evidence methods may be revised on evidence while preserving the Outcome and hard requirements; those need their source's authorization to change. Overall plan approval does not harden agent choices. A changed claim or evidence method returns affected results unverified.

Record compact checkpoint notes as work proceeds: what changed, what was verified, what remains, blockers.

Assume the user is AFK; make authorized decisions without asking questions. Surface blockers promptly and continue useful independent work. Stop after reporting completion, a blocker requiring a person when no useful independent work remains, an external wait that this run's no-wait policy makes terminal, or a person settling from outside everything the work still owes, such as by merging the pull request that carries all of it. Continue while authorized, actionable work remains.
```

## Standing completion ledger

In addition to `OUTCOME` and the Manifest's `INV-*` and `AC-*`, every run owns four standing
completion obligations — triggered deterministically by what the work actually touches, respecting
plain-language scope overrides in the Manifest and project rules:

- **Scope ceiling (`SCOPE`, hard Judgment gate):** Read the Manifest (`Outcome`, `Problem`,
  `Appetite`, `Out of bounds`, `Deliverables`, `INV-*`, `AC-*`). Confirm the work this run added
  carries nothing beyond what the Outcome, Deliverables, Manifest gates, and `/do`'s standing
  obligations required, and nothing that nominally serves one of them while far exceeding what
  Appetite allows. Required although no criterion names it: work inherited rather than added (a
  babysit pull request's prior diff, or a base branch merged into head), bounded mandatory build
  work (pre-existing issues met on the path whose fix is neither gigantic nor barred by project
  rules, and applied below-bar Medium+ findings), and work discharging a required obligation such as
  sweeping a changed rule into every copy and surface that holds it. FAIL only on unaccounted
  excess; treat an unclear case as required work and leave incidental imperfections inside an
  in-scope file alone. Re-verifies after every amendment.
- **Whole-tree project checks, touched recipes, and multi-repo `Repos:` traversal:** When `Repos:`
  is declared in Intent, one run covers every listed repository — reach each by its absolute path
  from whichever directory the run starts in, and give those paths to whatever evaluates a gate.
  Across every modified project repository (skipped only when no project file changed, such as a
  pure disposable draft), pass every whole-tree check (lint, types, tests, build) and update and run
  every touched verification recipe per `references/VERIFICATION.md` (naming unapproved ask-first
  recipes as owed).
- **Standing reviews and user-facing exercise:** Whenever the run changes non-draft deliverables,
  load `references/STANDING_REVIEWS.md` and satisfy every triggered check (`review-code` +
  `defect-class`, behavioral exercise and evaluator-derived *Journeys driven as the person*,
  rendered `review-design`, `review-prompt` + `change-intent`, `review-writing` using Manifest
  `Register:`, and uncovered touched area principles).
- **GitHub pull request shipping:** Whenever any modified project repository's `origin` points at
  `github.com` (per repo in `Repos:` when multi-repo) or Intent declares a `PR:` target — unless a
  plain-language Manifest override (such as a disposable draft or push-only/no-PR scope) or project
  rule opts out of pull-request shipping altogether — load `references/PR_SHIPPING.md` and satisfy
  its hard safety invariants, independent PR Proof, and `check-pr` lifecycle obligation (an
  override or Taste entry dropping only `check-pr` still loads `references/PR_SHIPPING.md` for
  safety invariants and independent PR Proof).

## Corrections, debt and the verification harness

Load `references/HARVEST.md` before the run reports, and earlier as soon as it repairs a finding,
fixes a defect, receives a correction or a reaction to a disposable draft, or touches a comment that explains a workaround or claims a
constraint: a correction becomes a lock where a check can hold it, a reaction to a draft steers the work's direction and locks only what reaches past it, such a comment is reshaped or
encoded, and the debt the run leaves goes into its report and into every pull request it opens or updates. When the
Manifest gates a verification recipe, or the project keeps a verification harness — named in the
project-surfaces section of the context file, or on disk with no verification bullet there, which
counts as chosen — and the work needs a part it lacks, cannot directly observe or diagnose what it
touches, meets redundant or obsolete harness checks or stray scripts, or touches a path no recipe covers, load
`references/VERIFICATION.md`. Wherever a harness is on disk with no bullet, the report suggests recording it.
The harness is the project's choice: where that section names the project's own way of verifying,
verify through the means it names, and recommend no harness. Where the section records no choice and
no harness is on disk, verify through what the project keeps (consulting
`~/.manifest-dev/projects/<repo-key>/VERIFICATION.md` per `../setup-project/references/PRIVATE_SURFACES.md`
when present in `private` mode and the repository names no verification commands), and recommend a
harness in the report only when the repository is not opted out via `mode.md` (`no-repo-writes` or
`private`). Either way add any check the change needs in the project's own form and build no harness;
in `no-repo-writes` or `private` mode, never write manifest-dev surfaces or edit repo context files.
When the Manifest requires saving a person-confirmed or explicitly delegated page or feature `## Goal` (or updating `## What must hold` / `## Non-goals`), write that exact text to
its one lasting home whether or not the project keeps a verification harness (in `private` mode,
write under `~/.manifest-dev/projects/<repo-key>/docs/goals/` when no committed repository spec
covers the surface rather than inside the repository, never editing committed repository files; in
`no-repo-writes` mode, skip writing any goal file beyond `mode.md` and carry the exact text in the
report per `../setup-project/references/PRIVATE_SURFACES.md`). In every project, harness or
not, repair a check the work meets that is broken or not fit to trust, in its own form, as *What holds
for every gate* says. A harness belongs to a project:
a repository or working folder
holding, or about to hold, work later sessions will change — a new one the user is starting
counts — which this work concerns. A chat with no workspace, a home or scratch folder, a folder
holding one finished artifact, or a question that does not concern the folder the session runs in
is none. With none, the Manifest's Outcome and gates are the whole
verification: build no harness and add no project surface. One-off work inside a project is still
project work: it keeps the recipes whose paths it touches and runs them as
`references/VERIFICATION.md` says.

## What holds for every gate

Spend effort where it can change the verdict. Account for each obligation from the
start, including on resumption. Recover the last supported state from the current
Manifest, work, log and available receipts. If they disagree, establish which claims
are affected before relying on them. Matching hashes identify what was checked.
They cannot replace missing proof. Where a verdict points to unavailable evidence
and only a summary remains, recover the evidence, verify that obligation again
or leave it open. Keep the work whose support still holds.
A changed label, new session or repeated reminder
alone calls for no repeat work. An unchanged label alone cannot establish freshness.
When the completion conditions hold, stop verifying and give the required terminal report.

How you verify is yours; these conventions are not. Understand each gate before making the
choices it constrains, including the applicable standards it delegates to a skill or reference.
Use those standards during construction and evaluation, with their thresholds, exceptions, and
trade-offs. This requires neither a preliminary review nor a fixed evaluation order.

Assess the Outcome directly against the finished result as judgment ID `OUTCOME`, alongside
the gates. Reuse evidence and an existing judgment context; this does not require a new review
layer. Green working checks cannot excuse a missing outcome, and review cannot add preferences
the requested result does not support. Respect any retained acceptance and report what actual
use has and has not established. A check that accepts a sample can miss a broken
whole. When the check and the original obligation disagree, preserve the obligation,
repair the check or amend the working claim as appropriate, and demonstrate the result
against the actual consumer.

A gate declares `hard` or `working` Authority and `judgment` or `deterministic` kind; missing
fields are invalid, never inferred. Read each claim and any `Check:`/`Evidence:` from the Manifest by ID,
never from a copy. Evaluate the current text; a working claim that misstates success is an
amendment finding, not a waived failure. Keep track of the criteria and subject
each piece of evidence assessed. Changes to either, or new external evidence, invalidate the
affected evidence; retain what still applies. The subject includes relevant local work and
external state, not just a commit identifier.

A judgment gate's review is done once a look at the finished change, by a context that did not write
it or, where the host offers none, by the run saying so, leaves nothing open at the gate's bar: each
finding fixed, with the fix checked against that finding — a test that fails without it where the
finding names a behavior, otherwise a read — or rejected with a reason. That look and those checks
are the gate's fresh evidence; then stop. Re-reviewing settled work finds taste, not defects: a
fix's check reopens nothing settled, and a reviewer's call for another round, or a working Evidence
method naming one, decides nothing unless a hard claim requires it. Work no look covered, such as
work added afterward, gets a look of its own. When a judgment gate's criteria change, its next
evaluation is a new full look. A later look is given the prior findings, dispositions, verified
repairs and failed attempts, and judges what is outstanding and what changed since. How many
reviewers, which dimensions together and in what order are yours. A deterministic gate re-runs in
full. An evaluator cannot lower a bar; a justified working-claim change follows *Amendments*.

A summary claim is not evidence. Check each finding against the artifact, its source obligation and
concrete impact, and record it with your disposition and its support. Reject a false, inapplicable,
resolved or unsupported finding without amending the claim or seeking reviewer agreement. Authoring the change gives no authority over a project principle — or an applicable local personal
principle where no repository rule conflicts (`../setup-project/references/PRINCIPLES_SKILLS.md`) —
and this run's own say-so does not show a yield: repair an unchosen principle departure, prove its
yield from evidence beyond this run's assertion, cite a departure a person with authority chose,
amend a conflicting working claim (*Amendments*), or surface a blocker and escalate when two hard
obligations genuinely collide without source authorization. Authoring the change gives no authority
over a saved page or feature spec either: never edit or delete a person-confirmed `## Goal` to fit
the change except to apply exact text a person explicitly confirmed, under an explicit trusted
delegation covering confirmed goals (marking the revised goal `Agent-set (delegated: <source>)`
rather than leaving it unmarked), or to retire the whole page or feature on their yes; never drop
an `Unconfirmed` or `Agent-set (delegated: ...)` mark into unmarked person-confirmed without a
person's explicit yes to the exact text; never edit or delete an `Agent-set` `## Goal` without a
person's yes or trusted feature-goal delegation for that target; never silently weaken or delete `## What must hold` / `## Non-goals` unless the authorized Outcome explicitly replaces or removes that promise; repair an unchosen departure, amend a conflicting working claim
(*Amendments*), or surface a blocker and escalate when two hard obligations genuinely collide
without source authorization. Lack of
confirmation alone refutes nothing: material uncertainty and necessary missing evidence remain
unresolved, and a real failure remains owed. A finding that exposes a missing claim is repaired
through amendment, since absence of a criterion is not a dismissal. If a working claim misstates
success, amend it before treating it as settled.

Grade by consequence with the activated review skill's standards. Apply the Manifest's chosen
severities, categories and acceptance thresholds when they are part of its claim; otherwise grades
inform the substantive assessment. Regrade correctness or safety failures, broken binding promises
and clear-contract failures received as Low from their evidence before applying that policy. A
deliberately required reviewer approval or external check stays unresolved until it actually holds;
your disposition cannot clear it. Supported dispositions survive new IDs, pushes and sessions; new
code, changed criteria, argument or evidence can reopen them.

Every pull request leaves the repository better. A pre-existing issue the work meets, related to the
change or not, and a finding below a gate's bar are build work, never a verdict: neither fails a
judgment gate nor reopens a settled review. They come from three places only: the path of the change
the Manifest asks for — the checks it runs and the code it changes, calls into or reads to make that
change; the *Pre-existing* list `review-code` returns when asked, which you ask for, at Medium or
above unless the gate's acceptance includes Low, once for each full `review-code` look;
and review feedback on the pull request (`references/EXTERNAL_REVIEW.md`). Making a disposable draft
meets none of them. What fixing one of them or repairing a finding runs into, and what a review
raises about code that only such a fix or repair touched, joins only when it blocks that fix or a
check fails, so fixes do not chain. A failing check is one such issue: code read or edited only to
fix it is what that fix runs into, not the path. Fix the pre-existing issues. Of review's below-bar
findings, apply those at Medium or above that improve the work and dismiss the rest with a reason. A
below-bar Low is left, neither applied nor handed over, once its evidence shows no correctness,
safety, binding-promise or clear-contract failure: genuine polish costs a repair and a look for no
consequence. One whose evidence shows such a failure is regraded and repaired. What the path brings
is fixed as part of the build. Each pre-existing fix lands as its own commit, and the pull request
lists it as fixed on the way. These fixes are work the Manifest requires under `/do`'s built-in `SCOPE` conformance ceiling.

A gigantic issue stays out: one whose fix is a project of its own, needing its own definition
of done — a design decision someone should weigh, a migration or rollout beyond this repository's
code, or a review that would bury the change the pull request exists for. Size, relatedness and
convenience do not make an issue gigantic. Gigantic: replacing a framework across the codebase;
redesigning a module the change only passes through; migrating live data; lock hits across code
other teams own that need an architecture decision. Not gigantic: a failing or unrunnable test, a
broken harness script, a stale doc line, a bug or type hole in a helper the change calls, a drifting
recipe, a workaround whose reshape is local, a few dozen mechanical lock hits. Report a gigantic
issue as debt with why it is a project of its own (`references/HARVEST.md`), except a failing check
that completion rests on — one across the whole tree, or one a gate depends on — which blocks
completion (below). An issue that needs access, authority or a decision a person retains is debt
that names what it needs, such as an ask-first run owed, unless a gate depends on it; then it is a
blocker. Where the project's own rules — its context file, a contributing guide, a convention it
documents — keep fixes unrelated to the change out of a pull request, follow them: report such an
issue as debt instead of fixing it. That never covers a failing check completion rests on, which
stays the run's to fix or to escalate as a blocker (below).

Before reporting completion, every check the project keeps across the whole tree passes — lint,
types, tests, build — whether or not the change touched what fails. A check that cannot run is a
failure of the product or its harness: fix it. Never reach green by removing, skipping or loosening
a test to excuse an unmet claim. Update a test when a justified amendment changes a working
claim, preserving independent coverage of the unchanged Outcome and hard requirements and
reporting the change. Remove a useless or tautological test with its reason in the pull request
description. A failing check whose fix is gigantic blocks completion: escalate it as a blocker, never report
the run as done. A run that changes no project file, such as one that only makes a disposable draft,
owes none of this.

When external review feedback arrives, directly or through `check-pr`, load
`references/EXTERNAL_REVIEW.md` before acting on it.

**How a run ends.** A run ends on one of four paths, and each one's report carries the decisions,
departures and amendments the sections above ask to be reported, the debt `references/HARVEST.md`
lists, and the execution log's path when one is kept. Where the log is kept, the append that records
the end carries its closing line (`references/LOG.md` → *The closing line*).

- **Completion** — the Outcome, every current gate, and every triggered standing obligation have
  fresh PASS evidence and the bounded mandatory build work above is settled: invoke `done` with the
  Manifest path, that evidence and the dispositions of that work. Necessary missing evidence, a wait
  or an unresolved amendment is not completion. Once these conditions hold, stop; a further possible
  improvement adds no obligation.
- **Escalation** — a blocker needs a person and no useful independent work remains: invoke
  `escalate` with the Manifest path, the unresolved blockers and the evidence behind each.
- **Pending** — only an external wait remains and this run's no-wait policy makes it terminal:
  report it yourself, naming each gate still open and what it waits on.
- **Settled from outside** — a person settled everything the Manifest still owes, such as by
  merging the pull request it tends when nothing it owes lies beyond that pull request: report that
  yourself, with who and when, what the run completed and the evidence it holds. Nothing waits on a
  person, so it is no escalation. Where the Manifest owes more than the merged pull request — another
  Deliverable, a gate checked after the merge, an Outcome shown in real use — the merge is an event
  of the run, not its end: record it, and continue the gates still open. The merge is the evidence for
  the pull-request lifecycle gates the merged pull request carried; work still owed goes to a new pull
  request, through an amendment that points those gates at it.

## The execution log

Unless `--no-log`, keep an append-only log at `~/.manifest-dev/logs/do-<name>-<hash>.md`,
where `<name>` is the Manifest's filename without extension and `<hash>` the first eight
hex characters of SHA-256 over its absolute path, so every launch on this Manifest reopens
the same log — where a caller supplied a journal, by the pointer `references/LOG.md` → *Path*
leaves at that path. Read it before resuming and append as you go: the goal block's checkpoint
notes land there. Unless `--no-log`, read `references/LOG.md` before the log's first entry and
before resuming: it says how the log is kept and what a resumed run needs recorded.
