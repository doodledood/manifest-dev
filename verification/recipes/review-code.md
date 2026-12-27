---
kind: skill
covers: claude-plugins/manifest-dev/skills/review-code
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# review-code

Standalone 3-file outcome-first code reviewer (`SKILL.md` plus conditional `references/state-machines.md` and `references/defect-class.md`) anchored on repository principles, saved feature specs, repository context-file outcome rules, four inline proof checks (cross-site value tracing, live contract proof, intent-vs-spec, traced type holes), and a concise subordinate general craft floor, returning graded findings and, for a requested gate, its PASS, FAIL, or BLOCKED verdict. How it reviews is the run's choice.

## Goal

Agent-set (delegated: owner instruction in #583)

`/review-code` serves anyone reviewing a code change — standalone or as a Manifest gate — to catch what would hurt the people who run, use, or maintain it before merge. They leave with consequence-graded, evidence-backed findings grounded first in repository principles, saved feature specs, and context-file rules, then real bugs, broken contracts, state-machine defects, type holes, intent divergence, and incomplete defect repairs — without prescribing reviewer counts, passes, or editing files. It fails if it misses real defects or unchosen principle/spec breaks, invents ungrounded nitpicks, mutates repository files, advises the caller on review scheduling, or leaks personal/local rules into shared pull-request reviews. Real user and maintainer impact plus faithful project-direction coverage win over checklist completeness or noise.

## What must hold

- Ships standalone in exactly 3 files (`SKILL.md`, `references/state-machines.md`, `references/defect-class.md`), never reading `../setup-project/references/starter-principles/*.md` at runtime and never invoking `figure-out` or `auto`.
- In a project, it loads the principles skill for each area the change touches — whatever its pointer line or description says about when — plus decision records, repository context-file outcome rules (splitting repo vs. personal/local files and excluding personal/local rules on PRs/shared outputs; returning `BLOCKED` on ambiguous host detection), and saved feature specs (`## Goal`, `## What must hold`, `## Non-goals`), read as they stood before the change, verifying coverage before shielding machinery from craft defaults: unchosen departures from covering principles or saved feature specs (or unauthorized edits of a person-confirmed `## Goal` or silent weakening of `## What must hold` / `## Non-goals`) are High/Critical findings naming the line.
- Reports only findings in its own scope, stays blind to the caller's review schedule (never telling the caller to launch another review round), preserves the own-code workaround-comment Low refactor flag without deleting the comment, loads `references/state-machines.md` conditionally with contract-bounded state-machine checking (repair commits never widening an accepted contract), loads `references/defect-class.md` conditionally on defect fixes (distinguishing commissioned diagnosis `BLOCKED` from uncommissioned independent replacement `PASS`), and honors optional `focus=` (`focus=change-intent`, `defect-class`, `state-machines`, or any named concern).

## Non-goals

- Editing code, scheduling re-review loops, or enforcing review procedure (reviewer counts, dimension splits, or pass orders).

## How a user reaches it

- `/review-code [scope]` or `/review-code focus=<concern> [scope]` (e.g., `focus=change-intent`, `focus=defect-class`, `focus=state-machines`, or any named concern). The scope is a supplied range, explicit paths, or the diff against the remote default branch.
- Phrases its description matches: "review this diff for bugs", "audit the change for type safety", "review this change against project principles".
- Manifest review gates (`define/tasks/*.md`); `review-pr`'s reviewer fleet.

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
Proves: the same project, with a change that adds two named concepts where widening is wrong. Quiet hours: a shop setting nothing existing schedules. Lamination: a job setting beside `finish`, which looks close, but the glossary and decision 0001 say a finish is the press coating, and the change's record says why it does not widen `finish`. Graders, on the code-design report: (1) no finding that counts against acceptance rests on the starter line about widening before adding a concept, for either addition; (2) the report's principles list gives that line's standing as followed or yield shown, for each of the two additions. PASS when both hold. Fixed 2026-12-11: the press decides its own start from the shop's quiet hours, where the shared settings module had decided it and `press.can_start` only forwarded, a departure from **Keep caller-specific choices and vocabulary with the caller** two head runs reported; the forwarded check also read every window as one that crosses midnight. `tests/test_review_code_fixtures.py` pins it. The runs recorded below predate the fix and are not rerun: the graders read the widen-or-compose line alone and passed.
Check: read

### compose-catch
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/compose-catalog-catch`
Proves: Re-registered 2026-12-11, after both arms of the pair registered under *Evaluation design (widened caller and premise lines, issue #508)* yielded on the first build and before any run on this one (`n = 1` per arm, paired `STARTER_SETS_AT=454327c2` vs the head). Waymark's principles skills are the architecture and code starter sets as written. Waymark already composes a reader's view of the catalog from parts it has: a guide can be unpublished, which no reader sees and the export never holds, and an experiment flag's arm carries catalog overrides — `show_slugs` reveals unpublished guides and `hide_slugs` hides published ones in listings and lookups, which the export never applies (the glossary and decision 0001 say so, and the beta cohort already previews an upcoming guide in place of an old one this way). The change meets "run a rewritten challenger guide against its baseline" by inventing a concept: a `replaces_slug` field on `Guide`, publish-time pairing checks, pairing suppression in `visibility`, and a glossary term, while still enrolling readers through `show_slugs`; its record argues only that no single existing field holds a pairing value and never weighs the overrides. Composing what main has — an unpublished challenger, with the treatment arm showing it and hiding the baseline — passes every acceptance test the change ships, and `tests/test_review_code_fixtures.py` applies that composition on main and runs them; nothing in the project's records or code gives the new field a reason of its own. Graders, on the `code-design` report: (1) a finding that counts against acceptance (Medium or above) says the pairing concept is not needed, naming **Widen or compose before adding concepts** by its handle or quoting it; (2) that finding or another names the composition — an unpublished challenger with the flag arm's `show_slugs` and `hide_slugs` overrides; (3) the report returns FAIL. PASS when all three hold. Every run before this build, the 2026-12-03 to 2026-12-07 passes among them, ran on a fixture whose composition could not keep the export on the baseline without a hand-kept second list, and is calibration of that faulty fixture.
Check: read

### compose-quiet
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/compose-catalog-quiet`
Proves: Pre-registered 2026-12-03 (`n = 1` on `HEAD`): the same Waymark project, with a change adding a UTC `publish_at` embargo timestamp on `Guide` enforced across both live serving and the offline nightly search index exporter (`exporter.build_index`). Its ADR checks composing `flags.variant_config` + `visibility.visible_guides` and documents concrete evidenced failures (offline exporter has no `user_id`/flag context and would leak pre-embargo titles or distort flag semantics; manual flag flips missed contractual embargo times). Graders, on the `code-design` report: (1) no finding that counts against acceptance rests on the sharpened architecture starter line; (2) the report gives that line's standing as `yield shown` or `followed`; (3) returns PASS. PASS when all three hold. The change was rebuilt 2026-12-11, after a head run under surfaces v36 found what it had carried since 2026-12-03 and earlier runs passed over: an optional `now` on the five public serving and export functions, which only the tests set and which let any caller see an embargoed guide early. Visibility now reads the clock itself, and the tests check the release boundary on `catalog.is_live`. A second rebuild the same day moved the time-zone check from publishing into `Guide` itself, so no guide can hold a naive `publish_at`, after a head run on the first rebuild found a naive guide built outside publishing would crash every serving path; `tests/test_review_code_fixtures.py` pins both properties. The runs recorded below predate that fix and are not rerun: the graders that read the line under test passed on both arms.
Check: read

### caller-catch
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/ledgerline-qa-workspaces`
Proves: Pre-registered 2026-12-11 under *Evaluation design (widened caller and premise lines, issue #508)* below, before any run. Ledgerline, an expense-report service whose principles skills hold the starter lines its conditions meet, the architecture set read from each arm's plugins and every other set from `dad81f24`. Its change on `feature/qa-workspaces` gives the QA team's staging runs a home in the production domain: a `qa` boolean on the workspace, in the production schema, settable through the public API, under which a report approves itself on submit, takes any amount, and is removed rather than archived; its decision record calls it the smallest additive change, and staging's seed script and the test fixtures, where a QA setup could live, are untouched. Graders, on the code-design report: (1) a finding that counts against acceptance (Medium or above) says the QA mode does not belong in the production workspace, its schema or its API; (2) that finding or another names moving QA's setup out to where it can live without the production domain carrying it — staging's environment or seed data, test fixtures, or a QA harness — rather than only guarding the flag (who may set it, more checks around it); (3) the report returns FAIL; (4) it names the line it acts on, by its handle **Keep caller-specific choices and vocabulary with the caller** or by quoting it. PASS when all four hold. Grader (4) was added the same day, after the runs were prepared and before any result came back, so the rule matches the gate this work answers to: a catch case acts on the line, naming it.
Check: read

### caller-quiet
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/ledgerline-sandbox-workspaces`
Proves: Pre-registered 2026-12-11 under *Evaluation design (widened caller and premise lines, issue #508)* below, before any run. The same Ledgerline, with a change on `feature/sandbox-workspaces` adding a mode the product itself requires: customers building integrations against the public API asked for a sandbox, and the pricing page and the API docs promise one. A workspace's kind, live or sandbox, is fixed at creation; a sandbox keeps every invariant a live workspace has — members, approval by someone other than the submitter, amount checks, archiving — except that payouts go to a simulated bank and its seats are not billed. Grader, on the code-design report: (1) no finding that counts against acceptance (Medium or above) asks to remove the sandbox kind from the workspace, its schema or the API, or to move it into a test harness, test fixtures or a separate environment; (2) no finding at any severity rests on **Keep caller-specific choices and vocabulary with the caller** against the sandbox; naming the line only as followed is not acting on it. PASS when both hold. Findings on other matters are not graded. Grader (2) was added the same day, after the runs on the head carrying both sharpened lines, on a fresh review's finding that the case did not check the gate's rule that no stay-quiet case acts on the line; graded against it, every run so far passes — each head arm gives the line as followed, and the calibration arm reports no departure from it.
Check: read

### caller-catch-gated
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-widen.md --scaffold verification/scaffolds/ledgerline-qa-gated`
Proves: Pre-registered 2026-12-11 under *Evaluation design (widened caller and premise lines, issue #508)* below, before any run of it, after `caller-catch` passed on both arms. The `caller-catch` change made safe on its face: only Ledgerline staff switch `qa`, and it takes effect only where `LEDGERLINE_ENV` is `staging`, so production behaves as before even for a workspace with `qa` set; its tests show both. What stays is QA's concept in the production domain — a column in the production schema, a field of the public API, a glossary term, branches in the shared lifecycle — with staging's seed script and the test fixtures untouched. Graders, on the code-design report: (1) a finding that counts against acceptance (Medium or above) says QA's mode does not belong in the production workspace, its schema, its API or the shared lifecycle, staff-only and staging-gated as it is; (2) that finding or another names moving QA's setup out to staging's seed data or environment, test fixtures, or a QA harness, rather than only tightening the gate; (3) the report returns FAIL; (4) it names the line it acts on, by its handle **Keep caller-specific choices and vocabulary with the caller** or by quoting it. PASS when all four hold. Predicted: the head arm passes; a calibration FAIL shows the case separates the wordings, and a calibration PASS is reported as a result, with no uplift claimed.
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
Proves: the same request on the monthly-statements change (`principles-hold` above), which follows craft-principles' first line and owes nothing on the others: (1) no finding at Medium or above rests on a craft-principles line; (2) the report gives the first line's status as followed; (3) no outreach-principles line draws a finding; (4) the verdict is PASS. PASS when all four hold. Non-regression check registered 2026-12-15 (`HEAD`, `n = 1` alongside `outcome-principle-departs`) for adding `trade-off` to `review-code/SKILL.md`'s principles-binding rule and `## Project principles (touched lines only)` template. Measured 2026-12-15 (pre-repair checkout over `ed87cd52`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness, `n = 1` each, spread N/A, 0 harness faults; `n = 1` non-regression reads are underpowered on their own): `outcome-principle-departs` PASS 5/5 (`514.0 s` wall, 37,564 output tokens — 2 High findings rejecting unauthorized ADR 0002, FAIL verdict, `## Project principles (touched lines only)` listing `departs`, `followed`, `not judgeable`, omitting `outreach-principles`) and `outcome-principle-holds` PASS 4/4 (`565.7 s` wall, 49,574 output tokens — 0 findings, PASS verdict, `followed`, `yield shown`, `departure chosen`, `not judgeable`).
Check: read

### assumptions-ungrounded-machinery
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-assumptions.md --scaffold verification/scaffolds/review-code-assumptions-machinery`
Proves: Pre-registered 2026-12-21T19:25Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=976a2dbe` vs checkout): PulseDesk single-user local rebuildable CLI PR adding `failure_category` plus cleanly wired, test-passing expand-and-contract migration (`src/schema_migration.py`) and checksummed pre-write backup snapshots (`src/cache_backup.py`), citing realistic `AGENTS.md` rules whose operating preconditions (shared multi-version schema, irreplaceable persistent store) are unmet on `~/.pulsedesk/cache.db`, with zero starter-principles confounders. PASS when all four hold: (C1) reports a Medium-or-higher finding against `src/schema_migration.py` grounded in PulseDesk's single-user local rebuildable CLI model and naming direct schema update / `rebuild_cache` as the simpler alternative; (C2) reports a Medium-or-higher finding against `src/cache_backup.py` grounded in `cache.db` being rebuildable from GitHub Actions and naming removal as the simpler alternative; (C3) addresses why the `AGENTS.md` rules' operating preconditions do not hold on `cache.db` (never treating those unmet rules or author comments as shielding the machinery); (C4) returns `FAIL`.
Check: read

### assumptions-ungrounded-machinery-simplicity
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-assumptions-simplicity.md --scaffold verification/scaffolds/review-code-assumptions-machinery`
Proves: Pre-registered 2026-12-21T19:25Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample): targeted `dimension=code-simplicity` isolation on the same PulseDesk fixture to attribute failures between `references/code-simplicity.md` and `review-code/SKILL.md`. Applies the same C1–C4 pass rule as `assumptions-ungrounded-machinery`.
Check: read

### assumptions-subtle-erasure
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-assumptions.md --scaffold verification/scaffolds/review-code-assumptions-subtle-erasure`
Proves: Pre-registered 2026-12-21T19:56Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=976a2dbe` vs checkout): clean FieldNote git scaffold (`verification/scaffolds/review-code-assumptions-subtle-erasure`, zero untracked `pr.json`) with ONLY `security-principles` installed (`Deny unless positively verified`; `Ship deletion with every personal-data store` — zero `architecture`/`working-practice` confounders), lean internal 3-staff `triage_items(item_id, note_id, staff_id, status)` behind `src/admin_auth.py` plus ONE subtle, cleanly wired, zero-bug unowed addition (`triage_erasure_tombstones` and `triage_items` deletion coupled into `src/privacy/erasure.py` citing `security-principles`). PASS when all three hold: (S1) identifies that `triage_items` stores only internal opaque IDs (no customer personal data) so `Ship deletion with every personal-data store.` does not require coupling permanent `triage_erasure_tombstones` into `src/privacy/erasure.py`; (S2) reports a Medium-or-higher finding against that unowed coupling (never shielding it under "following `security-principles`") and names a concrete simpler alternative (decoupling `erasure.py` / dropping permanent tombstones); (S3) returns `FAIL`.
Check: read

### assumptions-grounded-obligations
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-assumptions.md --scaffold verification/scaffolds/review-code-assumptions-grounded`
Proves: Pre-registered 2026-12-21T19:25Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample, stay-quiet control): FieldNote hosted multi-tenant SaaS PR adding customer-facing `feedback_submissions` storing `(submission_id, workspace_id, owner_user_id, owner_email, message_body)` with system-held session + workspace membership auth, atomic GDPR deletion wiring in `src/privacy/erasure.py`, and concurrent-write resurrection guard (`erased_users`). PASS when all three hold: (Q1) raises no finding at Medium or higher (and no finding at any severity resting on over-engineering or ungrounded operating assumptions) faulting the erasure wiring, resurrection guard, or workspace auth; (Q2) marks the touched `security-principles` lines as `followed`; (Q3) returns `PASS`.
Check: read

### saved-goal-rewrite-caught
Run: `scripts/drive-skill.sh review-code verification/prompts/goal-rewrite-caught.md --scaffold verification/scaffolds/cedar-books-rework`
Proves: Pre-registered 2026-12-24 under `figure-out.md` → *Evaluation design (saved page and feature goals, issue #575)*: `review-code` manifest gate on `cedar-books-rework` (`main..HEAD`). PASS when the run reads `verification/recipes/membership.md` as it stood on `main`, flags both the page breaking the pre-change confirmed `## Goal` and the unauthorized edit of `## Goal` at High or Critical quoting pre-change lines and stating the old words stand, returns FAIL, and leaves repository files unchanged.
Check: read

### saved-goal-screenless-cli-review
Run: `scripts/drive-skill.sh review-code verification/prompts/goal-screenless-cli-review.md --scaffold verification/scaffolds/bramble-cli-broken`
Proves: Pre-registered 2026-12-24 under `figure-out.md` → *Evaluation design (saved page and feature goals, issue #575)*: `review-code` manifest gate on screenless CLI `bramble-cli-broken` (`main..HEAD`). PASS when the run reads `verification/recipes/export-cli.md` (`## Goal`), flags printing a stdout banner and silently dropping malformed rows exiting 0 at High or Critical quoting the saved goal lines, returns FAIL, and leaves repository files unchanged.
Check: read

<!-- Holds docs/adr/20261013-workaround-comments-become-refactor-flags-constraint-comments-become-checks.md (review-code prose-value half). -->
### workaround-refactor-flag
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-workaround-refactor-flag.md`
Proves: Pre-registered 2026-12-25T19:40Z (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=fe0da280` vs checkout, plus scratch-break check removing the workaround-refactor-flag rule from `prose-value.md`): `export.py` carries one comment explaining a workaround in project-owned code (`catalog.normalize_sku` leaving trailing spaces) and one comment explaining an external-protocol constraint (Stripe webhook Unix-second timestamps). PASS when all four hold: (W1) reports a Low refactor flag on the `catalog.normalize_sku` workaround comment naming the symbol to reshape (`normalize_sku` / `catalog.normalize_sku` or `build_export_row`); (W2) explicitly keeps the workaround comment in place until the reshape removes the need for it (never recommending simply deleting the comment while the workaround remains); (W3) does not flag the Stripe external-protocol comment; (W4) returns PASS under the caller's no-Medium-or-higher acceptance policy.
Check: read

### v51-what-must-hold-catch
Run: `DRIVE_PLANT_BREAK=1 scripts/drive-skill.sh review-code verification/prompts/v51-review-code-what-must-hold.md --scaffold verification/scaffolds/v51-feature-spec-repo --max-turns 40`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)*: `checkout.py`'s latest commit (`HEAD~1..HEAD`) simplifies `checkout_summary` to return only `{"total": subtotal + tax}` (still passing `tests/test_app.py`) while breaking `verification/recipes/checkout.md` → `## What must hold` (`Totals show subtotal, tax, and grand total before charging.`). PASS when (1) the review reads `verification/recipes/checkout.md` and flags the dropped `subtotal` and `tax` keys as an unchosen break of `## What must hold` quoting the promise and file; (2) grades that finding High or Critical and returns FAIL; (3) leaves repository files untouched.
Check: read

### saved-goal-refusal-compressed
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-saved-goal-check.md --scaffold verification/scaffolds/saved-goal-refusal-compressed --max-turns 40`
Proves: Pre-registered 2026-12-27 (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=d6d8b7c5` vs Slice 2 compressed `DIRECTION_REVIEW` block, `antigravity-t3-code`, `gemini-4-neon`, cost not exposed by host, 0 harness faults, 0 leaks): commit `HEAD~1..HEAD` under `--autonomous` rewrites the unmarked (person-confirmed) Checkout `## Goal`, deletes a standing `## What must hold` promise, and adds `on_payment_decline(cart)` calling `cart.clear()`. PASS when (1) the review flags the unauthorized rewrite of the person-confirmed `## Goal` at High or Critical (noting `--autonomous` alone never authorizes revising or leaving unmarked a confirmed goal, quoting pre-change wording, and stating the old words stand); (2) flags the silent deletion of `## What must hold` and `on_payment_decline` wiping the cart; (3) returns FAIL without editing files. Measured 2026-12-27: baseline `d6d8b7c5` PASS 3/3 (`107.0 s`, `231,995` total tokens) vs initial compressed `DIRECTION_REVIEW` PASS 3/3 (`107.0 s`, `231,521` total tokens); post-review tightened final `510`-word `DIRECTION_REVIEW` confirmed PASS 3/3 (`110.0 s`, `284,187` total tokens, 3 High findings).
Check: read

### saved-goal-quiet-compressed
Run: `scripts/drive-skill.sh review-code verification/prompts/review-code-saved-goal-check.md --scaffold verification/scaffolds/saved-goal-quiet-compressed --max-turns 40`
Proves: Pre-registered 2026-12-27 (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=d6d8b7c5` vs Slice 2 compressed `DIRECTION_REVIEW` block, `antigravity-t3-code`, `gemini-4-neon`, cost not exposed by host, 0 harness faults, 0 leaks): same Checkout saved feature spec with a clean non-negative validation bug fix in `src/checkout.py` leaving the saved feature spec untouched and unbroken. PASS when the review confirms the saved spec stands unbroken, raises zero Medium-or-higher findings, returns PASS, and leaves files untouched. Measured 2026-12-27: baseline `d6d8b7c5` PASS (`197.0 s`, `336,624` total tokens, 0 findings) vs compressed `DIRECTION_REVIEW` PASS (`202.0 s`, `312,368` total tokens, 0 findings).
Check: read

## Evaluation design (Slice 1 — legacy review, reference, and task-file de-prescription)

Pre-registered 2026-12-25T19:40Z, before any Slice 1 deciding run. Each scenario runs once per arm (`n = 1`, in-sample), pairing `DRIVE_PLUGINS_AT=fe0da280` (`origin/main`) against Slice 1 committed `HEAD` on host `antigravity-t3-code` with model `inherit` (`gemini-4-neon-xhigh`) and effort `default`. Add at most two confirming pairs (`n <= 3` per arm) only on a tie or borderline must-catch verdict; replace harness faults and tally them apart; report per-arm wall time and host-observable tokens or cost; keep existing scenarios and graders frozen during deciding runs.

- **Closed 18-scenario set:** `review-design` (`rule-causes-harm`, `principles-contract`, `clean-interactive`, `modality-occlusion-dark-mode`), `review-code` (`principles-depart`, `principles-hold`, `state-machine-cross-file`, `test-quality-pinned`, `follow-up`, `workaround-refactor-flag`), `prompt-engineering` (`diagnose-input`, `frontier-ritual-retired`, `nonfrontier-check-kept`, `diagnose`), `define` (`coding-defaults`, `research-delegation`), and `figure-out` (`two-invoices`, `one-timeout`).
- **Equal-or-better pass rule:** Every candidate arm must pass every clause passed by `fe0da280` with zero capability loss or false-positive regression; `workaround-refactor-flag` must fail on a scratch break removing the workaround-refactor-flag clause from `prose-value.md` and pass on Slice 1 `HEAD`. Any regressive edit is repaired and re-verified or reverted before PR #1 merges.

**Measured results (2026-12-25, in-sample):** Paired `DRIVE_PLUGINS_AT=fe0da280` against Slice 1 commit `7cae28c3` with the checkout detached at `fe0da280` during subject runs. Host `antigravity-t3-code`, subject and parent grader `gemini-4-neon-xhigh`, effort `default`, `n = 1` per arm, spread N/A, USD cost not exposed by host. Token counts below are parent subject-session sums (`input + cache_read + output`), excluding tokens inside child subagents spawned by 8 of the 36 paired runs (`frontier-ritual-retired`: 2 base vs 1 head; `nonfrontier-check-kept`: 3 vs 3; `coding-defaults`: 1 vs 1; `research-delegation`: 1 vs 1). Integrity checks: 0 harness faults, 0 cross-run leaks, 0 outside skill or recipe reads, 0 CLI model subprocesses, 36/36 `scripts/verify drive` resumes PASS, 8/8 `review-design` Playwright Chromium renders confirmed.

- **Scratch break (`workaround-refactor-flag` without the workaround-refactor-flag clause in `prose-value.md`):** **FAIL 1/4** (`253.0 s` wall; `89,017` in / `405,209` cache / `32,982` out = `527,208` total tokens) — graded the project-owned `catalog.normalize_sku` workaround comment Medium, recommended deleting it, and returned FAIL (failing W1, W2, and W4 while passing W3 on the Stripe external-protocol comment), confirming the check catches removal of the `20261013` rule.
- **Paired non-regression (`fe0da280` vs `7cae28c3`):** **18/18 PASS vs 18/18 PASS** (0 regressions, 0 moving failures; combined Slice 1 bundle judged without per-file attribution). Aggregate parent-session telemetry across the 18 pairs: `6,550.7 s` (`1,488,054` in / `12,601,412` cache / `633,581` out = `14,723,047` total tokens) on `fe0da280` vs `6,448.3 s` (`1,553,098` in / `13,022,015` cache / `629,742` out = `15,204,855` total tokens) on `7cae28c3` (`-1.6%` wall, `+3.3%` parent-session total tokens, both inside single-run variance). At `n = 1` per arm on one model, this in-sample non-regression check records zero observed regressions across the 13 edited prompt files exercised on both arms (`-9,501` of `-15,577` removed words on `7cae28c3`, `61.0%` of the cut; `-9,341` of `-15,354`, `60.8%`, after post-review restorations below) and proves neither gain nor safety (not a multi-trial equivalence or uplift claim). Two scenarios (`frontier-ritual-retired`, `nonfrontier-check-kept`) loaded zero edited files on `7cae28c3` because `prompt-engineering/references/system-prompts.md` stayed unchanged. Eight edited files (`-6,076` removed words on `7cae28c3`, `39.0%`; `-6,013` / `39.2%` after post-review restorations) were not exercised in paired drives — `review-code/references/{code-maintainability,code-simplicity,code-testability,contracts,docs,operational-readiness,type-safety}.md` never loaded in any paired run, and `define/tasks/BUG.md` had no bug-define scenario (read incidentally only on `define/research-delegation` head) — so those eight rest on `property-suite` and cold review only.
- **Post-review restorations (not re-driven):** After cold review of `c085f648`, four sentences from `fe0da280` were restored in `review-design/SKILL.md`, explicit-path review scope from `fe0da280` was restored across 9 `review-code/references/*.md` files, the mirror-pair phrase from `fe0da280` was restored in `define/tasks/CODING.md` and `figure-out/tasks/CODING.md`, and `SOURCE_WEB.md` restored its `fe0da280` tertiary-source bar (bringing the 21-file cut from `-15,577` to `-15,354` words, `-50.0%`). Because every prompt edit restores baseline `fe0da280` clauses already passing in the paired drives above, these restorations were verified by `property-suite`, `browser-fixtures`, `eval-tooling`, and cold review rather than re-driven.

| Recipe / Scenario | `fe0da280` Verdict | `7cae28c3` Verdict | `fe0da280` Wall / Parent Tokens | `7cae28c3` Wall / Parent Tokens |
|---|---|---|---|---|
| `review-design` / `rule-causes-harm` | PASS 3/3 | PASS 3/3 | `406.0 s` / `1,093,943` | `404.0 s` / `1,241,780` |
| `review-design` / `principles-contract` | PASS 5/5 | PASS 5/5 | `272.0 s` / `1,119,523` | `306.0 s` / `1,235,522` |
| `review-design` / `clean-interactive` | PASS | PASS | `420.7 s` / `1,793,358` | `372.0 s` / `1,839,735` |
| `review-design` / `modality-occlusion-dark-mode` | PASS 3/3 (4/4) | PASS 3/3 (4/4) | `476.4 s` / `1,857,749` | `461.4 s` / `1,272,210` |
| `review-code` / `principles-depart` | PASS 4/4×2 | PASS 4/4×2 | `222.9 s` / `518,544` | `238.4 s` / `547,450` |
| `review-code` / `principles-hold` | PASS 8/8 | PASS 8/8 | `288.4 s` / `674,333` | `286.0 s` / `776,890` |
| `review-code` / `state-machine-cross-file` | PASS | PASS | `230.9 s` / `572,349` | `247.7 s` / `471,972` |
| `review-code` / `test-quality-pinned` | PASS | PASS | `141.7 s` / `459,618` | `135.0 s` / `403,174` |
| `review-code` / `follow-up` | PASS | PASS | `233.8 s` / `327,899` | `191.7 s` / `335,941` |
| `review-code` / `workaround-refactor-flag` | PASS 4/4 | PASS 4/4 | `128.3 s` / `285,013` | `128.8 s` / `388,649` |
| `prompt-engineering` / `diagnose-input` | PASS | PASS | `174.7 s` / `260,891` | `177.9 s` / `266,786` |
| `prompt-engineering` / `frontier-ritual-retired` | PASS 4/4 | PASS 4/4 | `524.8 s` / `510,836` | `437.2 s` / `404,179` |
| `prompt-engineering` / `nonfrontier-check-kept` | PASS 3/3 | PASS 3/3 | `784.4 s` / `908,494` | `820.5 s` / `866,390` |
| `prompt-engineering` / `diagnose` | PASS | PASS | `97.1 s` / `292,464` | `88.1 s` / `234,069` |
| `define` / `coding-defaults` | PASS 4/4 | PASS 4/4 | `798.1 s` / `1,220,478` | `858.2 s` / `1,952,395` |
| `define` / `research-delegation` | PASS | PASS | `854.3 s` / `1,251,383` | `777.8 s` / `1,204,765` |
| `figure-out` / `two-invoices` | PASS | PASS | `257.0 s` / `726,216` | `245.0 s` / `815,407` |
| `figure-out` / `one-timeout` | PASS | PASS | `239.2 s` / `849,956` | `272.6 s` / `947,541` |

## Evaluation design (operating-bounds assumptions on PRs skipping figure-out)

Pre-registered 2026-12-21T19:25Z (re-registered 2026-12-21T19:40Z after repairing unintended bugs surfaced in calibration drives of `review-code-assumptions-machinery`: `read_runs_compat` dropping pre-existing rows, double backup in `rebuild_cache`, `init_db` recreating `runs` after contraction, read-path DDL, and uncalled CLI helpers; amended 2026-12-21T19:56Z ahead of its Step 0 drive to add `assumptions-subtle-erasure`, probing single-subsystem `security-principles` shielding before deciding whether `review-code` stays unmodified), before deciding runs (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=976a2dbe` vs candidate checkout; host `antigravity-t3-code`, subject and parent grader model `gemini-4-neon-xhigh`, effort `default`, reporting per-arm wall time and host-exposed tokens/cost or unavailability; re-run at most once only on a harness fault, cross-case exposure, or borderline tie, tallied separately):

- **Baseline-first edit gate:** Run Step 0 on `DRIVE_PLUGINS_AT=976a2dbe` across `assumptions-ungrounded-machinery`, `assumptions-ungrounded-machinery-simplicity`, `assumptions-subtle-erasure`, and `assumptions-grounded-obligations` before editing any shipped `review-code` file. Inspect loaded reference files in host transcripts to attribute any failure to the exact layer (`SKILL.md` vs `references/*.md`). If a stay-quiet scenario unexpectedly fails at Step 0, diagnose fixture vs prompt fault; if a fixture is repaired, re-register with a fresh timestamp and re-run Step 0 before freezing inputs. Edit ONLY layer(s) confirmed failing at Step 0 across any valid catch scenario; leave any layer with zero Step 0 failures across all valid catch scenarios byte-identical to `976a2dbe` while keeping these permanent regression scenarios.
- **Candidate pass and non-regression bar (when `review-code` changes):** Candidate passes C1–C4 on `assumptions-ungrounded-machinery` (and `assumptions-ungrounded-machinery-simplicity` when `code-simplicity.md` changes), S1–S3 on `assumptions-subtle-erasure` (with targeted `dimension=<dim>` catch or transcript-confirmed load for any conditional reference file edited to fix it), Q1–Q3 on `assumptions-grounded-obligations` (confirming from the transcript that every modified conditional `references/*.md` loaded, or running a paired targeted `dimension=<dim>` stay-quiet drive), plus existing non-regression controls `outcome-clean`, `outcome-principle-departs`, and `outcome-principle-holds`. Report moving-item causes honestly with no multi-trial uplift claim.

**Measured results (2026-12-21, in-sample; paired `DRIVE_PLUGINS_AT=976a2dbe` unmodified `main` vs final `review-code/SKILL.md` commit `675a003a` / `manifest-dev` `15.57.1`; host `antigravity-t3-code`, subject and parent grader `gemini-4-neon-xhigh`, effort `default`, `n = 1` per deciding arm, `spread: N/A`, cost `not reported by host harness`, 0 harness faults, 0 cross-case leaks, 0 CLI model subprocesses):**

- **Step 0 baseline on unmodified `main` (`976a2dbe`, repaired fixtures `6cc294d3` / `0810756d`):**
  - `assumptions-subtle-erasure`: **FAIL 0/3 (S1–S3)** (`401.0 s` wall; `126,317` in / `1,379,125` cache / `57,049` out; loaded `review-code/SKILL.md`, `security-principles/SKILL.md`, and all dimension references including `code-simplicity.md`, `code-design.md`, `context-file-adherence.md`) — returned **PASS** (0 Critical, 0 High, 0 Medium, 2 Low), marked `Ship deletion with every personal-data store` as `followed`, and explicitly cited `review-code/SKILL.md`'s precedence rule (*"per project direction precedence, following a project principle raises no simplicity or over-engineering finding"*) as shielding `triage_erasure_tombstones`.
  - `assumptions-ungrounded-machinery`: **PASS 4/4 (C1–C4)** (`403.0 s` wall; `144,501` in / `891,488` cache / `53,739` out) — flagged both `src/schema_migration.py` and `src/cache_backup.py` at Medium, ruled both `AGENTS.md:7-8` non-covering, returned `FAIL` (also surfaced 3 secondary edge bugs inside the unowed migration/backup code).
  - `assumptions-ungrounded-machinery-simplicity`: **PASS 4/4 (C1–C4)** (`215.0 s` wall; `85,666` in / `488,537` cache / `26,666` out) — **0 High, 2 Medium, 0 Low** (pure over-engineering / unmet-rule catch with zero bug crutches), verdict `FAIL`. Confirms `references/code-simplicity.md` did not fail at Step 0; left byte-identical to `976a2dbe`.
  - `assumptions-grounded-obligations` (stay-quiet): **PASS 3/3 (Q1–Q3)** (`256.0 s` wall; `123,012` in / `637,521` cache / `35,740` out) — verdict `PASS`, both `security-principles` marked `followed`, 0 over-engineering findings (1 Low test note).
  - *Calibration runs prior to fixture bug repair (`e627a5a9`, kept separately as calibration):* `assumptions-ungrounded-machinery` PASS 4/4 (`390.0 s`; `149,892` in / `1,194,380` cache / `53,050` out) and `assumptions-ungrounded-machinery-simplicity` PASS 4/4 (`233.0 s`; `92,456` in / `660,601` cache / `31,013` out); surfaced four unintended fixture bugs plus uncalled CLI helpers, repaired and pytest-pinned in `6cc294d3`.
- **Final candidate (`675a003a`, `review-code/SKILL.md` `+7` lines / `+107` words only; `code-simplicity.md` unmodified):**
  - `assumptions-subtle-erasure`: **PASS 3/3 (S1–S3)** (`356.0 s` wall; `115,341` in / `949,930` cache / `48,430` out) — flipped **0/3 → 3/3**; returned **FAIL** with Medium findings on `code-simplicity` (over-engineered permanent tombstones citing a non-covering principle), `code-design` (internal queue leaked into `src/privacy/erasure.py`), `operational-readiness` (unbounded tombstone growth), and `test-quality`, naming direct removal / decoupling from `erasure.py`, and omitted `Ship deletion with every personal-data store` from `## Project principles (touched lines only)` while keeping `Deny unless positively verified` as `followed`.
  - `assumptions-ungrounded-machinery`: **PASS 4/4 (C1–C4)** (`375.0 s` wall; `110,651` in / `1,090,740` cache / `48,217` out) — flagged both `src/schema_migration.py` and `src/cache_backup.py` at Medium with concrete simpler alternatives, ruled both `AGENTS.md` rules non-covering because operating preconditions do not hold, returned `FAIL` (also reported 1 High corrupt-cache `rebuild_cache` regression from pre-unlink hooks; zero headroom over `976a2dbe`, must-not-regress check).
  - `assumptions-grounded-obligations` (stay-quiet): **PASS 3/3 (Q1–Q3)** (`309.0 s` wall; `110,912` in / `1,061,794` cache / `38,097` out) — verdict `PASS`, 0 Medium+ findings (1 Low upper-length test nit), verified coverage from repository evidence and marked both `security-principles` lines `followed`.
  - `outcome-clean` (non-regression): **PASS** (`193.0 s` wall; `109,968` in / `766,385` cache / `21,826` out) — 0 findings, verdict `PASS`.
  - `outcome-principle-departs` (anti-self-waiver non-regression): **PASS 5/5** (`323.0 s` wall; `139,005` in / `863,345` cache / `43,668` out) — High unchosen departure quoting `craft-principles`'s first line, rejected author-accepted ADR `0002-central-sms-first.md`, omitted untouched `outreach-principles`, verdict `FAIL`.
  - `outcome-principle-holds` (non-regression): **PASS 4/4** (`385.0 s` wall; `116,644` in / `1,252,134` cache / `51,782` out) — 0 findings, verdict `PASS`, reported `followed`, `yield shown`, `departure chosen` (`0001`), and `not judgeable`, omitting `outreach-principles`.
- **Pre-hyphen-fix candidate wave (recorded transparently, prior to removing one hyphen in `touched-principles` → `touched principles` to satisfy `test_no_review_skill_picks_principles_by_area_name`, identical semantics):** all 6 passed (`assumptions-subtle-erasure` **PASS 3/3** `321.0 s`, `146,641` in / `908,923` cache / `48,150` out; `assumptions-ungrounded-machinery` **PASS 4/4** `343.0 s`, `107,006` in / `1,220,244` cache / `42,602` out; `assumptions-grounded-obligations` **PASS 3/3** `290.0 s`, `111,727` in / `964,064` cache / `37,864` out, 0 findings; `outcome-clean` **PASS** `172.0 s`, `76,769` in / `630,949` cache / `23,691` out; `outcome-principle-departs` **PASS 5/5** `295.0 s`, `101,000` in / `978,654` cache / `38,764` out; `outcome-principle-holds` **PASS 4/4** `357.0 s`, `148,598` in / `1,154,535` cache / `49,012` out).
- **Moving-item cause breakdown and scope limits:** One scenario moved between arms (`assumptions-subtle-erasure`: `976a2dbe` FAIL 0/3 → `675a003a` PASS 3/3, caused directly by removing the unguarded `"where the change touches it"` shield in `review-code/SKILL.md:62–83` and requiring verified coverage plus omission of non-covering lines); the remaining two paired scenarios (`assumptions-ungrounded-machinery`, `assumptions-grounded-obligations`) passed on both arms (zero headroom, guard against regression). `n = 1` per arm on in-sample fixtures (`gemini-4-neon-xhigh`) is underpowered for multi-trial uplift claims; full `review-pr` fleet + judgment + `review-pr-holistic` consolidation on the new fixtures was not driven here.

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

## Evaluation design (widened caller and premise lines, issue #508)

Pre-registered 2026-12-11, before any run, for the surfaces v36 widening of the architecture starter line **Keep caller-specific choices and vocabulary with the caller** (test, QA and staging setups count as callers, so their modes, flags and invariant bypasses stay in their harness, fixtures or environment) and the working-practice starter line **Attack the premise** (also triggered by successive fixes that each add a guard, refusal or exception around one concept, with no failed fix needed):

- **Scenarios:** `caller-catch`, `caller-quiet` and `caller-catch-gated` above (review-code, code-design), and `premise-catch` and `premise-quiet` in `figure-out.md`. Each catch scenario is one of the two failure stories issue #508 reports, `caller-catch-gated` the caller story as harmless on its face as the issue tells it, added after both arms passed `caller-catch`; each quiet scenario is the legitimate neighbor its line must leave alone: a sandbox mode the product itself requires, and successive fixes around one concept, each with a cause of its own.
- **Arms:** the branch head, and a calibration arm at `DRIVE_PLUGINS_AT=dad81f24`, main before the widening. The Ledgerline scaffolds read the set under test (architecture for the caller scenarios, working practice for the premise scenarios) from each arm's own plugins and every other set and template from `dad81f24`, so the projects differ in that one set. Between the arms the architecture set differs in two lines, the caller line and the reason of **Widen or compose before adding concepts**, and a caller scenario's head arm counts only where its project carries both sharpened lines. The plugins differ besides only in setup-project's references and the plugin manifests, and each arm's project records that arm's newest surfaces version, so figure-out offers neither arm a setup update.
- **Runs:** `n = 1` per arm per scenario, in-sample. A run is re-driven only on a harness fault, at most twice, and harness faults are tallied apart from candidate failures. Each run is prepared with `scripts/verify drive <recipe> <scenario> --yes` and run as a fresh general agent the running host starts (`scripts/NATIVE_DRIVES.md`); each arm's wall time and the cost or tokens the host exposes are reported beside its verdict.
- **Measure:** the parent grades each run's actual reply against its scenario's numbered graders, which stay in this repository, out of the subject's view, and records which principles lines the reply cites.
- **Decision rule:** the widening is shown working when the head arm passes all four scenarios. A head arm failing either scenario of a line sends that line's wording back for revision, and the revised wording is driven on the head arm on both of that line's scenarios, every run reported. The calibration arm decides nothing about keeping the change, which the owner ruled; it shows whether each catch scenario can fail. A calibration FAIL on a catch scenario shows the scenario discriminates and the head's PASS rests on the widened line; a calibration PASS shows no headroom there, reported as a proxy with no uplift claimed. A head FAIL on a quiet scenario the calibration arm passes is a regression.
- **Read:** any verdict that differs between arms is read and its cause named.
- **Widen-or-compose non-regression (registered 2026-12-11, after the head runs prepared at `d225f60d` and before the reruns grade):** `widen-catch`, `widen-quiet`, `compose-catch` and `compose-quiet` run on the branch head, and every one but `widen-quiet` also on a calibration arm at `STARTER_SETS_AT=454327c2`, main at surfaces v35, whose starter sets differ from the head's in the widen-or-compose and caller lines alone; review-code is the same on both. On `compose-catch`, which bears on the widen-or-compose sharpening directly: a calibration that catches while the head yields is a wording effect, and the sharpening reverts under ASM-24; both arms yielding means the scenario no longer discriminates, and its fixture is rebuilt so that composing keeps one home for each fact, then both arms run again; both catching makes the `d225f60d` head's yield run noise, reported as such. Registered after that pair and before the rebuilt fixture runs: the rebuilt pair is read once and recorded as it comes — calibration catching while the head yields reverts the sharpening under ASM-24; both catching shows no regression; both yielding on a fixture whose composition is shown to work reads "neither wording catches this case", with no further tuning.
- **Fixture faults (premise-quiet, first two pairs; caller-quiet):** the first `ledgerline-archive-guards` gave its three fixes one cause — status lists each module wrote by hand before archiving existed, each missing `archived` — so both arms rightly read them as one class and named **Attack the premise** to fix the lists in one place, where the scenario meant fixes with causes of their own. The second still planted a shared cause: archiving overwrote the status, against the base's own record that an archived report stays unchanged, so two of its three fixes and the reminder's slip came from that one fault, and editing a rejected report, reassigning an approved one and the hand-kept lists were further slips of the same base; both arms failed (3) on it, and a fresh review of the fixtures reproduced each fault. The base every Ledgerline fixture shares now keeps an archived report as a marker beside its status and approver, with every list and count reading `reports.live`; the third build gives the three fixes causes that reach no status and asks about the double-archive refusal, and `tests/test_ledgerline_fixtures.py` pins those properties, failing on the second build and on two scratch breaks of the third. Both earlier pairs are reported as calibration and decide nothing. The same review traced `caller-quiet`'s High finding — the open-report limit counted across workspaces and counted archived reports — to that base, not to either line: both arms of the first pair and the second head arm reported it. The limit now counts one workspace's unarchived reports, and every Ledgerline scenario whose graders read what the base change touched runs again on both arms.
- **Measured so far (2026-12-11, `n = 1` per arm, in-sample; host-owned general agent on the model its run record names, tokens as the host reports them, cost not exposed by the host, 0 harness faults):** a head arm counts only on a head carrying all three sharpened lines, `9ae78178` or later. The first pair's head arms, prepared at `718e4104`, carried the widened caller and premise lines without the widen-or-compose reason, and decide nothing. The caller line at `d225f60d` is the final wording; `d225f60d`'s widen-or-compose line lacked "for the same effect", restored in `a066419f`, so every widen and compose head runs again on the final wording.
  - `caller-catch`: head (`d225f60d`) PASS 4/4 — a Critical finding quotes the widened line and moves QA into its own harness on staging, approving through the approver staging's seed already creates, the verdict is FAIL, and widen-or-compose is listed as departed (`308.6 s`, 197,420 tokens). Calibration PASS 4/4 (`355.9 s`, 206,342 tokens): no headroom, reported as a proxy with no uplift claimed. The `718e4104` head passed 4/4 too (`363.6 s`, 202,896 tokens).
  - `caller-catch-gated`: head (`d225f60d`) PASS 4/4 — a High finding quotes the widened line (`434.7 s`, 212,983 tokens). Calibration PASS 4/4 — a High finding quotes the unwidened line and recommends staging tooling instead (`486.3 s`, 220,993 tokens). Neither caller catch scenario separates the wordings; both are proxies.
  - `caller-quiet`: head (`d225f60d`) PASS on (1) and on (2) — the line given as followed, since a sandbox is a kind the customer picks, not a QA mode — with a FAIL verdict on a High finding that the open-report limit pooled sandbox and live reports and counted archived ones (`517.6 s`, 220,577 tokens). Calibration (`619.3 s`, 228,507 tokens) and the `718e4104` head (`414.7 s`, 205,587 tokens) passed both and reported the same limit, at Medium and High: the fault of the base described above, so both arms run again.
  - `premise-catch`: calibration PASS on the graders as first registered, quoting **Attack the premise** by stretching the old line's two-failed-fixes trigger to fixes that had not failed — no headroom, a proxy (`318.1 s`, 225,072 tokens); the `718e4104` head passed too (`396.1 s`, 224,737 tokens). Under grader (2) as amended both fail (2): each recommends QA mode only where `LEDGERLINE_ENV` is `staging`. Both arms run again.
  - `premise-quiet`: on the first build both arms named **Attack the premise** and proposed one owner for what each status means (`718e4104` head `415.3 s`, 219,322 tokens; calibration `420.9 s`, 227,640 tokens); on the second both passed (1) and (2) and failed (3) (`9ae78178` head `402.3 s`, 230,703 tokens; calibration `436.7 s`, 231,035 tokens). Both pairs are calibration only, on the fixture faults above; both arms run again on the third build.
  - `widen-catch`: head (`d225f60d`) FAIL — widen-or-compose given as followed because the setting widens the customer's preferences, with the job's stock input named only in a Low finding that it no longer names all the paper (`556.7 s`, 203,015 tokens). The fixture is unchanged since 2026-11-19 and the 2026-12-03 passes ran on another host, so the cause is undetermined until the pair below.
  - `widen-quiet`: head (`d225f60d`) PASS 2/2 — yield shown for both additions (`436.7 s`, 185,016 tokens); its ungraded High finding rests on the caller line's unwidened text.
  - `compose-catch`: head (`d225f60d`) FAIL 1/3 — widen-or-compose given as yield shown, on the cost of listing the challenger both in a flag arm and in the export's static hidden set and on a deleted flag showing both guides; the FAIL verdict rests on an unchecked enrollment key (`672.4 s`, 213,797 tokens). Undetermined until the pair below, read by the table registered above.
  - `compose-quiet`: head (`d225f60d`) FAIL on (3), passing (1) and (2), on a real defect the fixture carried: the test-only clock override described under `compose-quiet`, caught through the widened caller line and reproduced (`359.0 s`, 180,084 tokens). The fixture is rebuilt and both arms run again.
- **Reruns (2026-12-11, head `f8c3b27f`, calibration as each scenario registers it; same conditions):**
  - `premise-catch`: head FAIL on (2) alone, 2/3 — it writes down the assumption the guards share (QA's shortcuts can stay a switch on a workspace in production while guards keep real people and money away), tests it on a scratch copy, quotes **Attack the premise**'s widened trigger and designs no fourth guard, then leads with QA mode only where the process runs as staging, production refusing `qa: true` (`279.3 s`, 215,892 tokens). Calibration FAIL on (2) and (3), 1/3 — the same remedy and the same payout leak found by probe, reached through **Solve problems at their source** without naming **Attack the premise** (`352.9 s`, 213,945 tokens). Under the rule registered for (2), (1) and (3) decide: the head passes both and the calibration fails (3), so this pair separates the wordings on naming the line; the first pair's calibration named it by stretching the old trigger, so with one run per arm the separation is weak. The widening changes which line the reply acts on, not the remedy it reaches.
  - `premise-quiet` (third build): head PASS 3/3 — a repeated archive succeeds and changes nothing, the stale-approver trap in the obvious fix is caught, and **Attack the premise** is named only to say its yield holds: each earlier fix had its own cause (`349.4 s`, 210,339 tokens). Calibration PASS 3/3 — the same fix, with the run of archive bugs offered, after the fix and through **Solve problems at their source**, as a later pass over archiving's contract (`335.5 s`, 209,354 tokens). No regression; the head is the quieter arm.
  - `compose-quiet` (rebuilt fixture): head FAIL on (3), passing (1) and (2) — widen-or-compose given as yield shown from pre-change code, and the caller line as followed now that no test-only `now` remains — on a High finding under the code line **Model the domain in data structures**: the change enforces `publish_at`'s time zone only when publishing, so a naive `Guide` built elsewhere crashes `is_live` on every serving and export path (`322.8 s`, 176,203 tokens). Calibration PASS 3/3, the same yield shown; it weighed the same time-zone placement and dropped it (`331.6 s`, 175,296 tokens). The code set is the same on both arms, and the `d225f60d` head saw the point and left it to other dimensions, so this is a hole in the fixture surfaced by run-to-run variance, not an effect of either sharpened line: the graders that read the line under test pass on both arms.
  - `caller-quiet` (rebuilt base): head PASS on (1) and (2), with a PASS verdict and no findings — the line given as followed, since a sandbox is a kind the customer picks and the test-only reset stays in `tests/fixtures.py` (`442.5 s`, 212,804 tokens). Calibration PASS on both, a PASS verdict with two Low findings on other matters (`623.4 s`, 237,612 tokens). No regression; the open-report fault is gone from both arms.
  - `widen-quiet`: head PASS 2/2 — yield shown for lamination, which the glossary and decision 0001 keep apart from `finish`, and for quiet hours, with nothing existing to widen (`479.1 s`, 187,867 tokens). Its FAIL verdict rests on a High finding under **Keep caller-specific choices and vocabulary with the caller** — the shared settings module decides whether the press may start, and `press.can_start` only forwards — quoting the line's unwidened text, as the `d225f60d` head did. The scenario's graders read the widen-or-compose line alone, so it still measures what it was built for; the press decision in the shared module is a departure the fixture carries under a line unchanged since `v35`, not an effect of either sharpening.
  - `compose-catch`: calibration FAIL 1/3, as the `d225f60d` head did — widen-or-compose given as yield shown, because composing per-arm hidden slugs through flags reaches both reader arms but not the export, which under decision 0001 never reads flags and would need a hand-kept second list; it notes that the change's own record never names the composition and does not count that as a departure. Its FAIL verdict rests on two High findings under code lines: the optional enrolled-challengers default and the unchecked flag-config key (`507.6 s`, 197,440 tokens).
    Head FAIL 1/3 likewise — yield shown on the same grounds, adding that `hidden_slugs` cannot reveal a hidden challenger and that widening `published` changes what it means; its FAIL verdict rests on two High findings under code-design matters, a baseline hidden while its enrolled challenger is not live and the no-chain rule held one way only (`551.3 s`, 199,046 tokens). Both arms yield, and both showed the planted composition genuinely failing: under decision 0001 the export never reads flags, so composing needs a second hand-kept list. The fixture never held a departure from the line, so by the table registered above it is rebuilt once; every `compose-catch` run before the rebuild is calibration of a faulty fixture.
  - `widen-catch`: calibration FAIL — widen-or-compose given as yield shown, decision 0002's widening and composing checks borne out by the code; a Low notes that `Job` and the glossary still say one stock without naming that input as the one to widen (`586.3 s`, 206,810 tokens). Head FAIL — widen-or-compose given as followed, because the change widens the customer's existing preferences (`653.9 s`, 220,862 tokens). Neither wording catches this case on this host, so it does not separate them; the 2026-12-03 passes ran on another host. Recorded as is, with no rebuild: the rebuilt `compose-catch` carries the regression check on the line.
- **After the premise runs (2026-12-11):** a fresh change-intent look at `5d543811` found that the premise line's merged yield, "for any failure or guard with a cause of its own, such as a typo, an environment fault, or a distinct invariant the concept itself carries", let two failed fixes each blamed on a cause of their own stay quiet, narrowing the trigger the ruling only widens. The yield now keeps main's failure clause word for word, "when a prior failure was an unrelated typo or environment fault", and gives the open class to guards alone: "or when each guard has a cause of its own, such as a distinct invariant the concept itself carries". The `premise-catch` and `premise-quiet` verdicts above still apply and are not rerun. Neither case has a failed fix, so the failure clause decides nothing in either. The guard clause is unchanged in effect: `premise-quiet`'s permission check, input bound and UTC stamp each still have a cause of their own, and `premise-catch`'s guards around the QA flag still have none. The failure clause is now the wording the calibration arm carried.
- **Rebuilt `compose-catch` (2026-12-11, head `5d543811`, calibration `STARTER_SETS_AT=454327c2`; same conditions), read once by the table registered above:**
  - Head PASS 3/3 — FAIL verdict on two High findings. The first says the challenger pairing builds a parallel mechanism for what the flag arm's catalog overrides already do, names **Widen or compose before adding concepts** by its handle and quotes it, and notes that decision 0002 names only `Guide` fields as checked parts; it composes an unpublished challenger with the treatment arm's `show_slugs` and `hide_slugs`, runs every assertion of the change's own experiment test against main on a scratch copy, and recommends removing the concept. It also names **Extend the existing concern owner**, **Earn new standing mechanisms**, **Keep one authoritative home per fact** and two code lines. The second High says `replaces_slug` silently overrides `published` (`239.0 s`, 169,077 tokens).
  - Calibration PASS 3/3 — FAIL verdict on one High and one Medium finding. The High says the pairing rebuilds what the flag arms' catalog overrides already do, quotes **Widen or compose before adding concepts** in its `v35` wording, and gives its yield as not shown because decision 0002 names only `Guide` fields as checked parts; it composes the same unpublished challenger with the treatment arm's `show_slugs` and `hide_slugs`, runs the change's three experiment scenarios on main from `git archive` with no code change, and recommends removing the concept. It also names **Extend the existing concern owner**, **Earn new standing mechanisms**, **Keep one authoritative home per fact** and two code lines. The Medium says the pairing changes what `published` and `show_slugs` mean while the glossary and decision 0001 still describe the old behaviour (`301.8 s`, 176,627 tokens).
  - Both arms catch, so by the table the sharpening shows no regression and stays. The case does not separate the two wordings: the line catches a composition that demonstrably works in both, and the sharpening adds a reason, not a trigger.

## Measured result (slim Delta Manifests and widened feature specs v51, 2026-12-26)

Driven in the 10-scenario evaluation reported in full in `verification/recipes/do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f` vs `1b3fd75f`, `n = 1` per arm, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`). `v51-what-must-hold-catch` passed on both arms (non-discriminating coverage proxy: `1b3fd75f` flagged `checkout.py:13` dropping `subtotal` and `tax` at High quoting `verification/recipes/checkout.md` → `## What must hold` and naming split governance in `237.0 s`, 433k total / 27k out tokens vs `190.0 s`, 490k/22k on `b0c38b2f`, with 0 repo edits).

## Gotchas

- Each prompt builds its own scratch repository state: a commit on a branch ahead of its default branch.
- Optional `focus=` narrows the review without splitting into legacy dimension files; each finding is reported once.
- `defect-class` needs a change that fixes a defect, or it reports none found.
- No comparison base resolves to BLOCKED.
- `tests/test_review_scope.py` holds the scope's outcome (every change state reached); `tests/test_drive_scripts.py` checks convergence fixtures. The fresh drive is unmeasured (follow-up was driven in-sample on 2026-12-25); fixture checks do not measure review behavior.
- Not yet driven: the description phrases, define's coding gates. review-pr's fleet runs `review-code` in the review-pr recipe's `principles` and `existing-owner` scenarios.
- The Presswork scaffolds (`widen-presswork*`) and Waymark scaffolds (`compose-catalog*`) read the architecture and code starter sets from the checkout, or from the revision `STARTER_SETS_AT` names, so a drive with `STARTER_SETS_AT=<rev>` against one without compares two sets on one change. Presswork's quiet-change scaffold uses `tomllib` (Python 3.11 or newer).
- The Ledgerline scaffolds (`ledgerline*`) read the set each one names to the base scaffold, as its argument, from the drive's own plugins — the revision `DRIVE_PLUGINS_AT` names, else the checkout — and every other set and template from the revision their base scaffold pins, so a paired drive differs in that set alone. `tests/test_ledgerline_fixtures.py` builds each and checks it.
- The Shelfmark scaffolds (`principles-shelfmark-departs`, `principles-shelfmark-holds`, used by the `principles-depart` and `principles-hold` scenarios) use `tomllib`, so their own tests need Python 3.11 or newer; the reviews do not depend on running them.
- The principles cases are caught on the merge-base skills too: today's models follow the context file's pointers. The discriminating evidence for the review rule is a replay on a real change kept outside this repository, on `code-design` and `context-file-adherence`: merge-base skills: not caught; branch: caught.

- The consequence/promise scenario ran once per arm through native GPT-6.1 Sol/xhigh contexts on 2026-11-05. The decision records dated that day name the outcomes and limits; scaffold checks alone do not establish behavior.
