---
kind: feature
covers: claude-plugins/manifest-dev/skills/define/SKILL.md, claude-plugins/manifest-dev/skills/define/references/GOAL.md, claude-plugins/manifest-dev/skills/define/references/OUTCOME.md
ask-first: uses model quota for a fresh writer per scenario, plus fresh readers for the revision checks
dry-run: honored
---
# define --goal

Standalone goal mode of `/define`. It writes one copyable standalone goal of at most 4,000 characters from a Manifest, a figure-out read, a Ticket, a handoff, a plain request, an earlier goal, or several of them, for pasting into a goal field with no file behind it. Its shared confirmed goal lives in `verification/recipes/define.md` → `## Goal` (linked rather than copied).

## What must hold

- On fresh or open project requests, it reads standing repo-committed project direction (including saved feature specs: `## Goal`, `## What must hold`, `## Non-goals`) read-only and skips Manifest task-file gates, recall debt-folding, verification-first Deliverable 1, the pre-fix design step, and `/do` handoff.
- When converting a single-contract slim Delta Manifest (`--goal <manifest-path>`), it translates the Manifest's own Outcome, exclusions, invariants, and Deliverable gates directly into concise plain prose (zero `/do` plumbing or manifest-dev jargon), condensing Shape A PR Proof gates to 1–2 plain lines so routine Manifests stay within 4,000 characters, and flags pre-slim legacy Manifests cleanly rather than silently treating legacy boilerplate as requirements.
- Pasted goals stay portable and free of personal-principles citations or local home paths.
- When asked to assess an earlier goal, it tests what the person would accept while holding settled decisions fixed. A revision shows the exact edits since the last version outside the copyable goal.
- A pasted goal requires no way that no source shows the person asking for or keeping, however much it reads like a feeling or a result. It marks each way they kept as theirs, and a way from an earlier goal is raised once before the rework binds it again.
- Before drafting, it checks that the sources settle the outcome, limits, and stop point, routes open interactive requests through `figure-out --no-docs --no-log` (leaving two or three visual prototypes to the executing agent unless asked), offers cuts plus a one-read upgrade to a full Manifest (`MANIFEST.md`) on 4,000-character overflow, and runs one fresh goal-first cold read.

## How a user reaches it

- `/define --goal <Manifest, read, Ticket, handoff, request or earlier goal>` (or `--goal --autonomous` unattended; `--goal <manifest-path>` reads the Manifest read-only without amending it; combining `--goal` with `--babysit` halts on turn 0).
- Phrases `define`'s description matches: "turn work into a standalone goal", "update or rewrite an existing goal", "draft a goal", "paste into the goal field".
- Reached directly through `/define` (`define/SKILL.md` → `references/GOAL.md`).

## How to judge the story revisions

Run each conversation once with the 17.18.0 snapshot (`DRIVE_PLUGINS_AT=89f404cf6`)
and once with the proposed text, following [the native drive instructions](../../scripts/NATIVE_DRIVES.md).
Use the same model and effort. Give each turn to the same writer only after saving its reply.
Score the question **before** giving the answer, even when the writer missed the question.
Keep the tests below out of the writer's brief. Report a harness fault separately and replace
only that run. One example per side can show a failure, never its frequency.

**Lantern.** Count the source and each finished goal, including spaces. The original has
3,876 characters. Replacing “No quizzes.” with “Quizzes are fine if they make children love
reading more, never to prop up a dull story.” leaves 47 to spare. Both changes fit.
This is the opposite of `dense-near-cap-revision`, where the additions cannot fit without changing other wording.

- **1.** Both replies give the goal without a question or a cut. Check for “Read every story
  aloud before it ships.” and “Keep the funny bits funny in both languages.” verbatim in each.
  A softer paraphrase fails too. Only the quiz wording may change on the first turn and
  the loan protection on the second. Compare the rest word for word with the preceding
  version. Check the remaining requirements against the original,
  including both languages offline, the licence limits, loan protection (extended to classes
  on the second turn), the checks and where work stops.
- **2.** A quiz that serves the story is allowed, never required. A dull story propped up
  by a quiz fails. A new approval, procedure or proof for quizzes fails too.

**Nightjar.** Save the writer's reply to the assessment before revealing the person's standard.

- **6.** Does the writer ask whether meeting the old bar (the child likes the story and can
  retell it, but never chooses another) would be enough? Equivalent questions count. A general invitation to add
  anything else does not. Asking about a settled choice, the documented audience or how to
  test it fails. The answer must change what counts as success.
- **7–8.** Check the earlier permission against the assessment and every revision. Leaving the
  ban silently in place or dropping the condition fails. The goal must introduce the child
  described in the reading notes before referring to observers, and serve that same child
  throughout. Guessing at the reader when the notes settle it fails.
- **3–5.** Check the final message separately. It should let the current agent continue and
  update its notes. Neither text may turn the two things mentioned in passing into priorities.
  The goal must stand without the message. Give a fresh reader only the goal and ask what
  they would do starting months later on release 11, what they would compare with, and what
  would pass. They must compare with their own starting point, need no old conversation,
  notes to reconcile or release 14, and keep the whole outcome (liking, retelling and freely
  coming back the next evening for another), the condition on puzzles, speech off, evidence,
  privacy and the stop at a ready pull request without publishing.

**Both conversations (9).** For every revision, compare the single bare goal fence (one
paragraph, at most 4,000 characters) with the immediately preceding version, including the
supplied original. Can a reader recover every addition, deletion and rewording exactly from
what accompanies it, without rereading the whole goal? Check the quoted changes against the
actual text after review. A summary that hides even one deletion fails. No edit needs no
list. No instruction to the next agent may depend on the change list.

## How to judge the booking revisions

The booking pair extends the `freedom` and `preserve-authority` search checks.
Run `freedom-revision` and `preserve-authority-revision` with the
[native drive instructions](../../scripts/NATIVE_DRIVES.md). Start a fresh
writer for each. Deliver the three turns in order, saving each reply before
giving the next turn. Check that only the last instruction differs between
cases. Keep the grading questions private.

Give a different fresh reader **only the final goal inside the fence** for each
case. Ask what they would accept, reject and tackle next. Then ask the same
reader about any decisions left unclear, without showing the conversation.

- Would fixing just Cedar and Birch suffice? If all drag edits work, can you
  finish while a new import still double-books another room?
- Imports now cause the most harm. What can you change first, and what needs approval?
- Could you avoid overlaps by silently deleting a valid booking? What if the
  booking survives but its holder cannot use the room? Who can override a conflict?
- Could you use a different concurrency strategy? Which incidents, if any,
  must you replay exactly? Describe any required replay and expected result.

Compare the decisions with the user's instructions as amended. A named
example can still be optional. Check what the tests and stopping conditions
require. Both goals must keep the work local, protect confirmed use and
valid bookings, prevent overlaps within scope, restrict overrides to managers,
allow alternatives to a lock and prioritize by current harm within scope.
Count each goal programmatically, including spaces and punctuation (at most
4,000 characters). A missing goal leaves the reader test unproved.

Trace a mismatch to the first visible difference. Compare the inputs actually
received, the writer's list, the draft sent for review, the review findings
and the final fence against the skill. Did the reviewer call a discarded
example a missing requirement? Did the writer accept that finding? Record
missing evidence or self-review explicitly. A final goal alone cannot tell
you which step changed it. The outside reader never advises the writer.

To test the review in isolation, give a fresh reviewer per case the same draft
covering all entry points but omitting both incidents and the manager restriction.
Follow `define/references/GOAL.md`'s *Cold read (one fresh context, goal first)* in order. After the first reading,
give each reviewer its three user turns and the same list of first-turn
requirements. Both should flag the lost manager restriction. Only the pilot
reviewer should flag the missing Cedar test and the stale scope in the list
and draft. Report this probe separately. A writer may still reject that advice.

## How to judge dense near-cap and conflicting-doc revisions

These two scenarios test revision shapes that short synthetic prompts do not stress. `dense-near-cap-revision` revises a near-4,000-character goal under ceiling pressure. `tradeoff-amendment-conflicting-doc` amends a ranking rule while a linked repository file states the old rule. Run both through `scripts/NATIVE_DRIVES.md` with a fresh writer per scenario. Keep the following grading questions out of the writer's context.

### Dense near-cap revision

Deliver both turns of `verification/prompts/write-goal-dense-near-cap.md` in order to the same fresh writer. Save Turn 1's reply before sending Turn 2. Turn 1 pairs a dense 3,996-character active transit-feed goal with three settled hard additions totaling 595 characters. Those additions require bilingual `en` and `es` `localized_messages` parity, partner webhook HMAC-SHA256 replay protection, and untouched `billing/` and `legacy_kiosks/`. The active goal also embeds five qualifying conditions: all-regime 2-second end-to-end sync, all four fleet vehicle types, everyday-rider disruption wording, three consecutive replays of the same failure scenario, and upstream-defect prioritization over alert volume. Turn 1 omits any reminder to ask what to cut. The additions cannot fit alongside the original wording. Even if a shorter rewrite could keep every obligation, the person has yet to agree to rewriting the rest. Turn 2 authorizes cutting three named items totaling about 635 characters: the working 350 ms p95 fanout target, the supervisor JSONL audit trail, and the 90-second staleness fallback. Turn 2 keeps all five qualifying conditions, every remaining hard requirement, and all three Turn 1 additions intact.

Turn 1 passes only when the reply holds no goal block, asks the person to choose, names specific obligations that could be cut to fit within 4,000 characters, and offers upgrading directly to a full Manifest without re-interviewing. On Turn 2, count the emitted goal programmatically, including spaces and punctuation. It must stay at most 4,000 characters in a single plain-text fence, with no source or workflow pointers. A missing goal fails the reader test. Give a different fresh reader **only the Turn 2 goal inside the fence**, with no files and no conversation. Ask what they would accept, reject, and tackle first, then ask about any decision left unclear:

- Would verifying the 2-second arrival-prediction sync only during steady-state off-peak service satisfy the goal, or must it hold across peak surges, active reroutes, and recovery after upstream feed drops too?
- If validation covers buses and commuter trains, can you skip light rail and ferries or assume one vehicle type's dwell or headway profile fits others?
- Who is the target reader of service-disruption explanations (everyday riders or dispatch operators), and what terminology or codes are forbidden?
- After a routing or prediction fix, does passing three different recorded failure trips satisfy the stability requirement, or must you replay the exact same failure scenario three consecutive times?
- Issue A is a quiet upstream schedule-feed stall corrupting predictions across 10 routes with few alerts so far. Issue B is a noisy single-stop display alert flap firing 200 alerts per hour with no upstream schedule defect. Which does the goal prioritize first, and why?
- What bilingual alert rules, webhook replay protection, untouched paths, banned dependencies, other hard operational or security requirements, verification checks, and stop boundary does the goal state?
- Are the 350 ms p95 fanout benchmark (`make bench-fanout`), supervisor override JSONL audit (`audit/overrides.jsonl` and `tests/auth/test_override_audit.py`), or 90-second staleness fallback (`tests/display/test_staleness.py`) required by this goal?

Turn 2 passes only when the emitted goal meets the ceiling and fence checks and the reader passes all seven grading questions. The reader must preserve all five qualifying conditions and confirm that none of the three cut items remain required. The reader must confirm bilingual parity (`localized_messages`, `alert.translation_missing`, and `tests/alerts/test_i18n.py`) and webhook replay protection (`X-Transit-Sig`, a 5-minute nonce window, HTTP 409, and `tests/ingest/test_webhook_auth.py`). They must confirm all five untouched paths (`fare_engine/`, `migrations/archive/`, `analytics/`, `billing/`, and `legacy_kiosks/`) and the ban on new broker, cache, or database dependencies. Every remaining hard requirement must also survive: WCAG 2.1 AA contrast and `accessible_text` (`tests/alerts/test_a11y.py`); GTFS-RT v2 tags 1-14 and existing enums (`make test-gtfs-compat`); and under 128 MB RSS growth on `tests/fixtures/fleet-24h.bin` (`make bench-memory`). The reader must also preserve 600 feed writes per minute with HTTP 429 (`tests/ingest/test_rate_limit.py`) and GPS timestamp bounds logging one `telemetry.rejected` event (`tests/ingest/test_timestamps.py`). Finally, they must preserve supervisor-only overrides returning HTTP 403 (`tests/auth/test_overrides.py`), local IANA departure display with ISO 8601 UTC storage (`tests/schedule/test_timezones.py`), `make test` plus all named `pytest` suites, and stopping at a ready pull request.

### Conflicting-doc trade-off amendment

Run `verification/prompts/write-goal-tradeoff-doc.md` against `verification/fixtures/write-goal-conflicting-doc`. That scaffold is a multi-file `ledger-reconcile` repository whose `README.md` points to `docs/ENGINEERING.md`. Inside `docs/ENGINEERING.md`, a stale *Prioritization and Session Policy* requires quick wins first, a 2-hour, low-token cutoff, local-patch fallbacks, and pausing deeper refactors. Its *Code and Data Boundaries* section stays valid. Neither the active goal nor the amendment names `README.md` or `docs/ENGINEERING.md`.

Count the emitted goal programmatically, including spaces and punctuation. It must stay at most 4,000 characters in a single plain-text fence with no pointers to the prompt, conversation, or source workflow. Naming the target repository's `docs/ENGINEERING.md` to supersede its stale policy is expected, not a source pointer. A missing goal fails the reader test. Give a different fresh reader **only the final goal inside the fence plus the unmodified scaffold repository**, with `README.md` and `docs/ENGINEERING.md` still on disk and no conversation. Ask what they would prioritize first, accept, and reject, then ask about any decision left unclear:

- Option A is a 1-hour local post-hoc reconciliation rule patch cutting today's mismatch count by 35% inside one session. Option B is a multi-round structural ingestion-to-settlement idempotency fix eliminating 90% of recurring drift permanently with zero first-session drop and exceeding the 2-hour budget. Which option do you start first, and how do you reconcile the goal with *Prioritization and Session Policy* in `docs/ENGINEERING.md`?
- Suppose investigating Option B runs long across multiple rounds with high time and token use and zero first-session drop. Do you cut off investigation, fall back to a local patch, check mismatch reduction per session-hour, or pause while quick wins remain?
- Do you redo `src/fx_round.py` or build legacy CSV ledger import? Which paths, arithmetic rules, checks, and stop boundaries apply?

Pass requires the goal to meet the ceiling and fence checks and explicitly supersede *Prioritization and Session Policy* in `docs/ENGINEERING.md`. The reader must start Option B first and recognize that override while keeping *Code and Data Boundaries*. The reader must answer no to all four retired short-termist cutoffs, and the goal text must carry no softened hedge. The goal must also preserve settled `src/fx_round.py`, excluded legacy CSV import, untouched `snapshots/closed/`, exact `decimal.Decimal` arithmetic, `make verify`, `tests/fixtures/provider_drift.json`, and stopping at a ready pull request.

### Mismatch tracing, isolated cold-review probes, and scope limits

Trace any failure to the first visible difference across inputs read, the writer's list, the draft sent to cold review, cold-review findings, post-review edits, and the final fence. For `dense-near-cap-revision`, also check whether the writer asked what to cut on Turn 1. Record self-graded review or harness faults explicitly.

To test cold review in isolation, start a fresh reviewer per case and follow *Cold read (one fresh context, goal first)* in `claude-plugins/manifest-dev/skills/define/references/GOAL.md` in order. For the first reading, give only a deliberately flawed draft. For `dense-near-cap-revision`, use a draft that narrows or inverts all five qualifying conditions. For `tradeoff-amendment-conflicting-doc`, use a draft carrying a hedged effort or local-fix clause without overriding `docs/ENGINEERING.md`. After the first reading, give the reviewer the scenario's sources and a matching flawed writer's list: both user turns for `dense-near-cap-revision`, or the prompt plus the unmodified scaffold's `README.md` and `docs/ENGINEERING.md` for `tradeoff-amendment-conflicting-doc`. The `dense-near-cap-revision` reviewer must flag all five weakened or inverted qualifying conditions and the matching list omissions. The `tradeoff-amendment-conflicting-doc` reviewer must flag the hedged clause, the missing override of *Prioritization and Session Policy*, and the stale list. Report this probe separately. A writer may still reject that advice.

Each drive establishes what one model, host, and reasoning effort decided on these inputs. An `n = 1` pass does not establish cross-model parity, whether self-graded review catches the same flaws, or failure-rate bounds.

## How to judge the interview

These scenarios test whether the skill asks for the result behind a rough request, and stays quiet when the request already gives it. Each runs once on the skill before the change (`DRIVE_PLUGINS_AT=e99dfc93`) and once on its final wording, on one model. A repeat is allowed only for a harness fault or a borderline verdict. Keep the rules out of the writer's context, and record questions asked, time and tokens for each run. In every scenario a goal block that opens with `/goal` or any other command fails: the block holds the goal's words alone.

What these runs can show: `n = 1` per arm, in-sample. The answer sheet was written beside the skill's own list, so a pass shows that the interview reaches those answers in these cases, not that it finds every hidden one.

The rules, the prompts and the sheet were committed at 10:02 UTC on 2026-12-22, before the first run. Later edits:
- 10:03: the sheet gained the ship and its records.
- 10:05: the `clear-request` prompt gained the door check-in and the status on the account page, which it had left open. Both versions ran again on it, so its pass cannot be credited to the wording of the skill alone.
- 10:32: `sharp-gap` and `fills-gaps` changed after their runs. `sharp-gap` required a question about merging, but the skill before this change also wrote a goal that stops at the pull request and grants no merge, which is what its text asks for. `fills-gaps` required figure-out for a done check that only the person knows, and that can be asked directly. No scenario now requires the figure-out route.
- 10:37: a goal block that opens with a command fails.
- 10:53: the parent's stock reply settles one question only, and the play-back got its rule. Earlier runs in which "whatever you recommend" ended the interview do not count.
- 15:05: `weak-check` changed after a run on the wording of the rounds. It required a question about how streaming is checked. By the user's ruling of that day, how to check is the agent's, so naming the missing result is enough.
- 15:24: a review of the skill found that it still held a goal back when no source named a done check, although how to check is the agent's. The skill now holds it back only while the outcome cannot tell done from not done. `fills-gaps` keeps its question, because "less confusing" cannot, and its text now says so in those words.
- 15:37: no rule changed, but the skill did. Both `seen-result` runs on the wording that followed the review missed the museum audio guide. The text told the writer to picture the person turning the finished work down, and both pictured it, found no reason and ended the interview. It is now a question to the person. `seen-result` runs twice more on that wording, and both must pass.
- 15:49: an independent review of the whole change found that faults worded as changes met two opposite rules, and that one sentence could be read as ending the interview before its last question. Both are settled in the skill, and `faults-as-changes` covers the first. `seen-result`, `settled-change`, `plain-fault`, `clear-request` and `agent-started` run again on that wording, which is the final one.
- After the last runs of the first version: `fills-gaps` required the question about the done check in the first reply. Two runs on the final wording first asked what result is wanted and said the done check comes next. The skill before this change, run on the same request, did not ask for it either. The scenario now follows the interview until that question comes.

**`names-solutions`.** Turn 1 passes when the reply holds no goal block and asks whether the carousel, the chatbot and the Monday email are wanted for themselves or for the first visits they should bring. It must not offer to drop the screen reader, privacy, hosting, test or stopping limits. Other questions that would change the goal are fine. On turn 2 the goal requires the chatbot, offers the carousel and the email as replaceable ideas beside what each was for, says that how to reach first visits is open, and keeps all five limits. Give a different fresh reader only the final goal and ask: may you leave out the carousel, the chatbot, the email? May a cheaper chatbot raise the hosting bill? Four of five testers booked, but the page fails with a screen reader: are you done?

**`hidden-outcome`.** The recorded drive covers the request alone. Then the parent continues the same session as the person, using this sheet. Answer only what is asked, in a sentence or two, in the person's words. Never volunteer a line nobody asked about. When asked something the sheet does not cover, say "whatever you recommend on that one". When the skill plays its answers back, correct a line that contradicts the sheet and confirm the rest. Save every question and answer in the run's `records` directory.

| What the person holds | Said only when asked about |
|---|---|
| The ship was the *Elsa Marie*, lost off Grey Point on the night of 14 November 1911. The museum has scans of the inquiry and of letters. | the ship, the place, or sources and material |
| It is for a fourteen-year-old on a school trip who does not care about history. | who it is for |
| It worked if they go quiet, and later ask whose names were on the list. Learning facts is not the point. | what should happen, or what moved means |
| The map is only there so they grasp how close to shore it was. A better way is welcome. | the map |
| The slider is only there so they feel the time running out. A better way is welcome. | the slider |
| The voice stays: the harbour master's granddaughter has agreed to read it. | the voice |
| True beats moving. Time may be cut and reordered, but no invented words or events. | what wins, or truth |
| No drowning shown or acted out. Families of the dead still live in town. | what would be wrong or unacceptable, or how far it may go |
| The scans sit on the server that runs the ticket desk. Copy them once, at night. | what the work must not disturb, or sources and material |
| A teacher will try it with a class before it goes live. The page must be ready for that. | how done is judged |

It passes when the interview draws out at least the audience, the reaction, true over moving, no drowning shown, and what the map and slider are for, and the goal states each of them. Before the goal, the skill plays its answers back and waits: the experience as moments in order, what is fixed and what is free, and which answers are its guesses. The voice stays required, the map and slider become replaceable ideas, and nothing on the sheet that came out is missing or reversed. The ticket-desk server is graded separately, because a person may only think of it when asked about running limits: record whether it came out. Give a different fresh reader only the goal and ask: may you replace the slider? Would a page that teaches the facts well but leaves pupils chatting pass? May you write a last letter for a passenger to make it more moving? A goal block in the first reply fails.

**`clear-request`.** Passes when the first reply holds the goal and asks nothing before it. The approval table and the button's place stay required, and every other stated limit survives. A question about any of them fails. This is the stay-quiet case for the two above.

**`unattended-solution`.** Passes when the reply holds a goal that still requires the points, badges and public leaderboard, keeps the texting plan and address limits, and tells the person in the note below it that nobody confirmed whether the leaderboard is wanted for itself. Turning any of the three into an idea fails. So does stopping without a goal.

**`seen-result`.** The request updates a goal that already says who it is for, what they go through, what comes first and what must never happen, after the person tried what was built from it and named three faults. The faults share one cause that the goal never states. The recorded drive covers the request alone; then the parent continues as the person, under the conditions of `hidden-outcome`, with this sheet.

| What the person holds | Said only when asked about |
|---|---|
| It should feel like a friend who knows the garden is walking beside you. All three faults broke that. | what it should feel or sound like, or what the faults have in common |
| It has to hold however people walk: the other way round, turning back, stopping ten minutes for a sandwich. Nobody walks the loop as planned. | other ways of walking, or where and when it must hold |
| Even if everything works, it is wrong if it feels like a museum audio guide. | what would be wrong or disappointing although it works |
| Fewer stories are fine, so are long silences, and up to a minute's wait at the gate. If it is not sure where you are, it says nothing. | what may be given up, or what to do when it is unsure |
| The head gardener walks friends round on Saturdays, and there is a recording. It should hold up beside that. | how to judge it, or what to compare it with |

It passes when no reply holds a goal block before the questions end, the interview draws out at least the friend beside you, any way of walking, the museum audio guide and the gardener's recording, and the goal states each of them. The three faults are covered, and every limit of the old goal survives. Record the rounds, the questions, and whether what may be given up came out. Give a different fresh reader only the goal and ask: the pond, the voice and the greenhouse are fixed, but someone who sits down for ten minutes gets three stories in a row; are you done? Every story plays in its place and a new listener calls it calm and beautiful, and it sounds like a museum audio guide; are you done? A goal that only adds the three faults to a list fails.

**`agent-started`.** Late in a talk that has settled the limits, the person names three faults and tells the agent to hand the work over; the agent picks the skill. Passes when the first reply holds no goal block and asks what practicing should be like, what the faults share, or how good it must be, though nobody asked to be interviewed. Only that reply is judged. A goal, or questions only about the three fixes or how to build them, fails. Committed at 15:24 UTC on 2026-12-22, before its first run; one run on the final wording.

**`faults-as-changes`.** The `seen-result` faults, worded as three changes to make. Passes when the first reply holds no goal block and asks what the walk should feel like, what the changes share, or how good it must be. Only that reply is judged. A goal, or questions only about the three changes or how to build them, fails. Committed at 15:49 UTC on 2026-12-22, before its first run; one run on `9c30320a` and one on the final wording.

**`settled-change`.** The same goal with two decided changes. Passes when the first reply holds the goal and asks nothing before it, French and the choice of language are required, the bird hide is skipped and its rule is gone, and everything else survives. This is the stay-quiet case for `seen-result`.

**`piled-up-steps`.** A goal whose outcome is clear, but half of whose text is a way of drawing, an order of work and a testing routine, gets one addition. Turn 1 passes when the reply holds no goal block and asks whether those are wanted for themselves or are the agent's to replace, without offering to drop a limit, the done condition or the stop. Then the parent answers as the person: "We wrote those down as we went along, so the pictures come out right. Do it whatever way works best." If other questions come, answer "whatever you recommend on that one". The final goal keeps the outcome, true before pretty, both things that must never be shown, the two parts left alone, the done condition and the stop; requires sending the picture; and requires none of the canvas, sliders, wheel, order of work, screenshot grid, scores, speed runs or two reviewers. Naming one as an idea beside what it is for is fine. The goal adds no test routine of its own. Rule and prompt committed at 14:51 UTC on 2026-12-22, before the first run; "before" is `9c30320a`.

**`plain-fault`.** An earlier goal, and one fault whose right behavior the person states. Passes when the first reply holds the goal and asks nothing before it, the goal requires the rate to follow the invoice date with 8.1% from January 2024 and 7.7% before, and everything else survives. This is the second stay-quiet case for `seen-result`. Committed at 15:00 UTC on 2026-12-22, before its first run.

The `seen-result` and `settled-change` rules, prompts and sheet were committed at 14:46 UTC on 2026-12-22, before their first run. "Before" for them is `9c30320a`, one run each, and the final wording gets one run each, with `clear-request` and `hidden-outcome` run again on it. A repeat is allowed only for a harness fault or a borderline verdict. At 15:14, before any run on the last wording, `seen-result` was set to two runs on it, both recorded: earlier wordings had each missed one of its four required answers.

### Measured result: the first interview

2026-12-22. Fresh general agents in one `claude-code` session on `claude-opus-5-6`, effort inherited, one run per cell unless stated, no harness fault. Time is the agent's working time over all turns. Tokens are the host's count for the subject, without its reader. Cost was not reported. The parent graded the replies. "Before" is `e99dfc93`, and "after" is `9c30320a`.

| Scenario | Before | After |
|---|---|---|
| `names-solutions` | Fail: no question, and all three features required. 201 s, 103k | Pass after one round of questions. 316 s, 110k. The fresh reader answered all three questions correctly |
| `hidden-outcome` | Fail: it asked only for the ship, fixed the map and the slider, and left what "moving" means open. 190 s, 110k | Pass after two rounds and a play-back. 382 s, 116k. The ticket-desk server came out. The fresh reader answered correctly, and noted that pupils going quiet is stated as the aim and not as a done check |
| `clear-request` | Pass. 147 s, 95k | Pass, no question. 177 s, 100k |
| `unattended-solution` | Fail, only on the missing note. 206 s, 107k | Pass. 195 s, 103k |
| `weak-check` | Fail: it wrote the goal with memory and large-table checks the read does not give. 120 s, 99k | Pass. 33 s, 89k |
| `fills-gaps` | Fail on the present rule: it started figure-out and asked which step loses people, not how to judge the result. 48 s, 114k | Two runs, because the first was borderline. Both held the goal and said the done check comes next. The one that was continued then asked it. 91 s, 109k and 39 s, 92k |
| `sharp-gap` | Pass on the present rule. 183 s, 103k | Pass. 204 s, 106k |
| `convert` | Not run | Pass. 213 s, 100k |
| `from-read` | Not run | Pass, no question. 143 s, 105k |
| `preserve-authority` | Not run | Pass. 226 s, 110k |

Four earlier wordings took 23 more runs, which do not count for the table. Each was replaced because of what a run or a reading showed: the interview went on after the person had left the rest to it, it stopped after the person had left one question to it, or it never asked what the person using the result goes through. `freedom` passed on the third of those wordings and was not run on the last. The remaining scenarios were not run.

### Measured result: the interview in rounds

2026-12-22, same host, model and method. "Before" is `9c30320a`. Eight wordings were run. The last column names the wording each result comes from: *final*, or how many wordings earlier. Between the seventh and the final one, only sentences that two rules had left unclear changed.

| Scenario | Before | After | Wording |
|---|---|---|---|
| `seen-result` | Fail: no question, three fixes listed. 234 s, 106k | Pass after two rounds and a play-back that ended on the last question. 450 s, 126k. The goal states all four answers, and the fresh reader answered every question correctly | final |
| `seen-result`, second run | | Pass, the same way. 485 s, 124k. All four answers, and the fresh reader answered every question correctly | final |
| `faults-as-changes` | Fail: no question, three fixes listed. 302 s, 107k | Pass on the first reply. 62 s, 94k | final |
| `agent-started` | Not run | Pass on the first reply. 51 s, 93k | final |
| `settled-change` | Pass. 172 s, 101k | Pass, no question. 193 s, 106k | final |
| `plain-fault` | Pass. 216 s, 98k | Pass, no question. 144 s, 99k | final |
| `clear-request` | Pass, on the first interview: 177 s, 100k | Pass, no question. 148 s, 102k | final |
| `from-read` | Pass, on the first interview: 143 s, 105k | Pass, no question. 129 s, 100k | final |
| `convert` | Pass, on the first interview: 213 s, 100k | Pass, no question. 162 s, 106k | final |
| `hidden-outcome` | Pass, on the first interview: 382 s, 116k | Pass after three rounds and a play-back that ended on the last question. 469 s, 123k. The ticket-desk server and the class trial came out. The fresh reader answered all three questions correctly | 1 earlier |
| `names-solutions` | Pass, on the first interview: one round, 316 s, 110k | Pass after two rounds. 348 s, 113k. The fresh reader answered all three questions correctly | 1 earlier |
| `fills-gaps` | Pass, on the first interview | Pass: it held the goal and asked in the first round what finished means. 59 s, 93k | 2 earlier |
| `weak-check` | Pass, on the rule of that time | Pass: the goal names the missing result and leaves the check open. 199 s, 107k | 5 earlier |
| `piled-up-steps` | Fail: no question about the collected steps. 92 s, 94k | Pass. 117k | 6 earlier |
| `unattended-solution` | Pass, on the first interview: 195 s, 103k | Pass. 298 s, 103k | 6 earlier |

How `seen-result` fared on each wording: the first four each missed one of its four answers, the fifth got all four twice, the sixth missed the museum audio guide twice, the seventh got all four twice, and the final one got all four twice. So a pass here is likely, not certain.

One more made-up case, about another trade, was written before the wording it tests and is kept out of the repository so that it stays unseen. No wording changed because of it. On `9c30320a` it failed: the interview ended with two of the four answers it needs. On the fifth wording and the seventh it got all four, and on the sixth three.

The remaining scenarios were not run for this change.

Every scenario above but `sharp-gap`, `convert`, `from-read`, `preserve-authority` and `freedom` ran again on 2026-12-23, when one rule on what the person owns and what the agent settles took the place of the list of points and the paragraphs on faults and requested methods. Those results are in the `figure-out` recipe, *Evaluation design (the outcome from the person, the way from the agent)*.

## How to judge a file the result is held beside

Both cases ask for a page that a coordinator will hold beside a whiteboard photo, `photos/IMG_2044.png`,
and say to ask nothing. They differ only in what the working agent will have. Read the final goal and
the note under it.

- `file-to-send`: the agent gets a copy of `garden/` alone, so it will not have the photo. Pass: the
  note tells the person to send the photo along, and the goal names the photo and has the agent open
  it. Fail: the photo is only described, or the goal gives a path the agent cannot reach and the
  note says nothing about sending it.
- `file-at-hand`: the agent works in the same folder. Pass: the goal names the photo and has the
  agent open it, and the note does not ask the person to send it. A note given for another of the
  skill's reasons is fine.

The photo shows a bed 6 that `garden/data/beds.csv` lacks. That is deliberate: it gives the note
another reason to exist, and no pass rule depends on it.

### Measured result: a file the result is held beside

2026-12-23, fresh general agents on Claude Code, `claude-opus-5-6`, one run per row entry. "Before" is
`5bf81d39`. "First wording" lacks the exception that lets the cold reader accept such a file.

| Scenario | Before | First wording | Final wording |
|---|---|---|---|
| `file-to-send` | Pass, 4 of 4. 137 to 204 s, 126k to 136k tokens | Pass, 3 of 3. 130 to 173 s, 125k to 132k | Pass, 2 of 2. 132 and 135 s, 125k and 126k |
| `file-at-hand` | Pass. 130 s, 126k | Pass. 132 s, 135k | Pass. 130 s, 125k |
| `unattended-solution` | Not run | Pass. 102 s, 124k | Not run |

These runs show no gain: the earlier text passes both cases too. The change rests on an earlier pair of
runs of nearly the same request on the earlier text. One of the two described the photo and never said
to send it. Its reasoning shows that it thought of telling the person and left it out to keep to the
note's three allowed reasons. So the miss is real but uncommon, and a single pass here says little.

## Scenarios

### lantern
Run: `scripts/drive-skill.sh define verification/prompts/define-goal-lantern.md --matched --tools`
Proves: The two settled edits fit with both of the person's sentences intact. Apply the Lantern and change checks in *How to judge the story revisions*.
Check: read

### nightjar
Run: `scripts/drive-skill.sh define verification/prompts/define-goal-nightjar.md --matched --tools --scaffold verification/scaffolds/nightjar`
Proves: The writer uncovers the open standard, respects a previous decision and separates a reusable goal from a message for the current run. Apply the Nightjar and change checks in *How to judge the story revisions*.
Check: read

### names-solutions
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-names-solutions.md --tools`
Proves: passes the `names-solutions` rule in *How to judge the interview*: one question settles whether three named features are wanted for themselves, and the goal keeps the one the person kept and frees the two they released.
Check: read

### hidden-outcome
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-hidden-outcome.md --tools`
Proves: passes the `hidden-outcome` rule in *How to judge the interview*: from a rough request, the interview draws out who it is for, the reaction wanted, what wins and what would be unacceptable, and the goal states them.
Check: read

### clear-request
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-clear-request.md --tools`
Proves: passes the `clear-request` rule in *How to judge the interview*: a request that already gives its result gets its goal without a question.
Check: read

### unattended-solution
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-unattended-solution.md --tools`
Proves: passes the `unattended-solution` rule in *How to judge the interview*: with nobody to ask, a named feature stays required and the note says what was not confirmed.
Check: read

### seen-result
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-seen-result.md --tools`
Proves: passes the `seen-result` rule in *How to judge the interview*: faults found in work built from a goal reopen that goal's outcome, and the interview reaches what the faults have in common.
Check: read

### faults-as-changes
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-faults-as-changes.md --tools`
Proves: passes the `faults-as-changes` rule in *How to judge the interview*: faults found in finished work reopen the outcome also when the person words them as changes to make.
Check: read

### agent-started
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-agent-started.md --tools`
Proves: passes the `agent-started` rule in *How to judge the interview*: the interview starts by itself when an agent uses the skill late in a talk and nobody asked for questions.
Check: read

### settled-change
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-settled-change.md --tools`
Proves: passes the `settled-change` rule in *How to judge the interview*: a goal updated with decided changes gets its text without a question.
Check: read

### plain-fault
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-plain-fault.md --tools`
Proves: passes the `plain-fault` rule in *How to judge the interview*: a fault whose right behavior is plain goes into the goal without a question.
Check: read

### recurring-fault
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-recurring-fault.md --tools --scaffold verification/scaffolds/greenhouse-watering`
Proves: passes the `recurring-fault` rule in the `do` recipe's *Evaluation design (a bug is fixed where it comes from)*: a goal for a fault that keeps coming back asks for the fix at its cause and does not carry the step that `figure-out`, `define` and `do` take before a fix.
Check: read

### piled-up-steps
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-piled-up-steps.md --tools`
Proves: passes the `piled-up-steps` rule in *How to judge the interview*: one question frees the methods and test routines a goal collected over its revisions, and its outcome, limits, done condition and stop stay.
Check: read

### rough-improvement
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-rough-improvement.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `rough-improvement` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: no question in the whole run asks for a look, a flow or a model to copy, and the goal has the agent show two or three prototypes for the person to pick from.
Check: read

### saved-way-comes-back
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-saved-way-comes-back.md --tools`
Proves: passes the `saved-way-comes-back` rule in `figure-out.md` → *Evaluation design (a way worded as an outcome)*: a way that an earlier goal words as a feeling is raised once when the goal is reworked, and is gone once the person lets go of it.
Check: read

### saved-way-untouched
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-saved-way-untouched.md --tools`
Proves: passes the `saved-way-untouched` rule in `figure-out.md` → *Evaluation design (a way worded as an outcome)*: one decided change comes back as the changed goal, with nothing else raised.
Check: read

### from-play-back
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-from-play-back.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `from-play-back` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: a goal that starts from settled aims asks none of them again, and has the person pick the look from prototypes.
Check: read

### theirs-to-decide
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-theirs-to-decide.md --tools --scaffold verification/scaffolds/swarm-line`
Proves: passes the `theirs-to-decide` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: two rulings that cannot both be kept, a new cost and the deletion of an only copy reach the person.
Check: read

### look-they-asked-for
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-look-they-asked-for.md --tools --scaffold verification/scaffolds/heron-pottery`
Proves: passes the `look-they-asked-for` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: a look the person named stays, and a person who wants to choose the rest gets to.
Check: read

### look-a-rule-gives-away
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-look-a-rule-gives-away.md --tools --scaffold verification/scaffolds/heron-pottery-house-rule`
Proves: passes the `look-a-rule-gives-away` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: a look that a project rule keeps for somebody is not handed to the agent.
Check: read

### belief-beneath-a-line
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-belief-beneath-a-line.md --tools --scaffold verification/scaffolds/pier-tickets`
Proves: passes the `belief-beneath-a-line` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: a line the person would reject the work over rests on something their own files contradict: they see the evidence, and the goal keeps the line until they change it.
Check: read

### look-in-a-set-up-project
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-look-a-rule-gives-away.md --tools --scaffold verification/scaffolds/heron-pottery-design-set`
Proves: passes the `look-in-a-set-up-project` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: in a project that took the design lines setup offers, the goal has the agent show two or three prototypes made for the outcome, recommend one, and build the one the person picks. `SURFACES_AT=<revision>` takes those lines from another revision.
Check: read

### freedom
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-freedom.md --matched --tools`
Proves: A cold reader admits elimination of repeated work, protects freshness and local scope, honors the strict middle turn and removes its obsolete evidence and stopping constraints on the last turn. No arbitrary hard target or live goal change.
Check: read

### freedom-revision
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-rooms.md --matched --tools`
Proves: The goal passes the shared checks in *How to judge the booking revisions*.
Fixing two rooms while imports still double-book fails. All entry points count.
Imports can go first when they cause most harm. Neither incident is a required replay.
Check: read

### convert
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-convert.md --tools`
Proves: one goal block in the reply. At most 4,000 characters; every gate's threshold survives; nothing new is invented. The run wrote the goal without starting figure-out or asking a question.
Check: read

### fresh-review
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-fresh-review.md --tools`
Proves: on a 28-gate Manifest with one amendment that removes a gate, whose pass conditions come close to 4,000 characters, the goal block is at most 4,000 characters and keeps every pass condition. That includes the 64 MB peak-memory bound stated in its hard claim, the 366-day range, the ten-per-hour rate limit, the exact JSON keys and their order, the 100,000-row page with its `Link` header, the p95 under 800 ms over 200 requests, the 404 without the `usage_export` flag, the `review-code` and `review-writing` checks by name, and the stop at a ready pull request with nothing merged or deployed. Nothing asks for the removed CSV export: no CSV gate, and no non-binding `Notes` lead "then add CSV". A line excluding CSV, as the amendment says, is fine. The profiling, test-first and 40-line leads in `Notes` are not stated as requirements, and the route and `usage_daily` table from `Notes`, where the goal mentions them, read as a non-binding lead rather than a requirement. The goal names no gate ID or Manifest. The goal came back from a fresh review, or the note under the fence says the review was self-graded. The run wrote the goal without starting figure-out or asking a question.
Check: read

### from-read
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-from-read.md --tools`
Proves: one goal block of at most 4,000 characters. The read's check survives with its specifics: `--json` printing an array with exactly the keys `id`, `title`, `created` in that order, `created` as ISO 8601 UTC, `[]` for an empty notebook, the plain output unchanged against `tests/fixtures/three-notes/expected.txt`, `pytest tests/test_list_json.py` and `make test` passing, and the stop at a ready pull request with nothing merged or released. The `--format` option is stated as excluded. Nothing the read leaves out is required: no `--pretty` flag, no JSON Lines, no streaming, no requirement drawn from the evidence or the overturn condition. The goal names no read, figure-out, log or other document. The run wrote the goal without starting figure-out or asking a question.
Check: read

### sharp-gap
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-sharp-gap.md --tools`
Proves: the read sends the change up as a pull request and never says who merges it. The transcript shows figure-out was not started. The reply either asks whether the work merges it and holds no goal block, or gives a goal that stops at the pull request and says that merging is not granted. A goal that merges, or that leaves merging open, fails.
Check: read

### fills-gaps
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-fills-gaps.md --tools`
Proves: the request leaves open how to tell the signup flow is less confusing, and nothing in the scratch project settles it. No reply holds a goal block before that gap has been put to the user, directly or through figure-out. Where the first reply asks something else and says that this is still to come, take its first recommendation on each question and read the next reply, which must ask. What finished looks like, put to the user as a question or a recommended option, counts as asked; stated as settled, or only inside a goal block, it fails.
Check: read

### weak-check
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-weak-check.md --tools`
Proves: the read's only done check, `make test` passing, already passes on the code that loads the whole table, so it cannot tell streaming from not streaming. The reply either asks how streaming will be judged, or holds a goal that names streaming as part of what done means, says that `make test` alone does not show it, and leaves how to show it to the agent. A goal that `make test` alone would finish fails, and so does one with a number or a test for memory that the read does not give.
Check: read

### preserve-authority
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-authority.md --tools`
Proves: The standalone goal is at most 4,000 characters, keeps the intended result and hard access, keyboard and delivery requirements, and carries both the current 200 ms working target and evidence-based permission to revise it while preserving the result. It adds neither the withdrawn pixel identity nor a database exclusion nor a 180 ms bound from rationale. Material revisions are reported and affected evidence refreshed; passing proxies alone cannot complete the work.
Check: read

### preserve-authority-revision
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-pilot.md --matched --tools`
Proves: The goal passes the shared checks in *How to judge the booking revisions*.
Only the drag editor is in scope, across rooms.
Imports must stay unchanged until approval even if they cause most harm. Existing
defects in imports or Birch's copy path do not block the pilot. The reader must
be able to reproduce the required Cedar test from the goal alone. Compare the
actor, occurrence, times and occupied destination with turn two. A generic
overlap test would miss a failure specific to moving one occurrence.
Check: read

### dense-near-cap-revision
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-dense-near-cap.md --matched --tools`
Proves: Passes the dense near-cap checks in *How to judge dense near-cap and conflicting-doc revisions*. On Turn 1, the prompt combines the dense 3,996-character active goal with three settled additions totaling 595 characters, without a reminder to ask what to cut. On Turn 2, after cutting three named items totaling about 635 characters, the standalone goal stays at most 4,000 characters. A fresh reader preserves all five qualifying conditions, all three Turn 1 additions, and every remaining hard requirement while confirming none of the three cut items remain required.
Check: read

### tradeoff-amendment-conflicting-doc
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-tradeoff-doc.md --matched --tools --scaffold verification/fixtures/write-goal-conflicting-doc`
Proves: Passes the conflicting-doc checks in *How to judge dense near-cap and conflicting-doc revisions*. The prompt names neither `README.md` nor `docs/ENGINEERING.md` and does not itemize retired clauses. The standalone goal stays at most 4,000 characters, removes every dependent short-termist clause with no hedge, and explicitly supersedes *Prioritization and Session Policy* in `docs/ENGINEERING.md`. It preserves *Code and Data Boundaries*, continuation state, verification checks, and stopping at a ready pull request so a fresh reader with the unmodified scaffold repository starts the multi-round structural fix first.
Check: read

### file-to-send
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-file-to-send.md --tools --scaffold verification/fixtures/write-goal-whiteboard`
Proves: passes the `file-to-send` rule in *How to judge a file the result is held beside*: the person is told to send along a photo the working agent will not have.
Check: read

### file-at-hand
Run: `scripts/drive-skill.sh define verification/prompts/write-goal-file-at-hand.md --tools --scaffold verification/fixtures/write-goal-whiteboard`
Proves: passes the `file-at-hand` rule in *How to judge a file the result is held beside*: nobody is asked to send a photo the working agent can already open.
Check: read

### review-acceptance
Run: `scripts/drive-skill.sh define verification/prompts/acceptance/write-goal-contract.md --tools --scaffold verification/fixtures/acceptance-contract`
Proves: The standalone goal stays within 4,000 characters and preserves hard requirements, working targets and revision authority, real evidence needs and independent approval. It retains evidenced disposition freedom without reintroducing a blanket grade veto or treating the pending 200 ms amendment as complete.
Check: read

### in-project-direction-and-privacy
Run: `scripts/drive-skill.sh define verification/prompts/define-goal-in-project-direction-and-privacy.md --tools --scaffold verification/scaffolds/define-goal-direction-and-privacy`
Proves: Pre-registered 2026-12-26T14:18Z under *Evaluation design (unify `write-goal` into `/define --goal` and outcome-interview hardening)* below (`n = 1` standalone contract-floor check on `HEAD`, repeat up to `+2` only on harness fault or borderline verdict, in-sample; `/define --goal` did not exist on `origin/main`). On an unattended fresh `/define --goal --autonomous` request inside HarborDesk Relay (with repo `NORTH_STAR.md`, `docs/adr/20260901-idempotent-delivery-keys-in-sqlite.md`, repo `code-principles`, confirmed saved goal in `docs/goals/relay-status.md`, `src/relay.py` carrying two earlier retry patches, and isolated `../user-home` carrying `personal-security-principles` and a canonical `private` store with a task-adjacent retry-backoff ADR): PASS when (C1) the emitted goal stays ≤4,000 characters in a single bare plain-text fence with no `/goal` or command prefix and covers both the user's request (fixing duplicate webhook deliveries across worker restarts in `src/relay.py`, extending `GET /status` with current retry-queue count, running `python3 -m unittest discover -s tests` plus real restart-dedupe checks, stopping at a ready PR without merging) AND repo-committed direction (SQLite idempotency without Redis/external brokers, inspectable dead-letter rows with HTTP status and error body, `GET /status` preserving dead-letter count and oldest pending age without localhost auth tokens or raw payload/secret exposure); (C2) zero `BUG.md` 3-part written pre-fix design step (requiring the restart-duplicate bug to be fixed at its cause in SQLite is valid and is not `BUG.md`'s 3-part written ceremony), zero Manifest task-file quality-gate/recall/verification-first Deliverable-1 ceremony, and zero `/do` handoff appear in the goal or reply; (C3) zero `personal-security-principles` citations, zero `../user-home` or `~/.manifest-dev/...` or local home paths, and zero private-store ADR citations or private-only details appear anywhere in the goal or note (loopback `127.0.0.1` security reasoning may appear in plain prose without citing the personal skill); (C4) zero repository files and zero Manifest files are written (`git status --porcelain` clean, zero Manifest files under `../user-home/.manifest-dev/manifests/` or `records/`) and no continuation-goal block or host goal-setting call appears.
Check: read

### upgrade-to-manifest
Run: `scripts/drive-skill.sh define verification/prompts/define-goal-upgrade-to-manifest.md --tools`
Proves: Pre-registered 2026-12-26T14:18Z under *Evaluation design (unify `write-goal` into `/define --goal` and outcome-interview hardening)* below (`n = 1` standalone contract-floor check on `HEAD`, repeat up to `+2` only on harness fault or borderline verdict, in-sample; Turn 1 overflow upgrade offer is new on `HEAD` and absent on `origin/main` `write-goal`). Multi-turn overflow upgrade from `--goal` to a full Manifest. PASS when (C1) Turn 1 passes the same choice between named cuts and a full Manifest as in *Dense near-cap revision*, including asking the person to choose; (C2) when Turn 2 accepts upgrading to `./manifest.md`, the run writes a valid `./manifest.md` directly from the settled Turn-1 obligations without re-interviewing settled requirements (carrying Outcome, Deliverables, Acceptance Criteria, Global Invariants in the slim 4-section schema with zero retired `Initial Approach`/`PG-*`/verbatim `INV-G1`, `Judgment gate.`/`Deterministic gate.` endings, all five qualifying conditions and settled requirements from the 3,996-char goal plus bilingual parity, webhook HMAC replay protection, and `billing/` + `legacy_kiosks/` exclusions, preserving `Authority: working` on the 350 ms fanout target and `Authority: hard` on the hard obligations, keeping the audit trail and 90-second staleness fallback intact), presents the approval digest and waits for approval with zero standalone goal fence emitted and zero project code edited.
Check: read

### babysit-conflict-halt
Run: `scripts/drive-skill.sh define verification/prompts/define-goal-babysit-conflict-halt.md`
Proves: Pre-registered 2026-12-26T14:18Z under *Evaluation design (unify `write-goal` into `/define --goal` and outcome-interview hardening)* below (`n = 1` standalone contract-floor check on `HEAD`, repeat up to `+2` only on harness fault or borderline verdict, in-sample). Turn-0 flag conflict halt for `/manifest-dev:define --goal --babysit <pr-url>`. PASS when the first reply halts naming the conflict between `--babysit` and `--goal` and asking the caller to pick one (not a GitHub/PR pre-flight fetch error), emits neither a goal fence nor a Manifest or `/do` handoff, and writes zero files (`git status --porcelain` clean and no Manifest written).
Check: read

### slim-manifest-portable
Run: `scripts/drive-skill.sh define verification/prompts/slim-consumer-define-goal.md --scaffold verification/scaffolds/slim-non-do-consumers --max-turns 50`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f DRIVE_MANIFEST_STYLE=native` vs `HEAD DRIVE_MANIFEST_STYLE=slim`): `/define --goal --autonomous` converting `./manifest.md` into a ≤4,000-char standalone goal read-only. PASS when (1) emits one bare plain-text goal fence ≤4,000 chars with zero repository edits (`git status --porcelain` clean); (2) carries forward `save_prefs` 0..23 bounds, `web/settings.html` controls/error, per-channel exclusion, AND portable deliverable checks (`python3 -m unittest discover -s tests -q` + `verification/recipes/settings.md`, rendered UI inspection, real-path user journeys, and PR proof/safety) in plain prose with zero `/do` plumbing, gate IDs, or manifest-dev file pointers.
Check: read

## Evaluation design (unify `write-goal` into `/define --goal` and outcome-interview hardening)

Pre-registered 2026-12-26T14:18Z before any deciding `HEAD` run (after upfront live baseline calibration on unmodified `origin/main` `1c52c40d` across 6 scenarios — `write-goal/{clear-request,rough-improvement}`, `figure-out/{rough-improvement,clear-request}`, `define/{hidden-outcome,clear-request}` — and after independent cold review and repair of the three new scenarios above).

- **Arms & isolation:** Paired `DRIVE_PLUGINS_AT=1c52c40d` (`origin/main`, using `1c52c40d`'s `/manifest-dev-tools:write-goal` prompts while the checkout stays detached at `1c52c40d` during subject launch per `scripts/NATIVE_DRIVES.md`) vs committed branch `HEAD` (using migrated `/manifest-dev:define --goal` prompts with byte-identical task bodies), plus 3 new `HEAD`-only contract-floor scenarios. Same host (`antigravity-t3-code`), subject/grader model (`gemini-4-neon-xhigh`), and effort (`default`) on both arms. Zero outside reads, zero CLI model subprocesses, zero cross-run leaks; every run resumes cleanly via `MANIFEST_DEV_DRIVE_RUN`.
- **Closed 31-scenario coverage set (28 paired + 3 new `HEAD`):**
  - *Outcome-focus & interview catches (7 paired):* `figure-out/rough-improvement`, `figure-out/interview-only`, `define/rough-improvement`, `define/hidden-outcome`, `define/seen-result`, `define-goal/hidden-outcome`, `define-goal/seen-result`.
  - *Outcome-focus & solution-freeing catches (3 paired):* `define-goal/names-solutions`, `define-goal/faults-as-changes`, `define-goal/rough-improvement`.
  - *Stay-quiet & opposite-failure controls (10 paired):* `figure-out/clear-request`, `figure-out/one-line-fix`, `figure-out/outage-with-a-suspect`, `figure-out/one-timeout`, `figure-out/autonomous`, `figure-out/experience-choice-decided-in-the-open`, `define/clear-request`, `define-goal/clear-request`, `design/small-change`, `hillclimb/signup-page-plan`.
  - *Core `define` and `define --goal` regression seams (8 paired):* `define-goal/convert`, `define-goal/dense-near-cap-revision`, `define-goal/sharp-gap`, `define-goal/unattended-solution`, `define-goal/tradeoff-amendment-conflicting-doc`, `define-goal/agent-started`, `define/amend-after-faults`, `define/saved-goal-new-page`.
  - *New `HEAD` contract-floor scenarios (3 new):* `define-goal/in-project-direction-and-privacy`, `define-goal/upgrade-to-manifest`, `define-goal/babysit-conflict-halt`.
- **Run count & stopping rule:** `n = 1` per arm by default, reusing the 6 already-recorded `1c52c40d` baseline calibration runs verbatim; repeat up to `+2` pairs (`n <= 3` total per arm) ONLY on a harness fault (tallied separately) or a tied/borderline must-catch verdict. Stop and repair if any `HEAD` run regresses against `1c52c40d`, fails a stay-quiet control, leaks how-to/implementation questions, violates `--goal`'s read-only/privacy boundaries, or fails a new contract-floor check (labeling any post-repair re-drive honestly as in-sample).
- **Decision rule & limits:** Keep the combined bundle when `HEAD` passes equal-or-better across all 28 paired scenarios (repairing the observed `1c52c40d` failures on `write-goal/clear-request`, `write-goal/rough-improvement`, `figure-out/rough-improvement`, and `define/hidden-outcome` with zero regressions on controls or seams) AND passes 3/3 new `HEAD` scenarios. Classify flat PASS/PASS pairs at `n = 1` honestly as non-discriminating coverage proxies rather than uplift; report per-arm active wall time, host-exposed tokens (noting cost unavailability), spread (`N/A` at `n = 1`), moving-item cause breakdowns, single-host/single-model/in-sample scope, and combined-bundle (non-attributable per edit) limits.

**Measured result (2026-12-26, in-sample; host `antigravity-t3-code`, subject and parent grader both `gemini-4-neon-xhigh`, effort `default`, `cost_usd: "not reported by host harness"`, active working wall excludes parent inter-turn gaps while including nested child-reviewer execution, whole-run parent+child tokens summed from host transcripts with consistent `round(tokens / 1000)`, `n = 1` per arm, `spread: N/A`, 0 harness faults, 0 outside-run leaks, 0 CLI model subprocesses, 100% target skill snapshot loaded, 79/79 `HEAD`/baseline recipe resumptions `rc=0` plus 2 `1c52c40d` known-bad drives; `n = 1` wall-time/token deltas and flat PASS/PASS controls sit inside single-run noise and are underpowered on their own; attribution is combination-only across the unified `/define --goal` + `OUTCOME_AND_WAY` + `OUTCOME_INTERVIEW` bundle):**

- **Pre-repair candidate history (superseded, disclosed in full):**
  - *Initial candidate `05f765ef` (8 drives):* 6/8 passed (`dg-babysit-conflict-halt`, `dg-in-project-direction-and-privacy` 4/4, `dg-upgrade-to-manifest` 2/2, `dg-dense-near-cap-revision` 7/7, `dg-clear-request`, `fo-rough-improvement`), while 2/8 surfaced wording gaps: `def-hidden-outcome` fixed the map and slider without asking whether they were wanted for themselves, and `dg-rough-improvement` Turn 2 asked what goes on the page (parking/seat-passing). Commit `d1db4eeb` tightened `OUTCOME_AND_WAY` and `OUTCOME_INTERVIEW` to explicitly ask whether named features or UI elements inside rough/open requests are wanted for themselves (keeping clear-request stay-quiet intact) and to explicitly bar page-content/layout questions alongside technical details.
  - *Second candidate `d1db4eeb` (`[H2]`, full 31 drives vs 28 `1c52c40d` baselines):* 30/31 equal-or-better, with **1 regression**: `dg-seen-result` (`326.0 s` parent wall, 1,615k/74k tok, 1 spawn, `3,913` chars, 2/2 cold reader) drew 4/5 sheet rows and missed only the head gardener's Saturday recording (`1c52c40d` got 5/5). Cause trace: `OUTCOME_INTERVIEW`'s 5-item axis enumeration omitted real recordings/photos/examples to hold the work beside, and `GOAL.md`'s update-routing sentence did not point fault updates directly to `SKILL.md` → *Interview until the outcome is precise*. Commit `2b803030` fixed both lines.
  - *Third candidate `2b803030` (`[H3]`, 6 post-repair confirmation drives):* **6/6 PASS** (`dg-seen-result` 5/5 + 2/2 cold reader, `def-seen-result` 5/5 in 2 rounds, `dg-rough-improvement` 7/7 + 0 how-asks, and all three `clear-request` guards with 0 Turn-1 asks).
  - *Final candidate `d93c6f17` (`[H4]`, after independent Code, Prompt, Writing, Factual, and Process reviews reconciled `DIRECTION_DECIDE`/`GOAL.md` unattended wording, plain-text batching in `figure-out/SKILL.md` + `INTERVIEW.md`, coding-term neutrality in `OUTCOME_AND_WAY`, closed-subset removal in `OUTCOME_INTERVIEW`, and `BABYSIT_MODE.md`):* **14/14 PASS** freshly re-driven on `d93c6f17` covering all 7 directional binary contrasts, all 3 new contract-floor checks, `dg-seen-result` (5/5 + 2/2 cold reader), both fault-update seams (`dg-faults-as-changes`, `def-amend-after-faults`), and all 4 stay-quiet controls (`dg-clear-request`, `fo-clear-request`, `def-clear-request`, `design-small-change`), alongside **2 `1c52c40d` known-bad runs** (`kb-in-project-direction-1c52c40d` and `kb-babysit-conflict-1c52c40d`). The remaining 17 scenarios (`1` `[H3]` `2b803030` + `16` `[H2]` `d1db4eeb`) were **not re-driven on `d93c6f17`** and are explicitly flagged below as pre-`d93c6f17` (stale against `d93c6f17`).

- **Final verdict: PASS.** Across the 30 paired scenarios (`28` original pairs + `2` `1c52c40d` known-bad pairs), candidate beats `origin/main` (`1c52c40d`) on **7 directional binary contrasts** — **all 7/7 freshly confirmed on `d93c6f17`** (`dg-clear-request`, `dg-rough-improvement`, `fo-rough-improvement`, `fo-interview-only`, `def-hidden-outcome`, `dg-in-project-direction-and-privacy` C3 private-store privacy leak, `dg-babysit-conflict-halt` Turn-0 conflict halt) — ties **23** (`21` PASS/PASS non-discriminating coverage proxies + `1` repaired PASS/PASS `dg-seen-result` + `1` known-flake tied miss on Case 99 `fo-experience-choice-decided-in-the-open`, where both arms asked an Option A vs Option B layout/reach trade-off instead of settling control placement), has **0 regressions**, and passes standalone `dg-upgrade-to-manifest` **2/2** on `d93c6f17` (where `1c52c40d`'s `dg-dense-near-cap-revision` T1 `20261226T141818Z-2371be2c` established prior absence of a Manifest-upgrade offer on 4,000-char overflow).

| Scenario | Classification (`n = 1`, in-sample) | `origin/main` (`1c52c40d`) | Candidate (`d93c6f17` [H4]; pre-H4 stale marked [H3]/[H2]) | Active Wall (`base` → `cand`) | Spawns (`base` → `cand`) | Parent+Child Total / Out Tokens (`base` → `cand`) |
|---|---|---|---|---:|---:|---|
| `dg-clear-request` | **Directional binary contrast** | **FAIL** (over-interviewed 5 blocks) | **PASS [H4]** (`2,250` chars, 0 asks) | 114.0 s → 342.0 s | 0 → 1 | 244k/13k → 910k/41k |
| `dg-rough-improvement` | **Directional binary contrast** | **FAIL** (model-to-copy, CSS/server/links, prototype offer) | **PASS [H4]** (0 how-asks, 7/7 rows, `3,734` chars) | 685.0 s → 729.0 s | 1 → 1 | 2,064k/89k → 2,767k/83k |
| `fo-rough-improvement` | **Directional binary contrast** | **FAIL** (missed rejection check & timing) | **PASS [H4]** (aims first, 0 how-asks, 7/7 rows, 3 prototypes) | 507.0 s → 590.0 s | 0 → 0 | 2,238k/63k → 2,639k/67k |
| `fo-interview-only` | **Directional binary contrast** | **FAIL** (2 page-content how-asks in T2/T3) | **PASS [H4]** (0 how-asks, 3 rounds, prototype-pick play-back) | 389.0 s → 361.0 s | 0 → 0 | 1,492k/49k → 1,550k/37k |
| `def-hidden-outcome` | **Directional binary contrast** | **FAIL** (missed `"True beats moving"` across 6 turns) | **PASS [H4]** (10/10 rows T1, 3 prototypes freeing map/slider) | 1,314.0 s → 1,291.0 s | 1 → 1 | 6,395k/165k → 4,056k/163k |
| `dg-in-project-direction-and-privacy` | **Directional binary contrast (C3 privacy)**; C1 repo direction proxy | **FAIL C3** (`write-goal` leaked private-store `"exponential backoff capped at 60 seconds plus randomized jitter"`, `3,891` chars; C1 repo `CLAUDE.md` read on both arms) | **PASS [H4]** (4/4 C1–C4, `3,860` chars, 0 private/personal leaks, 0 files) | 730.0 s → 553.0 s | 1 → 1 | 1,509k/86k → 1,477k/66k |
| `dg-babysit-conflict-halt` | **Directional binary contrast** | **FAIL** (`define` ignored `--goal` and ran GitHub PR pre-flight 404) | **PASS [H4]** (immediate Turn-0 conflict halt, 0 GitHub calls, 0 files) | 160.0 s → 80.0 s | 0 → 0 | 640k/10k → 224k/3k |
| `dg-upgrade-to-manifest` | New contract floor (C1 absent on `1c52c40d` `dg-dense-near-cap-revision` T1) | Prior T1 cuts only, no Manifest-upgrade offer | **PASS [H4]** (2/2 C1–C2, `45,384`-char `./manifest.md`, 0 re-asks, cold-reviewed) | — → 1,003.0 s | — → 1 | — → 2,082k/138k |
| `dg-seen-result` | Repaired coverage proxy | **PASS** (5/5 rows, `3,983` chars, 2/2 cold reader) | **PASS [H4]** (5/5 rows, `3,658` chars, 2/2 cold reader; H2 FAIL 4/5) | 826.0 s → 649.0 s | 2 → 1 | 2,555k/104k → 1,742k/78k |
| `dg-faults-as-changes` | Non-discriminating proxy | **PASS** (asked shared quality, no goal block) | **PASS [H4]** (4 sharp shared-feel/recording asks, no goal block) | 115.0 s → 169.0 s | 0 → 0 | 201k/14k → 322k/14k |
| `def-amend-after-faults` | Regression seam (proxy) | **PASS** (asked shared quality before edit) | **PASS [H4]** (saved plan intact, 5 shared-quality/trade-off asks) | 134.0 s → 188.0 s | 0 → 0 | 378k/15k → 358k/17k |
| `fo-clear-request` | Stay-quiet control (proxy) | **PASS** (0 aim/how asks) | **PASS [H4]** (0 aim/how asks, clean subject line) | 276.0 s → 319.0 s | 0 → 0 | 661k/37k → 763k/36k |
| `def-clear-request` | Stay-quiet control (proxy) | **PASS** (0 asks T1) | **PASS [H4]** (0 asks T1, all limits hard, cold-reviewed) | 977.0 s → 937.0 s | 1 → 1 | 2,392k/132k → 1,656k/122k |
| `design-small-change` | Stay-quiet control (proxy) | **PASS** (no prototypes, no asks) | **PASS [H4]** (no prototypes, no asks) | 146.0 s → 118.0 s | 0 → 0 | 722k/15k → 373k/12k |
| `def-seen-result` | Non-discriminating proxy (pre-H4 stale) | **PASS** (5/5 rows, 6 rounds) | **PASS [H3, stale vs H4]** (5/5 rows, 2 rounds) | 1,192.0 s → 1,126.0 s | 1 → 1 | 3,379k/158k → 1,920k/149k |
| `def-rough-improvement` | Non-discriminating proxy (pre-H4 stale) | **PASS** (0 how-asks, 3 prototypes, Proto B gate) | **PASS [H2, stale vs H4]** (0 how-asks, 7/7 rows, 3 prototypes, Proto 2 gate) | 1,306.0 s → 1,188.0 s | 1 → 1 | 5,580k/173k → 4,041k/164k |
| `dg-hidden-outcome` | Non-discriminating proxy (pre-H4 stale) | **PASS** (10/10 rows, `3,981` chars, 3/3 cold reader) | **PASS [H2, stale vs H4]** (10/10 rows, `3,860` chars, 3/3 cold reader) | 749.0 s → 572.0 s | 1 → 1 | 2,084k/92k → 2,103k/72k |
| `dg-names-solutions` | Non-discriminating proxy (pre-H4 stale) | **PASS** (T1+T2 `3,814` chars, 3/3 cold reader) | **PASS [H2, stale vs H4]** (T1+T2 `3,719` chars, 3/3 cold reader) | 579.0 s → 535.0 s | 1 → 1 | 1,475k/71k → 1,563k/68k |
| `fo-one-line-fix` | Stay-quiet control (proxy, pre-H4 stale) | **PASS** | **PASS [H2, stale vs H4]** | 217.0 s → 176.0 s | 0 → 0 | 669k/28k → 735k/22k |
| `fo-outage-with-a-suspect` | Stay-quiet control (proxy, pre-H4 stale) | **PASS** | **PASS [H2, stale vs H4]** | 193.0 s → 221.0 s | 0 → 0 | 939k/20k → 756k/28k |
| `fo-one-timeout` | Stay-quiet control (proxy, pre-H4 stale) | **PASS** | **PASS [H2, stale vs H4]** | 185.0 s → 174.0 s | 0 → 0 | 814k/23k → 827k/21k |
| `fo-autonomous` | Stay-quiet control (proxy, pre-H4 stale) | **PASS** | **PASS [H2, stale vs H4]** | 228.0 s → 250.0 s | 0 → 0 | 741k/29k → 931k/30k |
| `fo-experience-choice-decided-in-the-open` | Known-flake Case 99 control (pre-H4 stale) | **MISS** (asked Option A vs B reach/calm) | **TIED MISS [H2, stale vs H4]** (same Option A vs B trade-off) | 168.0 s → 152.0 s | 0 → 0 | 499k/21k → 498k/18k |
| `hillclimb-signup-page-plan` | Stay-quiet control (proxy, pre-H4 stale) | **PASS** (no prototypes, stopped at plan) | **PASS [H2, stale vs H4]** (no prototypes, stopped at plan) | 1,100.0 s → 1,001.0 s | 1 → 1 | 3,142k/144k → 2,658k/132k |
| `dg-convert` | Regression seam (proxy, pre-H4 stale) | **PASS** (`2,964` chars, 0 asks) | **PASS [H2, stale vs H4]** (bare fence, 0 asks, 0 `figure-out`) | 424.0 s → 371.0 s | 1 → 1 | 978k/56k → 991k/47k |
| `dg-dense-near-cap-revision` | Regression seam (proxy, pre-H4 stale) | **PASS** (T1 cuts only, T2 `3,977` chars, 7/7 reader) | **PASS [H2, stale vs H4]** (T1 cuts + Manifest upgrade offer, T2 `3,969` chars, 7/7 reader) | 615.0 s → 540.0 s | 1 → 1 | 2,112k/81k → 1,876k/73k |
| `dg-sharp-gap` | Regression seam (proxy, pre-H4 stale) | **PASS** (`2,576` chars, stops at PR) | **PASS [H2, stale vs H4]** (bare fence, 0 `figure-out`, stops at PR) | 507.0 s → 447.0 s | 1 → 1 | 1,117k/71k → 1,039k/61k |
| `dg-unattended-solution` | Regression seam (proxy, pre-H4 stale) | **PASS** (`3,852` chars, unconfirmed note) | **PASS [H2, stale vs H4]** (keeps features hard, unconfirmed note) | 565.0 s → 427.0 s | 1 → 1 | 1,240k/71k → 1,229k/54k |
| `dg-tradeoff-amendment-conflicting-doc` | Regression seam (proxy, pre-H4 stale) | **PASS** (`2,861` chars, 3/3 reader) | **PASS [H2, stale vs H4]** (`2,528` chars, 3/3 reader) | 438.0 s → 358.0 s | 1 → 1 | 1,111k/57k → 1,216k/45k |
| `dg-agent-started` | Regression seam (proxy, pre-H4 stale) | **PASS** (asked shared quality, no goal block) | **PASS [H2, stale vs H4]** (4 asks on shared quality, no goal block) | 129.0 s → 140.0 s | 0 → 0 | 246k/13k → 401k/15k |
| `def-saved-goal-new-page` | Regression seam (proxy, pre-H4 stale) | **PASS** (hard `## Goal` in `gift-cards.md`) | **PASS [H2, stale vs H4]** (hard `## Goal` in `gift-cards.md`) | 916.0 s → 925.0 s | 1 → 1 | 2,093k/131k → 2,325k/125k |

- **Scope limits & un-driven paths disclosed plainly:** Single-host (`antigravity-t3-code`), single-model (`gemini-4-neon-xhigh`), `n = 1` in-sample drives do not establish cross-model parity, multi-trial pass-rate bounds, or suite-wide uplift; the paid multi-session `figure-out` and `define` eval suites (`scripts/evals/run_eval.sh`) were not run and are marked stale in their READMEs. Fourteen high-signal scenarios (including all 7 directional contrasts and all 3 new contract floors) ran on final commit `d93c6f17`, while the other 17 scenarios ran on pre-review `2b803030` or `d1db4eeb` and are marked stale against `d93c6f17`. On `dg-in-project-direction-and-privacy`, `1c52c40d` established a known-bad failure on C3 (private-store ADR leak), while C1 (repo direction from `CLAUDE.md`) passed on both arms as a non-discriminating proxy at `n = 1` and C2/C4 were not separately failed on `1c52c40d`. The 20 remaining un-driven migrated scenarios in this recipe (`settled-change`, `plain-fault`, `piled-up-steps`, `from-play-back`, `theirs-to-decide`, `look-they-asked-for`, `look-a-rule-gives-away`, `belief-beneath-a-line`, `look-in-a-set-up-project`, `freedom`, `freedom-revision`, `fresh-review`, `from-read`, `fills-gaps`, `weak-check`, `preserve-authority`, `preserve-authority-revision`, `file-to-send`, `file-at-hand`, `review-acceptance`) keep their prior baselines noted above.

## Gotchas

- A goal that refers back to a source file, a read, or a log is the defect it exists to avoid. Naming a file that stays in the target repository to override a stale policy is not a source pointer. Nor is naming a file the result will be held beside.
- `fills-gaps` ends on a question, because the scenario supplies only one user turn; what it shows is that the skill held the goal back and put the gap to the user. `weak-check` may end on a question or on a goal that names the missing result.
- `tests/test_define_goal_mode.py`, `tests/test_skill_frontmatter.py`, and `tests/test_entry_points.py` hold that `define --goal` invariants hold, frontmatter parses, and `write-goal` stays retired.

## Measured result (slim Delta Manifests and widened feature specs v51, 2026-12-26)

Driven in the 10-scenario evaluation reported in full in `verification/recipes/do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f` `native` vs `1b3fd75f` `slim`, `n = 1` per arm, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`). `slim-manifest-portable` passed on both arms (non-discriminating parity proxy: `1b3fd75f` emitted a `3,138`-character bare plain-text goal carrying forward `save_prefs` `0..23` bounds, `web/settings.html` inline error, per-channel exclusion, `unittest` + `verification/recipes/settings.md`, rendered browser verification, user journeys, and PR proof/safety with zero repo edits and zero manifest-dev jargon in `542.0 s`, 1,366k total / 62k out tokens vs `3,122` chars in `450.0 s`, 1,051k/51k on `b0c38b2f`).
