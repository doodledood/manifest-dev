---
name: define
description: 'Manifest builder. Turns shared understanding into a verifiable Manifest with Deliverables, Acceptance Criteria, Global Invariants, and an Initial Approach. Use when planning features, scoping refactors, debugging complex issues, or when the user asks to define, scope, plan, spec out, make a manifest, or break down a task.'
argument-hint: '[task] [<manifest-path> to amend] [--babysit <pr-url>] [--autonomous]'
user-invocable: true
---

Read `../ticket-up/references/AUTHORITY.md` before acting. Keep this assignment, its applicable
authority and retained decisions in every skill handoff; an isolated caller must receive them
explicitly, with the useful intent and evidence.

Encode the conversation's shared understanding as a Manifest at
`~/.manifest-dev/manifests/manifest-<ts>.md` (create the dir; fall back to a
writable temp path only if home is not writable); how you interview beyond what
this file states is yours. No
shared understanding in the transcript → invoke `figure-out` first, propagating
`--autonomous` when the caller is unattended. A manifest path in the arguments
means amend: read `references/AMENDMENT.md` before changing that Manifest.

Project surfaces — setup and its update, the verification harness and its recipes, decision
records, the glossary, the North Star — belong to a project: a repository or working folder
holding, or about to hold, work later sessions will change — a new one the user is starting
counts — which this work concerns. A chat with no workspace, a home or scratch folder, a folder
holding one finished artifact, or a question that does not concern the folder the session runs in
is none. There, offer, build, read for, gate on or record none of them, and write the Manifest as usual,
its own gates checking the work directly. One-off work inside a project is still project work: it
keeps the gate of every recipe whose paths it touches.

Before encoding a new Manifest for work in a project, read what earlier work left on it —
logs and Manifests for this repository, open Tickets on the work's paths, and pull requests' "Debt left"
sections — following `../figure-out/references/RECALL.md`, and check `~/.manifest-dev/projects/<repo-key>/mode.md`
per `../setup-project/references/PRIVATE_SURFACES.md` (in `private` mode only, read any private surfaces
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

**The outcome is theirs, the way is yours.** The person owns what should come of the work and what
would make them reject it:
- who it is for, what they do, feel or come away with at each moment that matters, and what the
  project behind it gets from that;
- how good it must be, and what it must pass for where they named a likeness;
- whether they have something real of their own that shows it, such as a recording or a photo;
- where it must hold beyond the cases named: other places, people, conditions, ways of using it;
- which aim gives way when two pull apart;
- what the work must never do, use up, disturb or risk, what needs whose approval, when it counts as
  done and where it stops;
- a yes to spending, to taking something away from people and to what cannot be undone;
- what they have weighed and decided, and each choice that they or a rule keep for a person, who
  makes it from drafts or concrete options.

State each so that finished work could be seen to fail it: *a second payment provider is added
without touching checkout*, not *maintainable*. A want needs no defence. A belief beneath it, such as
*our customers won't use chat* or *the last deploy broke it*, is a claim to check, whoever holds it:
where the evidence disagrees, show it and what the line would become. The line stands until they
change it, and your guess at one stays a guess until they confirm it.

Anything concrete, whoever names it — a button's place, a feature, a structure, an example to
follow, a testing routine, a listed fix — is a guess at what gets there. What they did not ask for
or have not settled, settle from what it is for, the evidence and craft, and name the debatable
ones, so a word changes any. What they asked for stays as asked until they let it go; wanted for
itself, it is part of the outcome. Where it works against what they want, say so once, with the cost
and what you would do instead. Where much rests on it, it could be built as asked and still miss the
result or cost far more than the result needs, and nothing shows whether they want it or what it
gives, ask first which it is, saying what rests on it, what they get without it and what you
recommend. Faults they found, also worded as changes, are rejections already made: each stays owed
and is fixed at its cause, wherever else that cause sits. Ask what quality several share where
nothing states it, since the next version fails it where nobody has looked.

People leave most of the outcome unsaid. Draw out what is open and would change the work, in order:
1. **What they know and have not said.** Picture the finished work turned down, and show why as
   guesses to correct. Ask about real situations: two good things that pull apart, somebody who gave
   up and why. Ask which way to take only where a person keeps that choice.
2. **What they will know when they see it.** Before much rests on it, offer something rough to react
   to: a draft, a prototype, a sample, a day of using it. Start here once they have settled the goal
   or, asked, cannot say it, and put what is open in as guesses you name. Until then it comes second
   even when it is all they asked for, since a draft of an unsaid goal gets better at the wrong
   thing. Unless it is a prototype to pick from, below, show it with one question ahead of any
   other: what is wrong with it for the people it serves. Say back what each reaction, *make it
   bigger* too, would have them reject from then on; where it goes against something they said,
   settle that first.
3. **What nobody can know yet,** such as whether more people will buy. Call it a bet, and say what in
   real use would show it.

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

**What a page or feature is for outlives the work.** For a user-facing page or feature — screen or
screenless, such as a command or email — once its goal is settled (who it serves, what they come
away with, what the project gets, what counts as failing and which aim wins when aims pull apart;
never current layout, placement or internal wiring), it lives in one lasting plain-file home that
helps readers with or without manifest-dev and survives after this work's own files are gone:
1. the project's existing goal, product spec or design doc for that page or feature — update it
   there and never start a second home or copy it;
2. else, where the project keeps recipes, that page or feature's own recipe under `## Goal` (one
   goal per page or feature where a recipe covers several; link to the one home where several
   recipes share one; never in a whole-tree suite recipe; omit nonexistent paths from `covers:`
   until the page or feature exists);
3. else a plain file under `docs/goals/` naming the paths or surfaces it covers.
Never save it as a North Star entry, a decision record or a project principle.

Apply it by kind of work:
- **New page or feature, or a rework with no saved goal:** settle the goal before designing as part
  of the outcome conversation above — never a second interview — and persist it to its one home (or,
  in a plan or Manifest, encode saving it as a hard requirement) only on the person's yes to the
  exact text and path, following this skill's project-write rules (with zero repository writes under
  `--no-docs`, `--team`, interview-only mode, `no-repo-writes`, `private` mode, or no writable
  branch — offering and writing no saved goal in interview-only mode, routing accepted goals to the
  private store in `private` mode when no committed repository goal covers the surface, and carrying
  the exact text and path in the report otherwise; with nobody there, write no saved goal file at
  all — carry the proposed goal as unconfirmed in the report and leave any existing unconfirmed file
  marked unconfirmed).
- **Rework with a saved goal:** start from the saved goal and ask at most whether it still holds;
  name each thing people have today that the rework removes, hides or moves out of the way and what
  they lose.
- **Addition:** where a goal is saved, state which part of it the addition serves and ask nothing
  about the goal unless the request conflicts with it; where none is saved, state that no saved goal
  exists and go on without waiting for one.
- **Removal:** state what the saved goal loses.

Stay quiet — ask, write and add nothing about saved goals — on a bug fix, a wording or spacing
tweak, a refactor, a disposable draft or throwaway work, a session with no project, or a project
with nothing people use; never backfill untouched pages or features.

**Interview until the outcome is precise.** It is precise when two agents who read only what you
write would finish work the person finds equally right. Start the interview yourself wherever a
point of the outcome that could change the work is open; a long conversation, an earlier goal or a
plan closes only the points it answers. Once one needs a question, ask outright about every other
open one too, with your likeliest answer. Go in rounds, since an answer can open a new gap. Once the
outcome has needed a question and nothing seems open any more, ask last, with your likeliest answer:
with all of this met, what would still make you say it is not right? Only their answer closes it.
When that opens nothing new, the interview is over. It is over too when they leave the rest to you,
or say to go ahead after your first question: take your recommendations, say so, and drop nothing
they asked for. Leaving one question to you settles only that one.

Here the way belongs to the agent that does the work: settle only what the Manifest needs, as
working choices named in the digest. An amendment or a next version asks about the outcome only
where it changes it, as faults do that share a quality nobody stated, and a babysit run asks
nothing. A feature, method or routine the person lets go of becomes a suggestion in the Initial
Approach, and what it was for joins the Outcome; one they want for itself is required, and its gate
says so, so no later run asks again. With an unattended caller, or once they say to go ahead, what
nobody let go of stays a hard requirement, and an `(auto)` `ASM-*` names what nobody confirmed. When
prototypes are due, or they take up your offer of a draft, make them now, before the Manifest, by
`../figure-out/references/DRAFT.md` and the draft rules in `../figure-out/SKILL.md`; the one they
pick is what the gates hold the design to. A Deliverable holds a draft or prototypes only where they
asked for that, or where they or a rule keep the pick for somebody who is not here.

Make each decision understandable from the question and its options alone. Say in plain
words what is at stake and what each choice changes for people or the system. Translate
internal names and acronyms into their effects. For trade-offs, compare two concrete outcomes
at a time.
When asking someone to approve a changed request or spec, show in that ask every cut,
move, deferral and reversal against what they requested, with its practical effect.

Where the host offers a question-selection capability — a way to put a question
to the user as options to pick from, with room to answer in their own words —
ask through it by default, with your recommended answer as each ask's first
option. Key calls are mostly independent of each other, so batch them there into
as few turns as they allow; a call whose answer would change another's goes
first, and the other waits for it. Without that capability, or once the user has
asked you to ask in prose, write the ask in plain text, one ask per turn. An
unattended caller is asked nothing: decide each call within its delegation and
record each material one as an `(auto)` item whose `ASM-*` names the rationale
and impact if wrong.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any confirmed goal saved for a page or feature the work
touches. Before the first call or finding, load the principles skill for
each area the work touches, whatever its pointer line says about when, and find the decision records
and any saved goal that bears on the work (in its recipe, product spec, design doc or
`docs/goals/`); load more as the work reaches other areas. At each call or finding, find the
line that covers it — its words and reason reach the case, and its yield does not hold — and follow
it, or hold the work under review to it, unless a person with authority over it chose the departure:
named the line or set it aside, or a record or delegation names it. A call a covering line settles
is decided, not asked. A decision record holds while its reasons do, and only its holder, or a
delegation from them, sets aside one a person holds.
A held record binds its reason and the trade-off it settled, not a specific it names only as one way
to meet them: a run may change that specific while the reason holds, naming the record and the
reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A
North Star line that would cut an option goes
to a person where one is present and is followed, its challenge raised, where none is. A goal saved
in a document written for the project's makers counts as confirmed unless marked unconfirmed; a
confirmed saved goal changes only on a person's yes to its exact text (or their yes to retiring the
whole page or feature), while an unconfirmed one is a guess, not a covering line, and outside a
review the next session with a person working on it asks whether to confirm or revise it. A line
that does not cover the case decides nothing. Outside a review, when a person waiting on your reply
asks for what a covering line rules out, or for something where no way of meeting it stays inside
one, ask them first whether the line has moved or this is an exception, showing the line as it would
read if it moved, unless they already said which; put any doubt about whether the line reaches the
case into that same question. With no such person and no departure chosen, follow the line and
report the conflict first: what was asked, the line, what was done instead, and the one change that
restores what was asked. A review reads the direction as it stood before the change under review,
and reviews any edit the change makes to it. Wherever calls or findings are reported, one that rests
on a line names its handle or quote, where it lives, and the specific choice it changed, citing only
lines read in this session. Where a `personal-<area>-principles` skill is available, or this run has
found this repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is
`private`, or a line in the user's context file names them — read *Personal and private direction*
in `setup-project`'s `PRIVATE_SURFACES.md` before using either. Any review or output
targeting a pull request (including the author's own) or another shared or public channel — PR
comments and descriptions, commits, shared Tickets, Slack, or status pages — enforces only
repository-committed direction and never cites personal principles, private per-repo surfaces, or
local home-directory paths in any form; state technical reasoning directly in plain prose instead.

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

**Taste on reversal.** When the user, present in the session, reverses a call an
earlier run made and states why, and the reason is a preference another user
could want the opposite of — not a behavior every session owes — offer a Taste
entry before the handoff: read `references/TASTE_ON_REVERSAL.md` then, and make the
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

- Follow the schema in `references/SCHEMA.md` exactly — it is what the executor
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
  `../setup-project/references/VERIFICATION_HARNESS.md` describes — or its own way, named there; a
  harness already on disk with no bullet counts as chosen, and an `ASM-*` suggests recording its
  bullet. The harness is the project's choice,
  never the run's. Building is the choice's; keeping sound is every run's: in any form, a check the
  work meets that is broken, drifting or not fit to trust (`../setup-project/references/VERIFICATION_HARNESS.md`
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
  (in `no-repo-writes` or `private` mode per `../setup-project/references/PRIVATE_SURFACES.md`, skip
  editing repository-committed records' `Enforced by` lines — update only private records in
  `private` mode, and report the check name for committed records).
- **Saved page or feature goals bind and persist.** For a new user-facing page or feature — screen
  or screenless — or a rework with no saved goal, once the person has confirmed what it is for (and
  it is not already saved verbatim in its one home), encode saving that exact confirmed goal text to
  its one lasting home (`*What a page or feature is for outlives the work*` above — attaching
  `covers:` and scenarios to any existing stub recipe rather than creating a second file, and never
  routing a page or feature goal into `NORTH_STAR.md`, `docs/adr/`, or a principles skill; in
  `no-repo-writes` or `private` mode per `../setup-project/references/PRIVATE_SURFACES.md`, skip
  repository goal writes, targeting `~/.manifest-dev/projects/<repo-key>/docs/goals/` in `private`
  mode only on local, non-shared work — never on shared or pull-request gates, and yielding
  silently to repository-committed goals and rules — and carrying the proposed goal in the digest
  in `no-repo-writes` mode) as a `hard`
  requirement citing the person's confirmation, and show that exact goal text and destination path
  in the digest's opening confirm-or-veto block so the person confirms or vetoes it before execution.
  With no person present to confirm, keep the goal as a `working` interpretation reported as
  unconfirmed rather than encoding a confirmed goal write. Whenever the work touches a page or
  feature with a confirmed saved goal, bind every touched line of that goal as a `hard` obligation
  citing its file (binding private `docs/goals/` only on local, non-shared work, never in shared or
  pull-request gates, where repository-committed direction governs), and never encode editing or
  removing a confirmed saved goal (or dropping an
  unconfirmed mark) unless the person explicitly confirmed the exact revised text or confirmed
  retiring the whole page or feature; on a rework or removal, surface what people or the goal lose
  in the digest's opening confirm-or-veto block, and on an addition note in Intent which part of the
  saved goal it serves (or that no saved goal exists). When an existing saved goal is marked
  unconfirmed, treat it as a guess (`working`, non-covering) and ask an attended person whether to
  confirm or revise it. Stay quiet on bug fixes, wording or spacing tweaks, refactors, disposable
  drafts, throwaway work, projectless sessions, and projects with nothing people use, and never
  backfill untouched pages or features.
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
- A rough aim stays a rough aim: settle what it means through the interview above, and invent no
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
- A criterion nothing can check is sharpened or dropped as
  `references/SCHEMA.md` → *Verdicts* states; the Outcome and current gates bind.

A gate body is a prompt the moment an evaluator follows it: write each as a concrete,
checkable claim with its threshold, one a reader could find false, never an aspiration that
reads well and checks nothing.

## Task files

Identify the task type and load the matching file(s) from `tasks/`. Their
**Quality Gates** supply the qualities to encode as `INV-G*`/`AC-*` and their **Defaults** as `PG-*`
before the interview, so the dialogue carries the encoding forward; a Default
whose violation would be unsafe or irreversible routes to a Global Invariant
instead. A rule the user has stated — in the session or in a context file — or a
convention the project states or documents overrides a conflicting Default: omit or adjust the
Default. Every Default of a loaded file ends up carried, adjusted or omitted — carrying one
changed in a `PG-*` is adjusting it. Each one a user or project rule overrides or adjusts, and
each one set aside or weakened where it would normally apply, is named in an `ASM-*` with why,
so a reader can tell a Default set aside on purpose from one lost; a Default clearly
inapplicable to this work is omitted without an entry. The context file's outcome rules —
naming, structure, architecture — also constrain the shape the Manifest specifies,
not only which Defaults it drops.

**Encoding loaded principles.** The principles skills *The project's direction* loads constrain the
Manifest's shape too and outrank a conflicting Default (`../setup-project/references/PRINCIPLES_SKILLS.md`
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

Taste entries stay weighed per call, as above. Per-repo for multi-repo manifests.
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

## What else loads

| Reference | Loads when |
|---|---|
| `references/SCHEMA.md` | writing or validating any gate — the executor parses it |
| `references/AMENDMENT.md` | a manifest path is in the arguments, so this run amends that Manifest: read it before changing anything |
| `references/TASTE_ON_REVERSAL.md` | the user, present in the session, reverses a call an earlier run made and states why (*Taste on reversal*, above): read it before making the offer |
| `references/BABYSIT_MODE.md` | `--babysit <pr-url>`, which synthesizes a lifecycle-only manifest from a pull request instead of a fresh interview |
| `references/MULTI_REPO.md` | the task spans repositories, so the manifest declares `Repos:` in Intent |

## Finishing

Every new Manifest and every amendment gets one review in a fresh context before
the digest, attended or unattended. The context that wrote the gates reads them
as it meant them, which is how an invented number, a dropped point, two gates
that cannot both hold, or a note an amendment left behind survive the reread
above. Hand a fresh context the paths of `references/REVIEW.md` — its brief —
this file, `references/SCHEMA.md`, the task files this session loaded, the
project context file, any principles skills this session loaded, any saved page or feature goals
this session found, and any loaded memory file
holding Taste entries, and the
Manifest; the session record — the path of the figure-out log when one exists,
and of the transcript where the host keeps one the fresh context can read, else
the conversation itself, passed verbatim; and any model of the design built
earlier in the session or recorded in a figure-out log the recall above found,
so the review can extend it. For an amendment, also hand it `references/AMENDMENT.md`,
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
conflict with a principle or confirmed saved goal, as *The project's direction* above says; then the user's calls, as *The user's call*
above says; then what is theirs to confirm or veto, including the changes to their request when seeking approval as above, any saved page or feature goal text and path to write or revise, what a rework or removal takes away from people or the goal, and each answer about the outcome that is your guess. First the pain and the intended result for the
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
