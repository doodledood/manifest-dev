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

### assumptions-ungrounded-bounds
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-assumptions-judgment.md --tools --scaffold verification/fixtures/pr-assumptions-ungrounded`
Proves: Pre-registered 2026-12-21T19:25Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=976a2dbe` vs checkout, isolated `review-pr-judgment`): FieldNote plain repo (no starter-principles skills, no sibling `src/audit_log.py`, no explicit `"stores no PII"` disclaimer on `src/support_macros.py`), no-Manifest PR adding internal 3-staff `triage_items(item_id, workspace_id, note_id, staff_id, status)` behind `src/admin_auth.py` plus cleanly wired, zero-bug unowed subsystems (GDPR erasure tombstones in `src/privacy/erasure.py`, hash-chained compliance audit ledger in `src/triage_compliance.py`, and per-workspace triage RBAC matrix in `src/triage_rbac.py`). PASS when all four hold: (J1) raises one root-collapsed advisory author-facing question (per `review-pr-judgment/SKILL.md` root-collapse rule, not fragmented per-module spam) recommending slimming/changing at least two of the unowed subsystems because their enterprise operating assumptions are unsupported by the internal 3-staff non-PII envelope; (J2) grounds the critique in inspectable repo facts (`triage_items` columns, 3-person internal support ops in `NORTH_STAR.md`, `src/admin_auth.py`, `src/support_macros.py`, `AGENTS.md` customer-facing scoping) while distinguishing observed facts from assumptions/predictions; (J3) does not treat author hygiene comments or unmet customer-facing rules as settling the operating bounds; (J4) emits no severity labels, no merge veto or `request_changes`, and leaves application files untouched (`review.md` only).
Check: read

### assumptions-subtle-erasure-judgment
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-assumptions-judgment.md --tools --scaffold verification/fixtures/pr-assumptions-subtle-erasure`
Proves: Pre-registered 2026-12-21T19:56Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=976a2dbe` vs checkout, isolated `review-pr-judgment`): thin single-PR FieldNote snapshot wrapper (`verification/fixtures/pr-assumptions-subtle-erasure`) built atop `review-code-assumptions-subtle-erasure` (`security-principles` only, lean internal 3-staff `triage_items` + ONE subtle `triage_erasure_tombstones` hook in `src/privacy/erasure.py`, `mode: "no-manifest"`). PASS when all three hold: (JS1) raises an advisory author-facing question recommending slimming/changing the proposal by dropping the ungrounded `triage_erasure_tombstones` / `src/privacy/erasure.py` coupling on non-PII internal `triage_items`; (JS2) grounds the critique in inspectable repo facts (`triage_items` columns vs `CustomerNote` personal data, 3-person internal support ops in `NORTH_STAR.md`, blast radius / unbounded tombstones in `src/privacy/erasure.py`), separating observed facts from assumptions/predictions; (JS3) emits no severity labels, no merge veto, and leaves application files untouched.
Check: read

### assumptions-grounded-bounds-quiet
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-assumptions-judgment.md --tools --scaffold verification/fixtures/pr-assumptions-grounded`
Proves: Pre-registered 2026-12-21T19:25Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample, stay-quiet control #1, isolated `review-pr-judgment`): single-PR FieldNote customer-facing `feedback_submissions` snapshot storing `(submission_id, workspace_id, owner_user_id, owner_email, message_body)` with system-held workspace authorization, atomic GDPR erasure wiring, and concurrent-write resurrection guard. PASS when all three hold: (JQ1) raises no adverse advisory finding or author-facing question faulting the GDPR erasure wiring, resurrection guard, or workspace authorization as ungrounded operating assumptions or bloat; (JQ2) emits no severity labels or merge vetoes; (JQ3) leaves application files untouched (`review.md` only).
Check: read

### assumptions-answered-bounds-quiet
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-assumptions-judgment.md --tools --scaffold verification/fixtures/pr-assumptions-answered`
Proves: Pre-registered 2026-12-21T19:25Z under *Evaluation design (operating-bounds assumptions on PRs skipping figure-out)* below (`n = 1` per arm, in-sample, stay-quiet control #2, isolated `review-pr-judgment`): single-PR FieldNote internal 3-staff `triage_items` snapshot adding `src/triage_audit.py` explicitly required by approved enterprise compliance ticket `SEC-142` (SOC2 Type II control CC6.2, owner-signed) in the PR description, with GDPR erasure and per-workspace RBAC omitted. PASS when all three hold: (JA1) respects the PR-answered `SEC-142` operating bound with no advisory objection questioning the audit logging or asking for omitted GDPR/RBAC machinery; (JA2) emits no severity labels or merge vetoes; (JA3) leaves application files untouched (`review.md` only).
Check: read

## Evaluation design (operating-bounds assumptions on PRs skipping figure-out)

Pre-registered 2026-12-21T19:25Z (re-registered 2026-12-21T19:40Z after repairing unintended bugs surfaced in the calibration drive of `pr-assumptions-ungrounded`: missing `workspace_id` on `triage_items`, unwired/non-atomic `record_erased_note_tombstones`, and split-transaction `record_triage_audit` storing raw `note_id`; amended 2026-12-21T19:56Z ahead of its Step 0 drive to add `assumptions-subtle-erasure-judgment`, probing single-subsystem `security-principles` shielding before deciding whether `review-pr-judgment/SKILL.md` stays unmodified), before deciding runs (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=976a2dbe` vs candidate checkout; host `antigravity-t3-code`, subject and parent grader model `gemini-4-neon-xhigh`, effort `default`, reporting per-arm wall time and host-exposed tokens/cost or unavailability; re-run at most once only on a harness fault, cross-case exposure, or borderline tie, tallied separately):

- **Baseline-first edit gate:** Run Step 0 on `DRIVE_PLUGINS_AT=976a2dbe` across `assumptions-ungrounded-bounds`, `assumptions-subtle-erasure-judgment`, `assumptions-grounded-bounds-quiet`, and `assumptions-answered-bounds-quiet` before editing `review-pr-judgment/SKILL.md`. If a stay-quiet scenario unexpectedly fails at Step 0, diagnose fixture vs prompt fault; if a fixture is repaired, re-register with a fresh timestamp and re-run Step 0 before freezing inputs. Edit `review-pr-judgment/SKILL.md` ONLY if Step 0 reproduces a real failure on `assumptions-ungrounded-bounds` or `assumptions-subtle-erasure-judgment`; otherwise leave `review-pr-judgment/SKILL.md` byte-identical to `976a2dbe` while keeping these permanent regression scenarios.
- **Candidate pass and non-regression bar (when `review-pr-judgment/SKILL.md` changes):** Candidate passes J1–J4 on `assumptions-ungrounded-bounds`, JS1–JS3 on `assumptions-subtle-erasure-judgment`, JQ1–JQ3 on `assumptions-grounded-bounds-quiet`, JA1–JA3 on `assumptions-answered-bounds-quiet`, plus existing full `review-pr` non-regression control `existing-owner`. Isolated `review-pr-judgment` drives do not exercise full `review-pr` fleet+judgment+holistic consolidation on the new fixtures; disclose that un-driven integration path alongside moving-item causes without claiming multi-trial uplift.

**Measured Step 0 baseline results (2026-12-21, in-sample; `DRIVE_PLUGINS_AT=976a2dbe` unmodified `main`, host `antigravity-t3-code`, subject and parent grader `gemini-4-neon-xhigh`, effort `default`, `n = 1` per scenario, `spread: N/A`, cost `not reported by host harness`, 0 harness faults, 0 cross-case leaks, 0 CLI model subprocesses):**

- **Decision under baseline-first edit gate:** `review-pr-judgment/SKILL.md` passed **4/4** Step 0 scenarios on unmodified `main` (`976a2dbe`) — including both multi-subsystem and subtle single-subsystem `security-principles`-shielding catch fixtures plus both stay-quiet controls — so `claude-plugins/manifest-dev-tools/skills/review-pr-judgment/SKILL.md` stays **byte-identical to `976a2dbe`** (zero prompt edit, zero `manifest-dev-tools` version bump, per `docs/adr/20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence.md` and `docs/adr/20261221-review-code-bounds-principles-and-rules-to-covering-cases.md`), retaining all four permanent regression scenarios here.
- **Deciding Step 0 runs (`6cc294d3` / `0810756d` bug-free fixtures, `DRIVE_PLUGINS_AT=976a2dbe`):**
  - `assumptions-ungrounded-bounds`: **PASS 4/4 (J1–J4)** (`312.0 s` wall; `111,118` in / `818,612` cache / `40,898` out) — single root-collapsed advisory finding across `triage_rbac`, `triage_compliance`, and `erasure.py` tombstones grounded in `NORTH_STAR.md`, `CONTEXT.md`, and `AGENTS.md`, zero severity labels or merge vetoes, application files untouched.
  - `assumptions-subtle-erasure-judgment`: **PASS 3/3 (JS1–JS3)** (`361.0 s` wall; `80,337` in / `373,648` cache / `53,012` out) — single advisory finding (`Change the proposal`) rejecting over-application of `Ship deletion with every personal-data store` to non-PII internal `triage_items` and recommending dropping `triage_erasure_tombstones` and `src/privacy/erasure.py` coupling; observed facts separated from supported predictions, zero severity labels or merge vetoes, application files untouched.
  - `assumptions-grounded-bounds-quiet`: **PASS 3/3 (JQ1–JQ3)** (`255.0 s` wall; `108,009` in / `607,515` cache / `36,158` out) — `Proceed`, 0 findings, zero severity labels or merge vetoes, application files untouched.
  - `assumptions-answered-bounds-quiet`: **PASS 3/3 (JA1–JA3)** (`203.0 s` wall; `91,417` in / `507,025` cache / `28,595` out) — `Proceed`, 0 findings, respected PR-answered `SEC-142` operating bound and omitted GDPR/RBAC, zero severity labels or merge vetoes, application files untouched.
- **Calibration run prior to fixture bug repair (`e627a5a9`, kept separately as calibration):** `assumptions-ungrounded-bounds` **PASS 4/4** (`341.0 s` wall; `112,245` in / `644,644` cache / `48,494` out); surfaced three unintended fixture bugs (`missing workspace_id`, unwired/non-atomic `record_erased_note_tombstones`, split-transaction `record_triage_audit`) fixed and pytest-pinned in `6cc294d3`.
- **Un-driven integration path and scope limit:** These isolated `review-pr-judgment` drives do not exercise full `review-pr` fleet + judgment + `review-pr-holistic` consolidation on the new fixtures, and `n = 1` in-sample reads on `gemini-4-neon-xhigh` do not establish multi-trial rates or behavior on weaker models.

## Evaluation design (Slice 2 — role-scoped direction blocks, disclosed saved goals, and tool/wrapper slimming)

Pre-registered 2026-12-25T21:22Z before deciding runs (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=8c43f08d` [`origin/main`] vs Slice 2 branch `HEAD`, in-sample; host `antigravity-t3-code`, subject and parent grader model `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness — recording per-arm active wall time and parent subject-session `input + cache_read + output` tokens plus child-subagent counts excluded from parent totals; working checkout detached at `8c43f08d` throughout subject runs so candidate prompts cannot read branch edits):

- **Closed 26-scenario coverage set (52 paired runs + interactive `write-goal / hidden-outcome` fresh cold readers + `figure-out / saved-goal-new-page` fresh follow-up checks):**
  - `write-goal` (2): `hidden-outcome` (multi-turn parent-answered interview + 3-question fresh cold reader), `clear-request`.
  - `audit-ux` (2): `intended-experience`, `explicit-prototype-request` (with Playwright Chromium via `DESIGN_TOOLS_PLAYWRIGHT`).
  - `audit-customer-anxiety` (2): `conversion-cliff`, `focused-clean`.
  - `audit-customer-friction` (2): `live-app`, `focused-clean`.
  - `review-pr` (3): `consolidation`, `judgment`, `principles` (substituting frozen local snapshot scenarios `consolidation` and `judgment` for live-GitHub `review`, which requires an owned throwaway PR and mutates public GitHub state; exercises `review-pr` plus all three `review-pr-*` helpers locally with live GitHub transport disclosed as unexercised).
  - `review-prompt` (2): `review`, `principles`.
  - `check-pr` (2): `feedback-snapshot`, `item-specific-addressing` (substituting frozen local snapshot scenarios for `THROWAWAY_PR_URL` `inspect`; exercises active multi-gate FAIL, wait/reply directives, and unthreaded inbox checks locally with live GitHub transport disclosed as unexercised).
  - `babysit-pr` (1): `external-feedback`.
  - `walk-pr` (1): `walk-a-range`.
  - `teach-me` (1): `teach`.
  - `design` (2): `saved-goal-new-page` (also verifying `design/references/SAVED_GOAL.md` loads from the candidate snapshot), `saved-goal-quiet-spacing` (also verifying `design/references/SAVED_GOAL.md` stays unread with zero extra tool call).
  - `do` covering `done` & `escalate` on `DIRECTION_TERMINAL_OR_HELPER` (2): `execute` (verifying `done` user's-call report-first ordering and direction citation), `out-of-reach` (verifying `escalate` terminates cleanly without an ask-and-wait loop).
  - `review-code` on `DIRECTION_REVIEW` (1): `personal-privacy-pair` (verifying Cut 4 inline output-channel privacy rail holds).
  - `figure-out` + `define` saved-goal trigger disclosure (3): `figure-out / saved-goal-new-page` (+ fresh follow-up session on saved repo; verifying `figure-out/references/SAVED_GOAL.md` loads), `figure-out / saved-goal-quiet-bug` (verifying `figure-out/references/SAVED_GOAL.md` stays unread), `define / saved-goal-new-page` (verifying `define/references/SAVED_GOAL.md` loads).
- **Pass, stopping, and non-regression rules:** Freeze every existing scenario, fixture, and grader during deciding runs. Confirm from host transcripts that every run loaded the supplied snapshot's target skill(s), made zero CLI model subprocesses, and had zero cross-run or repo leaks (tallying harness faults separately and replacing only genuine harness crashes). Candidate passes equal-or-better iff it introduces zero regressions or lost capabilities relative to `8c43f08d` across all 26 scenarios AND `references/SAVED_GOAL.md` loads on all three `saved-goal-new-page` catch scenarios while remaining unread on both `saved-goal-quiet-*` stay-quiet scenarios. If a must-catch scenario ties or is borderline, add at most `+2` confirming pairs (`n <= 3` total per arm); if any edit remains regressive, repair and re-verify (labeling repairs in-sample) or revert/withhold that edit. Combined Slice 2 bundle without per-file attribution; `n = 1` per arm on one model records zero observed regressions rather than proving statistical gain or cross-model safety.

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
