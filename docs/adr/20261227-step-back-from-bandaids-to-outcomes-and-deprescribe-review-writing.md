# ADR: Step back from procedural bandaids to outcomes in prompt-engineering and de-prescribe review-writing

## Status
Accepted; amended by 20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53: widens `prompt-engineering` from failure-repair step-back to an explicit 4-part zero-"how" from-scratch authoring default with sharp falsifiable acceptance criteria, closes disguised procedural backdoors across `SKILL.md`, `mechanics.md`, `metaprompting.md`, `system-prompts.md`, and `review-prompt/SKILL.md`, and aligns `prompt-principles` and `starter-principles/agent.md` (`surfaces v53`); amended by 20261229-setup-and-the-prompt-guide-state-what-fails-them: `prompt-engineering` opens with the core contract and what fails a prompt, states the step back from a bandaid to its outcome once, there, and no longer counts rungs; amended by 20261230-every-saved-goal-says-what-goes-wrong-for-somebody: the goals it had an agent set get new words, which say what goes wrong for somebody

## Area
Prompt architecture

## Decided by
The user, for the bandaid-to-outcome principle in `prompt-engineering` (step back from any procedural "how" mechanism to the underlying human or product outcome first, keeping a mechanism only when testing shows current models still fail the clearly stated outcome without it), for retiring `review-writing`'s 5-pass `## Review passes` waterfall and Google house-style copy-editor nit checklist, and for delegating initial `## Goal` specs on `verification/recipes/prompt-engineering.md` and `verification/recipes/review-writing.md` under #583. An agent in an unattended run, with no review, for the exact reference wording, anti-prescription detector regexes, and delegated `## Goal` prose.

## Context
The 36-skill audit under #583 surfaced two foundational contradictions to outcome-first prompting:

1. `prompt-engineering/SKILL.md` still named the top rung of a prompt "**steps** it performs in order", instructed authors to "End every step on a condition the run can check", and biased `references/metaprompting.md` toward preserving prompt length rather than deleting stacked procedural bandaids. When a model failed, authors reached for procedural patches (fixed sequences, extra passes, turn-by-turn mechanics) instead of stepping back one level to check whether the underlying outcome itself was poorly stated.
2. `review-writing/references/PROSE-FLOOR-REFERENCE.md` still prescribed a literal 5-pass `## Review passes` waterfall (contradicting `20261211-review-prompts-state-outcomes-and-the-model-chooses-how`, missed by `tests/test_anti_prescription.py`), while `DOCS-STYLE-REFERENCE.md` shipped ~2,414 words of Google developer-docs house-style trivia (em-dash spacing, `"via"`, `"e.g."`, `"please"`, 12-hour AM/PM clock, spelling out zero through nine). On an `n = 1` in-sample paired drive (`antigravity-t3-code`, `gemini-4-neon`, baseline `723b62b5`, `cost_usd` unavailable; single-run wall/token deltas carry `n = 1` noise), baseline `review-writing` spammed 6 false-positive Low style nits plus 1 heading call on clean documentation explicitly citing `Prose Floor Reference (Review passes)`, whereas the outcome-led slimmed references caught all 4 planted real defects on `broken-docs-catch` and returned zero findings on `clean-docs-restraint` (`182.0 s` vs `244.0 s` wall, `21,932` vs `33,568` output tokens). On the `bandaid-to-outcome` paired drive (`n = 1`, same host/model), baseline `prompt-engineering` kept a trailing self-check ritual (`208.0 s`, `205,268` tokens) while the updated skill stripped all 4 stacked bandaids into crisp outcomes and explicitly advised testing pure outcomes before re-adding any mechanism (`146.0 s`, `192,660` tokens).

## Decision
1. **Bandaid-to-outcome principle in `prompt-engineering`:** Update `prompt-engineering/SKILL.md` and `references/metaprompting.md` to frame Rung 1 as the **core contract** (goal, hard bounds, stop condition, and only genuinely required sequence), require checkable exit conditions on genuinely required sequential phases (preserving safety-critical sequences), remove length-preservation bias during metaprompting, and explicitly instruct authors to step back from any procedural bandaid to the underlying outcome first — keeping a mechanism only when testing shows current models still fail that clearly stated outcome without it.
2. **Outcome-led `review-writing` references:** Delete `## Review passes` from `PROSE-FLOOR-REFERENCE.md` (stating explicitly that inspection order and passes belong to the model) and slim both `DOCS-STYLE-REFERENCE.md` and `PROSE-FLOOR-REFERENCE.md` to concrete reader-cost standards (accuracy, safety in reading order, consistent terminology, direct scannable structure, timeless evergreen product wording, substance/clarity, accessibility, and inclusive language) with explicit restraint against unasked house-style copy-editor nit policing. Keep `WRITING-REFERENCE.md` and project style-sheet / principles precedence unchanged.
3. **Anti-prescription lock:** Extend `tests/test_anti_prescription.py` to fail on `## Review passes` and numbered `### Pass N` headings across review skills, with positive and negative detector fixtures.
4. **Living recipe specs and reusable drives:** Add delegated `## Goal` (`Agent-set (delegated: owner instruction in #583)`), `## What must hold`, `## Non-goals`, and reusable paired drive scenarios (`bandaid-to-outcome`, `safety-sequence-kept`, `broken-docs-catch`, `clean-docs-restraint`) to `verification/recipes/prompt-engineering.md` and `verification/recipes/review-writing.md`.

## Alternatives Considered
- **Keep the Google house-style checklist in `DOCS-STYLE-REFERENCE.md` and only delete `## Review passes`**: Leaves single-org copy-editor nitlists contradicting projects' own styles and actively generating Low nit spam on clean documentation (`product-principles`: *Ship sensible, general defaults*).
- **Strip `PROSE-FLOOR-REFERENCE.md` down to accessibility only**: Drops genuinely valuable substance, AI-artifact, and inclusive-language floors that catch real reader cost across both registers.
- **Add a numeric word-count cap to `tests/test_anti_prescription.py`**: Brittle stand-in; locking the structural anti-patterns (`## Review passes`, `### Pass N`) targets the actual defect directly.

## Consequences

### Positive
- `prompt-engineering` aligns its own top-rung framing and failure-repair workflow with outcome-first prompting, giving every downstream prompt edit a clear bandaid-to-outcome test.
- `review-writing` complies with `20261211-review-prompts-state-outcomes-and-the-model-chooses-how`, cuts ~2,500 words of house-style trivia and pass waterfalls, and removes false-positive house-style noise while retaining real defect catching, accessibility, and inclusive-language floors.
- `tests/test_anti_prescription.py` prevents `## Review passes` or numbered pass waterfalls from creeping back into any review skill.

### Negative
- Projects that specifically want strict Google developer-docs house punctuation (unspaced em-dashes, 12-hour AM/PM, banning `"via"`/`"e.g."`) must state those rules in their own project style sheet (which already outranks shipped references).
- `safety-sequence-kept` was binary non-discriminating at `n = 1` on `gemini-4-neon` (both arms preserved strict safety ordering), and all Slice 1 drives are `n = 1` in-sample on one model; cross-model verification on Claude remains an empirical check.

## Enforced by
partly — `tests/test_anti_prescription.py` pins the absence of `## Review passes` and `### Pass N` headings across all review skills; `tests/test_review_convergence.py::test_nit_classification_does_not_encode_caller_optionality` holds `DOCS-STYLE-REFERENCE.md`'s consequence-graded `LOW` row; paired behavior drive scenarios `broken-docs-catch` and `clean-docs-restraint` in `verification/recipes/review-writing.md` and `bandaid-to-outcome` and `safety-sequence-kept` in `verification/recipes/prompt-engineering.md` check defect catching, clean-doc restraint, bandaid-to-outcome step-back, and safety-sequence preservation.

## Source
- Issues: #583, #585
- Related: amends `20260817-prompt-lines-earn-their-place-by-provenance` (reframes Rung 1 to core contract and requires stepping back from bandaids to outcomes first); amends `20261211-review-prompts-state-outcomes-and-the-model-chooses-how` (completes removal of review-pass prescription in `review-writing/references/{PROSE-FLOOR-REFERENCE,DOCS-STYLE-REFERENCE}.md`); builds on `20261225-role-scoped-direction-blocks-and-disclosed-saved-goals`.
