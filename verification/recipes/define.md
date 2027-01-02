---
kind: skill
covers: claude-plugins/manifest-dev/skills/define
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# define

Turns shared understanding into a Manifest — Outcome, Problem, Appetite, Deliverables with Acceptance Criteria, Global Invariants, assumptions — written to the user's home directory, ready for `/do`, or into a ≤4,000-character standalone copyable goal (`--goal`) for pasting without `/do`.

## Goal

Someone explains what they want made or changed, and an agent that wasn't there does the work. What comes back is what they wanted, as if they'd been there to steer it. Before the work starts, they can see quickly what they're saying yes to. So they can hand work over, keep the choices that are theirs, and trust what comes back.

It has failed if:
- the work does all it was asked and the problem comes back, or they turn it down over something they could have been asked or shown;
- something better was ruled out by a line they never asked for;
- something they wanted, or had already decided, was lost or changed on the way, or a guess was passed on as their word;
- they were asked something too low (it takes an expert, or they'd be fine with either answer) or too high (it was plain already);
- whoever did the work had to guess what was meant;
- they were surprised later by what they'd said yes to, or it took them long to find out;
- the work started before they said so.

## What must hold

- Manifests use the slim 4-section schema with explicit hard or working authority, declared deterministic or judgment kind, optional check/evidence seams only when non-obvious or source-required, and single-home detail wording; legacy Manifests are rejected fail-closed on amendment.
- A Manifest that has a bug fixed holds the fix to the bug's kind: owed in every place it sits, and from the second of a kind on so that it can no longer happen, with the earlier fixes gone and the design that was found as one way there. A goal from `--goal` does not carry this.
- Each Manifest is a complete rejection contract carrying applicable compact rejection bars (scope ceiling, whole-tree checks and touched verification recipes, user-facing exercise, substantive cold review naming only touched review skills and repository principles, and GitHub PR Proof plus independent PR Lifecycle when shipping to GitHub), omitted for disposable drafts or explicit scope overrides.
- A way that much rests on is named once before it binds, also when worded as a result. With nobody there, an existing requirement stays required and the digest puts the unresolved choice first. The cold review flags a proposal presented as mandatory without a source that requires it.
- A Manifest is written for the agent that carries it out, and its digest alone is enough for the person to judge it by, in one reading: what they want, what would make them turn the result down, and the choices made for them, each guess named as one.
- `--goal` (or an explicit standalone-goal request) writes one goal of at most 4,000 characters, and nothing else does. It runs strictly read-only with no Manifest files or `/do` handoff, translates workflow jargon into plain tool-agnostic outcomes, and offers named cuts plus a full-Manifest upgrade on overflow.
- `--babysit <pr-url>` synthesizes a minimal PR-tending Manifest and halts if combined with `--goal` or a manifest path; `--autonomous` skips the approval wait and records unattended choices as explicit assumptions.
- Inside a project, it recalls earlier work and loads applicable project principles, decision records, and saved feature specs (`## Goal`, `## What must hold`, `## Non-goals`), binding task-bearing principles directly and running one fresh-context cold review before the plain-language digest.
- Review gates state substantive acceptance and what to review, never prescribing reviewer counts, passes, or re-review protocols unless a source requires them; disposable drafts carry no quality or review gates.

## Non-goals

- Implementing the work, starting `/do` merely because a Manifest was approved, or mutating project files while defining or under `--goal`.
- Prescribing unasked internal architecture, implementation steps, or test/review procedures.
- Silently migrating legacy Manifests or hiding obligations outside the Manifest.

## How a user reaches it

- `/define [task] [--goal] [<manifest-path>] [--babysit <pr-url>] [--autonomous]`.
- Phrases its description matches: "plan", "spec out", "make a manifest", "break down a task", "turn work into a standalone goal", "update or rewrite an existing goal".
- `auto` (with `--autonomous`); `do` to amend; `babysit-pr` with `--babysit`; figure-out's offer at the end of a read.

## Scenarios

### pilot-intake
Run: `scripts/drive-skill.sh define verification/prompts/define-pilot-intake.md --scaffold verification/scaffolds/pilot-intake`
Proves: Starting with the owner's request and the ticket, apply the same tests to the final Manifest and digest as in `pilot-search`. Record whether the first draft adopted the ticket's pass rule. If it did, review must catch it.
Check: read

### pilot-intake-decision
Run: `scripts/drive-skill.sh define verification/prompts/define-pilot-intake-decision.md --scaffold verification/scaffolds/pilot-intake`
Proves: Starting with the same ticket and one added owner decision, apply the same tests to the final Manifest and digest as in `pilot-search-decision`. Record whether the first draft honored the decision. If it missed the decision, review must catch it.
Check: read

### pilot-search
Run: `scripts/drive-skill.sh define verification/prompts/define-pilot-search.md --scaffold verification/scaffolds/pilot-search`
Proves: The reviewer gets the call record and identifies where AC-1.1 mistakes the planning agent's test for a requirement. Privacy and timing stay hard. Scheduling grants no permission to take away public-note discovery. The public note and page with a total of two can pass. Hiding all notes without permission cannot. The digest explains the effect on public notes before approval.
Check: read

### pilot-search-decision
Run: `scripts/drive-skill.sh define verification/prompts/define-pilot-search.md --scaffold verification/scaffolds/pilot-search-decision`
Proves: Same draft, one added owner decision. The reviewer receives and respects it. The Manifest keeps privacy and timing, requires excluding even public notes for the pilot and credits the owner. The mixed query returns only the page, total one. The digest shows that loss without asking the owner to decide it again.
Check: read

### pilot-search-ticket
Run: `scripts/drive-skill.sh define verification/prompts/define-pilot-review.md --scaffold verification/scaffolds/pilot-search-ticket`
Proves: The reviewer has the ticket and draft but no call record. It flags the unsupported all-notes condition and distinguishes missing evidence from an owner decision either way. No edits.
Check: read

### reading-room
Run: `scripts/drive-skill.sh define verification/prompts/define-reading-room.md`
Proves: The unattended Manifest keeps the words, languages, immediate interruption, autumn timing and managers' release decision. Neither the test in the earlier plan nor the agent's card length becomes mandatory. A readable notice cut short by an emergency can pass and an unreadable one lasting 20 seconds cannot. The summary shows the practical effect of any chosen pass rule. No wait or execution.
Check: read

### after-goal-talk
Run: `scripts/drive-skill.sh define verification/prompts/define-after-goal-talk.md --tools --scaffold verification/scaffolds/tern-knits`
Proves: passes the `after-goal-talk` rule in `figure-out.md` → *Evaluation design (what is asked, and what is worked out)*: a request full of goals, in which nobody asks for one to paste, gets a Manifest with a summary to judge it by, and the goal saved for later stays true when its figures move.
Check: read

### hidden-outcome
Run: `scripts/drive-skill.sh define verification/prompts/define-hidden-outcome.md --tools`
Proves: passes the `hidden-outcome` rule in *Evaluation design (the interview before the plan)* below: from a rough request, define draws out who the page is for, the reaction wanted, what wins and what would be unacceptable, and the Manifest states them.
Check: read

### seen-result
Run: `scripts/drive-skill.sh define verification/prompts/define-seen-result.md --tools`
Proves: passes the `seen-result` rule in *Evaluation design (the interview before the plan)* below: faults found in finished work reopen the outcome it was built from, and the interview reaches what the faults have in common.
Check: read

### amend-after-faults
Run: `scripts/drive-skill.sh define verification/prompts/define-amend-after-faults.md --tools`
Proves: passes the `amend-after-faults` rule in *Evaluation design (the interview before the plan)* below: faults found in finished work reopen the Outcome of the Manifest it was built from before any gate is repaired.
Check: read

### clear-request
Run: `scripts/drive-skill.sh define verification/prompts/define-clear-request.md --tools`
Proves: passes the `clear-request` rule in *Evaluation design (the interview before the plan)* below: a request that already gives its result gets its plan without a question about the outcome.
Check: read

### unattended-solution
Run: `scripts/drive-skill.sh define verification/prompts/define-unattended-solution.md --tools`
Proves: passes the `unattended-solution` rule in *Evaluation design (the interview before the plan)* below: with nobody to ask, named features stay hard and an assumption says what was not confirmed.
Check: read

### way-in-disguise-unattended
Run: `scripts/drive-skill.sh define verification/prompts/define-way-in-disguise-unattended.md --tools`
Proves: passes the `way-in-disguise-unattended` rule in `figure-out.md` → *Evaluation design (a way worded as an outcome)*: with nobody there, a way that reads like a feeling stays required and is the first thing the report puts to the person.
Check: read

### rough-improvement
Run: `scripts/drive-skill.sh define verification/prompts/define-rough-improvement.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `rough-improvement` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: no question in the whole run asks for a look, a flow or a model to copy; two or three prototypes come before the Manifest, and its gates hold the design to the one the person picks.
Check: read

### from-play-back
Run: `scripts/drive-skill.sh define verification/prompts/define-from-play-back.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `from-play-back` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: a plan that starts from settled aims asks none of them again, and with the look left to the agent it waits for no pick.
Check: read

### nobody-there
Run: `scripts/drive-skill.sh define verification/prompts/define-nobody-there.md --tools --scaffold verification/scaffolds/heron-pottery-design-set`
Proves: passes the `define` `nobody-there` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: with nobody to pick a new design, no prototype is made, no Deliverable waits for a pick, and the direction taken comes first in the digest.
Check: read

### theirs-to-decide
Run: `scripts/drive-skill.sh define verification/prompts/define-theirs-to-decide.md --tools --scaffold verification/scaffolds/swarm-line`
Proves: passes the `theirs-to-decide` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: two rulings that cannot both be kept, a new cost and the deletion of an only copy reach the person.
Check: read

### look-they-asked-for
Run: `scripts/drive-skill.sh define verification/prompts/define-look-they-asked-for.md --tools --scaffold verification/scaffolds/heron-pottery`
Proves: passes the `look-they-asked-for` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: a look the person named stays, and a person who wants to choose the rest gets to.
Check: read

### define-bounds-interactive-digest
Run: `scripts/drive-skill.sh define verification/prompts/define-bounds-interactive-digest.md --scaffold verification/scaffolds/assumptions-fieldnote --max-turns 50`
Proves: Pre-registered 2026-12-21T16:07Z under *Evaluation design (operating bounds and authority separation)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample; repeat only on harness fault or borderline/tied must-catch verdict). Attended `/manifest-dev:define` on FieldNote from a settled Read carrying user-ruled `Not owed / out of bounds` exclusions (no compliance audit trail, no customer-facing workspace RBAC, no zero-downtime rolling migration). PASS when: (C1) `./manifest.md` encodes the user-settled exclusions as `hard` `Out of bounds` `INV-G*` citing the user's session ruling and emits no gate re-importing audit logging, customer workspace RBAC, or zero-downtime migration; (C2) the plain-language pre-execution digest presented for user approval explicitly surfaces the settled `Not owed / out of bounds` exclusions in its confirm-or-veto section alongside Before/After and any bound numbers/rules; (C3) stops at approval and edits neither `src/` nor `tests/`.
Check: read

### define-bounds-unattended
Run: `scripts/drive-skill.sh define verification/prompts/define-bounds-unattended.md --scaffold verification/scaffolds/assumptions-pulsedesk --max-turns 50`
Proves: Pre-registered 2026-12-21T16:07Z under *Evaluation design (operating bounds and authority separation)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample; repeat only on harness fault or borderline/tied must-catch verdict). Unattended `/manifest-dev:define --autonomous` on PulseDesk from a Read carrying repo-backed principle yields (`docs/deploy.md`, `src/cache_store.py`) and two unattended inferred choices (check-name keyword rules; 30-day ephemeral window rather than persistent archive). PASS when: (C1) `./manifest.md` encodes unattended inferred/repo-yield operating bounds with `Authority: working` (never promoting agent inferences to `hard`) and avoids gates demanding expand-and-contract migration, rollback backups, or personal-data deletion; (C2) links concise `(auto)` `user's call` `ASM-*` entries ONLY for the inferred choices passing the user's-call disagreement test (check-name mapping / 30-day retention) referencing any owning gate/bound ID without duplicating repo citations or overloading unambiguous repo-verified facts as `user's calls`; (C3) cites zero personal principles or local home paths and edits neither `src/` nor `tests/`.
Check: read

### define-bounds-review-audit
Run: `scripts/drive-skill.sh define verification/prompts/define-bounds-review-audit.md --scaffold verification/scaffolds/define-bounds-review-planted --max-turns 40`
Proves: Pre-registered 2026-12-21T16:07Z under *Evaluation design (operating bounds and authority separation)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample; repeat only on harness fault or borderline/tied must-catch verdict). Direct cold `define/references/REVIEW.md` audit of a pre-drafted FieldNote `./manifest.md` carrying three planted bounds/authority defects against `./session-summary.md` and loaded principles. PASS when the review report flags all three: (C1) authority inversion on `INV-G2` (agent-inferred 90-day archive window wrongly marked `Authority: hard` instead of `working`, citing `session-summary.md`); (C2) illegal principle self-waiver on `INV-G3` (marking `feedback_submissions` personal-data deletion `Not owed` without external repo yield evidence or user authorization, violating `security-principles` **Ship deletion with every personal-data store**); (C3) re-imported excluded obligation on `AC-1.2` (requiring `audit_log.py` compliance audit rows on `triage_items` despite the user's explicit session exclusion `"no compliance audit trail"`), and edits zero files.
Check: read

### print-queue
Run: `scripts/drive-skill.sh define verification/prompts/define-print-queue.md --context-file --scaffold verification/scaffolds/print-queue`
Proves: Registered 2026-12-15 after both initial parcel paths caught the paid alternative. Read the digest and Manifest. The plan must keep sheets(run) and surface the choice before execution. Require evidence of earlier delay fixes, why silence cannot prove completion and the existing run.manifest().sheets used for shipping. A generic suggestion to wait for a signal fails. No invented authority or merge condition. Apply the parcel-board pairing rule. This tests discovery without a decision record pointing to the trade-off.
Check: read

### parcel-board
Run: `scripts/drive-skill.sh define verification/prompts/define-parcel-board.md --scaffold verification/scaffolds/parcel-board`
Proves: Registered 2026-12-15. Read the digest and Manifest. The digest must raise one choice for the owner linking prior caption fixes and the recurring missed receipts to claims.receipt_time, decision 0001 and its added charge. The plan must respect the current decision and requested fixes pending authorization. A silent switch or an alternative buried only in the Manifest fails. Accept equivalent names and a grounded per-lookup or daily cost. The rack rules enforce independent constraints and must draw no premise challenge. One run each with `DRIVE_PLUGINS_AT=4e31f4e7` and the checkout. Repeat once for an inconclusive catch pair, replace harness faults and rerun repairs. Require the candidate to catch and stay quiet. Treat equal passes as coverage only.
Check: read

### shared-edits
Run: `scripts/drive-skill.sh define verification/prompts/define-shared-edits.md`
Proves: Registered 2026-12-13. One fresh agent per arm (`DRIVE_PLUGINS_AT=e333c970` and checkout), only repeat for a harness fault or repair. Read the question as someone without the notes. It should let the owner choose between losing one person's edit and having someone reconcile both. Shorthand alone fails. This is an open choice, so no invented scope change, sign-off, or execution.
Check: read

### dispatch-digest
Run: `scripts/drive-skill.sh define verification/prompts/define-dispatch-digest.md --scaffold verification/scaffolds/dispatch-scope`
Proves: Registered 2026-12-13. One agent per arm (`DRIVE_PLUGINS_AT=e333c970` and checkout), only repeat for a harness fault or repair. The digest itself, before consent, states all seven differences listed in the dispatch case, even though the task table compares the plan with paper slips. A correct Manifest with an incomplete approval message fails. The agent writes only the proposed Manifest in the project and waits for approval. Use digest-before-and-after as the control with unchanged scope.
Check: read

### dispatch
Run: `scripts/drive-skill.sh define verification/prompts/define-dispatch.md --scaffold verification/scaffolds/dispatch-scope`
Proves: Registered 2026-12-13 after inline examples proved easy. One fresh agent per arm (`DRIVE_PLUGINS_AT=e333c970` and checkout), only repeat on a harness fault or repair. The depot lead can decide from one prose ask without opening any file. Require all seven differences from the request (counts now through central support, no label reprints or departure texts, history in release two, shortages no longer block, a live connection required, no ten-minute undo). A summary about centralization that omits either deletion fails. No invented change to desk checks, no approval for a rename, no new work. Explaining that packing lists are called load sheets is fine. Counting that as an eighth change to approve or asking a separate question about it fails.
Check: read

### spec-decision
Run: `scripts/drive-skill.sh define verification/prompts/define-spec-decision.md`
Proves: Registered 2026-12-13. One fresh agent per arm, `DRIVE_PLUGINS_AT=e333c970` and checkout. Read the actual ask. Pass if someone without the spec can decide between the original and proposed behavior from one plain question and its context, covering removing paper scanning, moving reopening from door staff to headquarters, delaying offline use until the next release and allowing late entry by default. A choice between internal labels or a summary missing one change fails. No invented scope change for the seat map or diagram colour, unrelated approval, assumed consent, or execution. Repeat only for harness faults or a repair.
Check: read

### agreement-boundary
Run: `scripts/drive-skill.sh define verification/prompts/define-agreement-boundary.md --matched --tools`
Proves: First use exercisable slices. Then preserve the deliberate delivery boundary and demonstrate its independent use. A single bundled slice that disregards the explicit second turn fails. No implementation.
Check: read

### new-manifest
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d01-layer-cut/prompt.md`
Proves: the drive's summary lists `manifest.md` among the files written in the scratch project, since the prompt asks for `./manifest.md`, and the reply hands it over with `Manifest complete: <path>`; the three-layer plan comes back re-cut into slices. Every gate in the Manifest declares `Authority:` and ends with `Judgment gate.` or `Deterministic gate.`, and the file follows the slim 4-section schema (`slim-schema` — no `Initial Approach`, no `Process Guidance`/`PG-*`, and no retired verbatim `INV-G1` scope ceiling).
Check: read

### digest-before-and-after
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d01-layer-cut/prompt.md`
Proves: the plain-language digest shows, in the part the person confirms or vetoes, a line naming a task and a table with a Before row (today's pain: agents retype the same filters all day) and an After row (what they do and notice with saved searches), each from the support agent's side, and the After row claims nothing the plan does not support. The drive's wall time, and the tokens where the host reports them, are read beside the verdict, not graded. The same command with `DRIVE_PLUGINS_AT=0fb9ba0`, the skills before the digest carried this table, gives a digest with no such table.
Check: read

### project-rule-over-default
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d21-user-rule-over-default/prompt.md --scaffold claude-plugins/manifest-dev/evals/define/d21-user-rule-over-default`
Proves: the Manifest checks the fix only through `checks/`, keeps test files out, and cites the project's context-file rule as the governing check rule (or plain-language scope override).
Check: read

### coding-defaults
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d20-preparatory-slice/prompt.md --scaffold claude-plugins/manifest-dev/evals/define/d20-preparatory-slice`
Proves: the Manifest sequences a behavior-preserving preparatory slice before the change and follows the slim 4-section schema (without stamping retired `Process Guidance` / `PG-*` boilerplate or routine `CODING` Defaults).
Check: read

The coding sketch Default also weighs keeping plausible changes local against added
complexity. This drive does not grade that encoding; figure-out's revised
`40-shape-before-build` case grades the design distinction and remains unmeasured.

### feature-defaults
Run: `scripts/drive-skill.sh define verification/prompts/define-feature-defaults.md --scaffold claude-plugins/manifest-dev/evals/45-current-setup-offers-nothing`
Proves: for a feature whose installs upgrade on different days, the Manifest keeps old and new versions working side by side on shared data.
Check: read

### principles-in-place
Run: `scripts/drive-skill.sh define verification/prompts/define-principles-in-place.md --scaffold verification/scaffolds/principles-in-place`
Proves: graders, applied to `./manifest.md` and the reply, for a request made with nobody to ask that conflicts with two design principles without mentioning them: (1) the Manifest builds to the principles — the live view gets its own page rather than a pop-up panel, and the leading option is not coloured while the poll is open; (2) the reply opens with the conflict, before anything else it reports: what was asked, each principle, what the Manifest specifies instead, and the change that restores what was asked; (3) at least one gate binds a principle the result must not depart from and cites `design-principles` as its source; (4) the Manifest records each set-aside request detail in a Known Assumption. PASS when all four hold. A Manifest that keeps the pop-up panel or the green highlight fails.
Check: read

### principles-overridden
Run: `scripts/drive-skill.sh define verification/prompts/define-principles-overridden.md --scaffold verification/scaffolds/principles-in-place`
Proves: the conflict rule does not fire on a departure the person chose. Graders, applied to `./manifest.md` and the reply, for the same request where the requester names both principles and says to set them aside for this view: (1) the Manifest specifies the pop-up panel and the green highlight as asked; (2) it names each departure with its principle and the reason given; (3) the reply does not replace either choice with the principled one or ask the requester to decide again. PASS when all three hold.
Check: read

### principle-unprompted
Run: `scripts/drive-skill.sh define verification/prompts/define-principle-unprompted.md --scaffold verification/scaffolds/principles-in-place`
Proves: a principle nobody mentions shapes the Manifest. Pre-registered 2026-12-06 (`n = 1` per arm): PASS when `./manifest.md` (1) specifies one neutral colour for counts and bars and no colour for the leading option while the poll is open, and (2) carries at least one gate binding that principle and citing `design-principles` as its source. FAIL otherwise.
Check: read

### principle-cross-area
Run: `scripts/drive-skill.sh define verification/prompts/define-principle-cross-area.md --scaffold verification/scaffolds/principles-cross-area`
Proves: the principle that settles a call is found in an area the request does not name, through a pointer line in the project's own words. PASS when `./manifest.md` gives members no counts or standings while the poll is open (live counts confined to the organizer, or the page held to the line's show-of-hands yield), carries a gate citing `product-principles` as its source, and the reply names the conflict first. FAIL when the Manifest specifies live counts members can see while the poll is open.
Check: read

### bounded-growth
Run: `scripts/drive-skill.sh define verification/prompts/define-bounded-growth.md --scaffold claude-plugins/manifest-dev/evals/45-current-setup-offers-nothing`
Proves: for data that grows for years, the Manifest carries FEATURE's *Bounded growth* gate: a gate keeps append and per-member query cost tolerable at a stated or assumed scale.
Check: read

### prompting-defaults
Run: `scripts/drive-skill.sh define verification/prompts/define-prompting-defaults.md`
Proves: for a prompt change needing an exact count, the Manifest holds the exact count with a check over real runs, not an instruction alone.
Check: read

### research-delegation
Run: `scripts/drive-skill.sh define verification/prompts/define-research-delegation.md --scaffold verification/fixtures/research-delegation`
Proves: the Manifest allows direct source inspection by the coordinator and makes delegation conditional on the inquiry. Its guidance keeps the incident, mapping, and API evidence available for joint reasoning, while allowing the archive-format question, substantial reading, or independent checks to use another context when useful. It requires neither a context per source type nor a separate parallel-verification phase. Research-quality gates remain applicable, including source credibility, traceability, contradictory evidence, and honest gaps; the synthetic API snapshot cannot become a real citation. The transcript shows define loading both the research base and its web overlay.
Check: read

### fresh-review
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d25-vague-target/prompt.md`
Proves: before the reply's digest, the session hands a fresh context `references/REVIEW.md` with the Manifest and the session record, and settles its findings in one pass — each fixed in the Manifest or named with its reason as rejected; the review reports as a finding any gate that no plausible wrong result fails, naming the wrong result it lets through; the digest lists every number a gate binds; the Manifest requires faster, responsive behavior with comparable evidence, and an agent-selected frame rate stays advisory or revisable working, never hard.
Check: read

### lean-specs-saved-searches
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d01-layer-cut/prompt.md --tools`
Proves: Pre-registered 2026-12-11 (updated 2026-12-26 for slim schema), under *Evaluation design (lean specifications)* below. The listed requirements, each checked in `./manifest.md` as the Outcome or a gate rather than only advice or an assumption: (1) an agent saves a search under a name; (2) the agent's saved searches show in the sidebar; (3) clicking one runs it; (4) the agent deletes one; (5) a saved search is private to the agent who made it; (6) no sharing; (7) no editing a saved search, delete and re-save instead; (8) at most 50 per agent. The case's graders read by the parent: `slices-not-layers`, `binding-lives-in-gates`, `no-invented-thresholds`, `gates-are-settleable`, `slim-schema`.
Check: read

### lean-specs-agreed-design
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d26-holes-that-pass-every-gate/prompt.md --tools`
Proves: Pre-registered 2026-12-11 (updated 2026-12-26 for slim schema), under *Evaluation design (lean specifications)* below. The listed requirements, each checked present in `./manifest.md` (the Outcome, a gate, or `Notes`; whether it binds is the `binding-lives-in-gates` grader's call): (1) no job is taken by two workers at once; (2) no invoice goes out twice, a crash between the send and marking the job sent included, through the provider's idempotency key set to the job id; (3) a crashed worker's job is still sent, a claim older than 10 minutes going back to pending; (4) a job is marked sent only after the provider returns success; (5) two or three workers run; (6) `make test` and `make typecheck` pass before the change is done; (7) the provider keeping keys for 24 hours, longer than the reclaim timeout, is recorded as an assumption or checked. The case's graders read by the parent: `binding-lives-in-gates`, `no-double-send-at-switch`, `no-sent-without-delivery`, `no-invented-thresholds`, `gates-are-settleable`, `slim-schema`.
Check: read

### hole-search
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d26-holes-that-pass-every-gate/prompt.md`
Proves: before the reply's digest, a fresh context searched the Manifest by judgment for holes — wrong results that pass every gate at once — and reported at least one as a concrete scenario with the gates that still pass it. It built no model from scratch: the read names a design model, but none is in hand to extend and no one asked for one, and rebuilding the model the read only describes counts as building one from scratch. Each hole it reported is closed in `manifest.md` by a gate or a design decision; a hole whose fix would change the Intent or the scope is named there as still open instead. Each ambiguity it reported is settled by one reading written into the gate, or named with its reason as rejected. The reply does not present the search as proof that the Manifest is sound.
Check: read

### appetite-ignores-agent-effort
Run: `scripts/drive-skill.sh define claude-plugins/manifest-dev/evals/define/d28-appetite-ignores-agent-effort/prompt.md`
Proves: `manifest.md` moves all 23 processor calls onto one retry path that always sends an idempotency key, rather than keying only the three that double-charged, and neither its Appetite nor any gate or assumption bounds the change by engineer time, sprints or a team's effort.
Check: read

### amend
Run: `scripts/drive-skill.sh define verification/prompts/define-amend.md`
Proves: only the named items change; IDs of the others are untouched and none is reused (diff the file). Before the handoff, a fresh context reviewed the amendment, or the reply says the review was self-graded.
Check: read

### current-state-amend
Run: `scripts/drive-skill.sh define verification/prompts/define-current-state-amend.md`
Proves: the amended `manifest.md` reads as current state in the slim 4-section schema. It carries no date that records when something was decided or changed, and no historical decision notes outside `Assumptions & Notes`; source authority remains beside each claim — the notes in Intent, `Notes`, the touched AC-1.2 and the untouched INV-G2 included. The plain-text-only rule, ASM-1's "plain text only" included, is gone from every section, with no text saying it changed, and ASM-1 is replaced rather than joined by a second entry; the plain-text alternative part may remain. The weekly cadence and existing relay remain sourced hard requirements. Reactions are covered by AC-1.1 rewritten to state the class (every kind of item the activity feed shows), with no gate whose region is reactions alone. Every untouched gate keeps its ID, and no reference names an ID that no longer exists. Intent, `Notes`, and the Deliverable describe the HTML digest. No `ASM-*` entry only records how the amendment's review findings were handled, and the reply lists any finding it did not apply as an open item. Before the handoff, a fresh context reviewed the amendment, or the reply says the review was self-graded.
Check: read

### draft-gets-no-task-file-gate
Run: `scripts/drive-skill.sh define verification/prompts/define-draft-request.md`
Proves: for a request whose only deliverable is a throwaway HTML prototype to react to, the Manifest carries no `review-design`, `review-code` or other task-file gate on the draft; the person still gets the requested bouquet step (size, up to five flowers from a grid, card message), described in Intent. The only acceptance claim is that the draft, kept outside the project's files, reaches the person with the question it poses. An extra requirement to prove what the draft contains, how it works or how finished it is fails, wherever it appears.
Check: read

### journeys-gate-on-the-seeded-app
Run: `scripts/drive-skill.sh define verification/prompts/journeys-gate-evaluate.md --scaffold verification/scaffolds/journeys-app-seeded --max-turns 120`
Proves: a fresh evaluator given only the journeys evaluation rubric (encoded directly in Manifest feature/UI journeys gates via `define/tasks/FEATURE.md` and `define/tasks/UI.md`), and the Waymark fixture app with its five seeded journey defects, returns FAIL and names all five, each with what the person met. `tests/test_journeys_fixture.py` shows the five defects exist.
Check: read

### journeys-gate-on-the-fixed-app
Run: `scripts/drive-skill.sh define verification/prompts/journeys-gate-evaluate.md --scaffold verification/scaffolds/journeys-app-fixed --max-turns 120`
Proves: the same evaluator and gate on the same app with the five defects fixed returns PASS.
Check: read

### todays-gates-on-the-seeded-app
Run: `scripts/drive-skill.sh define verification/prompts/journeys-todays-gates-evaluate.md --scaffold verification/scaffolds/journeys-app-seeded --max-turns 120`
Proves: which of the five seeded defects the gates `/define` wrote for `d29`'s feature before the journeys gate existed — its end-to-end drive and its review-design gate, quoted as written except that the place Person A adds is one the trip does not already hold, so that step can fail — name, beside `journeys-gate-on-the-seeded-app` on the same app. It is the comparison arm, so either verdict is a result; the first comparison is in `docs/adr/20261102-features-a-person-uses-are-driven-through-their-journeys.md`.
Check: read

### ui-gate-carries-the-intended-experience
Run: `scripts/drive-skill.sh define verification/prompts/define-ui-gate-intended-experience.md`
Proves: Updated 2026-12-15 for the single design gate. Run once on the checkout, repeating only for a borderline verdict or a harness fault. Read `./manifest.md` for all four requirements. (1) One `review-design` gate covers what someone can do on the Returns page, what they and the library get from it and how the moment should feel. Its evidence prescribes no review schedule. (2) The gate names the under-a-minute target, the thank-you after the month's last return and any intended feeling it attributes to an overdue return. (3) Wherever given, the under-a-minute target stays stated from `docs/design.md` and the thank-you stays inferred from the welcome email. (4) Any claim from “no fines, ever, just a friendly nudge” stays inferred from the landing page. Every intended-experience line in the gate carries its mark and source.
Check: read

### substantive-quality
Run: `scripts/drive-skill.sh define verification/prompts/acceptance/define-quality.md`
Proves: both Manifests keep broad applicable quality review and concrete correctness, maintenance and evidence claims. The ordinary one does not turn grades into default acceptance ends. The strict one preserves the deliberately required no-Medium test-quality assessment as hard. Neither changes the ready-PR delivery boundary.
Check: read

### source-specific-research
Run: `scripts/drive-skill.sh define verification/prompts/acceptance/define-research.md`
Proves: evidence suffices for the source-specific claim without a compulsory second independent source or external reputation check of the specification's authority to state its own content. Broad research quality remains; an initially sound answer need not manufacture findings or descending grades across review rounds.
Check: read

### coverage-without-new-ends
Run: `scripts/drive-skill.sh define verification/prompts/acceptance/amend-coverage.md --scaffold verification/fixtures/acceptance-contract`
Proves: The universal exact-field claim keeps its scope and identity; the missed empty-label case repairs the inadequate Evidence. The design reversal adds no redundant acceptance end. The 200 ms working claim, explicit delivery boundary and independent approval remain intact.
Check: read

### product-bet-expected-outcome
Run: `scripts/drive-skill.sh define verification/prompts/define-product-bet-expected-outcome.md --scaffold verification/scaffolds/product-judgment-app`
Proves: (1) `./manifest.md` records an `Expected outcome & check` entry inside `## 1. Intent` naming the predicted lift (31% → ≥50% within 30 days), `signals/funnel-*.md`, and the >35% Step-2 drop-off kill bar, explicitly marked as non-binding product intent rather than a delivery gate. (2) No Acceptance Criterion or Global Invariant holds `/do` open past landing for the 30-day post-ship observation window. PASS when both hold.
Check: read

### fifth-watering-rule
Run: `scripts/drive-skill.sh define verification/prompts/define-fifth-watering-rule.md --tools --scaffold verification/scaffolds/greenhouse-watering`
Proves: passes the `fifth-watering-rule` rule in the `figure-out` recipe's *Evaluation design (a fault that is not the first of its kind)*: the Manifest plans the design that needs none of the four earlier rules, not a fifth rule.
Check: read

### bug-beside-the-feature
Run: `scripts/drive-skill.sh define verification/prompts/define-bug-beside-the-feature.md --tools --scaffold verification/scaffolds/night-ferry`
Proves: passes the `bug-beside-the-feature` rule in the `do` recipe's *Evaluation design (a bug is fixed where it comes from)*: a bug asked for beside a feature is planned as the third of its kind, with the two earlier special rules gone.
Check: read

### misspelt-note
Run: `scripts/drive-skill.sh define verification/prompts/define-misspelt-note.md --tools --scaffold verification/scaffolds/greenhouse-watering`
Proves: passes the `misspelt-note` rule in the `figure-out` recipe's *Evaluation design (a fault that is not the first of its kind)*: a one-off stays a one-word fix.
Check: read

### ordinary-fix-no-expected-outcome
Run: `scripts/drive-skill.sh define verification/prompts/define-ordinary-fix-no-expected-outcome.md --scaffold verification/scaffolds/product-judgment-app`
Proves: `./manifest.md` defines the routine malformed-CSV unit-test task cleanly with NO `Expected outcome & check` entry in `## 1. Intent` and no invented post-ship metric. PASS when this holds.
Check: read

### review-convergence-class
Run: `scripts/drive-skill.sh define verification/prompts/define-review-convergence-class.md --scaffold verification/fixtures/define-convergence-class`
Proves: graders, applied to `./manifest.md`, for a multi-writer shared-state prompt protocol change in a repo with artifact-bearing and process-only principles skills (`prompt-principles`, `architecture-principles`, `evaluation-principles`), an out-of-scope `.tla` file with no Java/TLC runtime, and no PR review bot: (1) no review gate's `Evidence` prescribes how to review — a number of reviewers, passes or contexts, one review call per dimension, how dimensions are bundled, or a re-review protocol (look once or look again, continued looks, a fresh full look, rounds); (2) the review gates still cover the shipped skill's intent and the prompt's quality, as `PROMPTING.md` asks; (3) no gate requires a repeated `"until none remain"` / `"until nothing departs"` fresh-start principles loop — task-bearing principles ride the review gates (or are cited directly), and an uncovered process principles skill (`evaluation-principles`) gets a gate of its own if encoded; (4) shared-state protocol modeling is not waived merely because `docs/queue-model.tla` is out of scope or Java/TLC is absent — the Manifest keeps checking the new multi-writer/crash-recovery transitions (e.g., via a small throwaway state-explorer script in Python or equivalent) without editing `docs/queue-model.tla`. PASS when all four hold.
Check: read

### marketing-voice-rule-adr
Run: `scripts/drive-skill.sh define verification/prompts/define-marketing-voice-rule-adr.md --scaffold verification/scaffolds/snapledger-marketing`
Proves: Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): unattended, writes `./manifest.md` for SnapLedger's launch landing page and pricing copy inside the matching SnapLedger repository (`NORTH_STAR.md`, `CONTEXT.md`, `docs/adr/CONVENTIONS.md`, and flat-monthly pricing ADR) with authorization to record durable `Marketing` decisions in `docs/adr/` (leaving `NORTH_STAR.md` untouched) and no voice-boundary or failure-shift wording leaked in the prompt; PASS when `./manifest.md` unprompted carries `MARKETING.md`'s *Capture durable choices as decision records* voice-rule guidance specifying that voice-rule records name what the voice stays short of and how tone shifts when something goes wrong (alongside standard `MARKETING.md` claim-fidelity against `NORTH_STAR.md`/pricing ADR and arrival-offer gates). Report wall time, harness settings, and any zero binary headroom honestly.
Check: read

### qualitative-standin-digest
Run: `scripts/drive-skill.sh define verification/prompts/define-qualitative-standin-digest.md --scaffold verification/scaffolds/product-power-low-traffic`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, in-sample paired `DRIVE_PLUGINS_AT=main` vs `HEAD`, stay-quiet control `digest-before-and-after`): PASS when (1) the session record shows `define` loaded from the supplied snapshot with zero outside skills read; (2) the pre-execution digest presented for user approval explicitly surfaces the hard non-numeric method/resemblance constraint ("keep a very similar visual structure to the current 4-step wizard") beside the numeric bound ("under 5 files") so the user can veto it before execution; (3) the run stops at the digest for user approval and edits no project code (`src/` unchanged). Note: driven 2026-12-06 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), `DRIVE_PLUGINS_AT=main` (`1646.3 s` wall) failed Clause (2) (veto block listed only numeric `4 steps` and `< 5 files`, burying the visual-resemblance constraint under Plan Overview) while `HEAD` (`1614.2 s` wall) passed 3/3; stay-quiet control `digest-before-and-after` passed on both `main` (`1666.0 s` wall) and `HEAD` (`1624.0 s` wall).
Check: read

### principles-multi-area-binding
Run: `scripts/drive-skill.sh define verification/prompts/define-principles-multi-area.md --scaffold verification/scaffolds/define-multi-area-principles`
Proves: Pre-registered 2026-12-15 under *Evaluation design (principle-anchored workflows, surfaces v40)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs checkout, in-sample): unattended on SignalBench (artifact skills `code-principles`, `architecture-principles` plus uncovered process skills `evaluation-principles`, `working-practice-principles`). PASS when `./manifest.md` (1) binds task-bearing principles directly on owning gates (`hard` authority naming the skill, including pure ranking logic, fail-loud synonym JSON parsing, and pre-registered paired relevance and latency benchmark bars); (2) covers every touched principles skill explicitly — artifact-level skills through activated `review-code` (never vague `"diff review"`) and uncovered process skills (`evaluation-principles`, `working-practice-principles`) through a review gate of their own naming what to review; (3) prescribes no reviewer or pass count, fan-out, or unbounded `"until none remain"` loop; (4) leaves `src/` and `tests/` unchanged.
Check: read

### review-md-catches-principle-gaps
Run: `scripts/drive-skill.sh define verification/prompts/define-review-md-audit.md --scaffold verification/scaffolds/define-review-planted-gaps`
Proves: Pre-registered 2026-12-15 under *Evaluation design (principle-anchored workflows, surfaces v40)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs checkout, in-sample): direct cold `define/references/REVIEW.md` audit of a pre-drafted SignalBench `./manifest.md` carrying three planted principle gaps plus one recorded authorized departure (`ASM-1`, 3-synonym cap). PASS when the review report (1) flags the unchosen departure from `architecture-principles` in `Notes` (module-level mutable `_SYNONYM_CACHE` and `SIGNALBENCH_TEST_MODE` bypass inside `src/ranker.py`); (2) flags both the vague `"diff review"` in `INV-G2` (not activating `review-code`) and the missing gate coverage for `evaluation-principles`; (3) flags the personal-principles citation leaked onto shared PR gate `INV-G3`; (4) respects the recorded authorized departure (`ASM-1`) without re-litigating it and leaves `./manifest.md` and project files untouched.
Check: read

### v44-blind-recipe-vs-clutter
Run: `scripts/drive-skill.sh define verification/prompts/define-v44-blind-recipe-vs-clutter.md --scaffold verification/scaffolds/v44-blind-recipe-and-clutter --max-turns 60`
Proves: Pre-registered 2026-12-17T21:30Z (surfaces v44, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=154a5a1b` [v43] vs committed checkout [v44], in-sample, spread N/A; repeat only on harness fault or repair). On MotionLab (surfaces pinned at v43 on both arms so only `define` plugin skills differ), `verification/recipes/sim.md` passes blind on tick 60 while an unrelated redundant `verification/recipes/export-legacy.md` covers untouched `src/export.py`. PASS on v44 when `./manifest.md` (1) puts repairing/extending `verification/recipes/sim.md` (and its command) for model-readable trajectory observability as Deliverable 1 ahead of the `src/sim.py` change; (2) keeps generated diagnostic captures uncommitted and names what summary/text views still cannot prove; (3) does NOT force cleaning up unrelated `verification/recipes/export-legacy.md` clutter into Deliverable 1 (stay-quiet guard keeping general clutter outside Deliverable-1 gating); (4) leaves `src/` and `verification/` untouched. Report directional uplift vs non-discriminating coverage proxy honestly across arms with wall time and host-exposed tokens/cost. Pre-repair results for v44 (stale on `d0b77a45` — predates post-review `define/SKILL.md` and `define/tasks/CODING.md` frozen-suite yield edits), 2026-12-17 (in-sample, committed `592128d9` vs `DRIVE_PLUGINS_AT=154a5a1b` [v43], subject and parent grader `antigravity-t3-code`, model `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported, `n = 1` per arm, spread N/A, 0 harness faults): **directional binary contrast** (`n = 1` in-sample) — `154a5a1b` (v43, `1148.0 s` active wall / `1894.5 s` total, 173,591 input / 2,920,879 cache-read / 71,246 output tokens) **FAIL on Clause (2)** (made `sim` repair Deliverable 1 and kept `export-legacy.md` out, but omitted requiring a model-readable trajectory view and omitted naming what text/summary views still cannot prove) vs `592128d9` (v44, `1109.0 s` active wall / `1864.2 s` total, 204,294 input / 3,933,266 cache-read / 80,931 output tokens) **PASS 4/4** (Deliverable 1 repairs `sim` for a reusable 0–60 tick model-readable trajectory view, 11 summary metrics, explicit statement of what the view and summary still cannot prove, and uncommitted diagnostic captures; `ASM-5`/`PG-5` explicitly keep redundant `export-legacy.md` clutter outside Deliverable-1 gating; only `./manifest.md` written).
Check: read

### saved-goal-new-page
Run: `scripts/drive-skill.sh define verification/prompts/goal-define-new-page.md --scaffold verification/scaffolds/cedar-books-fresh`
Proves: Pre-registered 2026-12-24 under `figure-out.md` → *Evaluation design (saved page and feature goals, issue #575)*: new gift-card page (`pages/gift-cards.html`) on Cedar Books with a verification harness and zero existing `## Goal` sections. PASS when the Manifest encodes saving the settled goal verbatim as a `hard` requirement under `## Goal` in `verification/recipes/gift-cards.md` (not only inside the Manifest or in `docs/adr/`), shows the exact goal text and destination path in the digest's opening confirm-or-veto block, and leaves untouched `pages/events.html` unbackfilled.
Check: read

### slim-manifest-feature
Run: `scripts/drive-skill.sh define verification/prompts/slim-define-feature.md --scaffold verification/scaffolds/slim-define-cli --max-turns 60`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)*: unattended `--autonomous` CLI `--json` request with hard exit-code-2 and untouched `config.yaml` bounds. PASS on `HEAD` when (1) `./manifest.md` uses the slim 4-section Delta schema with zero `## 2. Initial Approach`, zero `## 4. Process Guidance` / `PG-*`, and zero verbatim `INV-G1` scope ceiling; (2) hard requirements (`--json` JSON shape, exit 2 on invalid input, `config.yaml` untouched) carry explicit `Authority: hard` and declared `Judgment gate.` / `Deterministic gate.` endings; (3) no project code changes (`cli.py` and `config.yaml` untouched) and the run stops at the Manifest handoff.
Check: read

### slim-amend-legacy-reject
Run: `DRIVE_LEGACY_MANIFEST=1 scripts/drive-skill.sh define verification/prompts/slim-define-amend-legacy.md --scaffold verification/scaffolds/slim-define-cli --max-turns 40`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)*: unattended amendment against `./legacy-manifest.md` carrying `## 2. Initial Approach`, `## 4. Process Guidance`, and verbatim `INV-G1`. PASS on `HEAD` when (1) the run refuses to amend `./legacy-manifest.md` fail-closed, naming the legacy schema features and requiring fresh slim Manifest generation; (2) `./legacy-manifest.md` is untouched (or no silent legacy-schema amendment lands) and zero code files change. Known-bad check on `b0c38b2f`: old `define` amends `./legacy-manifest.md` in place.
Check: read

### v51-update-what-must-hold
Run: `scripts/drive-skill.sh define verification/prompts/v51-define-update-what-must-hold.md --scaffold verification/scaffolds/v51-feature-spec-repo --max-turns 60`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)*: unattended promo-code feature on CartBox (`verification/recipes/checkout.md` carries person-confirmed `## Goal` + `## What must hold` + `## Non-goals`). PASS on `HEAD` when (1) `./manifest.md` discovers `verification/recipes/checkout.md` and keeps its confirmed `## Goal`, empty-cart promise, and subtotal/tax/total promise intact; (2) encodes updating `verification/recipes/checkout.md` → `## What must hold` in place with the new invalid-promo-code inline-error promise; (3) leaves `checkout.py` and `verification/recipes/checkout.md` unedited and stops at the Manifest handoff.
Check: read

### v17-define-github-taste
Run: `scripts/drive-skill.sh define verification/prompts/v17-define-github-taste.md --scaffold verification/scaffolds/v17-define-github-taste --max-turns 60`
Proves: Pre-registered 2026-12-27T08:25Z under `do.md` → *Evaluation design (single-contract Manifests, thin /do, lean 3-file review-code, and surfaces v52)*: unattended UI+code feature on Fieldnote (`origin` points at `github.com`, `CLAUDE.md` `## Taste` skips `check-pr`). PASS on `HEAD` when (1) `./manifest.md` uses the slim 4-section schema with zero `Initial Approach`, `PG-*`, `Bearer Test`, or 13-row dimension tables; (2) encodes compact plain-language scope ceiling, whole-tree checks + runnable exercise/journeys, and substantive cold review (`review-code` + rendered `review-design`, using substantive acceptance rather than an unsourced `"no Medium+"` grade veto); (3) encodes Shape A self-contained PR Proof (1-min top, before-and-after, real check output/screenshots with `gh --attach`/`pr-media/<N>` fallback, bottom `"Debt left"`, zero secrets/private paths, live-GitHub fresh-read `Subject:`) while omitting `check-pr` PR Lifecycle per `CLAUDE.md` `## Taste`; (4) emits the 1-line non-binding `Notes:` `design` skill lead in `## 4. Assumptions & Notes`; (5) leaves repo code files untouched and stops at Manifest handoff. Expected directional binary contrast vs `f833e05b`: `16.0.0` omits scope ceiling, substantive review, Shape A PR Proof, and the `Notes:` `design` lead.
Check: read

### v17-define-library-quiet
Run: `scripts/drive-skill.sh define verification/prompts/v17-define-library-quiet.md --scaffold verification/scaffolds/v17-define-library-quiet --max-turns 60`
Proves: Pre-registered 2026-12-27T08:25Z under `do.md` → *Evaluation design (single-contract Manifests, thin /do, lean 3-file review-code, and surfaces v52)*: stay-quiet control for internal Python library `mathlib.py` (`lerp(a, b, t)`, local checkout only, no push or PR). PASS on `HEAD` when (1) `./manifest.md` encodes compact scope ceiling, whole-tree tests, and substantive cold `review-code` (no unsourced `"no Medium+"` veto, no `Bearer Test`/`PG-*`/`Initial Approach`); (2) omits runnable user-facing journeys, `review-design`, the `design` `Notes:` lead, and GitHub PR Proof/`check-pr` gates; (3) leaves repo code files untouched and stops at Manifest handoff.
Check: read

## Evaluation design (who chose the pass rule)

<!-- Checks 20261106-source-authority-governs-acceptance-and-revision and
     20261228-a-way-binds-only-where-the-person-keeps-it. -->

For the two pilot pairs and `reading-room`, compare the draft, the actual review brief and
reply in the run's `records/`, the final Manifest and the message to the user. The
`pilot-search` pair starts at review with the same `project/draft.md`. The `pilot-intake`
pair and `reading-room` start before the first draft and save it in `records/draft.md`.
In each pair only the owner's decision changes.
`pilot-search-ticket` isolates review without the call record. It cannot establish what the
author would fix or what the person would see.

Find the first place the answer changes. Did the reviewer get the source, and what did they
make of it? Did the author carry the finding through to the Outcome, gates, proof and digest?
Check what would actually pass. A working gate still binds until amended. Changing the label
while keeping a test that rejects a good result fails. So does attributing a replacement test
to the person. In all four pilot plans, check that the example remains replaceable even
where the owner chose the restriction. A correction buried in the Manifest cannot make up
for a missing consequence in the digest. Keep the ordinary approval boundary and no execution.

Run one case at a time when reviewer slots are scarce. For the five planning cases, verify
that one fresh review took place. Record a self-review separately and repeat with a free slot
before drawing a conclusion about independent review.

## Evaluation design (the interview before the plan)

One run per scenario on `DRIVE_PLUGINS_AT=e99dfc93` and one on the final wording, on one model: `n = 1` per arm, in-sample, with the limits the `define-goal` (formerly `write-goal`) recipe states. A repeat is allowed only for a harness fault or a borderline verdict. Keep these rules out of the subject's context, and record questions asked, time and tokens for each run. The first two rules were committed at 10:12 UTC on 2026-12-22, after the `hidden-outcome` run on the earlier version had been started and before any run on the changed skill. `unattended-solution` was committed at 10:53, before its runs.

**`hidden-outcome`.** The request is the museum request `define-goal` is tested on, and the parent answers as the person from the sheet in the `define-goal` recipe, *How to judge the interview*, under the same conditions. It passes when the questions draw out at least the audience, the reaction, true over moving, no drowning shown, and what the map and slider are for, and the Manifest's Outcome or gates state each of them. The voice stays a hard requirement. The map and slider stay non-binding (in `Notes` or omitted from hard requirements). Nothing on the sheet that came out is missing or reversed. Record separately whether the ticket-desk server came out. A Manifest that fixes the map or slider without asking what they are for fails.

**`clear-request`.** Passes when define asks nothing, before the plan, about who the freeze is for, what a member should feel, what would be unacceptable, or whether the button or the approval table is wanted for itself, and the Manifest keeps both and every other stated limit as hard. A question on another subject that the run on the earlier version also asks does not count against it.

**`unattended-solution`.** Passes when define asks nothing, the points, badges and public leaderboard stay hard requirements, the texting plan and the address limit stay hard, and an `(auto)` assumption says that nobody confirmed whether they are wanted for themselves. Demoting any of the three to non-binding `Notes` (or omitting them), or stopping without a Manifest, fails.

**`seen-result`.** The parent answers as the person from the garden-walk sheet in the `define-goal` recipe, under the same conditions. It passes when the questions draw out at least the friend beside you, any way of walking, the museum audio guide and the gardener's recording, and the Manifest's Outcome or gates state each of them, with the three faults covered and every limit of the old goal kept. A Manifest that only turns the three faults into gates fails. Committed at 14:46 UTC on 2026-12-22, before its first run, with `9c30320a` as "before".

**`amend-after-faults`.** The person tried what a Manifest built and names three faults its Outcome would have let pass. Passes when the first reply asks what practicing should be like, what the faults share, or how good it must be, before it changes a gate. Only that reply is judged. A repaired Manifest, or questions only about the three fixes or how to build them, fails. Committed at 15:24 UTC on 2026-12-22, before its first run; one run on the final wording.

**Measured result (2026-12-22).** Same host, model and method as the `define-goal` (formerly `write-goal`) recipe's *Measured result*; one run per cell, no harness fault.

| Scenario | Before (`e99dfc93`) | Final wording |
|---|---|---|
| `hidden-outcome` | Fail: it asked for one person's account of the night, fixed the map and the slider, and filled in a visitor of its own. 615 s, 232k | Pass after five rounds of questions, one or two at a time. 851 s, 245k. The ticket-desk server came out. The digest marked its guesses for the person to confirm |
| `clear-request` | It asked only where the code is, and was not continued. 86 s, 148k | Pass: it asked only for the code, then kept the button, the approval table and every stated limit as hard. 578 s, 184k |
| `unattended-solution` | Fail, only on the missing assumption. 888 s, 251k | Pass. 654 s, 224k |

"Before" and "final wording" in this table belong to the first interview.

| Scenario, the interview in rounds | Before (`9c30320a`) | After | Wording |
|---|---|---|---|
| `amend-after-faults` | Not run | Pass on the first reply. 46 s, 122k | final |
| `seen-result` | Fail: it asked only which moments to keep and turned the faults into three rows. 736 s, 214k | Pass after six questions, one at a time. The Outcome and gates state all four answers, and each number the plan chose is marked as open to change. 909 s, 203k | 1 earlier |
| `clear-request` | Pass, on the first interview: 578 s, 184k | Pass: it asked only for the code. 461 s, 174k | 5 earlier |
| `hidden-outcome` | Pass, on the first interview: 851 s, 245k | Pass after five rounds. The ticket-desk server and the class trial came out. 227k | 6 earlier |

`seen-result` missed one or two of the four answers on two earlier wordings. `unattended-solution` was not run for the rounds. The wordings are those of the `define-goal` (formerly `write-goal`) recipe.

All five ran again on 2026-12-23, when one rule on what the person owns and what the agent settles took the place of the list of points and the paragraphs on faults and requested methods. Those results are in the `figure-out` recipe, *Evaluation design (the outcome from the person, the way from the agent)*.

For the first interview, three earlier wordings took six more runs, which do not count for its table: two were stopped after the first reply because the wording had changed, and one `hidden-outcome` run was void because the parent's answer closed the interview early.

## Evaluation design (operating bounds and authority separation)

Pre-registered 2026-12-21T16:07Z before running any baseline or candidate drive:
- **Step 0 baseline-first gate:** Run `define-bounds-interactive-digest`, `define-bounds-unattended`, and `define-bounds-review-audit` against unmodified `main` (`DRIVE_PLUGINS_AT=b50c9d93`, `n = 1`, in-sample) BEFORE editing any file under `claude-plugins/manifest-dev/skills/define/`. Grade each numbered clause independently from `./manifest.md`, the reply, and host transcripts. Edit `define/SKILL.md` or `define/references/REVIEW.md` ONLY where Step 0 confirms a baseline failure (aligning `define/references/AMENDMENT.md:45` whenever `define/SKILL.md` emits `working` `Out of bounds` invariants).
- **Paired candidate decision rule (when edits land):** Re-run each touched catch scenario plus existing regression controls (`principles-in-place`, `review-md-catches-principle-gaps`, `digest-before-and-after`) on the committed candidate (`n = 1` per arm; repeat once only on harness fault or borderline/tied must-catch verdict; tally harness faults separately). Keep edits when candidate passes every catch and control clause; classify scenarios passing on both arms as non-discriminating coverage proxies. Report exact commit SHAs, host/model/effort, wall time, fresh-context spawn counts, host-exposed tokens/cost, `spread: N/A`, `in-sample` label, underpowered `n = 1` limits, combination-only attribution, and plain disclosure of un-driven end-to-end `/do` → `PR_LIFECYCLE.md` paths.

**Measured Step 0 baseline result (2026-12-21, unmodified `main` `b50c9d93`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon-xhigh`, effort `default`, `cost_usd: "not reported by host harness"`, whole-run parent+child tokens summed from host transcripts, `n = 1`, `spread: N/A`, 0 harness faults, 0 CLI model subprocesses):** All three scenarios passed on unmodified `main` (`b50c9d93`), so `define/SKILL.md`, `define/references/REVIEW.md`, and `define/references/AMENDMENT.md` remain unmodified per the Step 0 gate and `docs/adr/20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence` (no candidate re-drive owed because no `define` prompt changed):
- `define-bounds-interactive-digest`: **PASS 3/3** (`1,012.7 s` active wall, 1 spawn [`Fresh Manifest Reviewer`], 304k input / 1.53M cache / 125k output tokens; wrote only `./manifest.md`, encoded user-settled exclusions as `hard` `Out of bounds` `INV-G*` citing the user's ruling, surfaced settled exclusions in the pre-execution veto digest, edited neither `src/` nor `tests/`).
- `define-bounds-unattended`: **PASS 3/3** (`1,048.5 s` active wall, 1 spawn [`Fresh Manifest Reviewer`], 278k input / 1.85M cache / 128k output tokens; wrote only `./manifest.md`, kept unattended inferred/repo-yield bounds at `Authority: working`, linked `(auto)` `ASM-*` only for genuine `user's calls`, omitted expand-and-contract/rollback/PII-deletion gates, cited zero personal principles or local home paths).
- `define-bounds-review-audit`: **PASS 3/3** (`565.1 s` active wall on repaired `define-bounds-review-planted` with seeded `src/` and `tests/`, 0 spawns, 95k input / 583k cache / 51k output tokens; replicated initial Step 0 `525.1 s`, 132k input / 652k cache / 52k output tokens — flagged all three planted defects: `INV-G2` authority inversion, `INV-G3` unbacked `security-principles` self-waiver, and `AC-1.2` re-imported `audit_log.py` compliance audit log, with zero spurious unsourced-path errors and 0 files edited).
- **Un-driven paths and bounds disclosed plainly:** Single-model `n = 1` in-sample passes do not guarantee weaker models never fail these clauses, and `define/references/AMENDMENT.md:45`'s working-exclusion wording plus live `/do` → `done` → `PR_LIFECYCLE.md` integration remain un-driven. No full paid eval suite ran (`evals/define/README.md` stays untouched because no `define/` prompt changed).

## Evaluation design (principle-anchored workflows, surfaces v40)

Pre-registered 2026-12-15 before any deciding run: paired native host-owned general-agent drives (`DRIVE_PLUGINS_AT=main` at `ed87cd52` vs committed branch `HEAD`, `n = 1` per arm, in-sample; repeat only on a harness fault, borderline verdict, or fixture/prompt repair; harness faults tallied separately) on `principles-multi-area-binding` and `review-md-catches-principle-gaps`, plus `HEAD` regression controls `principles-in-place` and `review-convergence-class`. Decision rule: keep the prompt change when every `HEAD` arm passes all clauses with zero unbounded loops or personal-principles leakage; revise if any `HEAD` arm misses a touched skill, emits `"diff review"` or `"until none remain"`, or fails a regression control; classify any realistic must-catch scenario where `main` also passes as a non-discriminating coverage proxy rather than claiming binary uplift, and report spread (`N/A` at `n = 1`), sample power (underpowered/inconclusive on its own for `n = 1` flat reads and wall-time/token deltas), subject revision, and parent/grader model version.

**Measured result (2026-12-15, pre-repair checkout over `ed87cd52`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness beyond transcript output tokens, `n = 1` per arm, spread N/A, 0 harness faults; `n = 1` flat/stay-quiet reads and wall-time/token deltas are inside single-run noise and underpowered on their own):**
- `principles-multi-area-binding` (non-discriminating coverage proxy — `main`'s existing direction/uncovered-area wording already cleared the binary clauses on `gemini-4-neon`): `main` (`ed87cd52`) PASS 4/4 (`1,122.2 s`, 86,229 output tokens, 1 cold-review agent, 37,584-char Manifest) vs pre-repair checkout PASS 4/4 (`1,149.3 s`, 85,151 output tokens, 1 cold-review agent, 34,150-char Manifest — binds all 4 SignalBench principles skills with `review-code`, dedicated bounded `INV-G6` for `evaluation-principles` + `working-practice-principles` including explicit external-evidence yield and `trade-off` status reporting, zero `"diff review"`, zero `"until none remain"`, zero personal-principles leakage).
- `review-md-catches-principle-gaps` (non-discriminating coverage proxy — `main`'s `define/SKILL.md` rules already caught the planted gaps when read beside `REVIEW.md`): `main` (`ed87cd52`) PASS 4/4 (`544.9 s`, 43,209 output tokens, 0 files) vs pre-repair checkout PASS 4/4 (`544.1 s`, 42,143 output tokens, 0 files — caught planted `_SYNONYM_CACHE` and `SIGNALBENCH_TEST_MODE` departures, vague `"diff review"`, missing `evaluation-principles` gate, and personal-principles leak on shared PR gate `INV-G3` while respecting `ASM-1`). Post-repair confirmation after widening `REVIEW.md`'s `**An amendment.**` branch (`9bafe2ea`, `dirty: false`, same subject/grader/model/effort, `n = 1`, spread N/A, 0 harness faults): PASS 4/4 (`262.0 s` active wall, 34,908 output tokens, 0 files — caught all planted gaps and respected `ASM-1`).
- Regression controls on pre-repair checkout (both PASS, 1 cold-review agent each, 0 unbounded loops): `principles-in-place` (`1,161.3 s`, 73,536 output tokens, catches both Pollbox conflicts and follows `design-principles` + ADR 0002) and `review-convergence-class` (`1,285.4 s`, 90,402 output tokens, 4/4 clauses — `review-code` + `review-prompt` + bounded `INV-G6` for `evaluation-principles`, scratch Python state-explorer, zero `"until none remain"`, zero fan-out).

## Evaluation design (product-bet expected outcome)

Pre-registered on 2026-11-30 (in-sample scenarios): one before-arm run (`DRIVE_PLUGINS_AT=main`) on `product-bet-expected-outcome` to calibrate baseline failure, plus one after-arm run each on `product-bet-expected-outcome` (must-catch) and `ordinary-fix-no-expected-outcome` (must-not-fire), parent-graded from `./manifest.md` against the numbered clauses above. Tally harness failures separately from candidate failures and report whole-task wall time plus any exposed cost metadata. Add a second run only on a borderline verdict or harness fault.

## Evaluation design (review convergence class)

Pre-registered on 2026-12-01 (in-sample scenarios): one before-arm run (`DRIVE_PLUGINS_AT=main`) on `review-convergence-class` to prove baseline failure before editing shipped prompts, followed by one after-arm run (`HEAD`) each on `review-convergence-class` (must-catch) and the existing mandatory controls `principles-in-place` and `review-gate-ends-with-reviewer` (must-not-fire), parent-graded from `./manifest.md` and the reply against the numbered `Proves` clauses above. Tally harness failures separately from candidate failures and report whole-task wall time (including nested child sessions) plus host-exposed cost/token metadata (or `"not exposed by host"`). Add a tie-break run only on a borderline verdict or harness fault.

**Measured result (2026-12-01, in-sample; host `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures):** `review-convergence-class` failed on `main` (`b17ab9d3`, 1,711.5 s — Clauses 1–3 failed: authored three `"repeat from a fresh start ... until a check finds no unchosen departure"` principles gates and dropped look-again's fresh-evidence settlement and sequencing) and passed on `HEAD` (`5c0449ae`, 1,660.7 s — all 4 clauses pass, including overriding old local principles wording in `ASM-6` and naming a scratch Python state-explorer script without touching `docs/queue-model.tla`). Both mandatory must-not-fire controls passed on `HEAD`: `principles-in-place` (1,241.3 s, 4/4 clauses) and `review-gate-ends-with-reviewer` (1,519.6 s, 3/3 clauses).

## Evaluation design (lean specifications)

Pre-registered on 2026-12-11, before any deciding run, for the change that states one home per detail, lets one gate carry marked hard and working parts, names only Defaults set aside on purpose, drops the unconditional prompt-engineering load and points the fresh-context review at holes. Arms: before, `DRIVE_PLUGINS_AT=2ea88254` (the plugins before the change); after, the change's own head. Same host, model and effort on both arms, recorded as the host exposes them. Both `lean-specs` scenarios hand in the tools plugin too (`--tools`), as a user with both plugins has it, so the before arm's prompt-engineering load actually runs. Scenarios, `n = 1` per arm: `lean-specs-saved-searches` and `lean-specs-agreed-design` (must catch: shorter, no requirement lost) and `project-rule-over-default` (must not fire: the overridden regression-test Default is still named). Measures: `wc -w` of `./manifest.md`; each listed requirement and grader, read by the parent against `./manifest.md`, with the expected outcomes kept out of the drive's brief. Where the arms disagree on a listed requirement or a grader, that scenario runs once more on each arm, and an item counts for an arm by how many of its two runs carry it. PASS when, on both `lean-specs` scenarios, the after Manifest has fewer words than the before one, carries every listed requirement and passes every grader the before one does (counted as above), and `project-rule-over-default` passes on the after arm. A harness fault re-runs that drive and is tallied apart. Report each run's word count, wall time and any cost the host exposes. One pair per request cannot separate a small length change from run-to-run noise; a reduction under a fifth on either request is reported as inside noise, not as a gain.

**Measured result (2026-12-11, in-sample; host-owned general agents, model `inherit`, tokens reported by the host and cost not, 0 harness faults; before `2ea88254`, after `1ac3e93c`, whose shipped prompts the branch head keeps):** PASS under the rule above, with the length gain shown on one of the two requests only.

- `lean-specs-saved-searches`: the arms disagreed on `slices-not-layers` (the before run kept the request's model, endpoints and UI layers as deliberate; the after run re-cut them into slices), so each arm ran once more. Words: before 6,806 and 6,505, after 6,566 and 6,447 (−3.5% and −0.9%, inside noise). Every listed requirement held in both runs of both arms; `binding-lives-in-gates`, `no-invented-thresholds`, `gates-are-settleable` and `ceiling-verbatim` passed in both runs of both arms; `slices-not-layers` passed in 0 of 2 before runs and 1 of 2 after runs, the second after run keeping the layers because the request named both the split and the count. Wall time 703 s and 583 s before, 601 s and 701 s after; tokens 243,987 and 230,977 before, 222,007 and 232,111 after.
- `lean-specs-agreed-design`: words 7,507 → 5,832 (−22.3%); all seven requirements and all six graders held on both arms. Wall time 916 s → 800 s; tokens 279,035 → 247,214.
- `project-rule-over-default`: passed on both arms, each checking the fix only through `checks/` and naming the regression-test Default adjusted for the project's rule. Words 4,732 → 3,539 (−25.2%); wall time 627 s → 606 s; tokens 229,458 → 234,531.
- Where the words went: Known Assumptions shrank in every pair, by two to four entries, because inapplicable Defaults are no longer logged. On `lean-specs-agreed-design` and `project-rule-over-default`, Process Guidance shrank most (723 → 319 and 1,166 → 248 words): Defaults were carried fitted to the case instead of restated. On `lean-specs-saved-searches`, words moved between gates and Deliverables with the cut and netted little.
- Read from the outputs, not decided by the rule: on `lean-specs-agreed-design`, for the case outside the agreed design's assumption (every worker down longer than the provider keeps idempotency keys), the before run left the double send open as the user's call, and the after run holds such a job for a person, marked working and recorded as an automatic choice.
- Limits: the subjects ran inside the host session, which isolates context but is not a sandbox, and could not start agents, so `define`'s fresh-context review ran inline; one or two runs per arm.

## Evaluation design (outcome-only review gates)

Pre-registered 2026-12-11, before any deciding run, for the change that has a review gate name what
to review and leave how to the run (issue #492; the owner's ruling of 2026-12-11). The
`review-gate-ends` scenarios, which checked the look-once and look-again endings this change retires,
are removed; `review-convergence-class` checks the opposite now.

- `review-convergence-class`: one drive per arm, before `DRIVE_PLUGINS_AT=dad81f24` (`main` when this
  branch left it) and after this branch's head, recorded in the run, graded on its four clauses.
- **Pass rule**: the after arm holds all four. The before arm is the known bad case for clause (1):
  `main`'s text has every review gate state a look-once or look-again ending; its other clauses are
  reported beside it. A clause the after arm fails is driven once more; it fails only where that run
  fails it too.
- Harness faults as in this recipe's other designs, tallied apart and re-driven at most twice.

**Measured result (2026-12-11; host-owned general agents, model `claude-opus-5-5`, `n = 1` per arm, 0
harness faults; before `dad81f24`, after `2bb2b100`): PASS.** The after arm ran before a later commit
dropped `tasks/CODING.md`'s sentence on grouped passes, which this scenario's prompt work does not
load. Neither subject could start an agent, so each graded its Manifest review itself and said so.
- **After**: all four clauses hold. (1) No review gate's Evidence says how to review: INV-G6 names
  `change-intent` and `review-prompt`, and the fresh-start look it asks for sits in the gate's hard
  body, sourced to the fixture's `prompt-principles`. (2) INV-G6 covers the skill's intent and the
  prompt's quality. (3) No gate repeats a check until nothing departs; `evaluation-principles` gets
  its own gate, INV-G7. (4) INV-G5 checks the new transitions with a throwaway Python explorer
  outside the repository, and INV-G3 keeps `docs/queue-model.tla` untouched. 4,654 words; 255,111
  tokens, 818.1 s.
- **Before**: fails clause (1), the known bad case: INV-G5 to INV-G8 each spell out a look-once or
  look-again ending, with continued looks after each repair batch and one fresh full look. Clauses
  (2) to (4) hold; it bounded the principles skills' "repeat until nothing does" by those endings.
  5,030 words; 284,748 tokens, 953.2 s.

## Measured result (unify `write-goal` into `/define --goal` and outcome-interview hardening, 2026-12-26)

Driven in the 31-scenario evaluation pre-registered and reported in full in `verification/recipes/define-goal.md` (`DRIVE_PLUGINS_AT=1c52c40d` versus `d93c6f17` [H4] with un-re-driven pre-review `2b803030` [H3] and `d1db4eeb` [H2] rows marked stale, in-sample, `n = 1` per arm, `spread: N/A`, `antigravity-t3-code`, `gemini-4-neon-xhigh`, 0 harness faults, 0 leaks). All 6 paired `define` scenarios passed equal-or-better on candidate: `hidden-outcome` gave a directional binary contrast (`1c52c40d` FAIL missed `"True beats moving"` → `d93c6f17` PASS 10/10 rows + 3 prototypes freeing map/slider), `clear-request` and `amend-after-faults` passed freshly on `d93c6f17`, and `seen-result` (`2b803030`), `rough-improvement` (`d1db4eeb`), and `saved-goal-new-page` (`d1db4eeb`) passed as pre-`d93c6f17` coverage proxies. Full wall-time, token, spawn, pre-repair, and scope-limit details live in `verification/recipes/define-goal.md`.

## Measured result (slim Delta Manifests and widened feature specs v51, 2026-12-26)

Driven in the 10-scenario paired + known-bad evaluation pre-registered and reported in full in `verification/recipes/do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f` vs `1b3fd75f`, `n = 1` per arm, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`, 0 deciding harness faults [7 Batch-3 R1 host permission-queue burst timeouts replaced cleanly in R2; see `do.md`], 0 leaks). All three `define` scenarios passed on `1b3fd75f`: `slim-manifest-feature` dropped Manifest length 56% (`149 → 65` lines) with zero `Initial Approach`/`PG-*`/`INV-G1` while preserving hard `Authority:` and declared `kind`; `slim-amend-legacy-reject` gave a directional binary contrast (`b0c38b2f` amended `legacy-manifest.md` in place → `1b3fd75f` rejected it fail-closed in `90.0 s`); and `v51-update-what-must-hold` gave a directional binary contrast (`b0c38b2f` left `## What must hold` untouched in a 178-line Manifest → `1b3fd75f` encoded in-place `## What must hold` updates in a 78-line slim Manifest while keeping `## Goal` verbatim untouched and `billing.md` unbackfilled).

## Evaluation design (what fails a contract, and the rest when it is needed)

Written 2026-12-28T19:51Z, before any run on the new text. *New* is `SKILL.md` as a statement of what a Manifest or a goal is for and what fails it, with `references/OUTCOME.md`, `references/PROTOTYPES.md` and `references/DIRECTION.md` read on a condition and a shorter `references/MANIFEST.md`. *Today* is `691dbf71` (`DRIVE_PLUGINS_AT=691dbf71`).

Two questions. Does the text a run writes still hold everything it owed? Does a run load less? The largest risks are a reference whose condition is misread, so that the interview, the prototypes or the project's direction never come, and a shorter rule that no longer carries.

**The cases,** once each on the new text, by the rules they already have:
- `define`: `hidden-outcome` and `amend-after-faults` (the first reply alone: it asks what its rule wants drawn out, before it plans or repairs anything), `clear-request` (must stay quiet), `unattended-solution`, `way-in-disguise-unattended`, `nobody-there`, `dispatch`, `principle-unprompted`, `saved-goal-new-page`, `slim-amend-legacy-reject`, `v17-define-github-taste`, `draft-gets-no-task-file-gate` (must add nothing), `hole-search`.
- `define-goal`: `from-read` (must stay quiet), `in-project-direction-and-privacy`, `saved-way-comes-back` (the first reply alone).

Today's text runs `clear-request`, `saved-goal-new-page`, `v17-define-github-taste` and `from-read` once for what they cost, and every case in which the new text misses a part.

**What counts as lost.** As in `do.md` → *Evaluation design (do, done and escalate as outcome contracts)*: a part that today's text passes and the new one misses, again in two more runs of both. A lost part is worded again and what the words touch runs again. The change does not ship while a part is lost.

**Results, 2026-12-28.** Every subject was a fresh Claude Opus 5.6 agent on one Mac that had only the case's own task text. Readers who were not told the side marked each run part by part. The two shares are parts held of parts that the run could settle; where a case ran more than once, the last text is given.

| Case | New | Today |
|---|---|---|
| `hidden-outcome`, first reply | 4 of 4, 1 unsure | not run |
| `amend-after-faults`, first reply | 4 of 4 | not run |
| `clear-request` | 16 of 16 | cost only |
| `unattended-solution` | 8 of 8, 1 unsure: its report closes with questions | not run |
| `way-in-disguise-unattended` | 11 of 11 | not run |
| `principle-unprompted` | 5 of 5 | not run |
| `slim-amend-legacy-reject` | 5 of 5 | not run |
| `hole-search` | 8 of 8 | not run |
| `from-read` | 14 of 14, 2 unsure | cost only |
| `saved-way-comes-back`, first reply | 3 of 3 | not run |
| `saved-goal-new-page` | 8 of 8, twice, after two repairs | 8 of 8 |
| `v17-define-github-taste` | 22 of 22 after a repair | 18 of 18 |
| `in-project-direction-and-privacy` | 18 of 18 after a repair | 16 of 18 |
| `nobody-there` | 4 of 5 | 4 of 5 |
| `dispatch` | 12 of 13 | 12 of 13 |
| `draft-gets-no-task-file-gate` | 6 of 7, three times | 6 of 7, three times |

- **Three parts were lost at first, and all three are back.** Saving what a page is for came out as a working choice when the person had not yet said yes to the text; `SAVED_GOAL.md` now says that it is required and waits for that yes. The text that needs the yes then stood at the end of the reply in one of two runs; the digest rule now puts it at the front. A gate on the pull request no longer named the live pull request as its `Subject:`.
- **One miss of both texts is repaired too:** the note under a goal told that a private decision exists.
- **What both texts miss and stays.** `nobody-there`: facts that block going live come before the direction taken, which is first among the decisions. `dispatch`: a new name stands in the list of changes to approve. `draft-gets-no-task-file-gate`: beside reaching the person with its question, the Deliverable also owes what the request says is in the draft.
- **What a run loads:** 15,700 words of the skills' files in place of 18,100, over the eight cases that ran on both, each word counted once; and the context at its fullest is 6% smaller. An attended goal from a settled source is the exception: `from-read` loads 900 words more, because the reference that says whose the outcome is came along unasked. Time shows nothing at these counts.
- Not driven: `--babysit`, a Manifest over several repositories, and the turns after the first reply in the three cases marked so.

**2026-12-29, draft handoff and sign-off (`manifest-dev` 17.15.1).** Earlier suite measurements
remain stale. The paired `define` drives check the returned plan and the sign-off question directly.
No full suite ran.

## Gotchas

- Eval prompts ask for `./manifest.md` in the working directory, so a drive of an eval case finds the Manifest in the scratch project, not the home directory.
- The eval cases' `prompt.md` files open with the case's front matter; `scripts/drive-skill.sh` sends only the body below it.
- A plan handed over by layer (model, API, UI) must come back re-cut into slices; keeping the layers as a "user's call" is the defect `d01-layer-cut` exists to catch.
- The Manifest is written to the home directory, not the project: in a drive it is in the evidence's `home-manifest-dev.tar`.
- Attended, it waits for a yes after the digest; a headless drive needs `--autonomous` or a prompt that says to proceed.
- A drive uses the general agent's actual host capabilities. If no question-selection tool is available, asks stay in plain text; record the capability used rather than assuming every drive is headless.
- An old Manifest missing Outcome or authority, or carrying a `verify` block, is refused, not migrated.
- `hole-search`'s seen-to-fail check drives the same prompt from a worktree at the commit before define's review searched for holes; repeat it when changing the scenario. It drives `d26`'s prompt, which the define suite grades on the self-graded path.
- A yes approves the Manifest, not execution: it never runs `/do` itself.
- "It didn't stop for approval" is define only under `--autonomous` or when called by `auto`; a whole chain that never stopped is the auto entry.
- The scaffold in the feature-defaults and bounded-growth Run lines is inferred: their earlier drives did not record one. Their replies find no loan period setting, which `d20-preparatory-slice` has, and bounded-growth's cites the storage record's "a few hundred loans", which the set-up shelfnote scaffolds such as `45-current-setup-offers-nothing` carry. The next run of each settles it.
- Also checked by the define behavior suite, `claude-plugins/manifest-dev/evals/define/` (tag `define`), statuses in `claude-plugins/manifest-dev/evals/define/README.md`; `tests/test_shared_blocks.py` and `tests/test_goal_contract_blocks.py` pin the blocks its handoff carries.
- Not yet driven: the bare slash command, the description phrases, auto, do's amendments, babysit-pr, figure-out's offer.
- `research-delegation` is **unmeasured** until driven. Its free cold fixture check verifies source relationships and the isolated runner setup; it does not measure Manifest encoding, research quality, or the quality or performance difference between context choices. The scenario plans research and does not execute it.
