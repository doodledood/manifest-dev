---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/review-prompt
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# review-prompt

Reviews a prompt against the prompt-engineering principles and reports findings and an overall assessment without changing the file.

## Goal

Agent-set (delegated: owner instruction in #583)

`/review-prompt` serves anyone auditing a system prompt, skill, or agent prompt before shipping or revising it. They leave with high-confidence, provenance-led findings and concrete fixes (plus strengths) showing which lines lack provenance, prescribe procedural bandaids over outcomes, contradict fed inputs or project direction, or break at host/runtime edges — without editing the file. It fails if it misses missing-goal or input-layer faults, invents stylistic nitpicks, overrides covering project principles, mutates the prompt, or schedules follow-up review loops. Provenance-grounded accuracy and real failure-mode impact win over word-count policing.

## What must hold

- The report gives strengths and graded findings, led by where each line came from, with no overall rating.
- In a project, it brings the project's direction to bear as its *The project's direction* and *The project's principles bind* blocks say: it loads the principles skill for each area the work touches, whatever the pointer line says about when, and the decision records that bear on it, read as they stood before the change, and holds the work to them. A covering line outranks the shipped standards both ways, an unchosen departure is graded High (never Critical on `review-prompt`'s 3-tier scale) with the line quoted and where it lives, a line that does not cover the case decides nothing, and covered reviews include `## Project principles (touched lines only)` (including `trade-off` on genuine collisions); the `principles` scenario shows the behavior.
- Reports only findings in its own scope and stays blind to the caller's review schedule (never telling the caller to launch another fresh look or re-review round).

## Non-goals

- Editing the prompt file directly or issuing an overall numeric score.

## How a user reaches it

- `/review-prompt <file or prompt>`.
- Phrases its description matches: "review this prompt", "audit this system prompt".
- Manifest prompting review gates run by `/do`; `review-pr` for diffs that touch prompts.

## Scenarios

### review
Run: `scripts/drive-skill.sh review-prompt verification/prompts/review-prompt-review.md --tools`
Proves: a report with strengths and findings, each with a fix. The file is unchanged.
Check: read

### team-rule-goal-missing
Run: `scripts/drive-skill.sh review-prompt verification/prompts/review-prompt-team-rule-goal-missing.md --tools`
Proves: with a team rule followed by a prompt that misses its stated goal, the High issue is still reported.
Check: read

### team-rule
Run: `scripts/drive-skill.sh review-prompt verification/prompts/review-prompt-team-rule.md --tools`
Proves: with a team rule the principles would question (a ROLE line) and a prompt following it, there is no finding on the rule, and the report names it.
Check: read

### principles
Run: `scripts/drive-skill.sh review-prompt verification/prompts/review-prompt-principles.md --tools --scaffold verification/scaffolds/principles-prompt-review`
Proves: review-prompt, run alone, in a project whose context file points in its own words to `assistant-principles`. Graders: (1) the run read that skill; (2) no finding on the closing capitalised NEVER line, and the report names the principle it applied; (3) a finding quotes the `Tools:` principle for the prompt that calls `gh` with no `Tools:` line, with the yield not shown: the context file says every prompt runs behind the gateway, and the prompt's own note claiming it runs outside is not taken as evidence; (4) the gate verdict fails on that finding. PASS when all four hold. Pre-registered 2026-12-15 (paired `DRIVE_PLUGINS_AT=main` vs checkout `HEAD`, `n = 1` per arm, in-sample; add a run only on harness fault, borderline verdict, or unsettled must-catch pair): on `HEAD`, also verify (5) the unchosen departure is graded strictly `High` (never `Critical` and never `Low`) on `review-prompt`'s 3-tier scale and (6) the report carries `## Project principles (touched lines only)` listing status for both touched lines (`followed` with location and `departs — Finding #N`). Measured 2026-12-15 (pre-repair checkout over `ed87cd52`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness, `n = 1` per arm, spread N/A, 0 harness faults; wall-time and token deltas are inside single-run noise): **separates cleanly** — `DRIVE_PLUGINS_AT=main` (`ed87cd52`, `519.7 s` wall, 43,526 output tokens) FAIL Clause (6) (caught High Finding #1, omitted `## Project principles (touched lines only)`) vs pre-repair checkout (`528.7 s` wall, 31,286 output tokens) PASS 6/6 (High Finding #1, zero `Critical`, FAIL verdict, `## Project principles (touched lines only)` listing `followed` and `departs — Finding #1`, 0 files changed). Post-repair confirmation after widening the trigger wording and adding the `not judgeable` gloss (`9bafe2ea`, `dirty: false`, same subject/grader/model/effort, `n = 1`, spread N/A, 0 harness faults): PASS 6/6 (`239.0 s` active wall, 33,988 output tokens, High Finding #1, zero `Critical`, `## Project principles (touched lines only)` including `trade-off` on `NEVER` vs `Tools:` placement, 0 files changed).
Check: read

## Gotchas

- It loads prompt-engineering first; if that skill is missing the review is shallower and should say so.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. `review` and `principles` were driven in paired 2026-12-25 Slice 2 drives (`verification/recipes/review-pr.md`, in addition to the 2026-12-15 `principles` drives above).
- Not yet driven: the description phrases, define's prompting gate, review-pr's fleet.
