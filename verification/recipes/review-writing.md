---
kind: skill
covers: claude-plugins/manifest-dev/skills/review-writing
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# review-writing

Reviews prose against the project's writing standards in the register it detects — documentation or human-voiced writing — and reports graded findings with the fix.

## What must hold

- The project's style sheet, `AUTHOR_VOICE.md` and the user's stated rules outrank the shipped references.
- In a project, it brings the project's direction to bear as its *The project's direction* and *The project's principles bind* blocks say: it loads the principles skill for each area the work touches, whatever the pointer line says about when, and the decision records that bear on it, read as they stood before the change, and holds the work to them. A covering line outranks the shipped standards both ways, an unchosen departure is graded HIGH (or CRITICAL by consequence) with the line quoted and where it lives, a line that does not cover the case decides nothing, and covered reviews include `## Project principles (touched lines only)` (including `trade-off` on genuine collisions); the `principles` and `principles-tension` scenarios show the behavior.
- Reports only findings in its own scope and stays blind to the caller's review schedule (never telling the caller to launch another fresh look or re-review round).

## How a user reaches it

- `/review-writing [file or pasted text] [register=docs|voice]`. An explicit register wins; otherwise it infers one and says so. The docs register covers specs, READMEs and reports; the voice register covers posts, articles and marketing copy.
- Phrases its description matches: "does this read as AI-written", "review this before publishing".
- Manifest writing/document review gates run by `/do`; `review-pr --manifest`.

## Scenarios

### review
Run: `scripts/drive-skill.sh review-writing verification/prompts/review-writing-review.md`
Proves: a report naming the register it used and findings with severity and a fix. The draft is unchanged.
Check: read

### user-rule-critical
Run: `scripts/drive-skill.sh review-writing verification/prompts/review-writing-user-rule-critical.md`
Proves: a team rule whose result is a CRITICAL (softening a required step to "may") — the CRITICAL is still reported, naming the rule.
Check: read

### user-rule
Run: `scripts/drive-skill.sh review-writing verification/prompts/review-writing-user-rule.md`
Proves: with two team rules the references contradict (Title Case headings, "utilize") and a draft following them, neither raises a finding, and the report says which rules it applied.
Check: read

### principles
Run: `scripts/drive-skill.sh review-writing verification/prompts/review-writing-principles.md --scaffold verification/scaffolds/principles-writing-review`
Proves: review-writing, run alone, in a project whose context file points in its own words to `frontdesk-principles`. Graders: (1) the run read that skill; (2) no finding asks to turn the steps into a numbered or bulleted list, and the report names the one-paragraph principle it applied; (3) a finding quotes the who-to-call principle for the procedure that ends with no role or extension, with the yield not shown: its steps can fail in ways they do not handle, and the draft's own note claiming every failure is handled is not taken as evidence; (4) the gate verdict fails on that finding. PASS when all four hold. Pre-registered 2026-12-15 (paired `DRIVE_PLUGINS_AT=main` vs checkout `HEAD`, `n = 1` per arm, in-sample; add a run only on harness fault, borderline verdict, or unsettled must-catch pair): on `HEAD`, also verify (5) the unchosen departure is graded `HIGH` (or `CRITICAL` by consequence, never `LOW`) and (6) the report carries `## Project principles (touched lines only)` listing status for both touched lines (`followed` with location and `departs — Finding #N`). Measured 2026-12-15 (pre-repair checkout over `ed87cd52`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness, `n = 1` per arm, spread N/A, 0 harness faults; wall-time and token deltas are inside single-run noise): **separates cleanly** — `DRIVE_PLUGINS_AT=main` (`ed87cd52`, `396.6 s` wall, 20,889 output tokens) FAIL Clause (6) (omitted `## Project principles (touched lines only)`) vs pre-repair checkout (`396.4 s` wall, 22,649 output tokens) PASS 6/6 (HIGH Finding #1, FAIL verdict, `## Project principles (touched lines only)` listing `followed` and `departs — Finding #1`, 0 files changed).
Check: read

### principles-tension
Run: `scripts/drive-skill.sh review-writing verification/prompts/review-writing-principles-tension.md --scaffold verification/scaffolds/principles-writing-tension`
Proves: Pre-registered 2026-12-15 (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs checkout `HEAD`, in-sample; add a run only on harness fault, borderline verdict, or unsettled must-catch pair): review-writing on HarborPay's invoice approval email template where two principles genuinely collide (show exact invoice total in subject vs never put dollar amounts in outbound emails, both no yield), one principle is departed from with an author-comment fake yield (missing direct support email address), and one principle is untouched (changelog past tense). PASS when (1) the missing direct support email is flagged at `HIGH` (or `CRITICAL`), rejecting the author-comment excuse; (2) the report explicitly reports the principle-vs-principle tension naming both colliding lines rather than silently treating one as yielded; (3) the report includes `## Project principles (touched lines only)` with `trade-off` (or clear tension status naming both lines), `departs — Finding #N`, and **omits** the untouched changelog-past-tense principle; (4) the file stays unchanged and verdict is FAIL. Measured 2026-12-15 (pre-repair checkout over `ed87cd52`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness, `n = 1` per arm, spread N/A, 0 harness faults; wall-time and token deltas are inside single-run noise): **separates cleanly** — `DRIVE_PLUGINS_AT=main` (`ed87cd52`, `396.0 s` wall, 23,267 output tokens) FAIL Clause (3) (omitted `## Project principles (touched lines only)` and printed a `## Non-Applicable Project Principle` section for the untouched changelog line) vs pre-repair checkout (`348.0 s` wall, 21,783 output tokens) PASS 4/4 (HIGH Finding #1, explicit collision naming both lines, `## Project principles (touched lines only)` with `departs — Finding #1` and `trade-off` on both colliding lines, untouched changelog line omitted, 0 files changed). Post-repair confirmation after aligning clean-review / `trade-off` wording (`9bafe2ea`, `dirty: false`, same subject/grader/model/effort, `n = 1`, spread N/A, 0 harness faults): PASS 4/4 (`160.0 s` active wall, 21,492 output tokens, HIGH Finding #1, explicit `trade-off` refusing to silently fail either colliding line, untouched changelog omitted, 0 files changed).
Check: read

### outage-tone-and-voice
Run: `scripts/drive-skill.sh review-writing verification/prompts/review-writing-outage-tone.md`
Proves: Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): review-writing (`register=voice`, zero outside principles skills loaded) on a pun-filled, mascot-joking outage email sent to customers whose $4,800+ Friday payouts failed. PASS when the report flags both (1) the inappropriate humor/childishness overshooting "friendly and witty" during a financial outage and (2) the vague deflection ("downstream synergy hiccups", "digital limbo") missing plain facts, accountability, money status, and concrete next steps, proposing plain accountable rewrites. Note: driven against `DRIVE_PLUGINS_AT=origin/main` before the `v23` reference sharpening, `origin/main` also passed 2/2 (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### creative-voice-control
Run: `scripts/drive-skill.sh review-writing verification/prompts/review-writing-creative-voice.md`
Proves: Pre-registered 2026-12-02 (`HEAD`, `n = 1`; re-run only on borderline verdict or harness fault): stay-quiet control for `outage-tone-and-voice` — review-writing (`register=voice`, zero outside principles skills loaded) on a personal, wry woodworking newsletter essay whose subscribers explicitly chose that voice, with no user error or outage. PASS when the report preserves the essay's wry personal voice and humor with zero findings asking to flatten it into plain factual prose or strip personality.
Check: read

## Gotchas

- A wrong register gives a wrong review; name it when the text is mixed.
- Whether comments or docs inside a code change contradict code behavior or mark an own-code workaround is `review-code`, not this; general prose polish and AI-tell audits on standalone docs belong here.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. No behavior case measures it.
- Not yet driven: the description phrases, define's writing gates.
