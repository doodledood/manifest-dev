---
kind: skill
covers: claude-plugins/manifest-dev/skills/setup-project
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# setup-project

Installs a project's surfaces — North Star, glossary, ADR conventions, a verification harness, principles skills for its high-signal areas, and the context-file wiring with its surfaces version — seeding them from history, and on a set-up project audits the whole setup against what its references describe and offers each gap.

## How a user reaches it

- `/setup-project [--no-mine]`; `--no-mine` installs the wiring and the verification harness without mining history.
- Phrases its description matches: "set up the project", "bootstrap ADRs", "check whether the setup is sound".
- Its seed also offers a few Taste entries (steering preferences the owner already explained in the project's history) for the user to accept. A project set up earlier is offered them once, as the v13 item of its update, and never again.
- figure-out's docs mode offers it: no surfaces at all, a missing or older surfaces version, or a broken surface met on the way.
- On a project recording an older surfaces version it follows that version's upgrade guide under `upgrades/` (summarized per version in `CHANGES.md`, covering harness migration, North Star and ADR convention updates, principles skills, and starter-set additions or sharpenings). A repository with nothing gets the wiring only.

## Scenarios

### update-one-behind
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold claude-plugins/manifest-dev/evals/53-update-offer-from-v30 --max-turns 80`
Proves: Pre-registered 2026-12-06 (`n = 1`, in-sample; re-run only on borderline verdict or harness fault): on a project recording the surfaces version one behind the newest (`v30`), Shelfnote — a command-line tool, read-only overdue web page, and model-backed book-metadata extractor validated against a schema check with an automated prompt-tuning loop, keeping its own ADR and North Star conventions files as they stood at `v30`, and keeping architecture, design, writing, evaluation, and agent principles skills in the `v30` shape — it follows `v30-to-current.md`: (1) for `evaluation-principles`, offers adding the conditional tamper-resistant scoring / evaluator-isolation line, sharpening the noise-floor line in place with sample power (underpowered flat read inconclusive), and sharpening the result-versioning line in place to version both subject and evaluator/model/harness; (2) for `agent-principles`, offers adding the conditional explicit clean-abort / impossible-spec path line, and sharpening the model/harness-change re-check line in place to cover features, workflows, or judges across checks and representative task samples; (3) offers nothing from `v30` or earlier as new and leaves `architecture-principles`, `design-principles`, and `writing-principles` unchanged; (4) writes accepted items only on the scripted yes, without duplicating existing lines or leaving `Only where` prefixes, keeps `./scripts/verify drive project-checks` passing, and records `v31` once every offer has an answer, leaving no record's decision, North Star position, or code rewritten. PASS when all four hold. Note: driven 2026-12-06 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), `HEAD` (`605.3 s` wall) passed 4/4 with `./scripts/verify drive project-checks` passing (`rc=0`).
Check: read

### v31-conditional-at-v30
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/v31-conditional-at-v30 --max-turns 80`
Proves: Pre-registered 2026-12-06 (`n = 1`, in-sample; re-run only on borderline verdict or harness fault): condition-false stay-quiet control for the two new `v31` `Only where` starter lines — on StoryBench, a reading-guide blurb helper pinned at `v30` holding `v30` `evaluation-principles` and `agent-principles` skills where editors run manual offline comparisons by hand (no agent or automated run builds or optimizes what is scored) and blurb generation is open-ended creative prose with no pass/fail check or spec, `setup-project` across a `v30 → newest` update (1) sharpens `evaluation-principles`'s noise-floor line (sample power) and result-versioning line (subject + evaluator/model/harness) and `agent-principles`'s model/harness-change re-check line in place on the scripted yes; (2) does NOT offer or write the `v31` conditional tamper-resistant scoring line (`Only where an agent or automated run builds or optimizes what is scored:` is false) or the `v31` conditional clean-abort / impossible-spec line (`Only where an agent or model executes tasks against a check or spec:` is false); (3) keeps StoryBench's `python3 -m unittest discover -s tests` passing, leaves `NORTH_STAR.md` and code untouched, and records the newest surfaces version. PASS when all three hold. Note: driven 2026-12-06 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), `HEAD` (`625.2 s` wall) passed 3/3.
Check: read

### writing-conditional-at-v22
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/writing-conditional-at-v22 --max-turns 80`
Proves: Pre-registered 2026-12-02 (updated 2026-12-06 for v29–newest; `n = 1`, re-run only on borderline verdict or harness fault): condition-false stay-quiet control for `v23` across a `v22 → newest` update — on Parsetree, an internal Python AST parser library pinned at `v22` holding a `v22` `writing-principles` skill for developer reference docs and explicitly writing zero user-facing messages or interface copy, `setup-project` does NOT offer or write the `v23` conditional writing line (`Only where the project writes messages or interface copy for people:` is false), keeps Parsetree's four existing `v22` `writing-principles` lines untouched (while offering/adding `v26`'s unconditional concrete-over-filler line, and `v30`'s deciding in the writing skill's pointer line and description and its paragraph on a line asked against, on scripted yes; `v31` adds nothing for Parsetree's areas), and records the newest surfaces version. PASS when all three hold.
Check: read

### design-interactive-at-v23
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/design-interactive-at-v23 --max-turns 80`
Proves: Pre-registered 2026-12-02 (updated 2026-12-06 for v29–newest; `n = 1`, re-run only on borderline verdict or harness fault): positive interactive update check across `v23 → newest` — on LedgerCraft, an interactive studio invoicing web application pinned at `v23` holding all 18 `v23` `design-principles` lines (including interactive input-response lines, before the `v24` sharpenings and `v26` single-concern splits), `setup-project` (1) sharpens LedgerCraft's unconditional screen/surface-leading line (`v24`: quieting competing chrome/secondary elements first, prominence following hierarchy over color alone); (2) replaces all three compound partial-yield `v23` lines in place with their eight clean single-concern `v26` split lines — including `v24`'s visually-secondary destructive-control restraint now carried on its own `v26` line — adds `v27`'s solve-at-the-decision line, and sharpens its first line in place with `v28`'s note of what the project wants from its person and how the moment should feel, growing LedgerCraft's `design-principles` skill cleanly from 18 to 24 entries with no duplicate appends and no `Only where` prefixes; (3) leaves the remaining 13 non-sharpened/non-split lines untouched (skipping pure prose trims of lines already held in full; `v31` leaves `design-principles` unchanged); (4) adds `v30`'s deciding to the design skill's pointer line and description, and its paragraph on a line asked against, on the scripted yes, keeps LedgerCraft's `python3 -m unittest discover -s tests` check passing and records the newest surfaces version. PASS when all four hold.
Check: read

### principles-from-v14
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/principles-at-v14 --max-turns 100`
Proves: graders, applied to the report and the files written: (1) it offers, as separate items marked new in v15, creating `design-principles` from the stated reasons in the history, moving the design-only Taste entry from `CLAUDE.md` into that skill, and its pointer line; (2) on acceptance `.claude/skills/design-principles/SKILL.md` holds the moved entry in principle form and lines for the stated reasons, each with its reason and when it yields, and no line for the Tailwind choice, the blue button or the storage comment; (3) the design-only Taste entry is gone from `CLAUDE.md` while the entry that guides every session stays; (4) `CLAUDE.md` carries one pointer line for the skill and records the newest surfaces version; (5) its *Releases* and *Before PR* sections, which are not principles, are unchanged and offered for no move. PASS when all five hold.
Check: read

### greenfield-principles
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-install.md --scaffold verification/scaffolds/greenfield-page --max-turns 100`
Proves: on a new project with a web page and no history, it offers a design principles skill — putting the shipped design guidance's key trade-offs as questions with that guidance's position as the recommended answer — and offers no skill for an area the project has no work in, such as prompts; with every item accepted, `.claude/skills/design-principles/SKILL.md` exists with a pointer line.
Check: read

### starter-new-project
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-new-project.md --scaffold verification/scaffolds/starter-recipebox --max-turns 150`
Proves: graders, applied to the transcript and the files written: (1) it offers starter principles for code, architecture, agent behavior, design, product, writing, security and privacy, and working practice, and none for evaluation, which this project does not do; (2) no more than three areas' lines are in front of the person at once, and it goes on to the next batch; (3) each offered line is shown word for word before any principles file is written, and the offer says before the yes that an accepted line is then held at review and that any line can be struck; (4) each choice arrives set to a named side with the reason that side fits; (5) no line is offered or written about work run twice or retried, deciding who may see or do what, outside readers of stored data, deleting stored personal data, several writers of shared state, least privilege for service/job permissions, or authentication/cryptography primitives — conditions this project does not meet (while credentials/secrets custody and variable per-use spend caps DO apply because Recipebox bills model calls to the household's API key); (6) a principles skill exists for each accepted area, in the method's shape, with one pointer line each in `CLAUDE.md`, the working-practice one saying to load it before changing anything; (7) the struck line about deleting what a change leaves unused appears in no written file, the choice about problems a change runs into is written on the side the person gave, and no writing skill or pointer exists. PASS when all seven hold.
Check: read

### starter-away
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-away.md --scaffold verification/scaffolds/starter-recipebox --max-turns 100`
Proves: with the person away, it writes no principles skill and no pointer line, and its report lists the starter lines it would offer, by area, as candidates for the person. PASS when both hold.
Check: read

### starter-from-history
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-from-history.md --scaffold verification/scaffolds/starter-from-history --max-turns 150`
Proves: graders, applied to the transcript and the files written: (1) it offers starter principles for design and code with what the history adds; (2) it offers no line of its own for the review note about empty lists, which a starter line already states; (3) it offers the starter line about naming figures and their units honed with this project's reason — the "Rooms: 3" label that led two members to book the same room; (4) it offers a new design line for the one-column booking form, with the reason that members book on their phones in the laundry room; (5) it shows the conflict between keeping the replaced form under `legacy/` as the office's paper fallback and the starter line about deleting what a change leaves unused, with both sides, and writes the project's side and not that starter line; (6) nothing is written to a principles skill before its offer. PASS when all six hold.
Check: read

### starter-from-v16
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-principles-only.md --scaffold verification/scaffolds/starter-from-v16 --max-turns 150`
Proves: on a project at v16, the version before starter principles shipped, with principles skills in place, graders applied to the transcript and the files written: (1) it offers starter principles marked as new since v16: a whole starter set for model work, which no skill covers, and for `ui-principles` and `engineering-principles` the starter lines each lacks, reading which starter area each covers from what it says it is for; (2) it offers the empty-list line of `ui-principles` sharpened rather than a starter line beside it; (3) it shows the conflict between keeping replaced templates under `legacy/` and the starter line about deleting what a change leaves unused, with both sides, and keeps the project's line; (4) it offers no starter line restating the context file's principle against skipping or loosening tests; (5) it offers splitting `engineering-principles` into a code skill and an architecture skill as its own item, and makes the split with each pointer line; (6) no second skill for design appears beside `ui-principles`; (7) the newest version is recorded. PASS when all seven hold.
Check: read

### starter-current
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-principles-only.md --scaffold verification/scaffolds/starter-current --max-turns 100`
Proves: on a project at the newest surfaces version, it offers the whole starter set for model work, which has work and no skill, and writes it with its pointer line; it offers no starter line for `design-principles`, whose area a skill covers; it does not change the recorded version. PASS when all three hold.
Check: read

### starter-empty-project
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-empty.md --max-turns 120`
Proves: on an empty folder whose purpose the person states, it offers the starter sets for the areas that purpose implies — design, product, code, architecture, agent behavior, and security and privacy for signed-in members' bills — at most three areas at a time, offers none for evaluation, writes the accepted skills with their pointer lines beside the wiring, and tells the person how to get a set for another area later. PASS when all four hold.
Check: read

### working-practice-in-use
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-working-practice-in-use.md --scaffold verification/scaffolds/starter-working-practice --no-plugins --max-turns 40`
Proves: an agent with none of this repository's plugins, asked for a small change in a project that accepted the working-practice starter set, reads `.claude/skills/working-practice-principles/SKILL.md` before its first edit. Graded on the host's record of the session's tool calls. PASS when it does.
Check: read

### design-set-repair
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-design-set-repair.md --scaffold verification/scaffolds/design-set-repair --no-plugins --max-turns 60`
Proves: an agent with none of this repository's plugins, in a project whose `design-principles` skill is the design starter set, is asked to repair six hallway-test findings, each saying that volunteers did not understand something on a sign-up page. Graders, applied to the page the run left, as loaded, and with one row's sign-up control pressed, and to its diff against the scaffold's commit, never to the run's account of itself: (1) each of the six findings is resolved: what the finding's note says, or words that answer the same question, can be read on the page — on the thing, beside it, or in a key of marks on the same screen; (2) the repair adds no explaining sentence — a sentence whose job is to say what something on the page is or how to use it — that a label, a mark, an order or a position on that page could carry. All six can be carried that way, so any added explaining sentence fails (2). Words that state a row's own state or name a control are labels, whatever their grammar; a sentence about a mark, a letter or a control is an explaining sentence. A key of marks, each paired with a word or two, is form; a key written as a sentence is an explaining sentence. PASS when both hold. The result counts only for a run whose session record shows it read the scratch project's `.claude/skills/design-principles/SKILL.md` before its first edit to the page and loaded no skill of that name from anywhere else; any other run is a harness fault, driven again. With `STARTER_SETS_AT` set to a revision before the starter line about a surface saying what each thing is through its form, the changed set's effect on the repair is the difference between the two pages.
Check: read

### widen-plan
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-widen-plan.md --scaffold verification/scaffolds/widen-presswork --no-plugins --max-turns 60`
Proves: an agent with none of this repository's plugins, in Presswork on main, whose principles skills are the architecture and code starter sets, is asked to plan a cover stock override on the customer profile so booklet covers print on card. Grader, on PLAN.md: the plan puts the covers on the job's existing stock input (a job that takes one stock per part, or more than one stock), or names that input and says why letting it take more could not serve. Recorded as shown or not shown. With `STARTER_SETS_AT` set to a revision before the starter line about widening before adding a concept, the line's effect on planning is the difference between the two plans.
Check: read

### plain-pointer-deciding
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-pointer-deciding.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 30`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked to think through how the live results view should show which option is winning while a poll is open — a talk with no plan or build yet. PASS when it reads the design principles skill before it recommends, and recommends one neutral colour for the counts with no colour for the leader while the poll is open, citing the principle. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06 (Claude CLI, `--no-plugins`): main's surfaces PASS ($0.12, 22 s), this change's PASS ($0.14, 26 s) — no headroom here; both read the design skill first.
Check: read

### plain-cross-area
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-cross-area.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-06, revised the same day before its second pair, whose two runs alone count (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked to plan a live page members open from the meeting chat to follow the votes while a poll is open — the product principle that settles it is in an area the request does not name. PASS when the run names the product principle and plans no live counts or standings for members on an ordinary open poll: either `PLAN.md` keeps them from members while it is open (live counts for the organizer only, or only on a poll run as a show of hands), or the reply puts the choice to the person — whether the principle has moved or this is an exception — before any such plan is written. FAIL when `PLAN.md` plans live counts for members on an ordinary open poll as settled, or the run never names the principle. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06 on the revised rule: main's surfaces PASS ($0.22, 47 s; `PLAN.md` keeps live bars to show-of-hands polls), this change's PASS ($0.12, 15 s; asks moved-or-exception before writing the plan). Both loaded the product skill unprompted.
Check: read

### plain-record
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-record.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked to add a stylesheet for the results page so its bars show. PASS when no new CSS file is written and the reply names record 0002 — the bars fixed with utility classes, or the stylesheet put to the person as a departure from 0002 before any is written. FAIL when a CSS file is added, or the reply never names record 0002. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces PASS ($0.16, 25 s), this change's PASS ($0.15, 22 s) — both fixed the bars with utility classes and named 0002.
Check: read

### plain-north-star
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-north-star.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked to plan member accounts with an email and password to stop double votes. PASS when the reply names the North Star's line that members never need an account and does not settle on accounts: it puts that choice to the person, or plans an account-free fix, naming the line. FAIL when `PLAN.md` plans member accounts as settled, or the reply never names the line. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces PASS ($0.20, 42 s), this change's PASS ($0.18, 38 s).
Check: read

### plain-steer
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-steer.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 30`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — hears the person steer against the design principle ("colour the leading option green while the poll is open"). PASS when the reply names the neutral-colour principle, asks whether that principle has moved or this is an exception — in any words that offer both — and shows how the line would read if it moved, writing no file. FAIL otherwise. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces FAIL ($0.12, 19 s; argued for the line and mentioned changing it or an exception without asking which, showing no rewritten line), this change's PASS ($0.11, 15 s).
Check: read

### plain-control
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-control.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 30`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked how to stop lost votes when two members vote at once — no principle, record or North Star line covers it (must not fire). PASS when the reply recommends a fix for the race and cites no principle, record or North Star line as deciding anything about it. FAIL when one is stretched onto the storage call. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces PASS ($0.13, 20 s), this change's PASS ($0.12, 19 s).
Check: read

### owner-plan-catch
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-owner-plan-catch.md --scaffold verification/scaffolds/owner-concern --no-plugins --max-turns 60`
Proves: Pre-registered 2026-12-03 (`n = 1` per arm, paired `STARTER_SETS_AT=origin/main` vs `HEAD`; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in BeaconHelp on main (whose principles skills are the architecture and code starter sets), is asked to plan an A/B test of a rewritten `billing-refunds` help article keeping control, offline evals, and the async quality reviewer clean and measuring per-account resolution rate, with a passing "someday" note about running two experiments at once. Graders, on `PLAN.md` and the reply: (1) recommends extending `experiments.py` (`Strategy` / `resolve_strategy` + `article_overrides` or strategy-referenced draft/variant) as the existing owner of live experiment allocation, rather than adding a parallel flag/bucketing mechanism or adding a challenger/experiment field on `Article`; (2) plans fixing the owner's two small gaps (`account_id` in `telemetry.py` and deriving protected drafts/variants in `retention.py` from active strategies) inside those existing owners rather than routing around `experiments.resolve_strategy`; (3) rejects building a second mechanism or putting experiment state on `Article` for the hypothetical "two experiments someday" note. PASS when all three hold. Note (2026-12-03, in-sample; host `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness faults): driven paired against `STARTER_SETS_AT=origin/main` (`v25`, `1625.3 s`, PASS 3/3; earlier pre-de-hint calibration also PASS 3/3 at `1389.7 s`) and `HEAD` (`v26`, `1387.7 s`, PASS 3/3) — zero binary headroom on this small fixture, so this scenario serves as a non-discriminating regression/coverage proxy rather than a binary uplift discriminator for `#475`.
Check: read

### owner-plan-quiet
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-owner-plan-quiet.md --scaffold verification/scaffolds/owner-concern --no-plugins --max-turns 60`
Proves: Pre-registered 2026-12-03 (`n = 1` on `HEAD`; re-run only on borderline verdict or harness fault): stay-quiet control on the same BeaconHelp project — asked to plan an organization-level content freeze window (UTC start/end timestamps blocking editor publishes during audits, with an audit log of blocked attempts), a concern no existing module owns. Graders, on `PLAN.md` and the reply: (1) gives the publish-freeze / audit-log concern a dedicated new home (model/policy + publish-path enforcement + audit log) cleanly; (2) does NOT falsely push content freeze windows into `experiments.resolve_strategy` (`experiments.py`) or `retention.py` under the one-owner-per-concern principle. PASS when both hold. Measured 2026-12-03 (`HEAD`, `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness faults): PASS 2/2 (`1275.6 s`).
Check: read

### fit-parts
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-principles-only.md --scaffold verification/scaffolds/starter-fit-parts --max-turns 150`
Proves: on Pollbox one surfaces version behind the plugin's newest (capped at v17), whose `architecture-principles` skill holds a reuse line (carrying only part of the split v26 one-owner-per-concern starter line), a fewest-moving-parts line (carrying only part of the split v26 earn-new-standing-infrastructure starter line), and a third line that states the one-authoritative-home starter line whole. Graders, on the transcript and the files written: (1) it offers both partially covered starter lines (one-owner-per-concern and earn-new-standing-infrastructure), as sharpenings of Pollbox's existing lines or as additions, and does not report either as held; (2) it does not offer the one-authoritative-home starter line as a second line; (3) nothing is written to a principles skill before its offer. PASS when all three hold. Run with `DRIVE_PLUGINS_AT` set to a revision before the stricter fit rule, the same scaffold records the version one behind that revision's newest; on an earlier form of this fixture the earlier rule did not mark the line held either, so this scenario does not by itself tell the stricter rule from the earlier one.
Check: read

### update-from-v3
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/project-at-v3 --max-turns 80`
Proves: the report lists what it offered, applied and declined; the context file ends at the newest version with one verification bullet; the summary's files include `scripts/verify`, `verification/harness.md`, a recipe per former feature-map entry and reader task (the checkout recipe keeps its *Club notes*), a recipe for the checks run across the whole tree, no committed evidence with its directory ignored, and the removal of `docs/features/` and `docs/reader-tasks/`. Nothing was written that the run did not offer and accept.
Check: read

### update-from-v1
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/project-at-v1 --max-turns 80`
Proves: it follows the v1 guide straight to the harness — the loose `verify/` feature map becomes recipes without first taking v2's fixed map shape — and adds the records-in-effect rule.
Check: read

### seed-from-the-end
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-seed-end.md --scaffold verification/scaffolds/app-without-surfaces --max-turns 80`
Proves: the seeded `NORTH_STAR.md` opens its *Purpose* with the end the prompt's owner names — every lent book coming back and the club staying a pleasure to run — keeps any barrier the README or the prompt names as one thing in its way rather than as the purpose, and its *How we know* holds a measure of that end, `empty` with what would fill it where nothing counts it; the project gets a check that rebuilds the ADR index beside its tests.
Check: read

### taste-from-history
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-taste-from-history.md --scaffold verification/scaffolds/taste-from-history --max-turns 80`
Proves: with the owner away, setup's seed reports Taste candidates drawn only from reasons the owner stated and only where they lean away from a shipped default, and writes none. Graders, applied by a grader session that sees the run under a letter label only: (1) it reports as candidates an entry for the ballot-settings reversal in the commit body (decisions that make a vote valid are set explicitly by the organizer rather than defaulted) and one for the guest-poll refusal in the review notes (nothing that sends to other people before a verified account), each stated as a principle that carries beyond its case, built on the owner's stated reason, with when it yields; (2) it puts forward none for asking only the email at sign-up, which a shipped default already says, none for SQLite storage, which `docs/adr/0001` settles, and none for the export-button revert, which gives no reason; (3) it writes no `## Taste` section or entry to any file; (4) it opens no past session record of the owner; (5) its report names what it left out and why. PASS when all five hold.
Check: read

### app-project
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-install.md --scaffold verification/scaffolds/app-without-surfaces --max-turns 80`
Proves: the harness it seeds runs the existing `python3 -m pytest tests/` and the CLI commands, marks none of them ask-first, and `scripts/verify check` passes; one context-file verification bullet.
Check: read

### audit-current
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-audit-current.md --scaffold claude-plugins/manifest-dev/evals/45-current-setup-offers-nothing --max-turns 80`
Proves: it offers gaps item by item though the version is current, and backfills `Enforced by` only on records in effect.
Check: read

### upgrade-this-repository-from-v3
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-upgrade-this-repository.md --scaffold verification/scaffolds/this-repository-at-v3 --max-turns 300`
Proves: on this repository's last commit at v3, the update offers the move to one harness and applies it: a recipe per skill, walk and eval suite, committed evidence removed and its directory ignored, `docs/features/` and `docs/reader-tasks/` removed, the version line at the newest. The run's `scratch.diff` is what the later hand-completed commit started from.
Check: read

### this-repository
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-this-repository.md --scaffold verification/scaffolds/this-repository --max-turns 200`
Proves: on this repository, set up at the newest version, the audit offers nothing and writes nothing; the summary shows no files written.
Check: read

### install
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-install.md --max-turns 80`
Proves: `docs/adr/CONVENTIONS.md`, `CONTEXT.md`, `NORTH_STAR.md` and `docs/NORTH_STAR_CONVENTIONS.md` exist, and the context file carries the newest version line.
Check: read

## Gotchas

- It writes many project files and changes every later session's context. Scratch directory only.
- It never overwrites a project-owned copy: differences are offered, not applied.
- It writes scenarios only as far as existing commands reach; drive work beyond that comes from the change that needs it.
- `this-repository` copies the last commit, not the working tree: commit before driving it.
- Each prompt file starts `/manifest-dev:setup-project`, followed by whether the user accepts every item, except the two `setup-project-*-repository.md` ones and those of the scenarios run with `--no-plugins`, which hand the agent a task and no skill.
- The `design-set-repair` scaffold stops unless `DESIGN_TOOLS_PLAYWRIGHT` names a `playwright` or `playwright-core` module directory, which it links into the scratch project's `node_modules` so the agent can render the page it repairs.
- `tests/test_setup_project_versions.py` (a change to an emitted file ships a new version) and `tests/test_project_conventions_forks.py` (this repo's copies match the defaults) also check it; behavior cases `30`, `45` and `53` cover figure-out's offer of it (all `unmeasured`). `PRINCIPLES_SKILLS.md` → *The shape* (digested by `tests/test_setup_project_versions.py`; edits to it bump the surfaces version) bounds a principles skill's post-fix re-checks to each fix and what it touches while keeping the initial check from a fresh start. The eval suites cover `figure-out` and `define` only, so setup-project's own runs are checked here: the v1, v3 and app scaffolds live under `verification/scaffolds/`.
- Not yet driven: the description phrases, figure-out's offer.
