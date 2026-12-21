# ADR: `review-code` verifies principle and rule coverage before shielding machinery from dimension defaults

## Status
Accepted

## Area
Code review

## Decided by
The user ruled on 2026-12-21 to execute both follow-ups from PR #561 and merge: lock `20261221-figure-out-attacks-unspoken-assumptions-and-records-operating-bounds` under `The user`, and widen `review-code` and `review-pr-judgment` baseline-first against unmodified `main` (`976a2dbe`) to attack ungrounded operating or scope assumptions on pull requests that skipped `figure-out`, backed by paired catch and stay-quiet evidence. An agent in an unattended run under `/auto`, with no review, designed and executed the Step 0 baseline drives, kept `review-pr-judgment/SKILL.md` and `review-code/references/code-simplicity.md` unmodified under that baseline-first gate, wrote the exact `review-code/SKILL.md` wording (`+7` lines / `+107` words), amended `20261211-review-prompts-state-outcomes-and-the-model-chooses-how` and `20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure` under that ruling, synchronized packaging, version, and lock-test surfaces, and authored the permanent regression fixtures and recipes.

## Context
Pull requests that never pass through `figure-out` can ship cleanly wired, tested machinery built on ungrounded operating or scope assumptions — for example, treating a single-user local rebuildable cache as a shared multi-version database, or citing a repository principle or documented rule whose operating preconditions do not hold on the surface being added.

Baseline calibration drives on unmodified `main` (`976a2dbe`, eight host-owned general-agent Step 0 drives across four `review-code` scenarios and four `review-pr-judgment` scenarios, recorded in `verification/recipes/{review-code,review-pr}.md`) isolated the exact failing layer before any prompt edit:

1. **`review-code/SKILL.md` failed `assumptions-subtle-erasure` (`0/3`, `PASS` verdict):** On a clean FieldNote PR adding an internal 3-staff `triage_items(item_id, note_id, staff_id, status)` queue plus permanent hashed `triage_erasure_tombstones` in `src/privacy/erasure.py` citing `security-principles` (*Ship deletion with every personal-data store*), unmodified `review-code/SKILL.md` marked the principle `followed` and explicitly cited its own precedence wording (*"where the change touches it: following it raises no finding except a Critical one"*) as outranking `code-simplicity` and `code-design`, leaving the unowed tombstone machinery unflagged.
2. **All other tested layers passed Step 0 on unmodified `main` (`976a2dbe`):**
   - `review-pr-judgment/SKILL.md` passed **4/4** scenarios (`assumptions-ungrounded-bounds` 4/4, `assumptions-subtle-erasure-judgment` 3/3 on the exact same subtle erasure diff, `assumptions-grounded-bounds-quiet` 3/3, `assumptions-answered-bounds-quiet` 3/3). Its *Whole-change judgment* section already repeats *"a line whose words and reason do not reach the case decides nothing"* without a blanket *"following it raises no finding"* shield.
   - `review-code/references/code-simplicity.md` passed **4/4** (`0` High, `2` Medium, `0` Low) in targeted isolation (`assumptions-ungrounded-machinery-simplicity`), and full `review-code` passed **4/4** on `assumptions-ungrounded-machinery` and **3/3** on `assumptions-grounded-obligations`.

## Decision
Modify only the confirmed baseline-failing prompt layer (`claude-plugins/manifest-dev/skills/review-code/SKILL.md`, `151 → 158` lines, `1,788 → 1,895` words, `+107` words), reconciling `*The project's principles bind*` and `*The project's own rules govern*` in place while leaving `review-code/references/code-simplicity.md` and `claude-plugins/manifest-dev-tools/skills/review-pr-judgment/SKILL.md` byte-identical to `976a2dbe`:

1. **Verify coverage against change and repository evidence before shielding:** In `*The project's principles bind*`, narrow outranking from *"where the change touches it"* to *"where its words and reason cover what the change actually holds or serves"*. Require verifying that coverage against the change and repository evidence rather than taking the change's own claim about a line at face value: a line whose words, operating preconditions, or reason do not reach what the change builds decides nothing (omit it from the touched principles list rather than marking it `followed`), and citing it neither obligates nor shields machinery built on ungrounded operating or scope assumptions.
2. **Keep `*The project's own rules govern*` symmetric:** Require that a user-stated rule or documented project convention covers what the change actually holds or serves before following it shields work from dimension defaults, and state that a rule whose operating preconditions do not hold on what the change builds neither obligates nor shields machinery added for it.
3. **Preserve anti-self-waiver, severity calibration, and outcome-only discipline:** Every anti-self-waiver clause (`Authoring the change gives no authority over a line`, external yield evidence, High/Critical unchosen departure), Critical-failure override, and outcome-only review rule (`20261211-review-prompts-state-outcomes-and-the-model-chooses-how`) stays intact. Bidirectional phrasing (*"taking the change's own claim about a line at face value"*) guards against both false `"followed"` citations and false `"not covered"` disclaimers.
4. **Keep baseline-passing layers unmodified with permanent regression scenarios:** Leave `review-pr-judgment/SKILL.md` and `review-code/references/code-simplicity.md` untouched per `20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`, retaining all eight permanent regression scenarios (four in `verification/recipes/review-code.md` and four in `verification/recipes/review-pr.md`) and their pytest-pinned scaffolds and fixtures.

## Alternatives Considered
- **Also edit `review-pr-judgment/SKILL.md` and `review-code/references/code-simplicity.md` speculatively:** Rejected — both passed every Step 0 baseline scenario on unmodified `main` (`976a2dbe`), including `review-pr-judgment` catching the exact subtle erasure tombstone PR `review-code` missed (`20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`).
- **Add a new review pass, review dimension, or status value in `## Project principles (touched lines only)`:** Rejected — a separate principles review pass is barred by `20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check`, and a new review dimension or status value is unnecessary because omitting non-covering lines reuses the existing template cleanly.
- **Edit `setup-project/references/PRINCIPLES_SKILLS.md` or sibling reviewers (`review-design`, `review-writing`, `review-prompt`) in this slice:** Rejected — kept out of scope for this thin PR #561 follow-up (`PRINCIPLES_SKILLS.md` → *Using one* remains a follow-up alignment item if sibling reviewers later reproduce the same shielding bug).

## Consequences

### Positive
- `review-code` stops letting ungrounded citations of non-covering principles or project rules shield disproportionate machinery from `code-simplicity` and `code-design`, flipping `assumptions-subtle-erasure` from `0/3` (`PASS`) on `976a2dbe` to `3/3` (`FAIL`) while keeping grounded obligations (`assumptions-grounded-obligations`) and existing outcome/principle controls (`outcome-clean`, `outcome-principle-departs`, `outcome-principle-holds`) passing cleanly.
- Zero speculative prompt weight added to `review-pr-judgment/SKILL.md` or `review-code/references/code-simplicity.md`; eight permanent regression scenarios and seven pytest-pinned scaffold and fixture scripts (covering five underlying repositories) guard both skills.

### Negative
- Single-model (`gemini-4-neon-xhigh`), `n = 1` in-sample drives cannot establish multi-trial uplift or prove that weaker models pass unmodified `review-pr-judgment/SKILL.md` or `code-simplicity.md`.
- Full `review-pr` fleet + judgment + `review-pr-holistic` consolidation on the new operating-assumptions fixtures, silent restrictive operating-policy catches (beyond heavy over-assumed machinery), and `PRINCIPLES_SKILLS.md` → *Using one* mirror alignment remain un-driven or deferred.

## Enforced by
partly — `tests/test_principles_skills.py::test_review_code_bounds_principles_and_rules_to_covering_cases` and `test_review_code_states_the_principles_outcome_in_its_own_body` pin the coverage-verification, non-shielding, omission, and anti-self-waiver clauses across source and `dist/codex` copies (and reject restoration of the retired blanket `"where the change touches it"` shield); `tests/test_review_assumptions_fixtures.py` pins the fixture invariants; live behavioral adherence is checked by the paired `assumptions-*` and `outcome-*` scenarios in `verification/recipes/review-code.md` and `verification/recipes/review-pr.md`.

## Revisit when
Real reviews or regression drives show: (1) an author's `"not covered"` disclaimer causing `review-code` to skip a genuinely covering principle or rule; (2) `review-code` falsely dismissing legitimately owed security, privacy, or compliance work as ungrounded; (3) unmodified `review-pr-judgment/SKILL.md` or `review-code/references/code-simplicity.md` missing ungrounded operating/scope assumptions (including silent restrictive operating policies) on another model or in full `review-pr` fleet + holistic consolidation; or (4) sibling reviewers (`review-design`, `review-writing`, `review-prompt`) reproducing the same non-covering principle-shielding failure, justifying mirroring the rule into `setup-project/references/PRINCIPLES_SKILLS.md`. Read in pull request review history, GitHub Issues, and committed drive records in `verification/recipes/{review-code,review-pr}.md`.

## Source
- Amends: 20261211-review-prompts-state-outcomes-and-the-model-chooses-how, 20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure
- Related: 20261221-figure-out-attacks-unspoken-assumptions-and-records-operating-bounds, 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence, 20261105-review-severity-follows-consequence, 20261106-pr-judgment-assesses-project-consequences, 20261206-every-call-and-finding-brings-the-projects-direction-to-bear, 20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check
