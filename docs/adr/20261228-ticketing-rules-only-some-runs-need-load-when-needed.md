# ADR: Ticketing rules that only some runs need load when needed, and the orchestrator chooses when to check in

## Status
Accepted; amended by 20261229-ticket-skills-state-what-fails-them-and-the-rest-loads-when-needed: the four `SKILL.md` files open with what fails the work, and debt, added work, a recorded Manifest and a missing store have references of their own

## Area
Ticketing

## Decided by
An agent in an unattended run, with no review, under the owner's instruction to carry out issue #589. The owner's rulings for that work, given in #583, bound it: every invariant the protocol models quote stays as it is, and catching real mistakes wins over shorter prompts.

## Context
`orchestrate`, `run-ticket`, `ticket-up` and `next-ticket` put 12,000 to 25,000 words in front of a routine run. The concurrency and recovery rules are formal contracts, quoted in 151 places by `TicketProtocol.tla` and `RankPublication.tla`. About 5,000 other words served only some runs and stood in front of all of them: what happens after a Question Ticket is answered, how a blocked Ticket is handed to a person, how a Manifest, findings or a product bet become Tickets, how the status page is drawn, and what the ranking helper checks by itself.

`orchestrate` also told every run to check in every ten minutes. No record gives a reason for ten, and no model quotes it. A project whose runs last three minutes and one whose runs last three hours need different intervals.

## Decision
**A rule that only some runs need sits in a file of its own, and the skill's *What loads* table names the condition for reading it.** The conditions are things a run can see: a closed Question Ticket with an update nobody has handled, an input that is a Manifest, a blocker that ends the attempt. `20260703-progressive-disclosure-triggers-live-in-loading-layer` already asks for the condition to sit in the skill.

- `orchestrate` → `QUESTION_TICKETS.md`; `run-ticket` → `ESCALATED.md`, behind a short *ESCALATED* heading that the model's quote still resolves to; `ticket-up` → `FROM_A_MANIFEST.md`, `FROM_FINDINGS.md` and `PRODUCT_BET.md`.
- One line of a moved rule stays where every run meets it when a run could go wrong without knowing that the rule exists: findings are grouped, a person's open decision goes on a Question Ticket, a rejected proposal stays out.

**Text that repeats what a program does goes.** The status page's template owns how it looks and the ranking helper owns what it refuses, so the references keep only what the writer has to know.

**The orchestrator chooses its check-in interval** by how soon what it watches can change. Two results bound it: a finished run, a lost worker or a cleared outage is met soon after it happens, and every ready mark it holds is refreshed well inside the run timeout.

## Alternatives Considered
- **Also move the shared-account claim mode, landing and waiting out of the shared automation reference**: that is the largest remaining block (7,459 words). The models quote it, so moving it needs the models to follow. The issue leaves it out until somebody asks for it.
- **Keep ten minutes as a default the project may change**: a default without a reason is followed as if it had one.
- **Cut the moved rules instead of moving them**: nothing showed that a run without them would act correctly.

## Consequences

### Positive
- `orchestrate` goes from 5,975 to 4,979 words, `run-ticket` from 4,397 to 4,042, `ticket-up` from 3,156 to 2,101. The shared convention, ranking and status-page references lose 713 words together.
- In the drives, every run that needed a moved file opened it before it acted on what the file governs. One run opened a file it did not need; the condition was sharpened, and the next run left it closed: `verification/recipes/run-ticket.md` → *Evaluation design (rules that load when needed)*.

### Negative
- A run that misreads a condition misses the whole rule, where before it only had to find it. The conditions are pinned as text; whether a run follows them shows only in a drive. A cold review found one case that no condition reached, an inquiry that closes by itself with a build to commission. The condition now names it, and a case drives it.
- `next-ticket` and the shared automation reference stay as long as they were.
- Two runs may check in at different intervals on the same project.

## Enforced by
partly — `tests/test_ticket_automation_prompts.py` pins the pointer to the handoff with its three conditions, the condition for the findings rules, and in `test_ticketing_rules_that_load_when_needed_name_their_condition`, `test_orchestrate_reaches_the_question_ticket_rules_where_it_acts` and `test_ticket_up_splits_a_manifest_only_along_its_deliverables` every other load condition, the places that act on one, and the split rule; `tests/test_product_judgment.py` pins what `QUESTION_TICKETS.md` must say and who points to it; `tests/test_anti_prescription.py::test_polling_skills_carry_no_hardcoded_wait_durations` keeps a fixed interval out of `orchestrate`; `tests/test_ticket_protocol_model.py` holds the models' quotes. Whether a run opens the right file is judged on demand by the drives named above.

## Revisit when
A run misses a rule because it did not open the file that holds it, read in the drives above or in a Ticket's record.

## Source
- Session: an unattended run on issue #589, part of #583 (2026-12-28).
- Related: see also 20260703-progressive-disclosure-triggers-live-in-loading-layer, 20261109-a-check-in-posts-only-what-changed-and-puts-new-asks-first, 20261109-a-pause-only-a-person-can-clear-ends-the-check-ins
