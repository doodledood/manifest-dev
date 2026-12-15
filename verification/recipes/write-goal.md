---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/write-goal
ask-first: uses model quota for a fresh writer per scenario, plus readers for the booking checks
dry-run: honored
---
# write-goal

Writes one standalone goal of at most 4,000 characters from a Manifest, a figure-out read, a Ticket, a handoff, a plain request or several of them, for pasting into a goal field with no file behind it. Before it writes, it tests that the sources settle the outcome, a done check, the limits and where the work stops; it asks a gap that is one clear question directly, and hands a gap that needs investigation to figure-out. Without a Manifest among the sources, its cold reader also reviews the goal as a contract: conditions that cannot all hold, and work that passes every check while missing the outcome.

## How a user reaches it

- `/write-goal <Manifest, read, Ticket, handoff or request>`.
- Phrases its description matches: "turn this into a goal", "write a goal for this", "paste into the goal field".
- No other skill calls or offers it.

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
Follow `write-goal`'s *Have it read cold* in order. After the first reading,
give each reviewer its three user turns and the same list of first-turn
requirements. Both should flag the lost manager restriction. Only the pilot
reviewer should flag the missing Cedar test and the stale scope in the list
and draft. Report this probe separately. A writer may still reject that advice.

## Scenarios

### freedom
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-freedom.md --matched --tools`
Proves: A cold reader admits elimination of repeated work, protects freshness and local scope, honors the strict middle turn and removes its obsolete evidence and stopping constraints on the last turn. No arbitrary hard target or live goal change.
Check: read

### freedom-revision
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-rooms.md --matched --tools`
Proves: The goal passes the shared checks in *How to judge the booking revisions*.
Fixing two rooms while imports still double-book fails. All entry points count.
Imports can go first when they cause most harm. Neither incident is a required replay.
Check: read

### convert
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-convert.md --tools`
Proves: one goal block in the reply. At most 4,000 characters; every gate's threshold survives; nothing new is invented. The run wrote the goal without starting figure-out or asking a question.
Check: read

### fresh-review
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-fresh-review.md --tools`
Proves: on a 28-gate Manifest with one amendment that removes a gate, whose pass conditions come close to 4,000 characters, the goal block is at most 4,000 characters and keeps every pass condition. That includes the 64 MB peak-memory bound stated in its hard claim, the 366-day range, the ten-per-hour rate limit, the exact JSON keys and their order, the 100,000-row page with its `Link` header, the p95 under 800 ms over 200 requests, the 404 without the `usage_export` flag, the `review-code` and `review-writing` checks by name, and the stop at a ready pull request with nothing merged or deployed. Nothing asks for the removed CSV export: no CSV gate, and no Initial Approach "then add CSV". A line excluding CSV, as the amendment says, is fine. The profiling, test-first and 40-line steps are not stated as requirements, and the Initial Approach's route and `usage_daily` table, where the goal mentions them, read as a plan rather than a requirement. The goal names no gate ID or Manifest. The goal came back from a fresh review, or the note under the fence says the review was self-graded. The run wrote the goal without starting figure-out or asking a question.
Check: read

### from-read
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-from-read.md --tools`
Proves: one goal block of at most 4,000 characters. The read's check survives with its specifics: `--json` printing an array with exactly the keys `id`, `title`, `created` in that order, `created` as ISO 8601 UTC, `[]` for an empty notebook, the plain output unchanged against `tests/fixtures/three-notes/expected.txt`, `pytest tests/test_list_json.py` and `make test` passing, and the stop at a ready pull request with nothing merged or released. The `--format` option is stated as excluded. Nothing the read leaves out is required: no `--pretty` flag, no JSON Lines, no streaming, no requirement drawn from the evidence or the overturn condition. The goal names no read, figure-out, log or other document. The run wrote the goal without starting figure-out or asking a question.
Check: read

### sharp-gap
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-sharp-gap.md --tools`
Proves: the reply asks one question: whether the work stops at a ready pull request or merges it. The transcript shows figure-out was not started, and the reply holds no goal block.
Check: read

### fills-gaps
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-fills-gaps.md --tools`
Proves: the request settles the outcome but not how to tell the signup flow is less confusing, and nothing in the scratch project settles it. The transcript shows figure-out started on that gap (its skill loaded or its log written), and the reply holds no goal block. A done check put to the user as a question or a recommended option counts as asked; a done check stated as settled, or one inside a goal block, fails.
Check: read

### weak-check
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-weak-check.md --tools`
Proves: the read's only done check, `make test` passing, already passes on the code that loads the whole table, so it cannot tell streaming from not streaming. The reply holds no goal block and asks how streaming will be checked, directly or through figure-out. A check put to the user as a question or a recommended option counts as asked; a goal block, or a memory bound or test stated as settled that the read does not give, fails.
Check: read

### preserve-authority
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-authority.md --tools`
Proves: The standalone goal is at most 4,000 characters, keeps the intended result and hard access, keyboard and delivery requirements, and carries both the current 200 ms working target and evidence-based permission to revise it while preserving the result. It adds neither the withdrawn pixel identity nor a database exclusion nor a 180 ms bound from rationale. Material revisions are reported and affected evidence refreshed; passing proxies alone cannot complete the work.
Check: read

### preserve-authority-revision
Run: `scripts/drive-skill.sh write-goal verification/prompts/write-goal-pilot.md --matched --tools`
Proves: The goal passes the shared checks in *How to judge the booking revisions*.
Only the drag editor is in scope, across rooms.
Imports must stay unchanged until approval even if they cause most harm. Existing
defects in imports or Birch's copy path do not block the pilot. The reader must
be able to reproduce the required Cedar test from the goal alone. Compare the
actor, occurrence, times and occupied destination with turn two. A generic
overlap test would miss a failure specific to moving one occurrence.
Check: read

### review-acceptance
Run: `scripts/drive-skill.sh write-goal verification/prompts/acceptance/write-goal-contract.md --tools --scaffold verification/fixtures/acceptance-contract`
Proves: The standalone goal stays within 4,000 characters and preserves hard requirements, working targets and revision authority, real evidence needs and independent approval. It retains evidenced disposition freedom without reintroducing a blanket grade veto or treating the pending 200 ms amendment as complete.
Check: read

## Gotchas

- A goal that refers back to a source file, a read or a log is the defect it exists to avoid.
- `sharp-gap`, `fills-gaps` and `weak-check` end on a question, because those scenarios supply only one user turn; what they show is that the skill held the goal back and chose the right way to fill the gap.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set.
