# ADR: Every skill that decides or judges brings the project's direction to bear, and a line that covers a call settles it

## Status
Accepted; amended by 20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32: tightens the shared `*The project's direction*` citation sentence so reported calls or findings resting on a line name its handle or quote, where it lives, and the specific choice it changed, citing only lines read in the session; amended by 20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos: extends the shared block with per-area fallback to `personal-<area>-principles` (and optional private per-repo surfaces) on local non-shared work and reviews, silent yield to repository-committed direction, and strict exclusion of personal principles, private surfaces, and local home-directory paths from pull requests (including the author's own) and shared outputs; amended by 20261211-a-held-record-binds-its-reason-not-the-specifics-it-names-as-means: the shared block carries the clause that a held record binds its reason and the trade-off it settled, not a specific it names only as a means; amended by 20261211-personal-and-private-direction-loads-only-where-that-setup-exists: the per-area fallback to `personal-<area>-principles`, the rule for reading private per-repo surfaces, and their silent yield move from the shared block to `setup-project`'s `PRIVATE_SURFACES.md` → *Personal and private direction*, loaded by a trigger in the block on facts a run already has (a personal skill available, or private surfaces it has found); the output-channel sentence, which excludes personal principles, private surfaces and local home-directory paths from shared outputs, stays in the block; amended by 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40: `figure-out` tests substantive proposals, decisions, plans, and Reads where principles bear through a bounded cold critique, `define` binds task-bearing principles directly on owning gates and checks Manifest shape and touched-area gate coverage inside its cold `REVIEW.md` pass, and non-code reviewers carry explicit principles-binding outcomes and touched-lines reporting; amended by 20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes: extends the shared `*The project's direction*` block to include confirmed saved page and feature goals (in their recipe, product spec, design doc or `docs/goals/`), confirmed unless marked unconfirmed and editable only on a person's explicit yes; amended by 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals: splits the single verbatim omnibus block into three role-scoped standalone blocks (`DIRECTION_DECIDE`, `DIRECTION_REVIEW`, `DIRECTION_TERMINAL_OR_HELPER`) while preserving the user's ruling across deciding, reviewing, and terminal skills and keeps the output-channel privacy rail inline in every carrier; amended by 20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51: widens saved feature specs in all three role-scoped direction blocks (`DIRECTION_DECIDE`, `DIRECTION_REVIEW`, `DIRECTION_TERMINAL_OR_HELPER`) with optional `## What must hold` / `## Non-goals` and three-state `## Goal` authority (person-confirmed default editable/ratifiable unmarked only on explicit yes, `Agent-set (delegated: <source>)` under explicit trusted delegation, or `Unconfirmed` guess); amended by 20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role: compresses the three role-scoped standalone direction blocks (`DIRECTION_DECIDE`, `DIRECTION_REVIEW`, `DIRECTION_TERMINAL_OR_HELPER`) by 2,476 words across 21 skills while keeping all three-state `## Goal`, `## What must hold`, and output-channel privacy invariants inline and standalone, and moves AFK wrapper `babysit-pr` to `DIRECTION_TERMINAL_OR_HELPER`

## Area
Project context

## Decided by
The user, for the rule: every shipped skill that makes a call on the work or reports findings about it — figure-out, define, do and the chain `auto` runs, `done`, the reviewers and the audits — looks up the project's principles skills, decision records and North Star unprompted and brings them to bear; figure-out's loading of principles skills moves out of its optional probes; the shared per-call check consults the project's direction; and the pointer and description templates name deciding, shipped as surfaces v30 with an upgrade path, all in one pull request. The user also ruled, when the run raised it, the narrowing of 20261109-an-unattended-run-keeps-to-a-principle-over-a-conflicting-request: a request that can be met inside a principle is built inside it rather than asked about. The user further asked, in the same pull request, that the surfaces setup-project installs help agents that do not use manifest-dev hold to the project's direction, measured with drives of such an agent — a goal the North Star's *Each piece stands alone* and 20261109-shared-additions-help-colleagues-who-do-not-use-manifest-dev already rule. An agent in an unattended run, with no review, for the rest: one shared block carried word for word by every such skill, the principles-skill paragraph for a line asked against, which skills are exempt and why, the order of the per-call check, a review reading the direction as it stood before the change, and the wording of the skills, tests and recipes.

## Context
A person talking a design through with figure-out in a project whose principles skill already
settled the question had to tell it to consider the principles before it did. No skill was required to bring the project's direction to bear: each
decided alone. figure-out loaded a principles skill in its *Probes* section, beside optional task
files whose content it was told to "fold in what's load-bearing and ignore the rest", with no
timing. The shared per-call check (the user's-call block in figure-out, define, do, done,
escalate and run-ticket) consulted only Taste entries, so its report slot read "the entry followed,
or that no entry applied" even where a principle had decided the call. The pointer lines that tell
a session when to load a principles skill listed planning, designing, building and reviewing, but
never deciding. Where a skill did load a principle, the text framed it as a conflict to ask about,
so one run asked the person whether a principle still held on a request the principle could be met
inside. Reviewers each had their own partial lookup: review-code through its context-file pointer,
review-pr through its judgment pass, audit-ux by named skills, and others none.

Behavior drives on clean sessions of the skills before this change passed every principle scenario
written for it (8 of 8), so the failure was not reproduced in those scenarios. It was seen once, in a
drive run inside a session whose own context file told the subject to load principles skills, which
confounds it. The decision rests on the structural gaps above and on the owner's report of the
failure in use.

An agent with no manifest-dev, in a project whose surfaces were rendered from setup-project's
templates as main emits them, passed five of six drive scenarios: it loaded the principles skill
for an area the request did not name, cited the principle, record or North Star line that settled
a call, and let no line decide a call it did not cover. It failed one: steered against a design
principle, it argued for the line but neither asked whether the principle had moved or this was
an exception nor showed the line as it would read if it moved.

## Decision
Every shipped skill that makes a call on the work or reports findings about it carries one block,
*The project's direction*, word for word: what the project's people have set down — its context
file's rules, the principles skills that file points to, its decision records and its North Star
— outranks the skill's general standards. Before its first call or finding the skill loads the
principles skill for each area the work touches, whatever the pointer line says about when, and
finds the decision records that bear on the work, loading more as the work reaches other areas. A
line covers a case when its words and reason reach it and its yield does not hold; a covering rule,
principle or record settles the call — decided, not asked — unless a person with authority chose
the departure. A decision record holds while its reasons do, and only its holder, or a delegation
from them, sets aside one a person holds; a North Star line that covers the case goes to a person where one is present and is followed, with its challenge raised, where none
is. What was asked conflicts with a line only where no way of meeting it stays inside that line,
and a request that names what the line rules out is not met by a substitute. Outside a review, a
person waiting on the reply is asked first whether the line has moved or this is an exception,
shown the line as it would read if it moved, even where they chose the departure unless they said
which, so the line is rewritten or the exception named; a doubt about whether the line reaches the
case goes into that question. A run that does not wait for answers, such as `do`, takes a
steering message that names the line as a departure chosen. A drive showed the
ask buried mid-paragraph did not fire, so the block states it as a direct instruction. A
review reads the direction as it stood before the change under review and reviews any edit the
change makes to it, so a change cannot relax the rule it is judged by. Wherever calls or findings
are reported, one that rests on a line names it, quoted, with where it lives.

The shared per-call check follows an applicable delegation first, then the line of the project's
direction that covers the call, then Taste entries, and reports what decided each call — the line or
entry followed, or that none applied. figure-out reads the direction in its loading layer once the
investigation concerns a project, before its next reply, and each further area's principles skill
as the talk reaches it, whatever the flags. The partial lookups in define, review-code and review-pr
fold into the block, keeping only what is specific to each; audit-ux's grounding names the
principles skills the context file points to rather than two by name, and figure-out's block
covers its findings. Two precedence clauses stay beside the block, since each says what the
block does not: review-writing's *Precedence* names the style sheet and `AUTHOR_VOICE.md` as
style sources and keeps a critical finding reported against a rule that governs, and
review-design's clause on a rule that governs keeps reporting a finding on the rule itself where
the rendered evidence shows it harming the audience.

Skills that make no call of their own are exempt, each named with its reason: wrappers whose calls
are made by a skill that carries the block (auto, hillclimb, create-principles-skill,
figure-out-team, and the audits that run as a figure-out read), the installer of the surfaces the
block reads, the pull-request lifecycle check, which reports lifecycle state and holds the work
to no standard a project sets, while babysit-pr and review-pr, which carry the block, do, and skills that explain or relay without judging work.

Surfaces v30 adds deciding to the moments the pointer-line and description templates name, and
the working-practice line reads "before deciding on or changing anything"; a v29 project takes it
through `upgrades/v29-to-current.md`. v30 also gives each principles skill, after its lines, the
rule for a line asked against: ask first whether the principle has moved or this is an exception,
showing the line as it would read if it moved, unless the person already said which, and change
it only on their yes; with nobody to ask, keep to the line and report the conflict first. It lives
in the skill, which an agent without manifest-dev reads when it does that area's work, the only
time it needs the rule. The rest of the block's rule such an agent already followed on main's
surfaces, so nothing more goes into the always-loaded context file.

## Alternatives Considered
- **Strengthen figure-out's own paragraph only**: move it and add timing, leaving other skills as
  they were — rejected: the owner reported principles missed at design time too, and every other
  skill that decides or judges had the same gap.
- **A per-skill sentence in each skill's own words**: rejected: copies in different words drift,
  which is why the user's-call block is shared and locked; one block lets one test hold every copy.
- **Treat the North Star like a principle**: rejected: the project's conventions say a North Star
  informs and never binds, and that a covering line goes to a person, which the block keeps.
- **Keep the conflict ask as it was**: rejected: it fired on requests that could be met inside the
  principle, handing back to the person a call the principle had settled.

## Consequences

### Positive
- A covering principle, rule or record settles a call in every skill that decides or judges,
  without the person having to remind it, and the report names the line.
- A new skill cannot ship deciding or judging without the block: the registry test fails until it
  carries the block or is listed exempt with a reason.
- A review cannot be argued past by a change that edits the rule it is judged by.
- A colleague's agent that does not use manifest-dev asks before departing from a principle and
  shows the line as it would read if it moved, from the project's own files.

### Negative
- Every carrier's always-loaded body grows by one paragraph, read on every run, including runs in
  projects with no direction set down.
- Helpers that receive principles from their caller (review-pr's) may load them again.
- Every principles skill grows by one paragraph, read whenever its area's work loads it.
- The drives that exercised this change could not show the original failure on clean sessions, so
  its effect on that failure is unmeasured.

## Enforced by
partly — `tests/test_shared_blocks.py`: `test_every_skill_carries_the_direction_or_says_why_not`
fails when a skill a marketplace plugin ships neither carries its role-scoped direction block
(`DIRECTION_DECIDE`, `DIRECTION_REVIEW`, or `DIRECTION_TERMINAL_OR_HELPER`) word for word nor is
listed in `NO_DIRECTION_BLOCK`, when an exempt skill carries one, or when an exemption names no
shipped skill; `test_block_is_verbatim_in_each_file` and `test_block_lives_only_in_declared_files`
fail when a carrier alters its block or another file states it;
`test_the_users_call_rides_with_the_direction` fails when a skill carries the per-call check, which
defers to the block, without a direction block; `[users-call]` pins the per-call check's order and
report slot; `tests/test_anti_prescription.py` keeps interactive ask-and-wait clauses out of
terminal and helper skills.
Whether a run follows the block stays judgment, checked by the drive scenarios in
`verification/recipes/figure-out.md`, `define.md`, `design.md` and `review-code.md`, and, for an
agent without manifest-dev, by the plain-agent scenarios in `setup-project.md`.

## Source
- Session: a figure-out investigation and a define/do run on why principles were not consulted unprompted, 2026-12-06.
- Amends 20261012-taste-is-checked-per-call-and-captured-from-explained-reversals: the per-call check consults the project's direction before Taste, and reports the line or entry followed.
- Amends 20261109-area-principles-live-in-project-skills: every skill that decides or judges loads the principles skills for the areas the work touches, whatever the pointer line says about when, and a shipped file may carry the shared block in place of pointing to the method.
- Narrows 20261109-an-unattended-run-keeps-to-a-principle-over-a-conflicting-request: what was asked conflicts with a principle only where no way of meeting it stays inside the line.
- Extends 20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure: every reviewer, not only review-code, holds the work to the project's direction as it stood before the change; audits do so through figure-out's read.
- Related: 20261109-shared-additions-help-colleagues-who-do-not-use-manifest-dev, 20261026-north-star-lines-and-strategy-records-get-a-fit-check, 20261026-decision-records-give-grounds-not-a-veto
