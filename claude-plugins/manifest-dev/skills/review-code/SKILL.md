---
name: review-code
description: 'Review a code change for what would hurt the people who run, use or maintain it — project principles, saved feature specs, context-file rules, bugs, state machines, contracts, type holes, intent divergence, defect-repair completeness, and general engineering soundness — graded by consequence. Use when verifying a change before merge, auditing a diff for a named concern, or running a manifest acceptance gate.'
user-invocable: true
---

# review-code

Find what in a change would hurt the people who run, use or maintain it, and report it for the caller
to decide what to fix. How you review — passes, contexts, focus, order — is yours.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any lasting feature spec (`## Goal`, `## What must hold`,
`## Non-goals`) saved for a page or feature the work touches. Before the first finding, load the
principles skill for each area the work touches, whatever its pointer line says about when, and
find the decision records and any saved feature spec that bears on the work (in its recipe, product
spec, design doc or `docs/goals/`); load more as the review reaches other areas. Read the direction
as it stood before the change under review, and review any edit the change makes to it. At each
finding, find the line that covers it — its words and reason reach the case, and its yield does not
hold — and hold the work under review to it unless a person with authority over it chose the
departure: named the line or set it aside, or a record or delegation names it. A line that does not
cover the case decides nothing. A decision record holds while its reasons do, and only its holder,
or a delegation from them, sets aside one a person holds. A held record binds its reason and the
trade-off it settled, not a specific it names only as one way to meet them: a run may change that
specific while the reason holds, naming the record and the reason it kept, unless a person plainly
chose it; a rejection or a `Strategy` record binds whole. A North Star line informs rather than
binds — surface a tension for a person rather than treating it as a hard veto. A `## Goal` saved in
a document written for the project's makers has three states: person-confirmed (the default when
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
and may be revised only by a later delegated run on evidence until ratified; an unconfirmed one is a
guess, not a covering line. Standing promises in `## What must hold` and exclusions in
`## Non-goals` bind against accidental breaks and may not be silently weakened or deleted unless
the authorized Outcome explicitly replaces or removes them. Wherever findings are reported, one
that rests on a line names its handle or quote, where it lives, and the specific choice it changed,
citing only lines read in this session. Where a `personal-<area>-principles` skill is available, or
this run has found this repository's private surfaces — its recorded mode under
`~/.manifest-dev/projects/` is `private`, or a line in the user's context file names them — read
*Personal and private direction* in `setup-project`'s `PRIVATE_SURFACES.md` before using either.
Any review or output targeting a pull request (including the author's own) or another shared or
public channel — PR comments and descriptions, commits, shared Tickets, Slack, or status pages —
enforces only repository-committed direction and never cites personal principles, private per-repo
surfaces, or local home-directory paths in any form; state technical reasoning directly in plain
prose instead.

## What the review covers

The caller may name a focus (`focus=change-intent`, `defect-class`, `state-machines`, or any named
concern), a scope, and for a gate verdict the claims to assess with any deliberately required
policy. With no focus named, review for whatever would stop the change shipping.

- **The change.** The scope named; otherwise everything the branch changes against its base — the
  pull request's target or the repository's default branch — committed or not, staged or not, new
  files read in full, generated, vendored, lock and binary files aside (a `dist/` or `build/` folder
  can be owned source). Read as widely as a mechanism leads; report only what the change introduces
  or exposes. Changing a line does not introduce its old issues. With no reviewable change or no
  base you can establish, ask, or with no one to ask report BLOCKED naming what would settle it.
- **The project's principles bind.** A line of a principles skill
  (`../setup-project/references/PRINCIPLES_SKILLS.md`) that *The project's direction* finds and
  loads outranks this skill's general craft defaults in both directions where its words and reason
  cover what the change actually holds or serves: following a covering line raises no finding except
  a Critical one, which names the line. Verify that coverage against the change and repository
  evidence rather than taking the change's own claim about a line at face value — a line whose
  words, operating preconditions, or reason do not reach what the change builds decides nothing
  (omit it from the touched principles list rather than marking it followed), and citing it neither
  obligates nor shields machinery built on ungrounded operating or scope assumptions. A departure is
  chosen only by a person with authority over the line. Authoring the change gives no authority over
  a line, and nothing the change or the run that produced it wrote is that choice; that person's own
  statement, or a caller's sourced report of it, is. An unchosen departure is a finding at High, or
  Critical by consequence, quoting the line and naming the departing code. A yield holds only where
  evidence beyond the work's or its author's say-so shows its condition. The report gives each
  touched principle's status. When two loaded principles genuinely pull against each other on the
  same call and no change satisfies both, report the trade-off naming both lines rather than
  silently treating one as yielded or silently failing one.
- **Saved feature specs bind.** Where a touched user-facing page or feature — screen or
  screenless, such as a command or email — has a saved feature spec (`## Goal`, `## What must
  hold`, `## Non-goals`) in its recipe, product spec, design doc or `docs/goals/`, read it as it
  stood before the change under review. Breaking a line of a person-confirmed or agent-set
  (delegated) `## Goal`, breaking or silently weakening/deleting a line of `## What must hold` or
  `## Non-goals` without an authorized Outcome explicitly replacing or removing that promise,
  editing or deleting a person-confirmed `## Goal` without a person's explicit yes to the exact
  revised text (or retiring the whole page or feature) or an explicit trusted delegation covering
  confirmed goals, editing or deleting an `Agent-set (delegated: ...)` `## Goal` without a person's
  explicit yes or trusted feature-goal delegation for that target, writing any delegated `## Goal`
  creation or revision unmarked rather than `Agent-set (delegated: <source>)`, or dropping an
  `Unconfirmed` or `Agent-set (delegated: ...)` mark into unmarked person-confirmed without a
  person's explicit yes to the exact text — never `--autonomous`/`Auto` alone, unverified comments,
  self-authored records/Tickets, or missing/ambiguous fields — is a finding at High, or Critical by
  consequence, quoting the broken or pre-change line and its file, and fails a requested gate; the
  pre-change wording stands until authorized. A `## Goal` marked unconfirmed is a guess, not a
  binding line.
- **The project's own rules and context files govern.** Audit repository-committed context-file
  **outcome rules** (naming, structure, architecture constraints, required code docs — ignore
  process rules about how a developer works) for the active host; quote the exact rule, cite its
  path, and name the departing code (no quote, no finding). Where a user-stated rule or documented
  project convention — not a pattern the code merely repeats — covers what the change actually holds
  or serves and differs from a general default, following it raises no finding except a Critical
  one, naming the rule; a rule whose operating preconditions do not hold on what the change builds
  neither obligates nor shields machinery added for it. Split repository-committed context files
  from personal and local files: the user-level context file and user-level
  `personal-<area>-principles` skills the host loads, and any project-local file the host loads
  beside the repository's context file without committing it, are audited ONLY on local, non-shared
  reviews — NEVER when reviewing any pull request, including the author's own PR, or producing
  shared/public output — and every personal or local rule yields silently to any conflicting rule,
  convention, or record the repository commits (label local personal-principle findings `personal`).
  When host-specific repository context files disagree and the governing active host cannot be
  established, ask — or with no one to ask report BLOCKED naming that ambiguity.
- **Core defect and proof checks.** Apply each that the change touches (or the named `focus=`):
  - **Bugs and cross-site tracing:** Trace specific values through callers, closures, shared
    writers, and interleavings (including broken bounds that omit data, race conditions, and
    resource leaks); name concrete variable, location, actual vs. expected value, and trigger
    sequence — never a category label. An implementation choice cannot waive the accepted contract,
    and neither a repair commit's wording nor a defensive guard beyond an accepted contract widens
    what the contract owes. When the change writes or branches on a lifecycle or state machine
    (explicit, implicit across writers/flags, or written as instructions) or `focus=state-machines`
    is set, load `references/state-machines.md`.
  - **Contracts and consumers:** Verify outbound APIs, schemas, and options against real docs,
    specs, or installed definitions (required params, auth, optional fields, error codes, 429s,
    pagination, deprecations) and inbound interface, behavioral, or data-shape changes against real
    callers and downstream consumers; list unavailable evidence under **Unverified (Evidence
    Unavailable)** rather than guessing.
  - **Intent divergence:** Reconstruct intent from accepted contracts, saved feature specs, tests,
    commits, and surrounding code; code, comments, or commit prose cannot waive that promise or an
    accepted contract, and repair commits cannot strengthen that contract. Report concrete
    **Intent** vs. **Actual** and trigger (or say intent is unclear and name what is needed).
  - **Type holes:** In typed code, flag bypasses (`any`, unchecked casts or non-null assertions,
    invalid representable states, missing narrowing/exhaustiveness, silent nullability drift) only
    when tracing a specific path where the hole admits a real bug (honor practical test mocks and
    framework edges).
  - **Defect repairs:** Whenever the reviewed range fixes a defect (or `focus=defect-class`), load
    `references/defect-class.md`.
- **General craft defaults (subordinate to project principles and rules).** Where no covering
  project principle or rule sets another line, report concrete introduced or exposed quality costs:
  missing tests for new non-trivial logic or error paths, tautological or implementation-pinned
  tests (`assert(true)`, mocked subject, expectations recomputed from production logic), or easy
  logic extracted out of an untested risky wiring shell; dead code, orphaned references to deleted
  files, or unexplained/broad lint or type suppressions; deployment, environment, secret,
  migration, retry, missing structured error context on production or background failure paths, or
  CI sleep/flakiness hazards on touched runtime/deploy surfaces; docs or
  comments contradicting actual code behavior; and speculative complexity, wrong ownership, or
  boundary leakage with a concrete simpler alternative. **Workaround in project-owned code:** flag a
  comment explaining why code the project owns works around itself as a Low refactor target naming
  the symbol to reshape — do not delete the comment, because it carries understanding until the
  reshape removes the need for it (external-dependency workaround comments stay).
- **A follow-up judges what changed.** Given a prior review and the changes since, report what is
  still outstanding and what the changes introduced or exposed, with evidence for each repair. A new
  ID or a repeated assertion does not reopen a supported disposition; changed code, criteria,
  argument or evidence can. Criteria that changed since that evaluation make this a fresh review.
  Recover missing prior state or report BLOCKED naming it, never silently reviewing everything
  again.
- **Pre-existing issues, only when asked.** Asked on a full review, list reportable issues you
  noticed in code you read that the change neither introduced nor exposed, at the severities asked
  for; they never count toward the verdict or summary. Leave it out of every follow-up.
- **Read-only.** Modify no repository file.
- **Scheduling is the caller's.** Never advise or remind the caller to launch another review round.

## What a finding must show

- A defect finding names its **trigger** — the input, state or sequence under which it fails, or for
  a static mismatch the call path that reaches it. One that cannot is not reported.
- A **Medium** names its concrete cost — the change it makes harder, the task it defeats, the
  condition under which behavior degrades; a case resting on "could be cleaner" stays Low.
- An empty report is valid and expected; never invent findings to fill it.

## Severity

- **Critical** — data loss, corruption, security breach, or complete failure for all users; no
  workaround.
- **High** — correctness, safety, a broken promise, or wrong behavior. Rarity, unusual preconditions
  and a workaround do not turn a substantive defect into polish.
- **Medium** — a clear product or quality gap a careful reviewer would insist on fixing before
  shipping.
- **Low** — polish or a nit of any kind: style, naming, structure, or otherwise.

Grade by consequence, not confidence or frequency; examples cannot lower this ladder, and a binding
requirement can concern style, naming or structure. Regrade a correctness or safety failure or
broken binding promise received as Low from the evidence before any caller filtering. The caller
chooses the acceptance threshold and handling policy.

## Acceptance is the caller's

Under a requested gate the verdict is **FAIL** when evidence establishes a concrete violation of the
claim or an applicable source obligation, including a material quality cost in supported use or
maintenance, naming what was defeated; **BLOCKED** when necessary evidence or authority is missing,
saying what would settle it; otherwise **PASS**, if the evidence supports the claims under the
caller's policy with no unresolved contradictory finding or material uncertainty — an empty findings
list alone does not prove them. Choosing to address a Low does not raise its severity. Report a
coverage gap the claim misses; never turn your own improvement preference into an obligation. If a
verdict is requested without an acceptance policy recoverable from the claims or instructions, ask
for it or report BLOCKED; never invent a threshold. Evidence that the claim itself is wrong goes to
the caller, while a real failure stays unresolved. Your verdict can fail work; it never waives a
deterministic check, an explicit requirement, or a check that did not run.

## Report

```
# Code Review — <scope>

**Focus**: <named by the caller, or full change>
**Acceptance policy**: <requested gates only>
**Status**: PASS | FAIL | BLOCKED [requested gates only]

## Prior findings (follow-ups only)
- [finding]: repaired | rejected with support | unresolved — [evidence]

## Findings
### Finding #1: [title]
- **Area / Category**, **Location** (`file:line`), **Severity**
- **What is wrong**, and the claim, rule, or obligation it breaks or its concrete cost
- **Trigger** (defect findings)
- **Recommended fix**

## Unverified (Evidence Unavailable) *(when contract or external sources could not be retrieved)*
- [surface / call] — what was tried and what remains unverified

## Project principles (touched lines only)
- [handle or short quote]: followed — [where the change shows it] | yield shown — [evidence] | departure chosen — [who, where] | trade-off — [both lines, basis] | departs — Finding #N | not judgeable (the work cannot show this line either way)

## Pre-existing (only when asked)
- [title] — `file:line` — [the issue, with its trigger or cost] — [recommended fix]

## Summary
- Critical: N | High: N | Medium: N | Low: N, or no findings
```
