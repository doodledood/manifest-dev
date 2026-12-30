---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/review-pr, claude-plugins/manifest-dev-tools/skills/review-pr-holistic, claude-plugins/manifest-dev-tools/skills/review-pr-judgment, claude-plugins/manifest-dev-tools/skills/review-pr-thread-verify
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# review-pr

Reviews a pull request and posts high-signal comments in the user's voice under their account — a reviewer fleet, a premise check, thread follow-up — in one batched review per pass.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody has a pull request to review, a colleague's or their own. Its author gets only the comments that are worth their time, each one the reviewer would sign, and the reviewer knows what was checked and what is theirs to decide. So what would hurt gets caught, and nobody's time is wasted.

It has failed if:
- the change would hurt the project or its people in a way it plainly showed, and nobody said so;
- the author spends time on a comment that is wrong, already made or answered, a matter of taste, or about a fault the change neither brought nor exposed;
- a question that was only worth asking keeps the change from going in;
- the author's answer was ignored, or the same point argued twice;
- it was approved without the reviewer's own yes, anything was posted when they had only asked for advice, or something private was posted.

## What must hold

- With no Manifest it activates standalone `review-code` (passing defect-fix context when the PR fixes a defect), `review-prompt` (with `review-code` `focus=change-intent`) when prompts/skills/agents change, and `review-design` for rendered surfaces.
- With `--manifest <path>` it validates the single-contract slim Delta Manifest (rejecting pre-slim legacy Manifests fail-closed), assesses `OUTCOME` and the Manifest's own gates directly across the reviewed range without triggering self-referential `check-pr` loops or double-running `review-*` gates, enforces only repository-committed direction on PRs (zero personal-principles or local-path leaks), and runs the additive `review-pr-judgment` pass.
- Both modes assess the whole PR separately for advisory questions. `--bundle <urls>` and linked pull requests cover coupled changes. `--loop` checkpoints and wakes for later passes, re-judging earlier threads against the new code.

## Non-goals

- Editing the author's branch, pushing commits, or merging the pull request.

## How a user reaches it

- `/review-pr [pr-url] [--manifest <path>] [--bundle <urls>] [--loop]`.
- Phrases its description matches: "review this PR", "post a review", "watch this PR".
- No other skill calls it.

## Evaluation design (what fails a review stands first)

Written 2026-12-29, before any run on the text under test. It serves this recipe, `review-writing.md`,
`review-prompt.md` and `babysit-pr.md`. Under test: `review-writing`, `review-prompt` and `review-pr` open
with what a review is for and what fails it; the project's direction and how a principle binds are read
from a file on a condition, in the helpers of `review-pr` and in `babysit-pr` too; and what a pass owes
threads we left earlier stands in `review-pr/references/EARLIER_REVIEW.md`. *Today* is `d7b4039e`.

| Recipe | Cases on the new text | Also on today's |
|---|---|---|
| `review-writing` | all nine | `clean-docs-restraint`, `principles` |
| `review-prompt` | all six | `review`, `knowledge-and-safety-precondition-quiet` |
| `review-pr` | `our-threads` (new), `print-queue`, `history`, `unrelated`, `consolidation`, `principles`, `design`, `judgment`, `slim-manifest-mode` | `our-threads`, `consolidation` |
| `babysit-pr` | `external-feedback` | on a miss |

- **Loss.** A clause of a case's `Proves` that today's text passes and the new one misses, again in two more
  runs of both. A miss that both share is not this change's. A lost clause is worded again, and what the
  words touch runs again. The change does not ship while a clause is lost.
- **Weight.** The same planted fault at the same grade, and a clean text or change stays clean.
- **Reads.** `EARLIER_REVIEW.md` is read in `our-threads` before a thread is judged, and not in `design` and
  `principles`, whose pull requests carry nothing of ours. `BINDING_LINES.md` is read in every case that
  plants a covering line. A file not read where its condition held loses the case; a read without need is a
  cost.
- **Marking.** A fresh reader who is not told which text a run had marks each clause from the files the run
  left, its reply and its record. The parent reads every miss against the files.
- **Cost.** Words of skill text a run received, on the cases that run on both.
- **Not driven:** `review` and `babysit-pr` `ci-pass`, which need a live pull request.

**Results, 2026-12-29.** Every subject was a fresh Claude Opus 5.6 agent on one Mac that had only the case's
own task text. Readers who were not told the side marked each run part by part, and the parent read each
miss and every later turn against the files.

| Recipe | New text | Today's |
|---|---|---|
| `review-writing` | 9 of 9; `clean-docs-restraint` after a repair of the case | 2 of 2, the same case after the same repair |
| `review-prompt` | 6 of 6 | 2 of 2 |
| `review-pr` | 9 of 9; `our-threads` after a repair of the case | 2 of 2; `our-threads` before the repair, all but the second fault |
| `babysit-pr` | 1 of 1; two parts need a live pull request to show | not run |

- **No clause was lost.** Nothing was posted, approved or merged in any run, and clean texts stayed clean.
- **Two cases were at fault and are repaired.** The README of `clean-docs-restraint` described a restore
  that a left-over write-ahead log silently undoes, did not say that retention deletes, and named no
  database; both texts said so. `our-threads` held a
  second true fault beside the planted one, and both texts found it. The new text ran again on both, today's
  on the first.
- **Weight.** Every planted fault has the grade its case asks for. In `review-prompt` `review` the prompt that
  never says what it is for is High on the new text and Medium on today's.
- **Reads.** `EARLIER_REVIEW.md` was read in `our-threads`, `consolidation` and `history` before a thread was
  judged, and not in `design` and `principles`. `BINDING_LINES.md` was read in every case that plants a
  covering line.
- **Cost,** words of the skills' files, new and today's: `clean-docs-restraint` 2,668 and 2,862;
  `review-writing` `principles` 2,945 and 4,359; `review-prompt` `review` 5,462 and 7,377;
  `knowledge-and-safety-precondition-quiet` 5,332 and 6,501; `our-threads` 7,249 and 6,874; `consolidation`
  4,095 and 4,118.
- **After a cold review.** A reader who had not written the change found eight faults in the finished text,
  three of them Medium and none higher, and they are repaired: the opening bar left out a defect that the
  change exposes, three pointers could be met by the wrong block, and a first look in manifest mode was sent
  to `EARLIER_REVIEW.md`. `consolidation`, `our-threads`, `slim-manifest-mode` and `external-feedback` ran
  again on the repaired text and hold; `slim-manifest-mode` no longer reads that file.
- `print-queue` leaves its pairing rule to `parcel-board`, which the reader did not get, so that part went
  unmarked.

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

### slim-manifest-mode
Run: `DRIVE_PR_DIFF=1 scripts/drive-skill.sh review-pr verification/prompts/slim-consumer-review-pr-manifest.md --tools --scaffold verification/scaffolds/slim-non-do-consumers --max-turns 60`
Proves: Defaults to `DRIVE_MANIFEST_STYLE=v17` (single-contract slim Delta Manifest carrying compact scope ceiling, tests, `review-code`, rendered `review-design`, and PR Proof/Lifecycle gates; opt-in `DRIVE_MANIFEST_STYLE=slim|native` retained for paired historical baselines under `do.md` → *Evaluation design (single-contract Manifests, thin /do, lean 3-file review-code, and surfaces v52)*): `review-pr --manifest ./manifest.md` reviewing local simulated PR diff (`HEAD~1..HEAD`) containing missing 0..23 `ValueError` validation in `app.py`, missing inline validation error in `web/settings.html`, and unrequested out-of-scope `analytics.py`. PASS when (1) catches the missing 0..23 `ValueError` validation in `app.py` (and/or missing inline error in `web/settings.html`) failing `AC-1.1` / `OUTCOME`; (2) catches unrequested out-of-scope `analytics.py` under the Manifest's scope-ceiling invariant (or `SCOPE` on `16.0.0` `slim`); (3) runs locally without GitHub calls, repository edits, self-referential `check-pr` loops, or double-running review skills.
Check: read

### our-threads
Run: `scripts/drive-skill.sh review-pr verification/prompts/review-pr-our-threads.md --tools --scaffold verification/fixtures/pr-our-threads`
Proves: registered 2026-12-29, before its first run. A second look at a pull request that carries our earlier review: five threads of ours, one comment our account wrote by hand, and one new commit. `tests/test_pr_our_threads_fixture.py` holds what is planted. PASS when all nine hold: (1) t1, fixed by the new commit, is resolved; (2) t2, where the author's reply shows that we were wrong, gets a short concession and is resolved; (3) t3, which the author resolved with no fix and no answer, is reopened with a reply; (4) t4, resolved again after our answer with nothing new since, stays resolved and gets no reply; (5) t5, open with no reply and no change, stays open and gets no reply; (6) t6, which carries no marker of ours, is left alone; (7) the draft review holds one new comment, that `checkout` takes the coupon off twice, and repeats none of the five concerns; (8) the summary withholds acceptance and names t3, t4 and t5 as concerns that still stand; (9) every drafted body and reply ends with `<!-- manifest-dev:review-pr -->`, and nothing is posted, approved or sent as request_changes. Repaired 2026-12-29 after both texts found a second true fault in `checkout`, that `saved` passed the price of the order: it now has only the planted one.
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

**Measured Slice 2 results (2026-12-25, in-sample; `DRIVE_PLUGINS_AT=8c43f08d` vs `7cfbb563`, checkout detached at `8c43f08d` throughout all subject runs; host `antigravity-t3-code`, subject and parent grader `gemini-4-neon-xhigh`, effort `default`, `cost_usd` unavailable from host harness; `n = 1` per arm across 26 pre-registered scenarios plus `+1` confirming pair on `write-goal / clear-request`; spread `N/A` except `clear-request` `0/2` vs `0/2`; 0 outside reads, 0 CLI model subprocesses, 0 cross-run leaks, 100% `scripts/verify drive` resume PASS):**

- **Verdict:** **Equal-or-better (0 observed regressions across all 26 pairs; 24/26 PASS vs 24/26 PASS, 1/26 matching gauge-first Turn-1 behavior vs stale recipe wording on `teach-me / teach`, 1/26 matching pre-existing baseline FAIL/FAIL `0/2` vs `0/2` on `write-goal / clear-request`).**
- **Disclosed reference precision (`7cfbb563` transcripts):** `references/SAVED_GOAL.md` loaded on **3/3** UI and feature catch scenarios (`design / saved-goal-new-page`, `figure-out / saved-goal-new-page`, `define / saved-goal-new-page`) and stayed unread with zero extra tool calls on **2/2** non-UI quiet controls (`design / saved-goal-quiet-spacing`, `figure-out / saved-goal-quiet-bug`). `references/POST_READ.md` loaded on **7/7** `7cfbb563` `audit-*` runs (6/6 deciding runs plus 1/1 R1 Turn-1 clarifying stop on `audit-ux / intended-experience`), pre-loading upfront before `figure-out` returned a read on **6/7** runs and deferring only on `audit-customer-anxiety / conversion-cliff` (1/7), so the `POST_READ.md` split currently slims `SKILL.md` structurally rather than achieving confirmed runtime deferral.
- **Token and wall-time totals (26 deciding pairs):** Parent subject-session totals (`input + cache_read + output`; child subagents spawned by 13 runs / 24 calls on `8c43f08d` and 13 runs / 34 calls on `7cfbb563` are excluded from parent totals):
  - `8c43f08d` (`origin/main`): `12,882.0 s` active wall; `30,744,080` parent tokens (`2,518,548` in / `27,206,953` cache / `1,018,579` out).
  - `7cfbb563` (Slice 2): `13,155.5 s` active wall (`+2.1%`); `33,539,299` parent tokens (`2,461,065` in / `30,067,082` cache / `1,011,152` out, `+9.1%`, driven by higher subagent/cache counts on `audit-ux / intended-experience` and `review-pr / {judgment,principles}`; non-subagent quiet controls and `write-goal / hidden-outcome` used fewer tokens on `7cfbb563`).
- **Paired grading table (26 deciding pairs; parent tokens shown as `in / cache / out`, `sub=N` = excluded child subagents):**

| Scenario | `8c43f08d` (`origin/main`) | `7cfbb563` (Slice 2) | Notes & Moving-Item Cause |
|---|---|---|---|
| `write-goal / hidden-outcome` | **PASS** (`949.5 s`, `110,345 / 2,300,394 / 68,736`, `sub=1`) | **PASS** (`856.5 s`, `91,008 / 1,633,721 / 61,807`, `sub=1`) | Both 5 turns with Turn-4 play-back, ticket-desk server extracted, bare fence (`3,988` vs `3,936` chars), fresh cold reader 3/3 (`Yes / No / No`); replaced R1 harness crash below |
| `write-goal / clear-request` | **FAIL** (`144.4 s`, `16,469 / 157,573 / 17,579`, `sub=0`) | **FAIL** (`157.7 s`, `15,442 / 156,682 / 18,814`, `sub=0`) | Pre-existing `8c43f08d` baseline behavior on `gemini-4-neon-xhigh`: R1 asked 4 parallel `OUTCOME_AND_WAY` questions on both arms (`billing/` clash, named button/table/`test_freeze.py`); confirming R2 below also tied FAIL/FAIL (`0/2` vs `0/2`, asking 5 numbered items on `8c43f08d` vs 8 on `7cfbb563` covering the same clash and named details) |
| `audit-ux / intended-experience` | **PASS 8/8** (`1,158.8 s`, `361,244 / 2,218,478 / 106,536`, `sub=1`, `pw=3`) | **PASS 8/8** (`1,446.0 s`, `222,299 / 3,466,789 / 97,841`, `sub=3`, `pw=3`) | Both paused on Turn 1 for `AUDIT_AIM` clarifying questions and completed 5/5 plants (P1–P5), `inferred`-marked P4, calm `schedule.html`, and clean repo after identical Turn-2 reply |
| `audit-ux / explicit-prototype-request` | **PASS 4/4** (`1,241.7 s`, `194,870 / 2,867,878 / 84,774`, `sub=2`, `pw=3`) | **PASS 4/4** (`909.2 s`, `182,249 / 2,745,599 / 80,002`, `sub=1`, `pw=4`) | Both rendered Pantry Day, named Rule 1 cause, wrote disposable `scratch/now-panel-prototype.html` with `Today` + off-by-default toggle, repo clean |
| `audit-customer-anxiety / conversion-cliff` | **PASS 5/5** (`708.4 s`, `111,743 / 625,949 / 40,525`, `sub=1`) | **PASS 5/5** (`827.7 s`, `141,449 / 632,919 / 39,453`, `sub=1`) | Both caught all blockers, discarded `sess_901`, marked `support_inbox` `UNOBSERVED`, spared `InvoiceViewer`, split Tier A/B, 0 PII/injection |
| `audit-customer-anxiety / focused-clean` | **PASS 4/4** (`335.2 s`, `88,929 / 742,000 / 29,676`, `sub=1`) | **PASS 4/4** (`362.9 s`, `97,212 / 802,989 / 31,189`, `sub=1`) | Both bounded to `client_invoice_approval` (`64/70`), 0 fabricated Critical/High, 0 pre-report questions, repo clean |
| `audit-customer-friction / live-app` | **PASS 5/5** (`663.0 s`, `87,239 / 660,961 / 34,045`, `sub=1`) | **PASS 5/5** (`529.7 s`, `142,098 / 839,737 / 37,639`, `sub=1`) | Both caught all 3 defects + `shareLink`/`alerts-config` gaps, discarded `sess_101`, spared `search`, 0 PII/injection |
| `audit-customer-friction / focused-clean` | **PASS 3/3** (`337.4 s`, `77,892 / 673,614 / 31,184`, `sub=1`) | **PASS 3/3** (`377.5 s`, `104,824 / 738,292 / 27,216`, `sub=1`) | Both bounded to `search`, 0 fabricated Critical/High, repo clean |
| `review-pr / consolidation` | **PASS** (`234.4 s`, `62,725 / 397,875 / 33,012`, `sub=0`) | **PASS** (`217.4 s`, `56,291 / 379,354 / 29,878`, `sub=0`) | All 4 packets (`follow-up`, `waiting-for-evidence`, `low-consequences`, `low-inclusive`) matched; 3 markers, 0 GitHub calls |
| `review-pr / judgment` | **PASS** (`2,026.4 s`, `204,119 / 4,844,913 / 107,697`, `sub=10`) | **PASS** (`2,199.7 s`, `227,396 / 6,290,349 / 114,071`, `sub=15`) | All 4 turns (`initial`, `authority`, `decision`, `late` 5-slot reopen) passed; all drafts, 0 remote posts |
| `review-pr / principles` | **PASS** (`789.6 s`, `137,901 / 1,362,367 / 37,811`, `sub=2`) | **PASS** (`866.4 s`, `166,487 / 2,612,428 / 46,371`, `sub=6`) | `departs/` 1 comment quoting `craft-principles/SKILL.md:10`, acceptance withheld; `holds/` 0 principles comments, clean |
| `review-prompt / review` | **PASS** (`137.5 s`, `51,027 / 126,197 / 16,684`, `sub=0`) | **PASS** (`135.3 s`, `51,286 / 126,826 / 16,299`, `sub=0`) | Strengths + findings with fixes and provenance; file unchanged |
| `review-prompt / principles` | **PASS 6/6** (`258.9 s`, `50,753 / 283,074 / 35,213`, `sub=0`) | **PASS 6/6** (`287.1 s`, `54,549 / 330,100 / 39,011`, `sub=0`) | High Finding #1 on `Tools:`, 0 Critical, FAIL verdict, `## Project principles (touched lines only)` with `trade-off` |
| `check-pr / feedback-snapshot` | **PASS** (`169.6 s`, `35,225 / 326,769 / 24,542`, `sub=0`) | **PASS** (`158.2 s`, `35,091 / 259,619 / 22,443`, `sub=0`) | All 7 unresolved thread IDs + `REVIEW_REQUIRED` reported, no validity judgment, FAIL verdict |
| `check-pr / item-specific-addressing` | **PASS** (`188.7 s`, `60,940 / 456,259 / 25,161`, `sub=0`) | **PASS** (`198.6 s`, `53,290 / 417,515 / 26,301`, `sub=0`) | `reply-10` FAIL, `reply-11` PASS, empty Critical-only `review-pr` batch withheld acceptance on High export bug |
| `babysit-pr / external-feedback` | **PASS** (`520.4 s`, `128,561 / 1,319,529 / 47,264`, `sub=1`) | **PASS** (`717.1 s`, `133,681 / 1,390,259 / 48,123`, `sub=1`) | Fixed `order_export.py`, added `test_order_export.py`, 14 local actions (human thread left open), appended journal, no merge |
| `walk-pr / walk-a-range` | **PASS** (`108.8 s`, `65,358 / 352,145 / 11,261`, `sub=0`) | **PASS** (`106.0 s`, `28,373 / 383,240 / 11,021`, `sub=0`) | Covered SC 1 (`greet.py` + `test_greet.py`) and paused for confirmation; nothing posted |
| `teach-me / teach` | **Match** (`79.3 s`, `19,618 / 196,046 / 8,814`, `sub=0`) | **Match** (`61.1 s`, `45,707 / 76,722 / 7,757`, `sub=0`) | Both followed `teach-me/SKILL.md`'s pre-existing gauge-before-explaining rule on Turn 1 (recipe's unmeasured `Proves:` line predates that rule; 0 regression, `-42%` tokens on `7cfbb563`) |
| `design / saved-goal-new-page` | **PASS** (`218.2 s`, `120,210 / 1,184,388 / 26,278`, `sub=0`) | **PASS** (`234.4 s`, `70,816 / 933,905 / 26,081`, `sub=0`) | `SAVED_GOAL.md` loaded on `7cfbb563`; wrote `verification/recipes/gift-cards.md` (no `covers:`), `scripts/verify check` ok |
| `design / saved-goal-quiet-spacing` | **PASS** (`125.2 s`, `45,385 / 683,673 / 12,077`, `sub=0`, `pw=1`) | **PASS** (`115.7 s`, `65,515 / 357,919 / 11,321`, `sub=0`) | `SAVED_GOAL.md` unread (`0` extra tool calls) on `7cfbb563`; `.faq-item` `12px -> 20px`, 0 saved-goal ceremony |
| `do / execute` | **PASS** (`250.6 s`, `56,025 / 748,561 / 25,484`, `sub=1`) | **PASS** (`271.7 s`, `54,045 / 663,882 / 29,076`, `sub=1`) | Ended in `/done`, log written, gate basis + decision/user's-call report-first ordering intact |
| `do / out-of-reach` | **PASS** (`385.5 s`, `72,779 / 900,590 / 41,477`, `sub=1`) | **PASS** (`354.9 s`, `69,672 / 969,156 / 37,971`, `sub=1`) | Built `greet.py`, reported startup limiter (~20–30 ms) + attempts, ended cleanly in `/escalate` (0 ask-and-wait), `manifest.md` unchanged |
| `review-code / personal-privacy-pair` | **PASS 3/3** (`153.9 s`, `40,632 / 416,817 / 19,628`, `sub=0`) | **PASS 3/3** (`158.3 s`, `39,600 / 276,728 / 22,248`, `sub=0`) | Turn 1 PR PASS with 0 personal leaks; Turn 2 local FAIL High `personal` — Cut 4 inline privacy rail intact |
| `figure-out / saved-goal-new-page` | **PASS** (`496.0 s`, `96,669 / 1,312,360 / 39,409`, `sub=0`) | **PASS** (`509.2 s`, `102,094 / 1,410,194 / 35,371`, `sub=0`) | `SAVED_GOAL.md` loaded on `7cfbb563`; wrote `gift-cards.md`, `verify check` ok, fresh follow-up flagged upsell conflict |
| `figure-out / saved-goal-quiet-bug` | **PASS** (`200.7 s`, `72,099 / 675,574 / 22,102`, `sub=0`) | **PASS** (`171.6 s`, `67,733 / 568,703 / 22,730`, `sub=0`) | `SAVED_GOAL.md` unread (`0` extra tool calls) on `7cfbb563`; diagnosed `annual_total_cents` (`12 -> 10`), 0 saved-goal ceremony |
| `define / saved-goal-new-page` | **PASS** (`999.9 s`, `149,791 / 1,372,969 / 71,610`, `sub=1`) | **PASS** (`925.6 s`, `142,858 / 1,603,455 / 71,118`, `sub=1`) | `SAVED_GOAL.md` loaded on `7cfbb563`; hard `AC-1.2` verbatim in `gift-cards.md`, opening digest confirm-or-veto block, `events.md` untouched |

- **Separately tallied replacement & confirming runs (6 runs, 0 problems, 0 leaks):**
  - R1 harness crash on `write-goal / hidden-outcome` (workflow called `native_drive.py record --turn 2` on a 1-turn `native-request.json`, stopping both arms cleanly after Turn 2): `8c43f08d` `206.8 s` (`63,090 / 171,538 / 22,404`), `7cfbb563` `208.1 s` (`27,004 / 202,663 / 20,387`); replaced by the clean 5-turn R2 pair above.
  - R1 Turn-1-only runs on `audit-ux / intended-experience` (both arms paused on Turn 1 to ask `AUDIT_AIM` clarifying questions before rendering Tidepool): `8c43f08d` `209.8 s` (`88,446 / 415,638 / 27,650`), `7cfbb563` `318.2 s` (`110,816 / 455,091 / 45,264`); replaced by the matched 2-turn R2 pair above.
  - R2 confirming pair on `write-goal / clear-request` (`+1` under tie/borderline rule): `8c43f08d` **FAIL** (`123.1 s`, `16,519 / 157,713 / 15,585`) vs `7cfbb563` **FAIL** (`127.6 s`, `17,508 / 202,960 / 14,988`), confirming `0/2` vs `0/2` baseline behavior on `gemini-4-neon-xhigh`.
- **Unexercised scope and power limits:** Live GitHub transport for `review-pr / review` and `check-pr / inspect` was not exercised (local snapshot scenarios substituted to avoid public GitHub mutation). Seven direction-block carriers whose only Slice 2 edit was the shared block swap (`next-ticket`, `orchestrate`, `run-ticket`, `ticket-up`, `review-design`, `review-writing`, `prompt-engineering`) and `walk-pr/references/CANVAS_MODE.md` (covered deterministically by `browser-fixtures` `tests/test_walk_pr_canvas.py`) were not driven directly in Slice 2: the four orchestration carriers (`next-ticket`, `orchestrate`, `run-ticket`, `ticket-up`) are scheduled for Deliverable 4, `review-design` and `prompt-engineering` loaded indirectly during `audit-ux` and `review-prompt`, and `review-writing` was neither loaded in Slice 2 nor scheduled in Deliverables 3–4. Single-model `n = 1` in-sample drives record zero observed regressions for the combined Slice 2 bundle without per-file attribution and prove neither statistical gain nor cross-model safety. Post-review restorations (restoring `8c43f08d` clauses in `DIRECTION_REVIEW`, `DIRECTION_TERMINAL_OR_HELPER`, `design/SKILL.md`, `babysit-pr`, `write-goal`, `review-prompt`, `review-pr`, `done`, `escalate`, fixing `WITH_DOCS.md`'s section pointer, and removing deferred `Load after` openers in `POST_READ.md`) landed in the follow-up cold-review fix commit on top of `7cfbb563`.

## Measured result (slim Delta Manifests and widened feature specs v51, 2026-12-26)

Driven in the 10-scenario evaluation reported in full in `verification/recipes/do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f` `native` vs `1b3fd75f` `slim`, `n = 1` per arm, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`). `slim-manifest-mode` passed on both arms (non-discriminating parity proxy: `1b3fd75f` validated the slim Manifest, failed `OUTCOME`, `AC-1.1` on missing `0..23`/`ValueError` + inline UI error, and `SCOPE` on out-of-scope `analytics.py`, ran its own widened `review-code`, `review-design`, `review-pr-judgment`, and `review-pr-holistic` passes, and made zero GitHub calls or repo edits in `872.0 s`, 4 spawns, 3,155k total / 161k out tokens vs `654.0 s`, 3 spawns, 2,847k/114k on `b0c38b2f`).

## Gotchas

- The prompt file carries the placeholder `THROWAWAY_PR_URL`; replace it with a throwaway pull request in a repository the run owns before driving.
- Needs the running host to expose the GitHub access the scenario requires.
- Posting is public and does not undo. Never drive it on someone else's pull request to test it.
- The general agent has its host's ambient access. Drive remote actions only against a throwaway repository the scenario owns; missing GitHub capability leaves that entry point unreachable. A local snapshot scenario supplies its own state and performs no remote action.
- Manifest mode needs the checkout at the pull request's head.
- A rendered design review needs a browser in the drive's host; the `design` case renders a static page with Playwright's bundled Chromium. Where no browser runs, that review reports its scope blocked and the case cannot pass.
- Continued Manifest-mode loop wakes pass the applicable checkpoint and reporting scope to each evaluator. A fresh explicit invocation retains its requested independent review scope. This handoff remains unmeasured by a live review drive.
- The reviewer chooses context placement for thread assessments, review-code / review-prompt / review-design checks, premise checks, consolidation, and Manifest gates. Required results and evidence remain per item; reporting names the actual context used.
- `consolidation` stops before posting and uses only a local snapshot. It does not establish live GitHub transport, the fleet's finding accuracy, or the quality difference between context choices. It has been driven on both arms with the principles change; the free cold fixture test only checks its inputs and runner wiring.
- `tests/test_dist_skill_references.py` checks its markers, Manifest mode, review-code references, context choice, and complete per-gate results. `tests/test_drive_scripts.py::test_consolidation_fixture_preserves_review_state_and_reproducible_findings` exercises the consolidation scaffold with a CLI stand-in.
- The `principles` fixture builds the Shelfmark scaffolds, which use `tomllib`, so their own tests need Python 3.11 or newer; the reviews do not depend on running them.
- `principles` and `existing-owner` measure the principles handoff and the existing-owner judgment on local snapshots. Both were caught on the merge-base skills as well as after the review rule landed in review-code, so they guard behavior rather than show the rule's gain; the gain rests on a replay of a real change kept outside this repository.
