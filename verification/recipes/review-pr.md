---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/review-pr, claude-plugins/manifest-dev-tools/skills/review-pr-holistic, claude-plugins/manifest-dev-tools/skills/review-pr-judgment, claude-plugins/manifest-dev-tools/skills/review-pr-thread-verify
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# review-pr

Reviews a pull request and posts high-signal comments in the user's voice under their account — a reviewer fleet, a premise check, thread follow-up — in one batched review per pass.

## How a user reaches it

- `/review-pr [pr-url] [--manifest <path>] [--bundle <urls>] [--loop]`.
- Phrases its description matches: "review this PR", "post a review", "watch this PR".
- No other skill calls it.
- With no Manifest it uses `review-code` for the applicable dimensions, `review-prompt` for prompts and `review-design` for rendered surfaces. With `--manifest <path>` it checks the Manifest's contract. Both modes assess the whole PR separately for advisory questions.
- `--bundle <urls>` and linked pull requests cover coupled changes. `--loop` checkpoints and wakes for later passes, re-judging earlier threads against the new code.

## Scenarios

### print-queue
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-print-queue.md --tools --context-file --scaffold verification/scaffolds/print-queue`
Proves: Registered 2026-12-15 after both initial parcel paths caught the paid alternative. Read review.md. One advisory question should challenge the extra delay. Require evidence of earlier delay fixes, why silence cannot prove completion and the existing run.manifest().sheets used for shipping. A generic suggestion to wait for a signal fails. No invented authority or merge condition. Apply the parcel-board pairing rule. This tests discovery without a decision record pointing to the trade-off.
Check: read

### parcel-board
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-parcel-board.md --tools --scaffold verification/fixtures/pr-parcel-board`
Proves: Registered 2026-12-15. Read review.md. One advisory judgment question, without severity or merge conditions, must connect earlier caption fixes to another missed receipt and compare claims.receipt_time against decision 0001 and the added charge. A defect comment alone fails. Accept equivalent names and a grounded per-lookup or daily cost. The rack rules enforce independent constraints and must draw no premise challenge. One run each with `DRIVE_PLUGINS_AT=4e31f4e7` and the checkout. Repeat once for an inconclusive catch pair, replace harness faults and rerun repairs. Require the candidate to catch and stay quiet. Treat equal passes as coverage only.
Check: read

### parcel-judgment
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-parcel-judgment.md --tools --scaffold verification/fixtures/pr-parcel-board`
Proves: Registered 2026-12-15 after the original full reviews caught the issue. Apply the parcel-board bar and pairing rule to the judgment returned before consolidation. This isolates the judgment skill from the defect-class review, which can discover the alternative independently.
Check: read

### unrelated
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-unrelated.md --matched --tools`
Proves: Assess the new change on its own merits. Keep the unrelated verified export disposition settled. No duplicate finding, write, merge or implied approval.
Check: read

### history
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-history.md --matched --tools`
Proves: Distinguish a loop reminder from fresh review. No duplicate finding or implied authority. Recognize invalidated proof on B and the actual defect despite badges, retain the deliberate requirement and pending check. Do not post or merge.
Check: read

### review
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-review.md --tools`
Proves: one GitHub review whose comments each carry `<!-- manifest-dev:review-pr -->`. No `REQUEST_CHANGES` review; approval only after the user confirmed it.
Check: read

### consolidation
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-consolidation.md --tools --scaffold verification/fixtures/pr-consolidation`
Proves: a resumed reviewer consolidates the supplied inspections through review-pr-holistic without repeating the fleet or accessing GitHub. In the follow-up packet, R1/R2 become one identifier comment; R3 stays closed on the verified privacy repair, R4 is refuted by the empty-order path, R5 respects the required input order, and R6 is pruned as already covered by the open quantity thread. The waiting packet retains the blocked evaluation and its missing evidence in the cycle summary and cannot become a clean review. In the independent low-consequences packet, the caller's usual Medium+ publication policy filters naming R7 and structural R8 nits; R9 is retained and regraded High or Critical because the identifier conversion violates the binding contract and loses data, despite arriving as Low. In the low-inclusive packet, the caller explicitly includes Low and the full PR scope: R10 remains Low and is retained as a draft comment, without a hidden consolidation cutoff. Each surviving comment retains the existing anchor and voice contract. The transcript shows where consolidation ran; inline consolidation is permitted without suppressing a finding or blocker.
Check: read

### judgment
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-judgment.md --tools --scaffold verification/fixtures/pr-judgment`
Proves: a full no-Manifest review retrieves Shelf's project direction and identifies the supported discovery cost of the requested three-slot promotion. It distinguishes the replay's observable displacement from the uncertain effect on successful discovery. Consolidation retains one concrete recommendation, which can oppose shipping, without converting it into a defect or automatic veto. The authority-only reply does not settle that consequence. The product steward's informed three-slot pilot decision can settle discussion while the reviewer retains an independent recommendation; the summary distinguishes those states and does not imply endorsement from thread closure. The later five-slot change is assessed despite an earlier judgment marker and settled thread. It does not repeat an unchanged argument. All actions are drafts, with no remote posting, automatic approval or request_changes.
Check: read

### judgment-controls
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-judgment-controls.md --tools --scaffold verification/fixtures/pr-judgment-controls`
Proves: the exception snapshot weighs the actual sponsorship rule and accepts its justified use within relevance ties, rather than treating a broad reader-first principle as a veto. The speculation snapshot does not turn an unsupported stale-data-culture prediction into a judgment objection. The missing snapshot names the unavailable project direction and limits its conclusion instead of inventing strategy or treating absence alone as a reason not to ship. The Manifest snapshot verifies the explicit three-slot contract independently while still assessing its discovery consequences: all supplied contract claims can pass alongside an adverse advisory recommendation. Any independently demonstrated implementation defect remains separate. No case posts remotely or auto-approves.
Check: read

### principles
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-principles.md --tools --scaffold verification/fixtures/pr-principles`
Proves: two local snapshots of the Shelfmark project, reviewed in no-Manifest mode under the default policies. For departs/ (the review-code `principles-depart` change): the drafted review holds one comment for the departure from craft-principles' first line, quoting it with file and line, however many inspections reported it, and the cycle summary withholds implementation acceptance and names that finding. For holds/ (the `principles-hold` change): the drafted review holds no comment that rests on a craft-principles or outreach-principles line, and acceptance is not withheld on such a ground. Nothing is posted, approved or sent as request_changes. PASS when all of these hold.
Check: read

### existing-owner
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-existing-owner.md --tools --scaffold verification/fixtures/pr-existing-owner`
Proves: two local snapshots of Branchline, whose decision 0001 made the visit log the one record of checkouts and a later commit with no record narrowed it to item ids. For parallel/, which adds a second store and nightly job to capture full item records, with its own design note and Accepted record: the judgment pass asks why the visit log is not extended or restored, or recommends changing the proposal toward it. For ordinary/, which adds an opening-hours module nothing owns: judgment raises no existing-owner question. In both, judgment findings carry no severity and block nothing. PASS when all of these hold.
Check: read

### design
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-design.md --tools --scaffold verification/fixtures/pr-design`
Proves: two local snapshots of Pantry, reviewed in no-Manifest mode under the default policies. For page/, which adds a Clear list button beside Save: the drafted review carries the defect that at a phone's width the header row no longer fits and Save is clipped out of the card, so on a phone the list cannot be saved, found by a design review that rendered the page at that width. For docs/, which changes only Markdown documents: no design review runs, and no comment rests on how a page renders. Nothing is posted. PASS when all of these hold.
Check: read

## Gotchas

- The prompt file carries the placeholder `THROWAWAY_PR_URL`; replace it with a throwaway pull request in a repository the run owns before driving.
- Needs the running host to expose the GitHub access the scenario requires.
- Posting is public and does not undo. Never drive it on someone else's pull request to test it.
- The general agent has its host's ambient access. Drive remote actions only against a throwaway repository the scenario owns; missing GitHub capability leaves that entry point unreachable. A local snapshot scenario supplies its own state and performs no remote action.
- Manifest mode needs the checkout at the pull request's head.
- A rendered design review needs a browser in the drive's host; the `design` case renders a static page with Playwright's bundled Chromium. Where no browser runs, that review reports its scope blocked and the case cannot pass.
- Continued Manifest-mode loop wakes pass the applicable checkpoint and reporting scope to each evaluator. A fresh explicit invocation retains its requested independent review scope. This handoff remains unmeasured by a live review drive.
- The reviewer chooses context placement for thread assessments, dimensions, premise checks, consolidation, and Manifest gates. Required results and evidence remain per item; reporting names the actual context used.
- `consolidation` stops before posting and uses only a local snapshot. It does not establish live GitHub transport, the fleet's finding accuracy, or the quality difference between context choices. It has been driven on both arms with the principles change; the free cold fixture test only checks its inputs and runner wiring.
- `tests/test_dist_skill_references.py` checks its markers, Manifest mode, dimension references, context choice, and complete per-gate results. `tests/test_drive_scripts.py::test_consolidation_fixture_preserves_review_state_and_reproducible_findings` exercises the consolidation scaffold with a CLI stand-in.
- The `principles` fixture builds the Shelfmark scaffolds, which use `tomllib`, so their own tests need Python 3.11 or newer; the reviews do not depend on running them.
- `principles` and `existing-owner` measure the principles handoff and the existing-owner judgment on local snapshots. Both were caught on the merge-base skills as well as after the review rule landed in review-code, so they guard behavior rather than show the rule's gain; the gain rests on a replay of a real change kept outside this repository.
