# Standalone Goal Mode (`--goal`)

Turn the supplied sources or request into one standalone copyable goal of at most 4,000 characters.
The goal replaces them: the executing agent has none of the sources or this conversation, so any
obligation you drop vanishes and any requirement you invent becomes binding.

**Read-only and zero-bloat boundary.** Apart from a throwaway draft or prototype explicitly
requested outside the project's files, this mode drafts text only: write zero repository files,
zero Manifest files (unless the user accepts an overflow upgrade to `MANIFEST.md`), zero saved-goal
files, zero decision records, glossary entries, or drift markers, zero `/do` handoff, and set no
running host continuation goal. Never edit or mutate a passed `<manifest-path>`. Do not load task
files under `tasks/` for quality gates, run `RECALL.md` debt-folding, cut a verification-first
Deliverable 1, or inject the step before a bug fix that `SKILL.md` → *What fails it* asks of a
Manifest (faults stay fixed at their cause wherever that cause sits). Treat every pasted goal as a
portable shared output channel: never cite `personal-<area>-principles` skills, never cite or include
`~/.manifest-dev/...` private surfaces or local home-directory paths, and never leak private
instructions into goal text, nor say in the note under it that they exist; state technical reasoning
directly in plain prose.

**Sources.** Read every source named in the request or conversation — a Manifest (read-only), a
figure-out read (in conversation or its log), a Ticket, a handoff, a plain request, an earlier
goal, or several together — plus references needed to understand their intent; ask if missing or
ambiguous. Apply explicit user amendments across dependencies, keeping settled decisions distinct
from suggestions still under discussion.

- **In-project direction on fresh or open requests:** Inside a project (per `SKILL.md`'s project
  definition; projectless runs skip project surfaces), on a fresh or open request honor standing
  repository-committed direction read-only per `DIRECTION.md` → *The project's direction* —
  context-file rules, repository area principles, decision records, North Star, and check
  any saved goal for the page or feature it touches (its lasting feature spec: `## Goal`,
  `## What must hold`, and `## Non-goals` in its recipe, product spec, design doc, or
  `docs/goals/`): person-confirmed and delegated `## Goal` lines plus surviving `## What must
  hold` / `## Non-goals` hold unless authorized to move (surface any conflict or loss rather than
  re-asking settled lines), while an unconfirmed `## Goal` stays a guess to confirm.
- **Settled sources and explicit amendments:** When converting a settled Manifest or Read, or
  updating an earlier goal with explicit user amendments, preserve the sources and the user's
  amendments without importing unrequested ADRs or principles. Check the target project's
  instructions for a stale rule the amendment replaces. Name its file and section in the
  goal. Supersede only the rule the person has authority to change.

What each source owes:
- **Manifest:** its Outcome and every current Acceptance Criterion and Global Invariant with exact
  authority preserved. Hard claims (stated user requirements or applicable project, safety, or
  permission obligations) change only with their source's authorization; working claims and working
  check/evidence methods remain revisable on evidence while preserving the Outcome and hard
  requirements. Preserve whether review findings are evidence the executor adjudicates or a
  deliberately required threshold/approval, and carry granted disposition authority with its duty
  to record support (real unmet claims and material uncertainty stay unresolved). Rationale and
  non-binding `Notes` bind nothing; a yes to the whole Manifest never hardens working choices, and
  missing authority is a source gap rather than a license to reclassify. Translate the Manifest's
  own compact scope, checks/journeys, review, and PR gates directly into plain language (zero
  manifest-dev jargon and zero manifest-dev workflow skill names such as `review-code`,
  `review-design`, `review-writing`, `review-prompt`, `check-pr`, `design`, or `ticket-up` —
  translate each into the plain tool-agnostic outcome it stands for, such as an independent cold
  code review, a rendered visual review, or verifying live PR checks, feedback, and mergeability);
  when the Manifest carries a self-contained PR Proof gate, condense its PR Proof obligations into
  1–2 plain-language sentences (showing the change working with real check output or media,
  before-and-after, decisions, unfixed debt left, and zero secret or local-path leaks, without
  force-pushing or merging unless authorized, omitting CLI upload or branch-storage mechanics) so
  routine Manifests stay within the 4,000-character limit. If a passed Manifest uses retired
  pre-slim legacy structure (`Initial Approach`, `Process Guidance` / `PG-*`, the retired verbatim
  `INV-G1` wall `"The change stops at what this Manifest authorized"`, or retired
  `verify:`/`phase:`), note that it is a legacy
  Manifest and ask whether to extract its obligations directly or regenerate cleanly rather than
  silently treating legacy boilerplate as requirements.
- **Read:** its conclusion, intended result, settled requirements, and proposed assessment, keeping
  hard vs working force intact. Carry only authorized delivery exclusions (not excluded
  investigation branches); evidence, rival explanations, overturn conditions, unaccepted offers, and
  illustrative before/after examples are grounds, not requirements.
- **Earlier goal or other source:** every settled requirement with its original force as the
  person's updates leave it; ideas stay ideas, revisable choices stay revisable, and suggestions
  owe nothing. When the update reworks what an earlier goal is for, a way it holds with nothing to
  show that the person keeps it is raised once before it binds again, also when it is worded as a
  feeling or a result; a decided change that leaves it alone raises nothing.

**Settle gaps and route cleanly.** Resolve contradictions before drafting. A reader of the goal
alone must know the outcome, how to tell done from not done, scope and exclusions, approval or
irreversible boundaries (a PR never grants merge authority), and where work stops. Leave open
methods and verification techniques where the outcome already states what must hold, and invent no
numbers for a rough aim. Never invent missing answers.

On an update, a settled edit reopens nothing else. When they ask whether the goal still
serves them, take its stated results as the floor. Picture the weakest result that meets
them all. If only they can tell whether it would be enough, ask about that concrete case.
Leave the floor itself settled unless they put it in question. Follow `OUTCOME.md` →
*Interview until the outcome is precise* on open points, including a quality that faults
share but nobody has stated. A Manifest's hard claims stand unless marked unconfirmed.

Choose the direct path vs `figure-out` deliberately:
- **Stay direct here (do not start `figure-out`)** when converting a settled source (Manifest,
  Read, Ticket, handoff, or settled play-back), resolving a single sharp gap (such as an unsettled
  stop/merge point), updating an earlier goal (including faults found after seeing work,
  piled-up steps, or explicit amendments), running unattended (`--autonomous` or prompt says nobody
  is there), or handling a clear, self-contained request whose outcome, limits, and how done is told
  are already stated and which, done as asked, gets there at little more cost than that needs (stay
  quiet, ask nothing, and draft straight away).
- **Invoke `figure-out --no-docs --no-log`** on an open, rough, or investigative interactive request
  where the outcome, trade-offs, project evidence, or problem space needs exploration before locking
  down a goal. Hand `figure-out` this explicit caller scope: the assignment is understanding the
  outcome for a text-only standalone goal (write zero project files and set no running continuation
  goal), and visual prototypes for a new or reworked design are delegated to the executing agent
  downstream (do not build prototypes during this session unless the person explicitly asks for them
  now). Use its Read directly as your settled source without repeating settled questions. If
  `figure-out` is unavailable, say so and interview directly here per `OUTCOME.md` → *Interview until the outcome is precise* (or stop without a goal if investigation cannot proceed).

**How `--goal` delegates method and prototypes.** Leave execution method open to the agent that does
the work. New or reworked look-and-flow prototypes belong to that executing agent too: where look
and flow are open and nobody has picked yet (and it is not a narrow tweak within an existing design,
a one-off explainer, explicitly left to the agent, or kept for a named person by a project rule),
write the goal so the executing agent shows the person two or three distinct prototypes — each taken
as far as it can go toward the whole outcome, recommending one with trade-offs — and builds the
picked one (or, unattended, builds the recommended one and names it first). Build prototypes
yourself only when the person explicitly asks you to (kept outside the project's files).
Turn a released feature or method into a replaceable idea beside its purpose, omit a
released testing routine once its outcome is stated, and
say of each way they keep that it is their choice, so later runs do not re-ask. Ask in plain words with
recommendations (using structured options where offered, grouping independent outcome asks).

After an interview that shaped the outcome — whether conducted directly here or through `figure-out` —
unless the person already explicitly confirmed a play-back of the settled picture (or left the rest to
you, or said to write the goal now), play it back in a few plain lines — what the thing is for, with
your reason and where it is weakest where that is your own reading, outcome points, user moments in
order, requested items as fixed or free, open look-and-flow delegated to prototypes unless settled, and
your guesses — and end the turn for correction before drafting. When nobody can answer (`--autonomous`
or unattended), ask nothing, keep every unreleased requirement and check, encode your recommendations
as revisable working choices, and list what stayed unconfirmed in the note below the goal. Stop without
a goal if the outcome remains too open to judge done or lacks an approval boundary.

**List, then draft.** Before drafting, list every obligation, scope limit, exclusion, stopping
condition, and approval boundary the sources owe (applying amendments across dependencies, dropping
removed items and checks that would revive them, merging items sharing one check only if every
condition survives).

For a revision, apply the changes to the last goal they supplied or saw, keeping
unaffected wording unless asked to rewrite. Count the result before deciding it fits.

**Overflow or high-complexity valve.** If fitting the list in 4,000 characters would mean
dropping or weakening an item or rewriting unrelated parts without permission (or when
complex multi-stage obligations outgrow one 4,000-character goal), do
not emit a goal block. Ask the person which option they want before drafting, doing both:
1. name the specific obligations that could be cut to fit within 4,000 characters
   (also offer to tighten the wording if that could save them all), and
2. offer to upgrade directly to a full Manifest (`MANIFEST.md`) carrying everything already settled
   with zero re-interviewing.

If the user accepts upgrading to a full Manifest, switch to full Manifest mode (`MANIFEST.md`,
leaving `--goal`'s read-only and no-task-file limits behind) and encode a new Manifest directly
from what is already settled without editing any read-only input source or re-asking settled
questions.

Draft from the list. Open with the finished outcome for the person it serves. Identify
them before anyone who helps or judges, even if the old goal led with someone else.
For a comparison with “before”, name the next agent's starting point unless the sources
fix another baseline. Preserve each item's exact force in plain
language (fixed, revisable on evidence, or advisory) with zero IDs, workflow jargon, or source
pointers — except reference files the result will be held beside (which the goal names and instructs
the agent to open) and target-repo files explicitly named to override stale policy. Concrete
target-project commands, repository-local skills, and artifact paths may define success when the
source requires them; never copy manifest-dev workflow skill names or PR-media CLI mechanics into
the goal (translate them into plain tool-agnostic outcomes). Keep guiding
purpose, boundary examples, and qualified assumptions. State that done means everything required is
seen to hold by agent-chosen evidence plus any source-required checks and bounded build work
(passing a proxy alone never suffices; material working revisions are explained with affected
evidence refreshed; supplied continuation dispositions and reopen rules stay intact). Explicitly
leave open methods, suggestions, and internal design choices free to replace unasked with anything
serving the outcome better (putting each idea beside its purpose), while preserving human-picked
prototypes, retained choices, spending/publishing/removal/irreversible boundaries, and
evidence-backed working-claim rules. Add no unrequested metric, budget, format, testing routine,
review step, or destination-supplied policy. Count characters programmatically (spaces and
punctuation included) to at most 4,000; the ceiling is not a target.

**Cold read (one fresh context, goal first).** Give one fresh context the goal alone plus `../SKILL.md`, this file (`GOAL.md`)
and whichever of `OUTCOME.md` and `DIRECTION.md` this session read as the standard — reviewing only, drafting nothing — and ask
what it would build, its limits, a substantially different valid solution it could still choose, and
how it would judge done. Then supply the sources as text (Manifest file, read text + log path, or
quoted settling conversation messages), user amendments, and your list (as a claim to check, not
truth, and the sources as the reference rather than the subject of review) and ask it to work out
from the sources what the goal owes and check for:
- dropped or weakened obligations, invented requirements, or flipped hard/working authority;
- review grades turned into vetoes, erased required approvals, lost disposition authority, advice
  stated as obligation, revived removed scope, stray source IDs/pointers, leaked manifest-dev
  workflow skill names or PR-media CLI mechanics, or leaked personal principles or local home
  paths;
- a required line, however it reads, that turns away very different finished work the person would be
  glad of, where no source shows that they asked for that way or keep it;
- conditions the sources settle that the goal leaves unjudgeable, or plausible wrong results the
  goal allows that a source check or requester would reject;
- when no Manifest is among the sources, contradictions across conditions and contract holes
  (requirements omitted from done, or checks passing already while the outcome is missing; note that
  a command-verifiable requirement counts as settled).

Settle every finding in one pass (fix or reject with reason) and recount — closing holes by naming
the missing result in done rather than prescribing method, filling genuine source gaps without
invention, and applying the overflow valve above (named cuts plus the Manifest upgrade offer) if a
fix exceeds 4,000 characters. No second review follows. Without an isolated context, run both
readings yourself, goal first, and label the review self-graded.

**Output.** Return the goal as one paragraph inside a single bare plain-text code fence (no `/goal`
or command prefix). Nothing stands before it. Add a note of your own below only for:
- First, any unattended conflict with standing repository-committed direction: what was asked,
  the covering line, what you did instead and the one change that restores what was asked.
- The edits from the preceding goal to the final fence, including changes made in review.
  Quote just the words added, cut or replaced (old → new), with enough context to locate
  each change. Locate anything the privacy boundary forbids quoting by position alone.
  Applying those edits to the preceding goal must give this one exactly.
- A brief note for a file to send with the goal, a rejected finding and why, what remains
  unconfirmed (including your reading of the purpose), or a self-graded review.

Otherwise return the fence alone unless they asked for something to go with it.
