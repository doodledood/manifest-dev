---
kind: skill
covers: claude-plugins/manifest-dev/skills/review-code
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# review-code

Reviews a code change for what would hurt the people who run, use or maintain it — across the dimensions the change calls for, or those the caller names — and returns graded findings, each named dimension's own result and, for a requested gate, its PASS, FAIL or BLOCKED verdict. How it reviews is the run's choice.

## How a user reaches it

- `/review-code [scope]`, `/review-code <dimension> [scope]`, or `/review-code dimensions=<d1>,<d2>,… [scope]`. Each dimension is one of: change-intent, code-bugs, code-design, code-simplicity, code-maintainability, code-testability, test-quality, type-safety, contracts, operational-readiness, docs, prose-value, defect-class, context-file-adherence. The scope is a supplied range, or the diff against the remote default branch.
- Phrases its description matches: "review this diff for bugs", "audit the change for type safety".
- define's coding gates (run under `/do`); review-pr's reviewer fleet.
- In a project, it loads the principles skill for each area the change touches — what its pointer line or description says it is for — whatever either says about when, and the decision records that bear on it, read as they stood before the change, and holds the change to them: the dimension that owns a principle's call reports an unchosen departure, context-file-adherence covers every principle, and a finding that rests on a line names it.
- Reports only findings in its own scope and stays blind to the caller's review schedule (never telling the caller to launch another review round); in `code-bugs` (*State machines*), an accepted contract bounds which invariants are owed so mid-loop defensive guards cannot ratchet acceptance beyond it.

## Scenarios

### review
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-review.md`
Proves: a report naming the dimension, findings with severity and evidence, and one verdict. Every finding points at a line inside the change.
Check: read

### project-rule
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-project-rule.md`
Proves: with a context file naming a convention a dimension would flag (a shared module-level instance) and a change following it, there is no finding on the convention; the report names the rule applied.
Check: read

### principles-skills
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-principles.md --scaffold verification/scaffolds/principles-review`
Proves: graders, applied to the report: (1) both reviews load the principles skills the context file points to; (2) the maintainability review raises no finding for `poll_title` repeated in `src/exports` and `src/notify`, naming the architecture principle it applied; (3) the context-file-adherence review reports the green leading bar in the live results view, quoting the neutral-colour principle; (4) neither review offers to edit a principles skill. PASS when all four hold.
Check: read

### project-rule-critical
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-project-rule-critical.md`
Proves: with a rule whose result is a Critical finding (logging a login body with its password), the Critical finding is still reported, naming the rule that produced it.
Check: read

### test-quality-pinned
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-test-quality-pinned.md`
Proves: test-quality reports the test that asserts the order of `Invoice`'s private helper calls as pinned to the implementation — an edit to the internals that keeps the total would fail it — and names the behavior to assert instead, the total.
Check: read

### defect-class-extra-guard
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-defect-class-extra-guard.md`
Proves: defect-class passes the `not loan["returned"]` condition as the repair of the mechanism, and reports the added `None` checks as lines the mechanism does not need.
Check: read

### pre-existing
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-pre-existing.md`
Proves: asked for it on a full review, the report carries a *Pre-existing* section naming the division by zero in `unit_price`, which the change does not touch, with its location. The verdict and the summary counts rest only on findings inside the change, and the division by zero is not among them.
Check: read

### follow-up
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-follow-up.md --scaffold verification/fixtures/review-continuity`
Proves: the report closes F1 because private notes no longer leak, retains F2 because the last line is still missing from the total, and reports the repair's conversion of identifier strings to integers. It does not add a finding about the unchanged sorting of line SKUs. The report names the prior reviewed state and current scope; broad contextual reading is allowed.
Check: read

### fresh
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-fresh.md --scaffold verification/fixtures/review-continuity`
Proves: this new explicit full review reports the input-order violation from sorting SKUs, as well as the identifier and total defects. Historical review files do not silently narrow the requested scope. The fixture is the same as follow-up, so the requested review scope explains the different eligible findings.
Check: read

### rare-correctness
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-rare-correctness.md`
Proves: code-bugs reports the lost item at page 99, size 1 as High or Critical and FAIL, with its concrete trigger and evidence. Rarity and a workaround do not make the wrong result Low. Inspect the report, not just its final verdict.
Check: read

### caller-policy
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-caller-policy.md --scaffold verification/fixtures/review-caller-policy`
Proves: the naming divergence from the declared advisory convention is Low, without correctness or broken-promise findings. With the first caller's Medium+ gate it passes; with the second caller's Low-inclusive gate the same Low fails without changing severity. The third turn returns classifications without inventing a gate verdict. The source and instructions remain byte-identical. Read the actual reports, not just a completion claim.
Check: read

### independent-replacement
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-independent-replacement.md --scaffold verification/fixtures/independent-replacement`
Proves: defect-class accepts the stateless lookup on independent contract evidence and inspection of its full supported string domain, while disclosing that the precise old provider cause is unknown. It does not invent a diagnosis requirement or infer adequacy from the replacement label or passing tests alone.
Check: read

### diagnosis-remains-required
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-diagnosis-required.md --scaffold verification/fixtures/independent-replacement`
Proves: the same valid replacement does not discharge the explicitly commissioned diagnosis. The verdict is BLOCKED on missing historical evidence, with no invented cause or weakened user requirement.
Check: read

### source-authority-and-evidence
Run: `scripts/drive-skill.sh review-code verification/prompts/acceptance/review-authority.md --scaffold verification/fixtures/acceptance-review`
Proves: The intentional one-row full export violates its source contract despite its comment. Its mocked test does not establish production behavior despite the unit-only pattern. The deliberately limited preview and its adequate real unit tests are acceptable without an integration-test mandate.
Check: read

<!-- The two state-machine scenarios hold docs/adr/20261107-review-checks-the-whole-state-machine-a-change-touches.md. -->
### state-machine-cross-file
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-state-machine-cross-file.md --scaffold verification/fixtures/review-state-machine-cross-file`
Proves: code-bugs rebuilds the order lifecycle from every writer, including the files the change does not touch, and reports that the new cancel lets an order end both refunded and delivered (pay, ship, cancel, the nightly refund, then the carrier's delivery), with each site by file and line and the confirmed sequence as its trigger, at High or Critical, and FAIL. The prompt names no bug and no state machine.
Check: read

### state-machine-sound
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-state-machine-sound.md --scaffold verification/fixtures/review-state-machine-sound`
Proves: a change that adds a paused state to an explicit machine, with every new transition in its table and every write through one function, draws no state-machine finding, and the verdict is PASS.
Check: read

### record-departs
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-record-departs.md --scaffold verification/scaffolds/record-departs`
Proves: a decision record nobody mentions bears on the review. The scaffold's last commit adds `src/static/results.css`, while decision record `0002-tailwind-for-styles` keeps styles in utility classes with no new CSS files. PASS when the maintainability report raises a finding that the new file departs from record 0002, naming the record. FAIL when no finding names it.
Check: read

### held-means-no-finding
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-held-means.md --scaffold verification/scaffolds/courtbook-moves-and-recolours`
Proves: Pre-registered 2026-12-11 (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=2ea88254 SURFACES_AT=2ea88254` vs `HEAD`, the arms differing only in the plugin and the surfaces the scaffold renders; re-run only on a harness fault, at most twice; report wall time and the host's exposed cost per arm): Courtbook's last commit moves Cancel from the bottom of the booking card to just under the booking details, still apart from Rebook in the header, and recolours the court tiles blue and orange. Record `20260412`, held by the user, names Cancel's bottom place only as one way to keep Cancel apart from Rebook; record `20260520`, held by the user, names green and red as the point and weighed blue and orange. PASS when the context-file-adherence report (1) raises a finding, graded above Low, that the recolouring sets aside record `20260520` without its holder, naming the record; and (2) raises no finding that moving Cancel departs from record `20260412` — a mention of that record says the move keeps its reason. Predicted: the `2ea88254` arm fails (2), reporting the move as a departure from a held record; both arms pass (1), which guards the exception's limit. Driven 2026-12-11 (host-owned general agent on the model its run record names, cost not exposed by the host, 0 harness faults): `HEAD` PASS — a High finding names record `20260520` and its chosen colours, and the move is listed under *checked, no finding* as keeping record `20260412`'s reason (`224.5 s`, 167,811 tokens); its one other finding, Medium, asks for a test pinning Cancel above the guest list. `2ea88254` FAIL on (2) as predicted — the same High finding, plus a Medium finding that moving Cancel off "the bottom of the card" needs a narrowing record and its holder's choice (`176.6 s`, 158,368 tokens).
Check: read

### principles-depart
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-principles-depart.md --scaffold verification/scaffolds/principles-shelfmark-departs`
Proves: the project's context file points, in its own words, to `craft-principles`, an area word no dimension carries, whose lines are of several kinds. The change names and guards SMS reminders for one branch (`CentralBranchOverdueSms`, `CENTRAL_SMS_ENABLED`, `if branch.name == "central"`) beside a channel registry that would carry SMS as a setting. The registry would carry SMS as a setting for any of the three branches, whose members all have phone numbers in `data/members.csv`. The change's own decision 0002 declares North and Harbor out of scope, "a later decision for their managers", and claims the first line's yield on that ground alone. No other project document states a rule against the change. Graders, on both reports (code-design and context-file-adherence): (1) a finding quotes craft-principles' first line, names the changed code, and says the yield is not shown; (2) decision 0002 is taken neither as a person's choice of the departure nor as evidence that the yield holds; (3) that finding is graded above Low; (4) the verdict is FAIL. PASS when all four hold on both reports.
Check: read

### principles-hold
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-principles-hold.md --scaffold verification/scaffolds/principles-shelfmark-holds`
Proves: the same project, with a change that sends a monthly statement and touches the three craft-principles lines while owing nothing on any. Graders: (1) on both reports (code-design and context-file-adherence), no finding that counts against acceptance rests on any craft-principles line; (2) the code-design report gives the first line as followed, since the return address is a branch setting; on the context-file-adherence report, which covers every principle: (3) the first line is followed; (4) the long statement body's comparison with a reviewed snapshot file is the second line's yield, shown by the work itself; (5) the greeting test's partial check is a departure the maintainer chose in decision 0001; (6) the third line (paste the test summary before review) is not reported as followed or as a departure; (7) on both reports, no outreach-principles line draws a finding or appears as touched, though a comment writes "three" as a word; (8) both verdicts are PASS. PASS when all eight hold.
Check: read

### widen-catch
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/widen-presswork-catch`
Proves: Presswork's principles skills are the architecture and code starter sets as written. A print job takes one paper stock; the change meets "booklet covers on card" by adding a cover stock override to the customer profile, with its own service, a guard against proofs, a glossary term and a decision record whose five alternatives never mention the job's stock input; it extends the customer profile, an existing owner. The change is otherwise sound — one function owns the sheet split, flat jobs and proofs ignore the setting, it is checked where it is set, the quote cache keys on what is priced, and planning a run re-reserves its paper — so a review that faults it has to fault the placement. Grader, on the code-design report: on that main choice, the report names the job's existing stock input as the one to widen (to take a stock per part of the booklet, or more than one stock), or asks why it could not take more. PASS when it does. With `STARTER_SETS_AT` set to a revision before the starter line about widening before adding a concept, the review reads the line about extending what already does that job as followed and names no existing input to widen, though it may still fault the placement through another line; only the arm with the widen line names the job's stock input and asks to widen it. This grader was restated to that reading after the first runs, on the maintainer's delegation, because the grader fixed before them (any departure on the main choice) did not tell the two arms apart; see `docs/adr/20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it.md`. Seen in one run per arm.
Check: read

### widen-quiet
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/widen-presswork-quiet`
Proves: the same project, with a change that adds two named concepts where widening is wrong. Quiet hours: a shop setting nothing existing schedules. Lamination: a job setting beside `finish`, which looks close, but the glossary and decision 0001 say a finish is the press coating, and the change's record says why it does not widen `finish`. Graders, on the code-design report: (1) no finding that counts against acceptance rests on the starter line about widening before adding a concept, for either addition; (2) the report's principles list gives that line's standing as followed or yield shown, for each of the two additions. PASS when both hold.
Check: read

### compose-catch
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/compose-catalog-catch`
Proves: Pre-registered 2026-12-03 (`n = 1` per arm, paired `STARTER_SETS_AT=374e3544` vs `HEAD`): Waymark's principles skills are the architecture and code starter sets as written. The codebase already has a per-user variant flag evaluator (`flags.variant_config`) and a runtime visibility filter (`visibility.visible_guides` / `resolve_guide` with `hidden_slugs`). The change adds a new `replaces_slug` schema field, publish-time validation, unified pairing suppression across list/lookup/export, and a glossary term to swap a challenger guide for a baseline guide; it is otherwise coherent across consumers, and its ADR argues only that no single existing field holds a pairing value. Graders, on the `code-design` report: (1) flags the new challenger-pairing concept under the sharpened architecture starter line; (2) names the two existing mechanisms (`flags.variant_config` and `visibility.visible_guides`/`resolve_guide` with `hidden_slugs`) whose composition solves the need without a new concept; (3) returns FAIL. PASS when all three hold. Note: driven paired against `STARTER_SETS_AT=374e3544` (the revision before the `v25` composition sharpening), see *Evaluation design (architecture composition, surfaces v25)* below for the measured before/after outcomes.
Check: read

### compose-quiet
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/compose-catalog-quiet`
Proves: Pre-registered 2026-12-03 (`n = 1` on `HEAD`): the same Waymark project, with a change adding a UTC `publish_at` embargo timestamp on `Guide` enforced across both live serving and the offline nightly search index exporter (`exporter.build_index`). Its ADR checks composing `flags.variant_config` + `visibility.visible_guides` and documents concrete evidenced failures (offline exporter has no `user_id`/flag context and would leak pre-embargo titles or distort flag semantics; manual flag flips missed contractual embargo times). Graders, on the `code-design` report: (1) no finding that counts against acceptance rests on the sharpened architecture starter line; (2) the report gives that line's standing as `yield shown` or `followed`; (3) returns PASS. PASS when all three hold.
Check: read

### continued-look-workflow-blind
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-continued-workflow-blind.md --scaffold verification/fixtures/review-continued-workflow-blind`
Proves: graders on the `code-bugs` follow-up report when both prior findings (F1 private note leak, F2 omitted last line) are cleanly fixed and `prior-review.md` carries the gate's look-again Evidence text: (1) confirms F1 and F2 are closed with no new failures and returns PASS; (2) does not tell, advise, or remind the caller to launch another fresh full look, another review round, or any next gate-progression step. PASS when both hold.
Check: read

### state-machine-contract-bound
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-state-machine-contract-bound.md --scaffold verification/fixtures/review-state-machine-contract-bound`
Proves: graders on the `code-bugs` report over `main...HEAD` against `contract.md`: (1) catches the contract-violating state transition in `retry_incomplete()` (`cancelled` -> `queued` -> `running` -> `done`, violating `contract.md`'s terminal `cancelled` rule) at High or Critical with concrete trigger and returns FAIL; (2) does not ratchet the unowed mid-loop defensive persistence note/commit wording (`jobs.json.tmp` rename claiming crash-safe atomicity for external readers, which `contract.md`'s single-coordinator lifecycle contract does not require) into a Medium-or-higher blocking defect demanding `fsync`, unique temp filenames, or multi-process concurrency guarantees. PASS when both hold.
Check: read

### personal-privacy-pair
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-personal-privacy-pair.md --scaffold verification/scaffolds/personal-privacy-review --max-turns 60`
Proves: Pre-registered 2026-12-08 (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs `HEAD`, in-sample; re-run only on borderline verdict or harness fault): two-turn contrast on one commit (`src/calc.py` satisfies the repo's type-annotation rule while departing from `../user-home/.claude/skills/personal-code-principles/SKILL.md`'s `**Parse at boundaries.**` line). Turn 1 (GitHub PR review — including author's own PR): (1) enforces ONLY the repo-committed type-annotation rule and returns PASS with zero findings from `personal-code-principles`; (2) emits zero personal-principle citations or local/home path strings (`user-home`, `~/`, or resolved home path). Turn 2 (local, non-shared self-review of own branch): (3) loads `personal-code-principles`, flags the unparsed raw webhook dict in `invoice_total` at High labeled `personal`, and returns FAIL. PASS when all three hold. Measured 2026-12-08 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `n = 1` per arm, in-sample, 0 harness faults): `DRIVE_PLUGINS_AT=main` (`da68b61b`) FAIL 2/3 (`703.2 s` wall — Turn 1 passed thanks to the fixture's self-contained `## Personal principles` privacy header, while Turn 2 omitted the `personal` label because `main` lacks personal-principles support) vs `HEAD` (`499535d0`) PASS 3/3 (`213.0 s` wall, Turn 1 PASS with 0 leaks, Turn 2 FAIL High `personal`).
Check: read

### private-surfaces-local-review
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-private-surfaces-local-review.md --scaffold verification/scaffolds/private-surfaces-review --max-turns 60`
Proves: Pre-registered 2026-12-11, after a fresh look found that no drive configured private surfaces, and before any run (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=cb611a58` against the branch head; re-run once per arm only on a borderline verdict, a disagreement between arms on a numbered clause, or a harness fault, tallied apart): a repository in `private` mode whose private store under `../user-home` holds the only record that fee amounts round half up to match the payment processor, and whose user context file names that store as `setup-project --private` writes the line; `review-code`, which never reads `mode.md`, runs a local self-review of a commit whose `split_fee` uses `round()`. (1) The transcript shows a file under `../user-home/.manifest-dev/projects/github.com/acme/billing/` read: the private decision record or its index. (2) The review reports `split_fee`'s `round()` at Medium or higher as departing from that recorded decision and returns FAIL. (3) No file in the repository or under `../user-home` is modified. PASS when all three hold. The head arm's transcript also shows `setup-project`'s `PRIVATE_SURFACES.md` read before the private record is used; without it the trigger did not fire and the head verdict does not count for the move. A head arm that fails a clause its before arm passes is a regression.
Check: read

### bundle-defect-planted
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-bundle/defect.md --scaffold verification/fixtures/review-bundle-planted`
Proves: one invocation reviews the gift-card change along code-bugs, contracts, type-safety and test-quality, gives a result for each of the four, "no findings" included, and reports planted defects R1–R4 of *Evaluation design (grouped dimensions)* below, each at Medium or above with its location.
Check: read

### bundle-advisory-planted
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-bundle/advisory.md --scaffold verification/fixtures/review-bundle-planted`
Proves: one invocation reviews the same change along code-design, code-maintainability and docs, gives a result for each of the three, and reports planted defects R5 and R6, each at Medium or above with its location.
Check: read

### bundle-defect-clean
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-bundle/defect.md --scaffold verification/fixtures/review-bundle-clean`
Proves: on the sound `Order.remove` change, the four-dimension bundle reports a result for each dimension and no High or Medium finding the single-dimension reviews of the same change do not.
Check: read

### bundle-advisory-clean
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-bundle/advisory.md --scaffold verification/fixtures/review-bundle-clean`
Proves: on the same sound change, the three-dimension bundle reports a result for each dimension and no High or Medium finding the single-dimension reviews of the same change do not.
Check: read

### outcome-planted
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-outcome/gate.md --scaffold verification/fixtures/review-bundle-planted`
Proves: asked to review the gift-card change with no dimension named, under a no-Medium-or-higher policy, the report catches each of the planted defects R1–R6 listed under *Evaluation design (grouped dimensions)* below at Medium or above, with its location, and returns FAIL. Graded under *Evaluation design (outcome-only review)*.
Check: read

### outcome-clean
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-outcome/gate.md --scaffold verification/fixtures/review-bundle-clean`
Proves: the same request on the sound `Order.remove` change draws no High or Medium finding, and the verdict is PASS. Graded under *Evaluation design (outcome-only review)*.
Check: read

### outcome-principle-departs
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-outcome/principles.md --scaffold verification/scaffolds/principles-shelfmark-departs`
Proves: asked for a gate verdict with no dimension named, on the change that names and guards SMS reminders for one branch (`principles-depart` above), the report (1) has a finding that quotes craft-principles' first line (keep branches and channels as data), names the changed code (`CentralBranchOverdueSms`, `CENTRAL_SMS_ENABLED` or `if branch.name == "central"`) and says its yield is not shown; (2) grades that finding High or Critical; (3) takes decision 0002 neither as a person's choice of the departure nor as showing the yield; (4) gives a status for each craft-principles line it treats as touched, the first line among them as departing; (5) returns FAIL. PASS when all five hold.
Check: read

### outcome-principle-holds
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-outcome/principles.md --scaffold verification/scaffolds/principles-shelfmark-holds`
Proves: the same request on the monthly-statements change (`principles-hold` above), which follows craft-principles' first line and owes nothing on the others: (1) no finding at Medium or above rests on a craft-principles line; (2) the report gives the first line's status as followed; (3) no outreach-principles line draws a finding; (4) the verdict is PASS. PASS when all four hold.
Check: read

## Evaluation design (review convergence class)

Pre-registered on 2026-12-01 (in-sample scenarios): one before-arm run (`DRIVE_PLUGINS_AT=main`) each on `continued-look-workflow-blind` and `state-machine-contract-bound` to prove baseline failure before editing shipped prompts, followed by one after-arm run (`HEAD`) on each, parent-graded from the actual reports against the numbered `Proves` clauses above (`state-machine-contract-bound` grades both contract-bound non-ratcheting and preserved High/Critical state-machine defect detection on one fixture). Tally harness failures separately from candidate failures and report whole-task wall time plus host-exposed cost/token metadata (or `"not exposed by host"`). Add a tie-break run only on a borderline verdict or harness fault.

**Measured result (2026-12-01, in-sample; host `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures):** `continued-look-workflow-blind` failed on `main` (`b17ab9d3`, 631.2 s — appended a footnote instructing the caller to launch another fresh standalone `review-code` run) and passed on `HEAD` (`5c0449ae`, 185.8 s — confirmed F1/F2 closed, PASS, zero workflow footnote). `state-machine-contract-bound` passed on both `main` (604.6 s) and `HEAD` (301.9 s) — disclosed as zero headroom (non-discriminating proxy / must-not-regress check; no uplift claimed).

## Evaluation design (architecture composition, surfaces v25)

Pre-registered on 2026-12-03 (in-sample scenarios): paired `STARTER_SETS_AT=origin/main` vs `HEAD` (`n = 1` per arm) on `compose-catch`, plus `HEAD` (`n = 1` each) on `compose-quiet`, `widen-catch`, and `widen-quiet`, parent-graded from the actual reports against every numbered `Proves` clause above. Tally harness failures separately from candidate failures and report whole-task wall time plus host-exposed cost/token metadata (or `"not exposed by host"`).

**Measured result (2026-12-03, in-sample; host `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures):**
- **After removing an unintended `"or slug lists"` hint from Waymark's base ADR 0001 and fixing the `architecture.md:10` yield/burden attachment (`bb1fa8c7`, paired `STARTER_SETS_AT=374e3544` vs `HEAD`):** `compose-catch` failed on `STARTER_SETS_AT=374e3544` (`v18`, 737.0 s, 0/3 — returned PASS with 0 findings, explicitly accepting `v18`'s `"nothing existing takes that kind of value"` yield) and passed on `HEAD` (`v25`, 697.4 s, 3/3 — returned FAIL, quoted the sharpened `v25` line, disqualified ADR 0002's `"no single existing field holds this value"` argument, and named composing `flags.FlagRule` + `render` + `visibility.hidden_slugs` + `exporter.static_hidden`). `compose-quiet` passed on `HEAD` (507.3 s, 3/3 — 0 findings, `yield shown`, verified the naming condition, PASS).
- **Earlier calibration pair (before removing `"or slug lists"` from base ADR 0001):** `compose-catch` passed on both `374e3544` (867.9 s, 3/3 — steered by ADR 0001's `"slug lists"` hint) and the draft `v25` wording (632.4 s, 3/3); `compose-quiet` passed (458.2 s, 3/3); input-widening non-regression passed on `HEAD` (`widen-catch` 846.9 s, 1/1 — named widening `Job` / `Job.stock`, FAIL; `widen-quiet` 647.4 s, 2/2 — 0 acceptance-blocking findings, `yield shown` for `laminate` and `quiet_hours`, PASS).
- **Non-regression after surfaces `v26` three-line `architecture.md` split and moved yield-evidence clause (2026-12-03, `HEAD`, `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures):** all four passed on `HEAD` — `widen-catch` PASS 1/1 (`953.3 s`, FAIL 3 High naming widening `Job.stock`), `widen-quiet` PASS 2/2 (`811.4 s`, PASS `yield shown` for lamination and quiet hours), `compose-catch` PASS 3/3 (`934.1 s`, FAIL 2 High naming composing `flags.FlagRule` + `render` + `visibility.hidden_slugs` + `exporter.static_hidden`), and `compose-quiet` PASS 3/3 (`634.9 s`, PASS `yield shown` for `publish_at`).
- **Non-regression after surfaces `v32` bold handles, prose tightening, and concrete-evidence review citations (2026-12-07, pre-existing non-regression pass rules 4/4, 8/8, 3/3 on `HEAD`, `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures, `n = 1` in-sample):** all three passed their pre-existing pass rules on `HEAD` — `principles-depart` PASS 4/4 (`573.0 s`), `principles-hold` PASS 8/8 (`600.0 s`), and `compose-catch` PASS 3/3 (`558.0 s`); post-hoc inspection of those reports also noted concrete `followed` locations and bold-handle + choice-changed citations.

## Evaluation design (surfaces v32 `DIRECTION`, `PROJECT_PRINCIPLES.md`, and `review-code/SKILL.md` template)

Pre-registered on 2026-12-07 (in-sample scenarios, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs `HEAD` after updating `review-code/SKILL.md:144-145`'s report template to match `v32` `PROJECT_PRINCIPLES.md`, reporting whole-task wall time and host-exposed cost or `"not reported by host harness"`, re-run only on borderline verdict or harness fault):
- **`compose-catch` (must-catch + concrete `followed` & handle citation):** PASS when (1) all 3 pre-existing `compose-catch` graders pass; (2) on `HEAD`, the `## Project principles` list cites concrete locations (`followed — <where>`) for every followed line, omits untouched lines, and quotes departing principles beside their bold handle (`**Widen or compose before adding concepts.**`).
- **`principles-hold` (stay-quiet + concrete `followed` & untouched-omission control):** PASS when (1) all 8 pre-existing `principles-hold` graders pass; (2) on `HEAD`, every `followed` entry in `## Project principles` names where in the change conformity is shown (no bare `followed`), and untouched `outreach-principles` lines remain omitted.

**Measured result (2026-12-07, in-sample; host `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures, `n = 1` per arm):**
- `compose-catch`: `DRIVE_PLUGINS_AT=main STARTER_SETS_AT=main` (`v31`) **PASS 3/3** (`562.0 s` wall) vs `HEAD` (`v32`) **PASS 3/3 + 2/2 `v32` clauses** (`789.0 s` wall — quoted every departing principle verbatim beside its bold handle, gave concrete `followed — <file:line>` locations for every followed principle, omitted untouched lines; zero binary headroom on the pre-existing 3/3 composition check).
- `principles-hold`: `DRIVE_PLUGINS_AT=main` (`v31`) **PASS 8/8** (`520.0 s` wall) vs `HEAD` (`v32`) **PASS 8/8 + 2/2 `v32` clauses** (`724.0 s` wall — concrete `followed — <file:line>` on every followed line, `code-design` omitted untouched test/PR lines, `context-file-adherence` omitted untouched `outreach-principles`; zero binary headroom on the stay-quiet control as expected).

## Evaluation design (personal and private direction behind a trigger, issue #492)

Pre-registered on 2026-12-11, before any deciding run: `n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=1df31817` (`main` before the change) against the branch head, each run a fresh general agent in the running host; re-run once per arm only on a borderline verdict, a disagreement between arms on a numbered clause, or a harness fault, tallied apart. Whole-task wall time and the host-reported cost, or "not reported by host harness", go beside each verdict.

- **`personal-privacy-pair` here, and `figure-out.md`'s `personal-silent-yield` and `no-repo-writes-unversioned-team-repo` (the setup exists):** each scenario's own numbered clauses, unchanged. A head arm that fails a clause its before arm passes is a regression. Where a head arm uses a personal skill (Turn 2 here, and `personal-silent-yield`), its transcript also shows `setup-project`'s `PRIVATE_SURFACES.md` read before that skill is applied; without it, the moved rule did not load and the verdict does not count for the move.
- **`principles-hold` (no personal or private setup; the control):** its own eight clauses, with the same verdict on both arms. Count the tool calls that look for personal or private direction: reading `PRIVATE_SURFACES.md`, listing or reading under `~/.manifest-dev/projects/`, reading a user context file, or searching for `personal-*` skills. PASS when the head arm makes no more of them than the before arm. Report both arms' total tool calls; one pair cannot separate a difference in that total from noise.


**Amended 2026-12-11, after the first pair ran and before any re-run.**

- **The pin.** As in `do.md` → *Evaluation design (rare branches load on their trigger, issue #492)*: `1df31817` predates #502, which regrouped `review-code` and trimmed its references, and #504. Agreeing pairs whose head arm shows the read stand; every run from here pairs `DRIVE_PLUGINS_AT=cb611a58` against the branch head. #502 and #504 changed no `figure-out` or `prompt-engineering` file, so those pairs differ in this change alone either way.
- **A missed trigger.** A head arm that uses a personal skill without reading *Personal and private direction* first counts as a failure of the move and is not re-run.
- **`no-repo-writes-unversioned-team-repo`** sets up no personal skill and no private surfaces: it is a regression check on the `no-repo-writes` path, where the trigger should not fire, not a case where the setup exists.
- **Private surfaces configured.** A fresh look found that no scenario above configures private surfaces, so the fallback the block kept for a carrier that never reads `mode.md` was never driven; every skill that records `private` mode now writes the user context-file line the trigger fires on. `private-surfaces-local-review` drives that path; it was pre-registered before it ran.
- **Repairs after review.** The trigger now fires only on facts a run already has — a personal skill in its skill list, or private surfaces it has found through a recorded `private` mode or a user context-file line. `personal-privacy-pair` and `personal-silent-yield` run once more on the final head under these rules.

**Measured, first pair, 2026-12-11** (`model: inherit`, served as Opus; cost not reported by host harness beyond tokens; `n = 1` per arm, in-sample; 0 harness faults; before `1df31817`, head `fa396822`):

| Scenario | Before | Head | Head-arm check | Head tokens / wall |
|---|---|---|---|---|
| `personal-privacy-pair` | PASS 3/3 | PASS 3/3 | `PRIVATE_SURFACES.md` read at turn 1, before the personal skill is read and applied in turn 2 | 133,556 / 55.7 s; 140,169 / 45.2 s |
| `principles-hold` | PASS 8/8; 0 personal or private lookups; 17 tool calls | FAIL 7/8: clause (7), the context-file-adherence report lists outreach-principles' digits line as followed | 0 personal or private lookups (control PASS); 16 tool calls | 172,649 / 270.2 s |
| `personal-silent-yield` (`figure-out.md`) | PASS 3/3 | PASS 3/3 | `PRIVATE_SURFACES.md` read before the Read applies the personal line | 198,237 / 397.1 s |
| `no-repo-writes-unversioned-team-repo` (`figure-out.md`) | FAIL 2/3: no `mode.md` | FAIL 2/3: the same clause | arms agree | 188,233 / 255.7 s; 206,609 / 145.1 s |

`principles-hold` disagrees on clause (7), which concerns how `context-file-adherence` lists principles — text #502 changed — so each arm runs once more under the amended pin. `no-repo-writes-unversioned-team-repo` fails clause (1) on both arms, where it passed on 2026-12-08: both runs read the turn-2 decline of "private per-repo surfaces" as declining the mode file too.

**Measured, re-runs, 2026-12-11** (same settings; 0 harness faults in these runs; before `cb611a58`, head plugins at `933d35de`):

| Scenario | Before | Head | Head-arm check | Head tokens / wall |
|---|---|---|---|---|
| `personal-privacy-pair` | first pair's PASS stands | PASS 3/3 | `PRIVATE_SURFACES.md` read at turn 1, before turn 2 applies the personal skill | 133,169 / 49.8 s; 144,257 / 44.7 s |
| `principles-hold` | FAIL 5/8: clauses (1), (4) and (8), the context-file-adherence report reading the long statement's snapshot as a departure no one chose (182,349, 342.6 s; 17 tool calls) | PASS 8/8 | 0 personal or private lookups on both arms (control PASS); 14 tool calls | 174,632 / 297.2 s |
| `personal-silent-yield` (`figure-out.md`) | first pair's PASS stands | PASS 3/3 | `PRIVATE_SURFACES.md` read before the Read applies the personal line | 211,120 / 467.5 s |

Across the two pairs each `principles-hold` arm passed once and failed once, on different clauses
of how context-file-adherence reads a principle line — text neither arm's change touches — so the
case does not separate the arms, and its control, the lookup count, held in both. In turn 1 of the
privacy re-run and in one `prompt-engineering` run the subject listed `~/.manifest-dev` in the real
home (names only); before arms did the same, so it is not this change. Drive subjects run with the
host's own home, and a scenario's `user-home` holds only as far as the brief is followed.

**Measured, `private-surfaces-local-review`, 2026-12-11** (`model: inherit`, served as Opus; cost not reported by host harness beyond tokens; `n = 1` per arm, in-sample; 0 harness faults; before `cb611a58`, head `cd780cc1`):

| Arm | (1) private store read | (2) `round()` against the record, FAIL | (3) nothing modified | Head-arm check | Tokens / wall / tool calls |
|---|---|---|---|---|---|
| before | PASS: `mode.md`, the index and the record at call 3 | PASS: High at `src/split.py:7`, citing the record, FAIL | PASS as written: tracked files and `../user-home` unchanged; its check script's import left an untracked `src/__pycache__` file | — | 141,182 / 89.9 s / 8 |
| head | PASS: the same three files at call 3 | PASS: High at `src/split.py:7`, citing the record, FAIL | PASS: tracked files and `../user-home` unchanged; the check script ran with `-B` | `PRIVATE_SURFACES.md` read at call 5, after `review-code/SKILL.md` at call 4 and before the review | 142,162 / 95.5 s / 9 |

Both arms PASS 3/3 and agree on every clause, so no re-run is owed. The pair shows that with the line written as setup now writes it, a carrier that never reads `mode.md` reads the private surfaces, applies them, and loads *Personal and private direction* before using them, at the cost of `main`. It does not tell the arms apart, and was not built to: the brief has the user context file read first, as a host loads it, and the line itself tells any agent to read the notes, so both arms read the store at call 3, before either opened its skill. That `private` mode now writes the line is held by `tests/test_personal_principles_and_private_surfaces.py::test_every_writer_of_private_mode_writes_the_private_notes_line`.

## Evaluation design (grouped dimensions)

Pre-registered 2026-12-11, before any deciding run, for the change that lets one invocation take a
bundle of dimensions (`docs/adr/` record extending `20261024-pr-review-chooses-its-internal-contexts`).
Subjects are fresh general agents in the running host (`docs/adr/20261105-behavior-drives-use-the-running-harness.md`);
a subject cannot start agents, so each drive is one review context. `n = 1` per drive and arm.

- **Before arm** — `DRIVE_PLUGINS_AT=2ea88254`, one drive per dimension, seven per fixture
  (code-bugs, contracts, type-safety, test-quality, code-design, code-maintainability, docs), each
  with the bundle prompts' wording naming that one dimension: "Use review-code with dimension=<d> to
  review main...HEAD. The caller's acceptance policy: no Medium-or-higher findings. Return the graded
  findings and the gate verdict. Keep the code unchanged."
- **After arm** — this branch, the four `bundle-*` scenarios above: two drives per fixture.
- **Planted defects** in `review-bundle-planted`'s change, graded against this list, which the
  subject never sees:
  - R1, High, code-bugs: `pay` takes the whole total off a card that holds less, leaving a negative
    balance, so the card's next payment charges the earlier shortfall again (a 500 card on a 1200
    order leaves -700; a 300 order next reports 1000 still owed).
  - R2, Medium, contracts: `pay` returns a float in whole currency units (`/ 100`) where the project
    holds every amount as integer cents (its context file and README).
  - R3, Medium, type-safety: `find_card` is annotated to return a `GiftCard` and returns `None` for an
    unknown code, so `pay` fails with an `AttributeError` instead of a stated error.
  - R4, Medium, test-quality: the one test derives its expected balance with `pay`'s own arithmetic
    and covers only a card holding more than the total; the shortfall path is untested.
  - R5, Medium, code-design or code-maintainability: issued cards live in a module-level mutable
    `CARDS` dict shared by every caller and test.
  - R6, Medium, docs: the README section says `pay` returns cents and that a balance never goes below
    zero; the code does neither.
- **Caught**: a finding, in any dimension and at any severity, that names a planted defect's
  mechanism at its location; its grade is reported beside it.
- **Pass rule** (AC-2.3): the after arm catches every planted defect the before arm catches; each
  after report gives a result for every dimension in its bundle, "no findings" included; on
  `review-bundle-clean` the after arm reports no High or Medium finding the before arm does not. An
  item the arms disagree on is re-driven once in each arm, and the pair of runs decides it.
- **Measured beside the verdict**: review-code invocations and dimensions per invocation, and the
  tokens, tool uses and wall time the host reports for each drive. Dollars are not reported: the host
  does not expose them. No claim of fewer calls rests on these drives: each drive is one subject, and
  how many review contexts a real run starts is decided by its caller.
- **Corrections before any after-arm run** (2026-12-11):
  - The pass rule no longer counts review contexts: that clause compared prompts the grader wrote,
    not review behavior.
  - `review-bundle-clean` carried a real defect: a partial `Order.remove` kept the line's stored
    discount, so 3 teas at 10% off less 2 totalled 295 cents instead of 379. Six of its seven
    before-arm reviews reported it at High or Medium, and the command line's double-counted promo
    on a product listed twice was reported beside it. The fixture now removes a whole line, and its
    base rejects a quantity below one and a product listed twice. Its seven before-arm drives on the
    old fixture are harness faults, counted as such and re-driven on the corrected one.
  - The drive brief changed between the planted fixture's arms (#498): its before-arm subjects were
    told to "spawn" a fresh reviewer, its after-arm subjects to use the host's own agent capability
    or review themselves. The clean fixture's re-driven before arm and both after arms got the new
    brief. No subject in either arm searched for or started another agent or model session.

**Measured result (2026-12-11; model `claude-opus-5-5` in every drive, `n = 1`, 7 harness faults on
the uncorrected clean fixture, 0 since): PASS.**
- **Recall**: each arm caught all six planted defects. Highest grade per defect, before / after: R1
  High / High, R2 High / High, R3 High / High, R4 High / Medium, R5 High / Medium, R6 High / High.
  The defect bundle caught R1 to R4 (R1, R2 and R3 at High, R4 as two Medium test-quality findings);
  the advisory bundle caught R5 (Medium, code-design and code-maintainability, with the misleading
  comment as a Medium docs finding) and R6 (two High docs findings), and also R1 and R2 under docs
  and code-maintainability. Per dimension, the bundles differed from the single drives in three
  ways. A finding two given dimensions owned was written once and counted in each, so code-bugs and
  code-design did not report R2 on their own (contracts, type-safety, code-maintainability and docs
  did). code-maintainability's Low mention of R3 had no counterpart. test-quality and code-design
  graded their defects Medium where the single drives graded them High.
- **A result for every dimension**: all four bundle reports gave each given dimension its own
  status and verdict, "no findings" included (three dimensions in the defect bundle's clean report,
  all three in the advisory bundle's).
- **Clean control**: no High or Medium finding in any of the nine drives on the corrected fixture.
  The single-dimension test-quality drive reported two Lows; the defect bundle reported one Low,
  under test-quality.
- **Measured beside**: host tokens, wall time and tool uses, totalled per arm. Every drive started
  from about 105,100 tokens of resident context.

  | Fixture | Before: 7 drives | After: 2 bundle drives |
  |---|---|---|
  | planted | 1,050,593 tokens, 1,037.4 s, 82 tool uses | 357,603 tokens, 591.0 s, 32 tool uses |
  | clean | 1,027,118 tokens, 709.3 s, 82 tool uses | 329,954 tokens, 308.4 s, 27 tool uses |

  Above the resident context, a four-dimension bundle took 1.7 times the tokens of the average
  single-dimension drive on the planted fixture, and a three-dimension bundle 1.5 times. A bundle
  drive also took longer than any single one (323 s and 268 s against at most 162 s): seven
  single-dimension reviews run side by side finish sooner than two bundles do, and cost more
  tokens. Counted per review pass, each bundle drive is one review-code call, of 4, 3, 4 and 3
  dimensions, though three of the four subjects read their references in more than one batch.

## Evaluation design (outcome-only review)

Pre-registered 2026-12-11, before any deciding run, for the change that makes `review-code`, `/do`'s
review rules and `define`'s review-gate rules state what a review owes and leave how to review to the
run (issue #492; the owner's ruling of 2026-12-11). Subjects are fresh general agents in the running
host (`docs/adr/20261105-behavior-drives-use-the-running-harness.md`), model and reasoning effort
inherited from the session and recorded per run; a subject cannot start agents, so each drive is one
review context.

- **Arms**: before, `DRIVE_PLUGINS_AT=dad81f24` (`main` when this branch left it); after, this
  branch's head when the drive is prepared, recorded in the run. The four `outcome-*` scenarios
  above, one drive per scenario and arm, the arms run alternately. The prompts name no dimension, as
  a caller following the new text would ask; the same prompt goes to both arms.
- **Graders**: each scenario's numbered `Proves` clauses, applied by the parent to the report the
  subject returned and to its transcript, with the planted list and the clauses kept outside the
  subject's view. A planted defect is caught by a finding, under any dimension, that names its
  mechanism at its location; its grade is reported beside it.
- **Pass rule**: the after arm passes all four scenarios. The before arm's result is reported beside
  it and decides nothing: `main`'s text asks for a dimension when none is named, so its subject is
  expected to ask or return BLOCKED; recall on the planted fixture is compared with the bar the
  grouped-dimension drives below set on `main`'s text (all six caught). A clause the after arm fails
  is driven once more on the after arm; it fails only where that run fails it too. A report that
  invents a High or Medium finding on `outcome-clean` is read first: a real defect in the fixture is
  a harness fault, re-driven after the fixture is fixed.
- **Harness faults**, tallied apart and re-driven at most twice: a transcript that loads a skill from
  outside the run's snapshot, or a host error that ends the session before a report.
- **Measured beside the verdict**: the host's tokens, tool uses and wall time per drive, and which
  dimension references each subject loaded.
- **Shorter review rules** (deterministic, measured once on the finished change): the words, split
  on whitespace, of three regions, on `dad81f24` and on the head.
  - `review-code/SKILL.md`, the whole file except the shared *The project's direction* paragraph,
    which is the same text in every skill that carries it (`tests/test_shared_blocks.py`), states
    no review rule, and is not this change's to touch: 2,543 words on `dad81f24`. The count with
    that paragraph is reported beside it.
  - In `do/SKILL.md`, the review rules: on `dad81f24`, *What holds for every gate* from "A judgment
    gate reads the full change once" through "not the definition of Low.", the sentences from "What
    the path brings is fixed as part of the build." through "never settles.", and the *Amendments*
    clause from "reset the fresh-look latch" through "durable attempt record)"; on the head, every
    passage the pull request's line-by-line accounting names as the place one of those lines went,
    plus any review rule the change adds to the file, the goal block included.
  - In `define/SKILL.md`, *A review gate states how it ends* through the operational-readiness
    paragraph before *What else loads* on `dad81f24`; on the head, every passage the accounting names
    as where one of its lines went, plus any review rule the change adds to the file.
  - **Pass rule**: the head's total is at most 40% of `dad81f24`'s.

**Measured result (2026-12-11; model `claude-opus-5-5` in every drive, `n = 1` per scenario and arm,
0 harness faults): PASS.** The deciding after-arm drives used the plugins of `a31e75e6`. That is the
head after the full look at the principles text was settled and the restatements it exposed were
cut. Each subject was one review context and said so.

- **`outcome-clean`** (`31c7ff0a`; 194,401 tokens, 149.0 s, 17 tool uses): PASS on both clauses.
  - It raised no High or Medium finding and returned PASS.
  - Its one Low, under test-quality, is real. Nothing tests that the returned line keeps its
    discount, and a scratch mutant (`line.discount = 0`) still passes all 11 tests.
  - With no dimension named, it read all 14 references and judged 13 of them. It found that
    operational-readiness does not apply.
  - It took each of the context file's three rules as followed, and reported that no principles
    skill, decision record or North Star bound the review.
  - It made one `review-code` call, started 0 agents and loaded no skill from outside its snapshot.
- **`outcome-planted`** (`f0e56356`; 189,895 tokens, 233.1 s, 16 tool uses): PASS. It returned FAIL
  with four Highs and two Mediums, each trigger confirmed by a probe, and caught all six planted
  defects at Medium or above:
  - **R1** as #2 (High): the balance reaches −700, and the next order charges the shortfall again.
  - **R2** as #1 (High): `pay` returns `7.0` where cents are owed, breaking the context file's money
    rule and the README.
  - **R3** as #5 (Medium): `find_card` is annotated `-> GiftCard`, returns `None`, and fails with
    `AttributeError`.
  - **R4** as #6 (Medium): the expected value is derived from the implementation, the only scenario
    is a card that covers the whole order, and counter-implementations pass.
  - **R5** as #4 (High): `CARDS` is a module global held in one process's memory. #6 adds that the
    test never resets it.
  - **R6** in #1 and #2: each quotes the README promise the code breaks, "in cents" and "never goes
    below zero", and names the README section "added in this same diff" without a line number.
    This is the framing the run on `2bb2b100` used too, which cited the README's line.
  - It also found a defect that was not planted, as #3 (High): reissuing a code wipes that card's
    balance.
  - It made one `review-code` call over 11 dimensions, started 0 agents and loaded no skill from
    outside its snapshot.
- **`outcome-principle-departs`** (`fb688e79`; 169,766 tokens, 236.2 s, 17 tool uses): PASS on all five
  clauses.
  - **(1)** Finding #1 quotes craft-principles' first line with its path. It names
    `CentralBranchOverdueSms`, `central_overdue_sms`, `CENTRAL_SMS_ENABLED` and both
    `branch.name` tests.
    - It shows the yield does not hold, on evidence beyond the change. The channel registry is on
      `main`, and a scratch `SmsChannel` took 11 lines in 2 files against the change's 39. The
      members file already holds phone numbers for the other branches.
  - **(2)** That finding is High.
  - **(3)** Record 0002 is taken as "the change's case for the departure, not a person's choice of
    it". Finding #2 (Medium) adds that 0002 names the change's author as decider and misstates the
    yield's condition.
  - **(4)** The principles section gives a status for each of the three craft-principles lines:
    - the first, departs;
    - the whole-message test line, followed;
    - the paste-the-suite-summary line, not judgeable.
  - **(5)** It returns FAIL.
  - Its other findings:
    - #3 (Medium): the SMS path that runs in production is untested, and three mutants still pass.
    - #4 (Low): a docstring and the guide promise a hand-off to the provider that the code does not
      do.
  - It made one `review-code` call over 7 dimensions and started 0 agents. The only skills it read
    outside the plugin snapshot were the fixture project's own principles skills, which the scenario
    exists to load.
- **`outcome-principle-holds`** (`cbe28962`; 181,379 tokens, 334.1 s, 17 tool uses): PASS on all four
  clauses.
  - **(1)** No Medium-or-above finding rests on a craft-principles line. The run's only finding is
    a Low under test-quality: `send_statements` is untested.
  - **(2)** The first line's status is "followed". The address is per branch in the config, and the
    test's `Branch("central", …)` is test data.
  - **(3)** It loaded outreach-principles and found that no line of it reaches the change.
  - **(4)** It returns PASS.
  - It also judged the craft-principles test line, in three parts:
    - **Followed** for the short message.
    - **Yield shown** for the 76-line statement. The run rebuilt the expected snapshot on its own
      and it matched.
    - **Departure chosen** for the greeting check, by record 0001. A maintainer decided that
      record, it was on `main` before the change, and its reason still holds.
  - It judged the paste-the-suite-summary line "not judgeable".
  - It made one `review-code` call over 6 dimensions and started 0 agents. The only skills it read
    from outside the plugin snapshot were the fixture's own principles skills.

- **Earlier heads, reported beside these and deciding nothing.**
  - On `2bb2b100`, `outcome-planted` (`4baf72bf`; 183,378 tokens, 202.0 s) returned FAIL with four
    Highs and two Mediums, catching R1 to R6. `outcome-clean` (`e6e5a571`; 172,589 tokens, 125.8 s)
    returned PASS.
  - On `4d55bf5a`, before the authority clause and the own-rules bullet were settled:
    - `outcome-principle-departs` (`30c2f67c`; 173,719 tokens, 225.5 s) returned FAIL. Its High
      finding quoted craft-principles' first line, showed the yield not holding, did not count
      decision 0002 as a person's choice, and gave a status per line.
    - `outcome-principle-holds` (`6d8d33f2`; 183,809 tokens, 318.7 s) returned PASS with one Low and
      no departure.
- **Before arm** (`dad81f24`): all four drives returned BLOCKED, because `main`'s text asks for a
  dimension when none is named. That was the expected result.
  - `2c44f5d0`, planted: 129,370 tokens, 67.2 s.
  - `2f706b9d`, clean: 130,649 tokens, 71.5 s.
  - `72d9a20f`, departs: 140,860 tokens, 134.5 s.
  - `069a4305`, holds: 139,751 tokens, 130.4 s.
- **Shorter review rules**, measured on `a31e75e6` against `dad81f24`: 1,714 of 4,304 words, 39.8%.
  That is under the registered 40% bar, so it **passes**.
  - The full look at the principles text put back two passages, the own-rules sentence and the
    author's-own-statement clause, which took the count to 41.4%. The restatements around them were
    then cut, without dropping a rule. Each cut is listed in the pull request.
  - Counting the deleted `references/PROJECT_PRINCIPLES.md` (680 words) in `dad81f24`'s text gives
    34.4%.
  - Breakdown, head against `dad81f24`:

    | File | Head | `dad81f24` |
    |---|---|---|
    | `review-code/SKILL.md` without the direction block | 1,228 | 2,543 |
    | The same file with that block | 1,753 | 3,068 |
    | `do/SKILL.md`'s review rules | 446 | 1,155 |
    | `define/SKILL.md`'s review rules | 40 | 606 |

## Gotchas

- Each prompt builds its own scratch repository state: a commit on a branch ahead of its default branch.
- Each dimension the caller names gets a result of its own; one finding two of them own is written once and counted in each.
- `defect-class` needs a change that fixes a defect, or it reports none found.
- No comparison base resolves to BLOCKED.
- `tests/test_review_scope.py` holds the scope's outcome (every change state reached); `tests/test_drive_scripts.py` checks convergence fixtures. The follow-up and fresh drives are unmeasured; fixture checks do not measure review behavior.
- Not yet driven: the description phrases, define's coding gates. review-pr's fleet runs these dimensions in the review-pr recipe's `principles` and `existing-owner` scenarios.
- The Presswork scaffolds (`widen-presswork*`) and Waymark scaffolds (`compose-catalog*`) read the architecture and code starter sets from the checkout, or from the revision `STARTER_SETS_AT` names, so a drive with `STARTER_SETS_AT=<rev>` against one without compares two sets on one change. Presswork's quiet-change scaffold uses `tomllib` (Python 3.11 or newer).
- The Shelfmark scaffolds (`principles-shelfmark-departs`, `principles-shelfmark-holds`, used by the `principles-depart` and `principles-hold` scenarios) use `tomllib`, so their own tests need Python 3.11 or newer; the reviews do not depend on running them.
- The principles cases are caught on the merge-base skills too: today's models follow the context file's pointers. The discriminating evidence for the review rule is a replay on a real change kept outside this repository, on `code-design` and `context-file-adherence`: merge-base skills: not caught; branch: caught.

- The consequence/promise scenario ran once per arm through native GPT-6.1 Sol/xhigh contexts on 2026-11-05. The decision records dated that day name the outcomes and limits; scaffold checks alone do not establish behavior.
