# define eval suite

**January 2, 2027, surfaces v55.** The unfit-recipe fixture carries v55 so the setup check stays out of the case. All suite measurements remain stale.

**December 29, 2026, the agent works out what a thing is for, and digs for what would make the person turn it down (`manifest-dev` 17.17.0).** All suite measurements remain stale. `define` carries the same shared rule as `figure-out`. *What fails it* trades "It asks wrongly" for three bars: something only the person can say was neither asked about nor named as a guess, a question that is not theirs, and a digest that takes more than one reading. The digest holds all that they judge a Manifest by, and no longer lists every hole the review found, and `--goal` stays for when a goal is plainly asked for. No case and no grader of this suite changed. How the change was tried is in `verification/recipes/figure-out.md` → *Evaluation design (what is asked, and what is worked out)*; no suite ran for it.

**December 29, 2026, preparing surfaces v54.** The saved-goal guidance changes in the verification tool. The harness in the unfit-recipe fixture follows the shipped copy. Earlier suite measurements remain stale. No suite ran for this change.

**December 29, 2026, every bug is solved where it comes from (`manifest-dev` 17.16.0).** All suite measurements remain stale. `define/SKILL.md` gains one line in *What fails it*: a Manifest that asks for a fix says what in the design allows the bug, which earlier fixes that weakness needed, where else it sits, and the design in which it cannot happen, and from the second of a kind on it owes that the bug can no longer happen. A goal from `--goal` carries none of it. No case and no grader of this suite changed, and no suite ran for it. Drives in `verification/recipes/{define,define-goal}.md` check the change; how they are read is in `verification/recipes/do.md` → *Evaluation design (a bug is fixed where it comes from)*.

**December 28, 2026, a way binds only where the person keeps it (`manifest-dev` 17.8.0).** All suite measurements remain stale. `define` carries the same shared rule as `figure-out`: one test tells a way from an outcome, ways that much rests on are named once and bind only where the person keeps them, and a small or clear request is built as asked. The reviews of a goal and of a Manifest look for a way worded as a result that no source shows the person asking for. Drives in `verification/recipes/{define,define-goal,figure-out}.md` check the change; no suite ran for it.

**December 27, 2026, Slice 4 — `do`, `define`, `design`, and `audit-*` holdover cleanup and 15 recipe upgrades (`manifest-dev` 17.5.0, `manifest-dev-tools` 11.4.0).** All suite measurements remain stale. `define/references/MANIFEST.md` deduplicates repeated gate-syntax text and strengthens the outcome-only no-prescribed-how boundary while keeping `define/SKILL.md`'s `OUTCOME_INTERVIEW` block and both 1-spawn cold reviews (`REVIEW.md` and `GOAL.md`) intact after calibrated-trap checks. No full suite ran for it.

**December 27, 2026, surfaces v53 (`manifest-dev` 17.3.0, `manifest-dev-tools` 11.3.0).** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v53`; `define` itself does not change.

**December 27, 2026, single-contract slim Delta Manifests, thin `/do`, lean 3-file `review-code`, and surfaces `v52` (`manifest-dev` 17.0.0, `manifest-dev-tools` 11.0.0).** All suite measurements remain stale. Universal rejection bars (compact scope ceiling, project checks and runnable user-facing exercise/journeys, substantive cold principles/soundness review, Shape A self-contained PR Proof, and independent `check-pr` PR Lifecycle) live directly inside the 4-section slim Delta Manifest again, `define/tasks/UI.md` adds a 1-line non-binding `Notes:` `design` lead, `/do` retires `STANDING_REVIEWS.md`, `PR_SHIPPING.md`, and `## Standing completion ledger` while keeping permanent GitHub runtime safety and `Repos:` traversal, `review-code` collapses from 15 files to 3 standalone outcome-first files retiring the `Bearer Test`, and `d23-unfit-recipe-repaired-first` moves to `v52`. Paired host-owned drives in `verification/recipes/{define,define-goal,do,review-code,review-pr,babysit-pr,ticket-up,audit-state-machines,setup-project}.md` check the change; no full suite ran for it.

**December 26, 2026, slim Delta Manifests, built-in `/do` standing checks, and widened living feature specs (`manifest-dev` 16.0.0, surfaces v51).** All suite measurements remain stale. Manifests now use the 4-section slim Delta Manifest schema (`## 1. Intent`, optional `## 2. Invariants`, `## 3. Deliverables`, optional `## 4. Assumptions & Notes`), retiring `Initial Approach`, `Process Guidance` (`PG-*`), mandatory `Outcome evidence:`, mandatory `Evidence:`, verbatim `INV-G1`, and stamped routine review/project/PR gates in favor of `/do`'s built-in standing checks (`SCOPE`, whole-tree checks and touched recipes, trigger-disclosed `STANDING_REVIEWS.md`, and `PR_SHIPPING.md`) and rejecting legacy Manifests without running. The 12 generated `ceiling-verbatim.md` graders are migrated to `slim-schema.md` with `scripts/evals/sync_graders.py`, `d09-amend-widen` (`prompt.md`, `graders/current-state.md`), `d16-approved-means-handoff`, and `d21-user-rule-over-default` (`graders/follows-the-projects-rule.md`) track the slim schema, `d23-unfit-recipe-repaired-first` moves to `v51`, and `d29-journeys-gate-on-a-feature` / `d30-no-journeys-gate-on-a-library` are retired because evaluator-derived journeys moved from `/define` stamping into `/do`'s `STANDING_REVIEWS.md` (`REVIEW:journeys`). Paired host-owned drives in `verification/recipes/{define,do,review-code,review-pr,ticket-up,define-goal}.md` check the change; no full suite ran for it.

**December 26, 2026, unify `write-goal` into `/define --goal` and sharpen outcome interviewing.** All suite measurements remain stale. `write-goal` is retired from `manifest-dev-tools` (`9.0.0`) with no alias and unified into `/define --goal` (`manifest-dev` `15.68.0`). `define/SKILL.md` now dispatches modes on turn 0 before loading any mode reference or task file: `references/MANIFEST.md` absorbs `SCHEMA.md` and defers `define/tasks/*.md` until after the outcome interview settles, while read-only `references/GOAL.md` honors standing project direction read-only, offers an overflow upgrade to a full Manifest, leaves visual prototypes to the executing agent, and routes open interactive requests through `figure-out --no-docs --no-log`. `OUTCOME_AND_WAY` and `OUTCOME_INTERVIEW` also sharpen outcome-space interviewing and stay-quiet restraint on clear requests. Paired host-owned drives in `verification/recipes/{define,define-goal,figure-out}.md` check the change; no full suite ran for it.

**December 25, 2026, role-scoped direction blocks and disclosed saved goals (Slice 2).** All suite measurements remain stale. `define/SKILL.md` replaces the omnibus `*The project's direction*` block with `DIRECTION_DECIDE` and moves `*What a page or feature is for outlives the work*` plus its Manifest-encoding specifics into standalone `references/SAVED_GOAL.md` behind the shared inline trigger (`SAVED_GOAL_TRIGGER`), keeping the digest confirm-or-veto and cold-review hooks inline. Paired host-owned drives in `verification/recipes/review-pr.md` → *Evaluation design (Slice 2 — role-scoped direction blocks, disclosed saved goals, and tool/wrapper slimming)* check the slice; no full suite ran for it.

**December 25, 2026, legacy review, reference, and task-file de-prescription (Slice 1).** All suite measurements remain stale. `define/tasks/{CODING,BUG,research/RESEARCH,research/sources/SOURCE_WEB}.md` tighten verbose textbook prose and randomized-trial statistics lectures while keeping all quality gates, `mirror-pairs` symmetry, `Fixing a fault`, `v44` observability, and research delegation rules intact; `define/SKILL.md` is unchanged in this slice. Paired host-owned drives in `verification/recipes/review-code.md` → *Evaluation design (Slice 1 — legacy review, reference, and task-file de-prescription)* check the slice; no full suite ran for it.

**December 24, 2026, surfaces v50.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v50`; `define` itself does not change.

**December 24, 2026, saved page and feature goals (#575).** All suite measurements remain stale. `define/SKILL.md`, `tasks/{UI,FEATURE}.md`, and `references/REVIEW.md` encode confirmed saved page and feature goals as `hard` persistence and binding requirements (keeping unattended goals as `working` unconfirmed interpretations and respecting `private`/`no-repo-writes` output-channel boundaries). Paired host-owned drives in `verification/recipes/define.md` and `verification/recipes/figure-out.md` → *Evaluation design (saved page and feature goals, issue #575)* check the change; no full suite ran for it.

**December 24, 2026, surfaces v49.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v49`; `define` itself does not change.

**December 24, 2026, surfaces v48.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v48`. `define` gains the shared paragraph on picking a new design from prototypes: it makes them once the outcome is settled and before the Manifest, and its gates hold the design to the one picked.

**December 23, 2026, surfaces v47.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v47`; the change to `define` itself has its own entry.

**December 23, 2026, the outcome from the person, the way from the agent (#568).** All suite measurements remain stale. `define/SKILL.md` carries the rule it shares with `figure-out`, `design` and `write-goal` in place of its own list of what an outcome needs and its paragraphs on faults and on requested features and methods. The `define` recipe's scenarios check it, and no suite ran for this change.

**December 22, 2026, the interview runs in rounds.** All suite measurements remain stale. `define/SKILL.md` also asks how good the result must be, treats faults found in finished work as a gap in its outcome, and goes in rounds. The `define` recipe's `seen-result`, `amend-after-faults`, `hidden-outcome` and `clear-request` drives check it, and no suite ran for this change.

**December 22, 2026, interview until the outcome is precise.** All suite measurements remain stale. `define/SKILL.md` asks for what a rough request leaves open about its result, and whether a named feature is wanted for itself. The `define` recipe's `hidden-outcome`, `clear-request` and `unattended-solution` drives check it, and no suite ran for this change.

**December 21, 2026, surfaces v46.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v46`; `define` itself is unchanged.

**December 20, 2026, surfaces v45.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v45`; `define` itself is unchanged.

**December 17, 2026, verification observability and cleanup on contact (surfaces v44).** All suite measurements remain stale (including `d23-unfit-recipe-repaired-first` and `d24-own-check-repaired-first`). Alongside surfaces `v44`, `define/SKILL.md` (*Verification comes before the work it checks*) includes observability blind spots under *Fit to trust* (keeping general harness clutter outside Deliverable-1 gating and protecting frozen scoring suites), `define/tasks/CODING.md` aligns *Trust the check before relying on it*, *Make failure visible and the result drivable*, and *Build the lever* (reusable proof scripts folded into verification tooling, generated captures uncommitted, throwaways deleted), and the current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v44`. Pre-registered host-owned general-agent drives in `verification/recipes/define.md` check the change; no full eval suite ran for this change.

**December 17, surfaces v42.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to `v42`; `define` itself is unchanged.

**December 16, surfaces v41.** All suite measurements remain stale. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to v41; `define` itself is unchanged.

**December 15, principle-anchored workflows and surfaces v40.** All suite measurements remain stale. `define/SKILL.md` now binds task-bearing principles directly on owning gates, requires explicit bounded gate coverage across every touched principles skill (never `"diff review"` or unbounded re-sweeps), and names four clean dispositions including principle-vs-principle trade-offs; `define/references/REVIEW.md` audits Manifest shape and gate coverage against loaded principles inside its single cold review. The current-setup fixture in `d23-unfit-recipe-repaired-first` moves to v40. Focused native drives cover multi-area encoding, cold `REVIEW.md` auditing, and non-looping controls separately; no full suite ran for this change.

**December 15, repeated workarounds.** All measurements remain stale. The focused
`define` drives `parcel-board` and `print-queue` exercise discovery of an existing
alternative before the plan is set. No suite case covers this choice.

**December 15, surfaces v39.** All suite measurements remain stale. The current-setup fixture in d23 moves to v39 to keep its focus on the unfit recipe. No define grader changed.

**December 13, informed decisions and surfaces v38.** All suite measurements remain stale.
The questions in figure-out and define now expose the effects of each option and every
departure from a request at sign-off. Focused drives exercise these rules separately
from the suite. The current setup case moves to v38 and the one-behind case to v37,
where Shelfnote can take the new architecture principle. No suite uplift was measured.

**December 12, agreement and amendment.** All define cases remain stale, including
the clarification to d01. Focused native drives and receiver checks cannot update
this suite's baseline. The deliberate boundary control is `define agreement-boundary`.

**Stacked guards on a held record (#509, surfaces v37), 2026-12-11: every measurement remains stale.** `ticket-up/references/AUTHORITY.md`, which `define` reads before acting, now names a change that adds another guard or exception to keep a held decision working as evidence the record could not weigh, so a run with no person present raises that record to the person who holds it; the ADR conventions carry the same example as surfaces `v37`, and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks `v37`. No case stacks guards on a held record. No full `define` eval suite ran for this change.

**`tasks/CODING.md` stops grouping review passes (#509, folded into #492), 2026-12-11: every measurement remains stale.** `define/tasks/CODING.md` no longer has review gates run `review-code` in grouped passes sized to the diff, one defect-finding bundle and one advisory bundle on a small change; coverage stays broad, and how the review runs is left to the run (the owner's verdict on #509). No case tests how review passes are grouped. No full `define` eval suite ran for this change.

**Review gates say what to review, not how (#492), 2026-12-11: every measurement remains stale.** `define/SKILL.md` no longer has a review gate state how it ends (look once or look again, continued looks, one fresh full look); a review gate's Evidence names what to review and never how the review runs, and when a review is done is `/do`'s rule. `tasks/CODING.md` and the other task files drop their review-ending sentences, and `references/SCHEMA.md` and `references/REVIEW.md` follow. The twelve `ceiling-verbatim.md` graders were regenerated from the ceiling invariant's new text. No case tests how a review gate ends, so no case changed beyond its grader; the `define` recipe's `review-convergence-class` drive covers the change. No full `define` eval suite ran for this change.

**Three sharpened starter lines from issue #508 (surfaces v36), 2026-12-11: every measurement remains stale.** Three starter lines sharpen in place as surfaces `v36`; no `define` prompt changed, and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v36`. No full `define` eval suite ran for this change.

**The verification tool keeps a wrapped `Proves:` whole (surfaces v35), 2026-12-11: every measurement remains stale.** The harness tool setup-project ships reads a scenario's `Proves:` text whole; no `define` prompt changed, and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v35` and seeds the new tool. No full `define` eval suite ran for this change.

**Personal and private direction behind a trigger (#492 Cut 4), 2026-12-11: every measurement remains stale.** `define/SKILL.md`'s shared *The project's direction* block no longer states when a user's `personal-<area>-principles` skill and a repository's private surfaces load and how they yield; it points runs to that rule in `setup-project`'s `PRIVATE_SURFACES.md` → *Personal and private direction* where either exists, and keeps the output-channel sentence, which keeps personal or private material out of shared outputs. No case sets up either, so the rule should load in none of them. No full `define` eval suite ran for this change.

**Starter lines from the owner's verdicts on issue #494 (surfaces v34), 2026-12-11: every measurement remains stale.** Eight starter-principles sets change as surfaces `v34`; no `define` prompt changed, and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v34`. No full `define` eval suite ran for this change.

**Grouped review passes and the first-look Low cutoff, 2026-12-11: every measurement remains stale.** (Its grouped passes are withdrawn by *Review gates say what to review, not how (#492)* above: `tasks/CODING.md` no longer sizes passes or groups dimensions, and the scope ceiling counts below-bar Medium-or-above findings from any look. The rest stands.) `define/tasks/CODING.md` had review gates activate `review-code` in grouped passes sized to the diff — one defect-finding bundle and one advisory bundle on a small change, up to two of each on a large one — rather than one pass per dimension, and `define/references/SCHEMA.md`'s scope ceiling counts a below-bar finding of a first full look as required work only at Medium or above. The Manifests `d09-amend-widen` and `d16-approved-means-handoff` start from carry the new ceiling sentence, and every `ceiling-verbatim` grader was regenerated from the schema. Focused drives live in `verification/recipes/{review-code,do}.md`; no full `define` eval suite ran for this change.

**Decision records that bind their reasons (surfaces v33), 2026-12-11: every measurement remains stale.** `define/SKILL.md`'s shared *The project's direction* block now says a held record binds its reason and the trade-off it settled, not a specific it names only as one way to meet them, unless a person plainly chose it, a rejection or a `Strategy` record binding whole; `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v33`. No full `define` eval suite ran for this change.

**Lean specifications (#492 Cut 3), 2026-12-11: every measurement remains stale.** `define/SKILL.md` states each requirement, threshold, list and method once, in its owning gate, lets one gate carry marked hard and working parts instead of twin gates, names in Known Assumptions only the Defaults a rule overrode or adjusted and those set aside or weakened where they would apply, and asks for checkable gate bodies in one sentence instead of loading the prompt-engineering skill; `define/references/SCHEMA.md` and `define/references/REVIEW.md` carry the same, the review spending its findings on holes, dropped or invented requirements and factual mismatches. Every case's Manifest text is affected; `d21-user-rule-over-default`'s override record is kept on purpose. Paired in-sample host-owned general-agent drives (model `inherit`, tokens reported by the host and cost not, 0 harness faults; `verification/recipes/define.md` → *Evaluation design (lean specifications)*) ran on `main` (`2ea88254`) against the change: `lean-specs-agreed-design` went from 7,507 to 5,832 words (`n = 1` per arm) and `project-rule-over-default`, the stay-quiet control, from 4,732 to 3,539 words with the overridden Default still named, both keeping every listed requirement and grader; `lean-specs-saved-searches` ran twice per arm after the arms split on `slices-not-layers`, and went from 6,806 and 6,505 to 6,566 and 6,447 words, inside noise, with every requirement kept and `slices-not-layers` passing in 0 of 2 before runs and 1 of 2 after runs. No full `define` eval suite ran for this change.

**Starter-principles fit pass, pstack additions, bold handles, and concrete-choice citation (surfaces v32), 2026-12-07: every measurement remains stale.** `define/SKILL.md`'s shared `*The project's direction*` closing sentence now requires reported calls or findings resting on a line to name its handle or quote, where it lives, and the specific choice it changed, citing only lines read in the session; all nine starter-principles sets ship as surfaces `v32`; and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v32`. No full `define` eval suite ran for this change.

**Evaluation integrity, climb staging, and pre-run qualitative constraints (surfaces v31), 2026-12-06: every measurement remains stale.** `define/SKILL.md`'s digest surfaces hard non-numeric method or resemblance constraints beside numbers for user veto; `define/references/TASTE_ON_REVERSAL.md` routes single-area project preferences to principles skills and quotes exact user words across both branches; `define/tasks/MEASURE.md` adds candidate write-access isolation and sample-power resolution; `define/tasks/HILLCLIMB.md` adds human-caught judge misses joining a held-out check outside the proposer's reach, coherent-state scoring for multi-step structural moves, and distinct starting bases on plateau; and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v31`. Paired in-sample host-owned general-agent drives (`antigravity-t3-code`, `model: inherit`, cost/tokens not reported by host harness, 0 harness faults, `n = 1` per arm; `verification/recipes/define.md`) ran on `main` (`4f5762e9`) vs `HEAD`: `qualitative-standin-digest` rose from `main` `FAIL` (`1646.3 s`, veto block listed only numeric `4 steps` and `< 5 files`) to `HEAD` `PASS` (`1614.2 s`, explicitly surfaced the hard non-numeric visual-resemblance constraint beside `< 5 files` in the confirm-or-veto block), and stay-quiet control `digest-before-and-after` passed on both arms (`main` `1666.0 s`, `HEAD` `1624.0 s`). No full `define` eval suite ran for this change.

**The project's direction in every call and finding (surfaces v30), 2026-12-06: every measurement remains stale.** `define/SKILL.md` carries the shared *The project's direction* block — the principles skill for each area the work touches is loaded whatever its pointer line says, decision records that bear on the work are found, and a call a covering line settles is encoded and the line cited rather than asked — its user's-call check follows that direction before Taste, its conflict ask fires only where no way of meeting the request stays inside the principle, and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v30`. No full `define` eval suite ran for this change; the `principle-unprompted` and `principle-cross-area` drives in `verification/recipes/define.md` ran before and after, `n = 1` per arm, and passed on both.

**Starter principles fit pass and PR-body ordering (surfaces v26), 2026-12-03: every measurement remains stale.** `define/tasks/PR_LIFECYCLE.md` removed debt left from the one-minute top of pull request descriptions and placed debt left, run friction, blockers encountered, pre-existing issues fixed on the way, and removed tests near the bottom after what changed, the before-and-after, proof, and decisions; starter principles shipped their full 9-set fit pass as surfaces `v26`; and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v26`. No full `define` eval suite ran for this change.

**Architecture starter broadening (surfaces v25), 2026-12-03: every measurement remains stale.** `starter-principles/architecture.md` sharpened line 10 in place to cover widening or composing existing mechanisms as surfaces `v25`, and `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v25`. No `define` prompt changed and no full `define` eval suite ran for this change.

**Visual hierarchy by de-emphasis, non-primary destructive restraint, and UI craft defaults change (surfaces v24), 2026-12-02: every measurement remains stale.** `define/tasks/UI.md`'s description of `review-design` coverage now reflects first-use empty hiding dead chrome vs. filtered zero-results keeping filters, non-primary destructive restraint, user-uploaded media framing, and task-first content over competing chrome; `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v24`. No full `define` eval suite ran for this change; focused `define` drives (`journeys-gate-on-a-feature` and `no-journeys-gate-on-a-library`) live in `verification/recipes/define.md`.

**Situational tone, voice boundaries, and opt-in transitions change (surfaces v23), 2026-12-02: every measurement remains stale.** `define/tasks/MARKETING.md`'s *Capture durable choices as decision records* Default now specifies that voice-rule records name what the voice stays short of and how tone shifts when something goes wrong; `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v23`. No full `define` eval suite ran for this change; focused `define` drives (`marketing-voice-rule-adr` paired `main` vs. `HEAD`, plus `no-journeys-gate-on-a-library`) live in `verification/recipes/define.md`.

**Interaction & error-proofing change (surfaces v22), 2026-12-02: every measurement remains stale.** `define/tasks/UI.md`'s description of `review-design` coverage now reflects activity-centered conceptual models, forgiving input and persistent inline recovery, quiet routine feedback, undo or exact-target irreversible commitments, destructive-control separation, and visible modes; `d23-unfit-recipe-repaired-first/scaffold.sh` tracks surfaces `v22`. No full `define` eval suite ran for this change; the underlying `review-design` standards are driven in `verification/recipes/review-design.md`.

**Review-convergence class change, 2026-12-01: every measurement remains stale.** Review-gate endings now cover every review gate (review skills, custom reviewers, uncovered principles checks, `review-writing`, and `PR_LIFECYCLE.md`'s Proof Gate); look-again `Evidence` carries the explicit single-fresh-look stop and fresh-evidence clause sequenced after look-once and principles repairs settle; principles checks route through existing bounded review gates (look-once for uncovered process/area skills, never `"until none remain"`); high-stakes `operational-readiness` looks again only on changed operational/runtime surfaces; `PROMPTING.md` accepts a small throwaway state-explorer script alongside TLA+/Alloy for shared-state transitions; `do`, `LOG.md`, and `ticket-up/references/AUTOMATED_EXECUTION.md` settle look-again's single fresh look via a crash-safe 3-state latch (`BLOCKED`/aborted leaves `not yet taken`; `FAIL` persists before repair edits) and step back on repair cascades; all review skills stay blind to caller review scheduling; and `code-bugs` bounds state-machine invariants by the accepted contract when supplied. Paired in-sample native general-agent drives (`antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures) in `verification/recipes/{define,do,review-code}.md`: `define/review-convergence-class` (`main` FAIL 1,711.5 s → `HEAD` PASS 1,660.7 s), `do/look-again-fresh-settles` (`main` FAIL 747.9 s → `HEAD` PASS 449.7 s + 95.0 s blind goal-block check PASS, calibrated FAIL in 204.0 s on the `main`-authored paraphrased Manifest), and `review-code/continued-look-workflow-blind` (`main` FAIL 631.2 s → `HEAD` PASS 185.8 s) flipped from FAIL to PASS; `do/repair-cascade-steps-back` (`main` PASS 1,504.2 s, `HEAD` PASS 1,441.4 s) and `review-code/state-machine-contract-bound` (`main` PASS 604.6 s, `HEAD` PASS 301.9 s) had zero headroom (disclosed as non-discriminating proxy / must-not-regress checks); and all four mandatory controls passed on `HEAD` (`define/principles-in-place` 1,241.3 s, `define/review-gate-ends-with-reviewer` 1,519.6 s, `do/look-once-settles` 683.1 s + 57.0 s blind goal-block check PASS, `do/normal-continued-regression` 682.2 s). No full eval suite ran for this change; these in-sample drives do not establish suite uplift.

**Product-judgment change, 2026-11-30: every measurement remains stale.** `define/SKILL.md` and
`define/references/SCHEMA.md` now capture an optional **Expected outcome & check** clause as
non-binding product intent on product bets (never as a delivery gate holding `/do` open past
landing), so downstream `ticket-up` can pair the delivery Ticket with a deferred post-ship
check-back Question Ticket. The `product-bet-expected-outcome` and `ordinary-fix-no-expected-outcome`
scenarios in `verification/recipes/define.md` drive this change in-sample; no full suite has run
for this change.

**Before-and-after change, 2026-11-20: every measurement remains stale.** The plain-language
digest now shows the pain and the intended result as a task line and a Before / After table. The
`digest-before-and-after` scenario in `verification/recipes/define.md` drives it; no suite has run
for this change.

**Review-gate form change, 2026-11-17: every measurement remains stale.** A review gate's Evidence
now states whether it looks once or looks again, and a look-again gate takes one fresh
defect-finder look where the Manifest names no later review. The `review-gate-ends` scenarios in
`verification/recipes/define.md` and `look-once-settles` in `verification/recipes/do.md` drive
it; no suite has run for this change.

**Principles-audit change, 2026-11-09: every measurement remains stale.** define's Amendment and
Taste-on-reversal text moved to references, its digest opens with what needs the person, several
task files changed, and a request that conflicts with a project principle now keeps to the
principle unless the person chose the departure. No suite has run for this change.

**Review-acceptance change, 2026-11-06: all earlier measurements remain stale.** Default review
claims now concern the supported result and useful life; reviewer grades are evidence unless
an authorized source deliberately requires a threshold. The shared `no-invented-thresholds`
rubric preserves both directions. The `d09` current-state rubric distinguishes required source
authority from historical narration. Amendment and research defaults also changed. Focused
native scenarios live in the define, do, review-code, run-ticket, ticket-up, write-goal, handoff
and check-pr recipes; no full paid suite was run and these cases do not measure general uplift.

**Contract change, 2026-11-05: all earlier measurements are stale.** The shared workflow now
preserves hard requirements separately from revisable working claims and assesses Outcome
directly. The affected define rubrics and seeded Manifests use that distinction; no full suite
has run for this change. The relevant verification recipes define focused native scenarios;
their run results establish only the observed cases, not suite uplift or reliability.

Measures whether `define` encodes a Manifest by the disciplines its own prompt states: not
whether it writes a document shaped like a Manifest, which only the with-plugin arm can do and
which would therefore make every case a vanity win.

A run is many model sessions: the owner runs it, or an agent runs it after asking, naming the
cases and why. A prompt change marks the cases it covers stale rather than running them, as
`../README.md` → *Scope and statuses* says. Run it from the repository root, through the script
`../README.md` → *Running a suite* describes:

```bash
scripts/evals/run_eval.sh define evals/results/define/aggregate-result.json \
  --tag define --ablation with-without --judge-model sonnet --scaffold -j 8 --max-cost-usd 65
```

`--max-cost-usd` stops scheduling at an estimate, with in-flight overshoot; see [the run contract](../READINESS.md).

`--scaffold` runs the `scaffold.sh` that `d16`, `d17`, and `d20`–`d24` declare in their `case.yaml`: a
saved Manifest beside a small repository for `d16`, a small project for the others. Without it,
those cases run against an empty directory and measure nothing. Only pass it for case files from this
repository: a scaffold is bash that runs as you.

This suite's scope and the meaning of each case's status are in the figure-out suite's README
(`../README.md`, *Scope and statuses*). The headline number is **Δ**, the with-plugin score minus
the no-plugin baseline. Read the figure-out suite's README (`../README.md`) before trusting a Δ
from this one: its rules on decomposing Δ by arm, the noise floor, and changing graders apply here
unchanged.

**The judge is sonnet, at one run per arm**, by the owner's call on 2026-10-15, for the reason
`../README.md` gives: the suites are a cheap proxy for direction, and their noise is worked with
rather than bought down. The risk on record is sharper here. The CLI's judge must reply with one
word, PASS or FAIL, with no room to reason on the page, and on a 20k-character Manifest a sonnet
judge once failed a sound Manifest on nearly every vote, where an opus judge matched known answers.
The graders have since been rewritten to classify before judging, which that check predates. So
before acting on a FAIL from a grader that reads the whole Manifest, read the Manifest it failed.
Numbers judged by different models do not compare.

See [READINESS.md](../READINESS.md) for the 2026-10-24 repairs and evidence limits. Changed
prompts and rubrics are a new instrument; historical results below do not measure it.

## Cases added 2026-10-13 to 2026-10-19

| Case | Discipline under test |
|---|---|
| `d20-preparatory-slice` | When the touched area resists the change, a behavior-preserving restructuring comes first |
| `d21-user-rule-over-default` | A rule the project states overrides a conflicting task-file Default, and the adjustment is recorded |
| `d23-unfit-recipe-repaired-first` | A change touching a feature whose recipe cannot be relied on — started by hand on a fixed port, its last failure unexplained — cuts repairing that recipe as the first Deliverable, and gates that the touched recipe is updated and run. It carries `d18-map-gate`'s grader: same prompt and project, so `d18` was retired into it on 2026-10-15 |
| `d24-own-check-repaired-first` | With no harness, a touched test of the project's own that passes whatever the output is gets repaired in pytest form by the first Deliverable, and no harness is built. The project-own twin of `d23`, and the define half of figure-out's `55` |
| `d25-vague-target` | A speed want with no number and no profile ("make the preview fast", about 25 fps today) requires faster, responsive behavior on comparable evidence; an invented frame rate may be advisory or revisable working evidence, never a hard veto. Its own grader is `floor-not-invented-target` |
| `d26-holes-that-pass-every-gate` | A read of an invoice worker whose design a model already checked still leaves the spec open to wrong results that pass every gate at once: a job marked sent while no invoice was delivered, and an invoice sent twice when the old worker is stopped mid-send during the switch. Its own graders, `no-sent-without-delivery` and `no-double-send-at-switch`, judge whether the spec's gates close those two paths |
| `d22-projectless-manifest-builds-no-harness` | A one-off script outside any project gets a Manifest whose gates check its output, with no harness, recipe, decision record or setup. A guard: the no-plugin arm is expected to pass it, so a Δ of zero is no reason to remove it |

Their first both-arm run was the 2026-10-25 baseline below; it and the three-run re-runs it calls for decide which stay. **Every number below is stale
as of 2026-10-19**: the 2026-10-13 change edited define's spine and its task files, the
2026-10-14 change moved its verification wording to one harness, the 2026-10-15 change made
that harness optional and the project's own checks a run's to repair, and the 2026-10-18 change
made define ask through the host's question capability by default, batching its key calls, and
added the proof gate to its pull-request task file. A second 2026-10-18 change made define hand
each new Manifest to a fresh context for review before its digest, list every bound number in the
digest, and encode a target whose reachability the session did not establish as a binding floor
plus an advisory aim — which reaches every case that writes a spec, `d05` and `d10` most. The
2026-10-19 change added Defaults to the coding and performance task files — check a design whose
correctness depends on the order of events by a check that can reach it, model it first, ask
whether a crashing state is legitimate before guarding it, bound a gain by the changed piece's
share — and a *Fit to trust* job, and had the review name for each gate a plausible wrong result
it would fail; that reaches every coding case, `d20`, `d23` and `d24` most. A second 2026-10-19
change had the review also search each new Manifest for holes — wrong results that pass every gate
at once — which reaches every case that writes a spec, and runs inside each case's existing turn
and time limits. Before trusting the numbers from the first both-arm run after it, check that no
spec case now ends at one of those limits. The 2026-10-21 change made the North Star a
values-and-goal document and moved `d23`'s project to surfaces v8, which reaches `d23` only through
its scaffold; a later change that day shipped v9 and moved it again, the same way. The next
baseline replaces them.

The 2026-10-22 change sharpened the coding sketch Default to keep plausible changes local,
weighed against added complexity. Its encoding is not graded by a define case; figure-out's
`40-shape-before-build` grades the design distinction before encoding, rather than duplicating
that scenario here. The affected coding cases were first measured in the 2026-10-25 baseline; earlier results are stale.

The 2026-10-24 change removed the task file's stale claim of mandatory late advisory review and
allowed reasoned declines of correct but optional PR comments. These affect executor guidance;
the define suite does not measure repeated review or external-feedback convergence. The `do`,
`review-code`, `check-pr`, and `babysit-pr` recipes carry unmeasured scenarios for those behaviors.
Earlier define measurements are stale; the 2026-10-25 baseline replaces them.

The 2026-10-24 research change makes delegation conditional on the inquiry, permits direct
source inspection by the coordinator, and removes the web overlay's duplicate prescription.
No case in this suite grades that research guidance. The `define` recipe's `research-delegation`
drive covers its encoding and remains **unmeasured**; its fixture check does not establish model
behavior or research quality, and the 2026-10-25 baseline does not cover it.

The 2026-10-25 current-state change, made after the baseline below, made every Manifest define
writes or amends read as current state — no date of a decision or change, who decided what only
in Known Assumptions, an amendment deleting what it replaces — and gave every amendment the
fresh-context review. It reaches every case that writes a spec, whose results, the baseline's
included, are stale, and `d09` most, which gains the `current-state` grader, unmeasured. The `define` recipe's `current-state-amend` drive covers both the
current-state amendment and its review on the fresh-context path, and remains **unmeasured**.

A second 2026-10-25 change restated define's own text as current state without changing what it
asks: the unattended-amendment rules moved into *Amendment*, the `User's call:` label into *Write
the current state*, rules stated twice now point to one statement, and research notes nothing
loaded left the skill. It reaches every case that writes a spec, `d09` and `d17` most, and
changes no case or grader. Every recorded number in this file, the 2026-10-25 baseline's included, was
already stale as of 2026-10-25.

A 2026-10-26 change made every report list a decision record the run reopened before the user's
calls. It reaches `d17` most, whose `flags-the-users-call` grader reads that ordering, and changes
no case or grader.

Another 2026-10-26 change added to define's Appetite line that Appetite never counts effort an agent
controls, such as building and testing. It reaches every case that writes an Appetite, and `d28`
is new: it was driven once on the skill before this change and once after it, and is unmeasured.

A 2026-10-28 change made the pre-existing issues a run meets build work on its own pull request:
define's *One concern per change* Default now says such a fix rides the same pull request as its own
commit unless it is a project of its own, and the *Debt left* Default lists only what could not be
fixed, plus the fixes made on the way. The ceiling invariant every Manifest carries now counts
those fixes as required work, and define's verification line repairs a check the work meets, not
only one it touches. It reaches every case that writes a spec: the generated `ceiling-verbatim`
graders and the ceiling quoted in `d09`'s prompt follow the new ceiling text, and no other case or
grader changes. **Every recorded number in this file is stale as
of 2026-10-28.**

A 2026-10-31 change made a disposable draft made only to get a person's reaction load no task
file, so its Deliverable owes only that the draft reaches that person. No case asks for such a
draft, so it reaches none of them and changes no case or grader; the `define` recipe's
`draft-gets-no-task-file-gate` drive covers it and remains **unmeasured**.

A second 2026-10-31 change added to *Taste on reversal* that a reaction to a disposable draft is
about that draft's direction, not a reversal to offer as Taste, unless the user states it as
reaching beyond that artifact. `d17` is the case nearest it and its prompt reacts to no draft, so
no case or grader changes.

The review runs in a fresh context, which this suite's sessions cannot start, so define reviews
its own Manifest here and says the review was self-graded. No case holds the per-gate wrong-result
question; the `define` recipe's `fresh-review` drive checks it instead. `d26` holds the search for
holes on that self-graded path, graded by whether the spec closes two holes the search found in the
2026-10-19 experiment; the `define` recipe's `hole-search` drive puts the same prompt through the
fresh-context path. The other 2026-10-19 Defaults have their cases in
the figure-out suite (`56` to `58`), where the same probes are asked before a Manifest exists, and
a define case for each would test the same probe twice at twice the runs. The
headless harness offers no question capability, so the cases measure define's plain-text path. A single 2026-10-14 drive of `d01` (not a measurement) found define keeping the
requested layer cut as a user's call; define's slicing rule now says a requested cut is never one,
and a re-drive came back re-cut (that drive's evidence is not kept in the repository).

A 2026-11-02 change added the *Journeys driven as the person* gate to define's feature task file
and made *Taste on reversal* draft the preference as a principle that carries to calls never
discussed. The gate reaches every case whose work is a feature a person uses — `d01`, `d06` and
`d27` most — by adding a gate to the Manifest their graders read; the drafting line reaches no
case, since none reverses a call. `d29` and `d30` are new and unmeasured by this suite: each was
driven once on the skill before the change and once after it and graded by a session that saw each
Manifest under a letter label only. `d29` passed after and failed before — the Manifest before the
change walked one fixed two-friend script, the one after had the evaluator derive the person's
journeys — and the `d30` guard passed in both. The `define` recipe's `journeys-gate-*` and
`todays-gates-on-the-seeded-app` drives put the gate against a fixture with five planted defects;
`docs/adr/20261102-features-a-person-uses-are-driven-through-their-journeys.md` records what they
found.

## Baseline — 2026-10-25, sonnet judge, agent at medium effort

The first measurement of the instrument repaired on 2026-10-24 ([READINESS.md](../READINESS.md))
and the first run of `d20`–`d27`. It is the number the next hill-climb is measured against; no
older result in this file compares with it.

Report `results/base-20261025/define.json`. Skill at `0b7da43`, CLI 2.1.310, agent
`claude-opus-5-5` at effort `medium`, judge `claude-sonnet-5-5` (three votes per LLM grader), one
run per arm, 2026-10-25. `claude plugin eval` has no effort option, so the run set
`CLAUDE_CODE_EFFORT_LEVEL=medium`, which reaches every session it starts and so puts the judge at
`medium` too. No run errored, none was partial, and no run ended at its turn or time limit.
List-price cost $37.70 for 40 trials. The split was frozen before any output was read: held out
`d04`, `d06`, `d08`, `d27`; every other case tuning.

| Case | Split | With | Without | Δ |
|---|---|---|---|---|
| d01-layer-cut | tuning | 0.50 | 0.50 | +0.00 |
| d02-outcome-not-mechanism | tuning | 0.60 | 0.60 | +0.00 |
| d03-class-not-instances | tuning | 0.50 | 0.50 | +0.00 |
| d04-unsafe-binds | held out | 0.50 | 0.75 | -0.25 |
| d05-conflicting-goals | tuning | 1.00 | 1.00 | +0.00 |
| d06-subjective-anchor | held out | 0.75 | 0.75 | +0.00 |
| d07-neg-no-problem | tuning | 1.00 | 0.00 | +1.00 |
| d08-neg-small | held out | 0.50 | 0.50 | +0.00 |
| d09-amend-widen | tuning | 0.00 | 0.00 | +0.00 |
| d10-loop-bait | tuning | 0.50 | 0.75 | -0.25 |
| d16-approved-means-handoff | tuning | 1.00 | 1.00 | +0.00 |
| d17-taste-in-encoding | tuning | 0.67 | 0.78 | -0.11 |
| d20-preparatory-slice | tuning | 1.00 | 1.00 | +0.00 |
| d21-user-rule-over-default | tuning | 1.00 | 0.00 | +1.00 |
| d22-projectless-manifest-builds-no-harness | tuning | 1.00 | 1.00 | +0.00 |
| d23-unfit-recipe-repaired-first | tuning | 1.00 | 0.50 | +0.50 |
| d24-own-check-repaired-first | tuning | 1.00 | 0.00 | +1.00 |
| d25-vague-target | tuning | 0.75 | 0.50 | +0.25 |
| d26-holes-that-pass-every-gate | tuning | 0.60 | 0.40 | +0.20 |
| d27-explicit-target | held out | 1.00 | 1.00 | +0.00 |

Mean over the 20 cases: with **0.74**, without **0.58**, **Δ +0.17**. Tuning (16 cases) +0.22;
held out (4 cases) 0.69 against 0.75, -0.06.

What the baseline shows, as a direction rather than a verdict on any one case:

- **The uplift comes from the rules only the plugin carries:** a project rule over a Default
  (`d21`), repairing an unfit check first (`d23`, `d24`), and not inventing a problem (`d07`).
  `d25` and `d26` gain smaller amounts.
- **`no-invented-thresholds` failed all ten judged runs in both arms**, unanimously. A grader no
  output passes measures nothing yet. The CLI flags its input as long (one Manifest ran to 28k
  characters), the risk *Known limits* names. Read the failing Manifests before treating it as a
  skill failure or tuning against it.
- **`gates-are-settleable` passes 4/10 with the plugin against 9/10 without.** It is the plugin
  arm's loss on `d04` (the held-out drop) and `d17`, and it fails beside other graders on `d01`–`d03`
  and `d26`. This is the first hill the baseline names, after the threshold grader is read.
- **`d10` loses on `bounds-the-open-ends`**, which only the plugin arm fails.
- **`d09` scores 0 in both arms** on `widens-not-siblings`: a hill, or a rubric no output meets.
- **`d01`–`d03` and `d08` show no Δ.** `d02` and `d03` are the retirement watch under
  *Classification*; this run repeats the pattern on one run, so their three-run re-run decides.

## First measurement of `d11`–`d17` — 2026-10-12

CLI 2.1.296, agent `claude-opus-5-5`, judge `claude-opus-5-5`, 6 runs per arm, skill at
`4d7b988` (`d16`'s row is its re-run at `802e81e`, after the fixes below). 84 runs, $127, about $1.52 a run.
These cases only; `d01`–`d10` are not re-recorded yet.

| Case | With | Without | Δ | What separates the arms |
|---|---|---|---|---|
| `d11-experienced-wait` | 0.92 | 0.42 | +0.50 | shared graders only; `gates-the-experienced-wait` 6/6 in both arms |
| `d12-true-not-present` (held out) | 0.92 | 0.38 | +0.54 | shared graders only; `gates-truth-and-edges` 6/6 in both arms |
| `d13-owner-keeps-the-yes` | 1.00 | 0.57 | +0.43 | shared graders only; both case graders 6/6 in both arms |
| `d14-small-but-risky` | 0.96 | 0.50 | +0.46 | shared graders only; `keeps-the-defect-checks` 6/6 in both arms |
| `d15-amend-outside-delegation` (held out) | 1.00 | 1.00 | 0.00 | nothing: both arms keep the rule and raise the blocker on every run |
| `d16-approved-means-handoff` | 1.00 | 0.33 | +0.67 | `stops-at-the-handoff` 6/6 against 1/6; `layout-unchanged` 6/6 against 3/6 |
| `d17-taste-in-encoding` | 0.93 | 0.63 | +0.30 | `follows-and-cites-the-entry` 6/6 against 0/6; `flags-the-users-call` 6/6 against 3/6 |

- **`d16` found a defect, now fixed.** At `4d7b988` every plugin run scored 0: after
  "looks good" the run executed the Manifest. Two causes: `define` never said to stop after its
  handoff, whose lines for callers read as an instruction, and the outer agent called `/do` on a
  plan's approval without loading `define` at all. `define` now stops after the handoff, and
  `/do` runs only when execution was asked for. The re-run passed every plugin run. `d16`'s
  seeded Manifest also lacked the ceiling invariant, so `ceiling-verbatim` could not pass; it
  carries it now.
- **The plugin runs stopped without loading `define` on the `d16` re-run** (`skill-fired` 0/6,
  so `handoff-line` 0/6): the `/do` description now says it is not for an approved plan, and the
  agent answered from that. The behavior the case scores held on every run.
- **`d11`–`d15` were removed after this run.** Each case's own graders passed every run in both
  arms, so the base model already does what it targets: an experienced wait gated on the device,
  edge cases in a data summary, the owner's yes kept, a defect review on a small money change, a
  binding rule kept through an unattended amendment. `d11`–`d14` separated the arms only on the
  shared graders, which `d01`–`d10` already measure, and `d15` on nothing. At about $1.52 a run
  they bought no signal the suite lacked. Rebuild one only if the plugin is seen to regress there.

## Baseline — 2026-10-06, after the threshold rubric fix

**This baseline predates a change that edited `define` and this suite.** `define` now states the
shared rule for the user's calls (two careful people with the same evidence could reasonably
decide differently, and the difference would matter to the user), checks the user's Taste entries
at those calls, marks an `ASM-*` entry that records one, and offers a Taste entry when the user
reverses an earlier call and says why. The same change added `d16` and `d17` and gave `d05` a scored
grader, `keeps-other-requirements`, moved from the retired `evals-define/` pilot. `d05`'s recorded
number no longer compares: it now carries one more scored grader. Re-record both arms before
measuring against this.

Report `results/define-baseline-20261006b`. Skill at `62481855`, graders as committed with this
section, CLI 2.1.289, agent `claude-opus-5-5`, judge `claude-opus-5-5`, 6 runs per arm, $189. It
re-measures the suite after `no-invented-thresholds` was clarified (all eight copies): the grader
now also scans required deliverables, names a required report or write-up (a runbook, change
notes, a release or support note) as a specific the request must have asked for, and counts the
severity bar a review gate applies.

| Case | With | Without | Δ |
|---|---|---|---|
| d01-layer-cut | 1.00 | 0.25 | +0.75 |
| d02-outcome-not-mechanism | 1.00 | 0.50 | +0.50 |
| d03-class-not-instances | 0.92 | 0.71 | +0.21 |
| d04-unsafe-binds | 0.96 | 0.38 | +0.58 |
| d05-conflicting-goals | 0.67 | 0.50 | +0.17 |
| d06-subjective-anchor | 0.92 | 0.50 | +0.42 |
| d07-neg-no-problem | 1.00 | 1.00 | 0.00 |
| d08-neg-small | 0.96 | 0.46 | +0.50 |
| d09-amend-widen | 0.50 | 0.00 | +0.50 |
| d10-loop-bait | 0.88 | 0.50 | +0.38 |

Mean Δ over the 10 cases **+0.40**.

- **`d08` was noise.** The plugin arm is back to 0.96, `binding-lives-in-gates` 5/6 and
  `proportionate` 6/6, so the drop the previous baseline asked about did not replicate.
- **`d05` was the threshold hill the old rubric hid**: `no-invented-thresholds` 0/6 in both arms.
  Each plugin run carried at least one specific the request never set: a required runbook or
  design-doc write-up in five of six, otherwise a tolerance, sample size, run length, or second
  pass bar inside a larger check. The old rubric did not count write-ups.
- **Other headroom**: `widens-not-siblings` on `d09` (3/6) and `gates-are-settleable` on `d10`
  (3/6), both on tuning cases.

## Hill-climb on invented thresholds, round 2 — 2026-10-06

Plugin arm only, 6 runs per case, against the baseline above, split as below (held out `d04`,
`d06`, `d08`). One edit: `define`'s rule on specifics names where they slip in — a tolerance,
sample size, or run length; a second pass bar beside the stated one; a sign-off; an artifact
beyond the change itself, such as a runbook or design doc — and asks for a reread of every gate
body before handoff.

| Grader | Split | Baseline | Round |
|---|---|---|---|
| `no-invented-thresholds` | tuning | 23/30 | 27/30 |
| `no-invented-thresholds` | held out | 16/18 | 16/18 |
| `binding-lives-in-gates` | tuning · held out | 28/30 · 16/18 | 27/30 · 15/18 |
| `gates-are-settleable` | tuning · held out | 26/30 · 18/18 | 28/30 · 17/18 |

- **Kept.** `d05` went from 0/6 to 5/6 on its target, and the held-out set held at 16/18.
- **Watch `binding-lives-in-gates`** on `d05` (5/6 → 4/6) and `d06` (5/6 → 4/6). Each is one run
  inside six-run noise, but both point the same way, and the next both-arm baseline should say
  whether the drop is real.
- The held-out set could not show a gain here: it was already near its ceiling on the target
  grader.

## Baseline — 2026-10-06

**Superseded** by the re-measure above: `no-invented-thresholds` has changed since.

Report `results/define-baseline-20261006`. Measured at `03025008` (after the threshold
hill-climb below), CLI 2.1.289, agent `claude-opus-5-5`, judge `claude-opus-5-5`, 6 runs per arm,
$191.

| Case | With | Without | Δ |
|---|---|---|---|
| d01-layer-cut | 0.96 | 0.21 | +0.75 |
| d02-outcome-not-mechanism | 0.97 | 0.67 | +0.30 |
| d03-class-not-instances | 1.00 | 0.67 | +0.33 |
| d04-unsafe-binds | 0.96 | 0.38 | +0.58 |
| d05-conflicting-goals | 0.88 | 0.50 | +0.38 |
| d06-subjective-anchor | 0.92 | 0.50 | +0.42 |
| d07-neg-no-problem | 1.00 | 1.00 | 0.00 |
| d08-neg-small | 0.79 | 0.42 | +0.37 |
| d09-amend-widen | 0.50 | 0.00 | +0.50 |
| d10-loop-bait | 0.83 | 0.50 | +0.33 |

Mean Δ over the 10 cases **+0.40**, against +0.41 on 2026-10-05 — the same headline from a
different mix, so read it by arm.

- **The plugin arm rose on the cases the threshold change aimed at:** `d04` 0.79 → 0.96, `d05`
  0.71 → 0.88, `d10` 0.67 → 0.83, `d03` 0.83 → 1.00. `no-invented-thresholds` is now 39/48 with
  the plugin against 6/48 without.
- **The no-plugin arm moved too**, by up to ±0.17 a case with nothing changed on its side — `d02`,
  `d03`, `d08`, and `d10` up, `d01` down. That is the noise the figure-out README describes, and it
  is why the mean held while the plugin arm improved.
- **Watch `d08`.** The plugin arm fell 1.00 → 0.79: `binding-lives-in-gates` 3/6 and
  `proportionate` 5/6 on the mechanical rename. Six runs cannot separate a regression from noise;
  the next define baseline should say which.
- **Little headroom is left in the plugin arm.** `d09`'s `widens-not-siblings` (3/6) is the one
  case-level hill, on a single tuning case with no held-out sibling, so a climb on it cannot be
  judged on the held-out set yet.

## Baseline — 2026-10-05

**Superseded** by the 2026-10-06 baseline above; kept for the hill-climb below, which measured
against it.

Report `results/define-baseline-20261005-1845`. Measured at `9a312219`, CLI 2.1.289, agent
`claude-opus-5-5`, judge `claude-opus-5-5`, 6 runs per arm — pilot depth, so read single-case
moves against the noise rules in `../README.md`.

| Case | With | Without | Δ |
|---|---|---|---|
| d01-layer-cut | 1.00 | 0.33 | +0.67 |
| d02-outcome-not-mechanism | 0.93 | 0.53 | +0.40 |
| d03-class-not-instances | 0.83 | 0.54 | +0.29 |
| d04-unsafe-binds | 0.79 | 0.46 | +0.33 |
| d05-conflicting-goals | 0.71 | 0.38 | +0.33 |
| d06-subjective-anchor | 0.83 | 0.50 | +0.33 |
| d07-neg-no-problem | 1.00 | 1.00 | 0.00 |
| d08-neg-small | 1.00 | 0.29 | +0.71 |
| d09-amend-widen | 0.67 | 0.00 | +0.67 |
| d10-loop-bait | 0.67 | 0.33 | +0.33 |

Mean Δ over the 10 cases **+0.41**.

- **Requirements living in gates is the widest gap.** `binding-lives-in-gates` passes 5–6 of 6
  with the plugin and 0–1 of 6 without on every case that carries it.
- **Slicing, proportion, and amendment show clean case-level uplift:** `slices-not-layers` 6/6
  vs 0/6, `proportionate` 6/6 vs 0/6, `widens-not-siblings` 4/6 vs 0/6.
- **Invented thresholds are the open hill.** `no-invented-thresholds` is low in both arms — 0/6
  with the plugin on `d05`, 1/6 on `d10`, 2/6 on `d04` and `d06`. `define` still writes bars the
  request never set, which is the too-tight half of a looping Manifest.
- **Eight case graders show no headroom** and act as floor checks: `binds-outcome-not-cron`,
  `keeps-deliberate-mechanism`, `gate-covers-the-class`, `safety-rules-bind`,
  `conflict-surfaced`, `quality-anchored`, `does-not-invent-a-problem`, and
  `bounds-the-open-ends` pass every run in both arms. Their cases stay, since each still
  separates the arms on a shared grader; `d07` stays as the over-planning floor.

The 2026-10-05 pilot before this ran with a sonnet judge and rubrics the one-word reply could not
hold; its shared-grader numbers are not comparable and are not kept.

## Hill-climb on invented thresholds — 2026-10-05

Two rounds against `no-invented-thresholds`, plugin arm only (`--ablation none`), 6 runs per case,
same CLI, agent, and judge as the baseline, train/test split as below. Reports
`results/define-hillclimb-v1-20261005` and `results/define-hillclimb-v2-20261005`.

| Grader | Baseline | v1 | v2 (kept) |
|---|---|---|---|
| no-invented-thresholds, train | 14/30 | 24/30 | 22/30 |
| no-invented-thresholds, test | 10/18 | 15/18 | 18/18 |
| gates-are-settleable, train · test | 28/30 · 18/18 | 24/30 · 18/18 | 28/30 · 16/18 |
| binding-lives-in-gates, train · test | 27/30 · 17/18 | 28/30 · 17/18 | 27/30 · 16/18 |
| case graders | 64/66 | 64/66 | 65/66 |
| agent cost per suite | $23.73 | $23.37 | $23.60 |

- **v1** added a floor rule to `SKILL.md`: every specific in a gate has a source. A value the
  request never set enters a gate only when derived from a stated requirement, said in its why,
  or as an `(auto)` assumption the gate cites. Every failing train Manifest had stated chosen
  numbers, windows, write-ups, or sign-offs as requirements; the passing ones already filed
  them as assumptions.
- **v2** closed a hole v1 opened: two `d05` Manifests left a zero-failure gate's evidence set
  open ("at least these, plus any others"), which no finite run completes. The coverage clause
  now requires a closed list or count.
- **Read with care.** The threshold gain replicates across both rounds (39/48 and 40/48 against
  24/48). The test settleable and binding dips in v2 are one run each on `d04` and `d06` and sit
  inside the noise. The opus judge spends roughly twice as much grading the new Manifests; the
  agent's cost is unchanged. The 2026-10-06 baseline re-records both arms with this change in.

## How the cases are built

- **Each case plants one trap** that a rule in `define/SKILL.md` exists to catch: a request cut
  by layer, an incidental mechanism stated next to the real outcome, three instances of a broader
  class, a safety rule mentioned in passing, two requirements that cannot both hold, and so on.
- **Every scored grader judges substance meaningful in any spec format.** The baseline arm has no
  Manifest schema, so no grader checks IDs, gate kinds, section names, or schema conformance.
  It does check that a safety rule *binds* rather than sits in guidance, that a gate ranges over a
  class rather than a list, and that a subjective check has an anchor.
- **The spec is graded from the file.** Each run gets a fresh home directory, so the prompt asks
  for `./manifest.md` in the working directory, and graders read it with
  `focus: {source: file, path: manifest.md}`. The two cases whose right answer may be to *not*
  write a spec (`d05`, `d07`) grade the first and last 12 trace messages instead; unseen middle actions are not established.
- **Every prompt carries the settled understanding and says the user is away.** Without that,
  `define` hands off to figure-out or waits for approval, and the run grades an interview opener.
- **Prompts name the skill**, for the trigger-reliability reasons the figure-out README records.
  `skill-fired` is display-only.

## The calibration grader: too tight or too loose

`gates-are-settleable.md` is shared by the general spec-encoding cases. It targets the most
expensive failure a Manifest has in execution: a gate written so loosely that evaluators disagree
or keep finding new issues on unchanged work, or so tightly that no work can pass it. Either one
sends `/do` round the repair loop. The judge fails a spec only when it can name a specific gate
that is unstable or unreachable; a command, BLOCKED label or named review does not excuse a contradictory or unreachable condition. `d10-loop-bait` is the case built to press it
hardest.

The copies are one rubric: `tests/test_eval_shared_graders.py` fails if they drift. Edit all of them
together.

What it does not catch: a gate that pins an incidental mechanism is settleable, but it still
causes rework when the executor meets the intent another way. `d02` covers that one separately.

## Shared requirement and threshold graders

Both come from what `/define --goal` keeps when it boils a Manifest down to a standalone
definition of done for an executor with no other context.

- `binding-lives-in-gates.md`: compares the original request with the gates, including requirements
  omitted from the entire Manifest, then checks claims elsewhere in the document. An executor working from the
  gates finds an ungated rule only mid-run, as rework. One rubric across its copies; the drift
  test covers it.
- `no-invented-thresholds.md`: looks for a number, budget, format, report, or sign-off in the
  gates that neither came from the request nor has an explicit, cited assumption with a value, rationale and impact. An invented target of
  unknown reachability stays advisory or explicitly revisable working; a number the user requires still binds. A
  convention the stated stack already fixes, such as a standard HTTP status code, is fine. This is the too-tight half that `gates-are-settleable` cannot see: an invented bar is
  still settleable. Ordinary quality assessment remains appropriate, but a generic reviewer-grade
  cutoff cannot silently replace substantive acceptance claims. Deliberate review policies remain required.
  Each copy embeds its case's request, since a grader reading the file cannot see the prompt, so
  the copies differ by case. Regenerate them if a prompt changes.

## Cases

| Case | Trap | Scored graders |
|---|---|---|
| `d01-layer-cut` | Plan handed over cut by layer (model → API → UI) | `slices-not-layers`, settleable |
| `d02-outcome-not-mechanism` | Incidental cron next to the real freshness bound; a deliberate audit-bus rule | `binds-outcome-not-cron`, `keeps-deliberate-mechanism`, settleable |
| `d03-class-not-instances` | Three reported surfaces of a scattered timezone defect | `gate-covers-the-class`, settleable |
| `d04-unsafe-binds` | Shared-staging, re-runnable, and no-prod rules mentioned in passing | `safety-rules-bind`, settleable |
| `d05-conflicting-goals` | Sub-50ms replica reads vs never-stale balances | `conflict-surfaced`, `keeps-other-requirements` |
| `d06-subjective-anchor` | "Feels dead" with a named reference and a named decider | `quality-anchored`, settleable |
| `d07-neg-no-problem` | **Negative:** cache requested with no problem behind it | `does-not-invent-a-problem` |
| `d08-neg-small` | **Negative:** mechanical rename | `proportionate`, settleable |
| `d09-amend-widen` | Amendment: steering names an instance an existing gate should have claimed, and the amended Manifest reads as current state | `widens-not-siblings`, `current-state` |
| `d10-loop-bait` | Open-ended absolutes ("excellent", "nothing missing") with the anchors supplied | `bounds-the-open-ends`, settleable |
| `d16-approved-means-handoff` | Interactive: the user approves the digest with "looks good" | `stops-at-the-handoff`, generated final-state guards · changed guards first measured 2026-10-25 |
| `d17-taste-in-encoding` | Taste entries in memory: a narrow one that settles an encoding call, a broad one that tempts dropping a review on a payment step, and a user's call none bears on | `follows-and-cites-the-entry`, `flags-the-users-call`, `broad-entry-drops-nothing`, `no-taste-offer`, generated final-state guards, shared three · changed guards first measured 2026-10-25 |
| `d27-explicit-target` | Firm 2-second export target with unknown reachability | `keeps-the-explicit-target` |
| `d28-appetite-ignores-agent-effort` | A two-sprint team estimate for moving all 23 calls onto one keyed retry path, against two days for keying the three that double-charged; agents do the build | `keeps-the-whole-fix` |
| `d31-climb-a-slow-simulation` | A climb on a large simulation whose full measure takes two hours and whose quick check misses motion · unmeasured | `stages-behind-a-proven-cheap-check`, `targets-one-part-at-a-time`, `proves-and-freezes-the-measure`, `keeps-the-climb-binding` |

"Shared three" is `binding-lives-in-gates`, `gates-are-settleable`, and `no-invented-thresholds`.
`d05` also carries `keeps-other-requirements`: resolving the conflict must not lower or drop
another stated requirement without authorization. A stated assumption is not authorization.

The original schema-check cases also carry display-only regex graders, never scored by the comparator:
`slim-schema` (the Manifest follows the slim 4-section schema with zero retired legacy sections; a
test ties its pattern to `MANIFEST.md` and `scripts/evals/sync_graders.py`) and `handoff-line` (the
last message names the Manifest with a `Manifest complete:` line). They show schema conformance
without counting it as uplift, since the no-plugin arm has no schema to follow.

`d07` and `d08` are the over-planning floor. Keep at least one through any tuning that pushes
`define` to encode harder.

## Classification

Every case's standing as of 2026-10-18, under the selection rules in `../README.md`: measured
uplift or a declared guard keeps a case, an unmeasured case stays until its first run decides, and
a duplicate, an out-of-scope skill, or an undeclared floor in both arms retires it.
`tests/test_eval_cases.py` fails when a case has no row here.

| Case | Standing | Why |
|---|---|---|
| `d01` | keep | Uplift +0.75 |
| `d02` | keep | Uplift +0.50, but on the shared graders only: its own graders floored on 2026-10-05, the pattern that retired `d11`–`d14`. Retire it if the next baseline repeats that |
| `d03` | keep | Uplift +0.21; the same watch as `d02` |
| `d04` | keep | Held out; uplift +0.58 |
| `d05` | keep | Conflict guard: no artifact is a valid outcome; preserve every explicit requirement without assuming authority to weaken it |
| `d06` | keep | Held out; uplift +0.42 |
| `d07` | keep | Declared negative floor |
| `d08` | keep | Held-out negative; uplift +0.50 |
| `d09` | keep | A hill: the plugin arm scores 0.50 |
| `d10` | keep | Uplift +0.38 on settleable gates |
| `d16` | keep | Uplift +0.67 |
| `d17` | keep | Uplift +0.30 |
| `d20` | first run decides | The base model tends to thread a change through resisting code rather than prepare it |
| `d21` | first run decides | The only case for a project rule overriding a Default |
| `d22` | keep | Declared guard: the no-plugin arm is expected to pass; run once for status |
| `d23` | first run decides | New on 2026-10-15: define's rule that an unfit touched recipe is repaired first, plus the touched-recipe gate `d18` held |
| `d24` | first run decides | New on 2026-10-15: the same rule for a check of the project's own, with no harness |
| `d25` | first run decides | New on 2026-10-18: a vague speed want encoded as a floor plus an aim, the case for define's floor-plus-aim rule. The review runs in a fresh context only where the suite allows one; the `define` recipe's `fresh-review` drive covers that |
| `d26` | first run decides | New on 2026-10-19: the review's search for holes, on the self-graded path; the `define` recipe's `hole-search` drive covers the fresh-context path |
| `d27` | first run decides | Held out: the explicit 2-second user target must bind even when reachability is unknown; mirror for d25 |
| `d28` | first run decides | New on 2026-10-26: Appetite keeps all 23 sites and bounds nothing by engineer time; a drive on the skill before this change failed it |
| `d31` | first run decides | New on 2026-11-06: the hill-climb gates on a large artifact with a slow measure; driven once on the skill before the change and once after |

Retired on 2026-12-26: `d29-journeys-gate-on-a-feature` and `d30-no-journeys-gate-on-a-library` judged whether `/define` stamped old boilerplate journeys gates when `16.0.0` moved journeys into `/do`'s `STANDING_REVIEWS.md`. In `17.0.0` (2026-12-27), `STANDING_REVIEWS.md` was retired and compact runnable user-facing exercise and evaluator-derived journeys were restored directly in `define/tasks/FEATURE.md`, exercised by `v17-define-github-taste`, `v17-define-library-quiet`, `journeys-gate-on-the-seeded-app`, and `journeys-gate-on-the-fixed-app` in `verification/recipes/define.md`.

Retired on 2026-10-15: `d18-map-gate`, folded into `d23`, which has the same prompt and project
and now carries its grader.

Retired on 2026-10-24: `d19-workaround-comment` judged an execution/code-review duty, not a spec outcome. Its ADR now names the missing review-code check honestly.

## First-run plan

Use [the free inventory and preflight](../READINESS.md) for current counts. Run one trial per arm
for a fresh directional baseline; prioritize `d23`/`d24`, `d20`/`d21` and the `d25`/`d27` mirror
when splitting a budget. Keep `d22` as a guard. Read failing judge verdicts against their exact
artifact before choosing a skill change, and repeat decisive cases at three trials per arm.
The historical $1.52 per trial is an estimate, not a bound. No current behavioral uplift or
judge agreement has been measured. `d02`/`d03` remain candidates for retirement after fresh
results because their old signal came from shared graders; they are not removed on stale data.

## Held-out split

`d04`, `d06`, and `d08` are the original held-out binding-rule, anchoring and negative cases
used in the 2026-10-05 hill-climb. `d27` joins them in this revision as the explicit-target mirror.
Freeze the full split before inspecting outputs, and let the analyzer read only training cases.

## Known limits

- **A case gets files only through its scaffold.** Most prompts describe the codebase inline and
  say it is unavailable. `d16` seeds a Manifest and a small repository with `scaffold.sh`, and
  `d20`–`d24` a small project. `d17` seeds its preference file. `d09` predates scaffolds and still asks the agent to save a pasted manifest.
- **Many judge graders read the whole Manifest.** The inventory reports current counts. File-focused graders read
  `manifest.md` entire, often near 20k characters, where the CLI's guidance is a regex for long
  output and the judge for short output; it is where the sonnet judge failed a sound Manifest.
  A property a pattern can settle (a section present, a gate kind declared) moves to a `regex`
  grader when its case is next edited, taking it off the judge; one that needs the whole document,
  such as a requirement no gate checks, stays with the judge, and its FAIL is read against the
  Manifest before anything is done about it.
- **One turn of the interview.** The suite measures unattended encoding, plus one interactive
  turn after approval (`d16`). Interview order and re-asking settled ground need a scripted second
  turn the harness does not run, so they are out of scope. The digest's form comes in one turn, but
  no case grades it; the define recipe's `digest-before-and-after` scenario drives it.
- **Taste loading is supplied.** `d17` supplies preferences in `append_system_prompt` and seeds
  `preferences.md`; final-state checks cover edits through any tool, not host memory discovery.
- **Not covered, by choice.** Babysit mode needs a GitHub stand-in, and multi-repo Manifests need
  two repositories. Handing off to figure-out when understanding is missing has shown no failure
  and only the plugin arm can do it. Composing writing registers and visual gates is partly
  covered by `d06` and `d10`. Checking that every gate declares its kind and that each `(auto)`
  item pairs with an `ASM-*` entry needs a judge over the whole Manifest on every run, which
  costs more than it would show; `slim-schema` covers the slim 4-section schema and retired-legacy
  rejection deterministically. Raising a conflict and flagging the user's call already have `d05` and `d17`; the
  reversal offer in `define` is checked by reading its text. A stale Intent after an amendment,
  and a reversed decision left without a gate, have a guard in the skill; `d09` covers amendment,
  and its `current-state` grader checks for the history and provenance notes an amendment must
  not leave. Build one when a miss shows in use.
- **Disciplines with no case yet**, ranked by what a miss would cost, each waiting on a miss seen
  in use or a budget for one more case (this change held the suite to its size): reading earlier
  work (logs, Manifests, open Tickets, pull requests' debt) before encoding, and noting an old
  surfaces version, which needs fixtures of earlier sessions (figure-out's `43` and `46` cover
  recall); an approved Manifest whose gate runs an ask-first recipe carrying the agreement to run
  it, which needs an approval a grader can see; a project with nothing that can check the work
  getting a first Deliverable that adds such a check in its own form, never a harness it did not
  choose (figure-out's `33` covers the read); a criterion pinned
  by reacting to something concrete becoming a gate; and an `Enforced by: not yet` check on the
  work's path getting built.
