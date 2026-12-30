# ADR: Compress standalone direction blocks across 21 skills and reconcile babysit-pr's direction role

## Status
Accepted; amended by 20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed: `figure-out` carries its block in `references/DIRECTION.md` instead of `SKILL.md`, word for word; amended by 20261228-do-done-and-escalate-are-outcome-contracts-and-direction-is-read-once: `do`, `done` and `escalate` carry their blocks in a `references/DIRECTION.md` of their own, word for word; amended by 20261228-define-states-what-fails-a-contract-and-the-rest-loads-when-needed: `define` carries its block in `references/DIRECTION.md`, word for word; amended by 20261229-ticket-skills-state-what-fails-them-and-the-rest-loads-when-needed: `orchestrate`, `run-ticket`, `next-ticket` and `ticket-up` carry their block in a `references/DIRECTION.md` of their own, word for word; amended by 20261229-design-and-its-reviews-state-what-fails-them-and-the-rest-loads-when-needed: `design` and `review-design` carry their blocks in a `references/DIRECTION.md` of their own, word for word; amended by 20261229-the-reviews-state-what-fails-them-and-the-rest-loads-when-needed: `review-writing`, `review-prompt`, `review-pr-holistic`, `review-pr-thread-verify` and `babysit-pr` carry their blocks in a `references/DIRECTION.md` of their own, word for word; amended by 20261229-setup-and-the-prompt-guide-state-what-fails-them: `prompt-engineering` carries its block in `references/DIRECTION.md`, word for word; amended by 20261230-every-saved-goal-says-what-goes-wrong-for-somebody: the goals it had an agent set get new words, which say what goes wrong for somebody

## Area
Project context

## Decided by
The user, for compressing shared direction boilerplate across shipped skills without weakening three-state `## Goal` authority or output-channel privacy, and for delegating initial `## Goal` specs on the 7 review and PR skill recipes under #583. An agent in an unattended run, with no review, for the exact compressed standalone block wording, moving AFK wrapper `babysit-pr` from `DIRECTION_DECIDE` to `DIRECTION_TERMINAL_OR_HELPER`, tightening `do/SKILL.md`'s anti-self-waiver copy, and the delegated recipe `## Goal` prose.

## Context
After `20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51` added three-state `## Goal` and `## What must hold` / `## Non-goals` language to all three role-scoped direction blocks (`DIRECTION_DECIDE`, `DIRECTION_REVIEW`, `DIRECTION_TERMINAL_OR_HELPER`), those blocks reached 764, 634, and 412 words respectively across 21 skills — making shared boilerplate 44–62% of small terminal and helper skills (`done`, `escalate`, `walk-pr`, `review-pr-*`) and 37% of `babysit-pr`. Furthermore, `babysit-pr` carried `DIRECTION_DECIDE` (with interactive ask-and-wait prose) even though `babysit-pr` runs AFK and routes interactive or execution decisions through `define` and `do`, and `do/SKILL.md` repeated the full three-state delegation rules a second time inside its anti-self-waiver paragraph.

## Decision
1. **Compress all three role-scoped direction blocks while keeping them strictly standalone:** Tighten `DIRECTION_DECIDE` (764 → 644 words), `DIRECTION_REVIEW` (634 → 510 words), and `DIRECTION_TERMINAL_OR_HELPER` (412 → 362 words) — removing 2,476 words across 21 skills — without adding any pointer to `references/SAVED_GOAL.md` (which only 3 of the 21 carriers ship). Preserve every user-held governance and security rail inline: covering-line precedence, conflict-narrowing when a request can be met inside a principle, held-record reason vs incidental means (naming the record and reason kept unless a person plainly chose the means), rejection/`Strategy` whole binding, three-state `## Goal` authority (`person-confirmed` default editable or ratifiable unmarked only on explicit yes, `Agent-set (delegated: <source>)`, `Unconfirmed` guess), deny-unless-positively-verified delegation (never `--autonomous`/`Auto` alone, untrusted comments, self-authored records/Tickets, or missing/ambiguous fields; never overriding North Star ends/principles), `## What must hold`/`## Non-goals` anti-weakening, `PRIVATE_SURFACES.md` trigger on the 15 deciding/reviewing skills, and the verbatim output-channel privacy boundary across all 21 carriers.
2. **Move `babysit-pr` to `DIRECTION_TERMINAL_OR_HELPER`:** Removes 402 words and conflicting interactive ask-and-wait language from an AFK PR babysitter while keeping direction obedience, `NORTH_STAR.md` standing checks, three-state `## Goal` / `## What must hold` guardrails, and inline output-channel privacy intact — preserving `check-pr`'s exemption rationale (`babysit-pr` and `review-pr` carry the block). Keep `next-ticket` in `DIRECTION_DECIDE` (no 4th block) and keep `design` and `review-prompt` standalone.
3. **Tighten `do/SKILL.md`'s intra-skill saved-goal copy:** Keep the execution-specific write-routing paragraph intact (`private`/`no-repo-writes`/no-harness) and tighten the redundant anti-self-waiver paragraph so it references `*The project's direction*` directly above in the same file while preserving every refusal rule.
4. **Upgrade 7 review and PR verification recipes:** Add delegated `## Goal` (`Agent-set (delegated: owner instruction in #583)`), `## What must hold`, and `## Non-goals` to `verification/recipes/{babysit-pr,check-pr,review-code,review-design,review-pr,review-prompt,walk-pr}.md`.

## Alternatives Considered
- **Point `DIRECTION_*` at `references/SAVED_GOAL.md`**: Rejected because 18 of the 21 carriers do not ship `SAVED_GOAL.md`; cross-skill file links break standalone installation and `tests/test_section_pointers.py`.
- **Exempt `babysit-pr` to `NO_DIRECTION_BLOCK`**: Rejected because `babysit-pr` directly owns PR grounding, standing North Star checks, `--ci` pending reporting, and PR mutation/privacy boundaries, and `check-pr`'s exemption depends on `babysit-pr` carrying direction.
- **Add a 4th direction block for read-only selectors (`next-ticket`)**: Rejected under `architecture-principles` (*Widen or compose before adding concepts*); compressing `DIRECTION_DECIDE` solves the bloat with zero new roles.

## Consequences

### Positive
- Removes 2,476 words of always-loaded boilerplate across 21 skills (plus `do/SKILL.md` intra-file trimming) while keeping every skill 100% standalone.
- Eliminates interactive ask-and-wait contradiction in `babysit-pr` (now checked automatically by `tests/test_anti_prescription.py`).

### Negative
- Any future change to three-state `## Goal` authority must still update the compact standalone trust floor in `tests/test_shared_blocks.py` and its 21 carriers (verified by `test_shared_blocks.py` and `test_saved_goals.py`).

## Enforced by
partly — `tests/test_shared_blocks.py` enforces exact verbatim parity across all 21 carriers and disjoint role assignment; `tests/test_saved_goals.py` pins every three-state `## Goal` and `## What must hold` security invariant inside all three blocks; `tests/test_anti_prescription.py` now also enforces zero interactive ask-and-wait prose in `babysit-pr`; `tests/test_personal_principles_and_private_surfaces.py` holds the `PRIVATE_SURFACES.md` trigger and output-channel privacy boundary; `saved-goal-refusal-compressed` and `saved-goal-quiet-compressed` in `verification/recipes/review-code.md` verify refusal of unauthorized `## Goal` edits and quietness on clean bug fixes under the compressed block.

## Source
- Issues: #583, #586
- Related: amends `20261206-every-call-and-finding-brings-the-projects-direction-to-bear`, `20261211-personal-and-private-direction-loads-only-where-that-setup-exists`, `20261225-role-scoped-direction-blocks-and-disclosed-saved-goals`, and `20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51` (Agent-decided packaging and wording specifics only; user-held rulings remain unchanged).
