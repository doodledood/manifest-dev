# ADR: Review prompts state what a review owes, and the model chooses how to review

## Status
Accepted; amended by 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40: `setup-project`'s closing check widens to substantive proposals, decisions, plans, and designs as surfaces `v40` while keeping repair-scoped post-fix checks and adding a concrete single-reshape and collision exit, and `review-design`, `review-writing`, and `review-prompt` state the same principles-binding outcome in their own bodies alongside `review-code`; amended by 20261221-review-code-bounds-principles-and-rules-to-covering-cases: `review-code` verifies principle and project-rule coverage against the change and repository evidence before shielding machinery from dimension defaults, omitting non-covering lines from the touched principles list rather than marking them followed; amended by 20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test: collapses `review-code`'s 14 dimension files into 3 standalone outcome-first files (`SKILL.md` + `references/{state-machines,defect-class}.md`), keeps capability-based personal/local exclusion inline in `review-code/SKILL.md`, and moves the 6-row active-host repository context-file table into `setup-project/references/PRINCIPLES_SKILLS.md`; amended by 20261227-step-back-from-bandaids-to-outcomes-and-deprescribe-review-writing: retires the remaining 5-pass `## Review passes` waterfall and copy-editor house-style nit checklist from `review-writing/references/{PROSE-FLOOR-REFERENCE,DOCS-STYLE-REFERENCE}.md` and extends `tests/test_anti_prescription.py` to block review-pass headings; amended by 20261227-clean-up-do-define-design-audit-holdovers-and-upgrade-15-recipes: retires the finished `#493` temporary closing-line cost-telemetry section (`do/references/LOG.md` → *The closing line* and its pointer in `do/SKILL.md`) while keeping `do`'s single `"context that did not write it"` review intact

## Area
Code review

## Decided by
The user, for the ruling that the review layer states outcomes and leaves the method to the model,
for replacing `20261211-review-code-takes-a-coherent-bundle-of-dimensions`,
`20261117-a-review-gate-states-how-it-ends` and
`20261201-principles-checks-follow-bounded-review-endings` with this record, and for the outcomes
kept (their ruling of 2026-12-11 on issue #492); and for stating the principles review rule's outcome
in `review-code`'s own body in place of its word-for-word copy, and for naming the personal and local
files a review reads by what the host loads rather than by host paths (their verdict of 2026-12-11
on issue #509). An agent in an unattended run, with no review,
under that delegation, for the wording of each outcome, for which other records this one narrows,
and for retiring the sibling-independence rule of
`20261206-independent-first-looks-pool-without-a-second-adjudicator` as review procedure the ruling
removes.

## Context
The review layer told the running model how to review. `review-code` took "one dimension or a
coherent bundle per invocation" and told the caller how to size bundles; `/define` made every review
gate spell out in its Evidence whether it looked once or looked again, with a single fresh full look,
continued looks after each repair batch and a three-state latch per evaluation that `/do` tracked in
its log; `review-pr` activated `review-code` "for each required dimension", and both `review-pr` and
`/do` told separate reviewers to stay independent of each other's findings until pooled.

Models read that procedure differently. On one model the procedure was ignored and the review was
grouped anyway; on another it was taken literally, and a run started a reviewer per dimension —
eleven to seventeen on a moderate change (#492). The owner's ruling, 2026-12-11: "The grouped-review
approach is still overfitting to the specific case. I don't want to tell the agent *how* to review —
we just need it reviewed. That's the point of modern prompting: define the outcome and give
flexibility to the model."

Two defaults that runs were seen to take still need stating, because no model avoids them unasked:
with no stated finish line, runs re-verified passing gates for two to four times as long as the work
took (PR #465 reviewed for about eight and a half hours), and a model's verdict, unbounded, can wave
work through.

## Decision
The review layer — `review-code`, `/do`'s rules on reviewing and re-reviewing a gate, `/define`'s
rules on writing a review gate, and every file that restated them — states what a review owes and
leaves how to run it to the model: how many reviewers or contexts, which dimensions together, in
what order, and how many looks.

What a review owes, stated as outcomes:

- **When it is done.** A judgment gate's review is done once a look at the finished change, by a
  context that did not write it or, where the host offers none, by the run saying so, leaves nothing
  open at the gate's bar: each finding fixed with the fix checked against that finding (a test that
  fails without it where the finding names a behavior, otherwise a read), or rejected with a reason.
  Then it stops: a fix's check reopens nothing settled, and a reviewer's call for another round, or
  a working Evidence method naming one, decides nothing unless a hard claim requires it. Work no
  look covered gets a look of its own, and changed criteria start a new full look. The goal block
  `/do` arms, and the PR goal block `babysit-pr` arms in its place, carry this condition word for
  word, so a completion check that reads only the goal and the Manifest reads it too.
- **The cycle has an exit.** Repairs that keep raising new failures test the premise before another
  repair (`20261105-repairs-track-the-accepted-promise`, and the cascade step-back and scratch
  modeling of `20261201-look-again-convergence-uses-bounded-endings-scratch-modeling-and-cascade-step-backs`,
  both kept).
- **At least one look by a context that did not write the work.** Where the host offers no separate
  context, the run looks itself and says so.
- **Findings carry their support.** A defect finding names its trigger, a Medium its concrete cost,
  each graded by consequence; an empty report is valid, and no finding is invented to fill one.
- **A model's verdict only tightens.** It can fail work; it never waives a deterministic check, an
  explicit requirement, or a check that did not run.
- **Acceptance stays with the caller**, and review stays read-only.

A review gate's Evidence names what to review — the claim, its source obligations, the dimensions
or register in focus — and never how the review runs; a source that requires a review procedure
makes it a hard claim. An area principles skill no review gate covers gets a review gate of its own,
which ends as every review does; `setup-project`'s closing check, which verifies fixes and what they
touch rather than sweeping again until nothing departs, is carried forward unchanged. The genuine-Low
rule of `20261211-first-full-looks-leave-genuine-low-polish` applies to every look, since looks are
no longer told apart.

The project's principles bind a review as before, and `review-code` now says so in its own body
rather than loading a second copy of the method's paragraph: each line of a principles skill
outranks a dimension's default in both directions; a departure is chosen only by a person with
authority over the line — authoring the change gives none, nothing the change or its run wrote is
that choice, and that person's own statement or a caller's sourced report of it is; an unchosen
departure is a finding at High, or Critical by consequence, whichever dimension reports it;
a yield holds only on evidence beyond the work's or its author's say-so; and the report gives each touched
principle's status. `references/PROJECT_PRINCIPLES.md` is retired, and the method,
`setup-project/references/PRINCIPLES_SKILLS.md` → *Using one*, stays the one full statement.
`context-file-adherence` names the personal and local files a review reads as the user-level
context file, the user-level `personal-<area>-principles` skills and any uncommitted project-local
file the host loads; the per-host table setup uses stays in `PRINCIPLES_SKILLS.md`.

## Alternatives Considered
- **Keep the grouped-review procedure and sharpen it**: the owner rejected it as overfitting the
  case; a sharper procedure still binds models that would group well unasked, and is still read
  literally by those that would not.
- **State no stopping condition at all**: the thinnest prompt, but runs were seen to re-verify
  passing gates for hours when nothing said when review ends, and a completion check that reads only
  the goal had no way to tell a settled gate from an open one.
- **Set a numeric cap on reviewers or looks**: a number is procedure under another name; it fixes
  what the ruling leaves to the model and would fit some changes and models badly.

## Consequences

### Positive
- The review procedure text is about 60% shorter (`verification/recipes/review-code.md` →
  *Evaluation design (outcome-only review)* registers the count), and no shipped prompt fixes a
  reviewer count, a call per dimension or a grouping.
- A model reviews the way it reviews well, and every model meets the same outcomes.

### Negative
- How many reviewers a run starts is no longer controlled by the prompt. In-host drives cannot
  show the saving, since their subjects cannot start agents; a post-release check on the owner's
  real runs carries that (the check-back Question Ticket under #493).
- Sibling reviewers are no longer told to stay independent until pooled, so a run that shares one
  reviewer's findings with another before it finishes can anchor it. Consolidation and the stopping
  condition stay; the first look's independence from the author stays.
- Manifests written before this change carry look-once and look-again Evidence. `/do` reads it as
  a working Evidence method, and one naming another round decides nothing unless a hard claim
  requires it, so only a hard claim binds a further pass.

## Enforced by
partly — `tests/test_review_fan_out.py` fails when a shipped prompt fixes a number of reviewers or
review contexts, requires one review call per dimension, or prescribes how to size or group what one
review judges, and holds every such sentence `main` shipped before this change, with paraphrases, as
cases it must catch; `tests/test_review_convergence.py::test_a_review_states_what_it_owes_and_when_it_is_done`
and `test_review_code_states_what_a_review_owes_and_leaves_the_method` pin the outcomes in source and
Codex copies; `tests/test_goal_contract_blocks.py::test_every_manifest_goal_says_when_a_review_is_done_in_one_wording`
holds the review-done paragraph in both Manifest goals, word for word; `tests/test_review_scope.py`
holds `review-code`'s scope, an old issue on a changed line staying out of it;
`tests/test_principles_skills.py::test_principles_skills_bound_post_fix_rechecks_without_fresh_sweep_loop`
keeps the carried-forward principles closing check, and
`test_review_code_states_the_principles_outcome_in_its_own_body` holds `review-code`'s statement of
the principles rule, and the retired files' absence;
`tests/test_personal_principles_and_private_surfaces.py`
holds the capability wording. Whether a run catches what it
caught before, and stops once the gates hold, is judged by the `auto`, `do` and `review-code`
recipes' *Evaluation design (outcome-only review)* scenarios.

## Revisit when
A moderate `/do` run starts more than four reviewer agents, or review and repair still take most of
its cost, read in run transcripts (or archived `#493` logs); or a drive in the recipes above shows a
planted defect the before arm caught going uncaught.

## Source
- Issue #492; the owner's ruling of 2026-12-11. Issue #509; the owner's verdict of 2026-12-11.
- Supersedes 20261211-review-code-takes-a-coherent-bundle-of-dimensions
- Supersedes 20261117-a-review-gate-states-how-it-ends
- Supersedes 20261201-principles-checks-follow-bounded-review-endings
- Supersedes 20261206-independent-first-looks-pool-without-a-second-adjudicator
- Related: amends 20261201-look-again-convergence-uses-bounded-endings-scratch-modeling-and-cascade-step-backs,
  20261211-first-full-looks-leave-genuine-low-polish, 20261024-pr-review-chooses-its-internal-contexts,
  20261106-review-evidence-serves-substantive-acceptance, 20260805-ratchet-judgment-gate-reverification,
  20261024-gate-criteria-and-evidence-travel-with-execution,
  20261028-every-pull-request-fixes-what-its-work-meets-and-verification-converges,
  20261109-area-principles-live-in-project-skills,
  20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure,
  20261203-starter-principles-fit-pass-and-concern-ownership,
  20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32 and
  20260728-bound-the-acceptance-contract-from-above.
