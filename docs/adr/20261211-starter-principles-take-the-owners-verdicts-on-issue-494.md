# ADR: Starter principles take the owner's verdicts on issue #494's proposed lines and sharpenings

## Status
Accepted

## Area
Project context

## Decided by
The user, for which of the proposals in issue #494 and its follow-up comment enter the shipped starter sets, each one's shape (unconditional, `Only where`-gated, or a `Choice —`), set, handle and yield; for sharpening the existing lines named below rather than adding siblings; for giving the AI-check rule a line of its own; for keeping the feedback-loop rule one widened line rather than two; for making ownership cost a line of its own rather than a clause of the sizing choice; and for this repository taking each accepted line whose area and condition fit it. An agent under the user's explicit delegation in the assignment that carried these verdicts (bounded by them), for the exact wording of each line, the `Only where` condition on **AI checks only tighten**, the feedback-loop line's handle, where each line sits in its set, which lines this repository's skills take and in what words, and the upgrade guide.

## Context
Use of the `v32` starter sets in projects using manifest-dev showed recurring failures the sets did not name or left underspecified: reuse of a part merely because its API reached the need, cross-team publish gates that deadlock independent releases, options mirrored between providers without checking the target supports them, gaps acted on before anyone checked they were real, agent feedback loops that answered every nit, AI checks that waived hard gates or passed checks that never ran, evaluations that read only the winning arm or a proxy rate, fallbacks that hid their failure, workarounds built on paths a planned migration would retire, shared paths carrying one caller's words, and reports that narrated their detours. A follow-up comment on the issue named more: feedback loops that took every approved idea as a blocker, options weighed by how cheap they were to build rather than to own, evaluation machinery built far past or short of what was at stake, scope committed from an umbrella feature name, systems explained as disconnected parts, stated requirements taken unquestioned, layouts judged from code rather than renders, and internal plumbing in text for non-technical readers. Issue #494 proposed eleven new lines and eight sharpenings, and the follow-up four more lines, three more sharpenings, a split of one proposed line and two small follow-ons; the owner ruled on each. Nine proposals were rejected; their record is `20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines`. The decision sits inside the North Star's *Purpose*: starter principles are how a project's work becomes trustable without restating its standards each session.

## Decision
The starter sets under `setup-project/references/starter-principles/` change as the owner ruled, in the next surfaces version:

- **Architecture:** a new `Choice —` under `Only where multiple teams or spaces consume each other's published outputs:` — the default side pins published revisions and takes new ones through tested bump changes; the other side, where producer and consumers share one atomic build, changes them together. **Bound data-driven work** sharpens so each limit is set once where it is owned, with no second cap at a caller that a verified queue, semaphore or autoscaler already holds. **Keep caller-specific choices with the caller** becomes **Keep caller-specific choices and vocabulary with the caller**, covering concepts and user-facing labels. **Extend the existing concern owner** sharpens so a part is not the owner merely because its API is usable. **Shape for committed plans, not speculation** sharpens to pull a planned migration forward over a workaround on the path it retires, keeping one yield.
- **Code:** a new unconditional **Verify external capabilities before mirroring patterns**; **Fail visibly, never invent defaults** sharpens its yield so a tolerated fallback signals itself as degraded and keeps the original failure readable.
- **Product:** a new unconditional **Unpack umbrella labels against live reality**; a new **Verify the gap and noise floor before acting** under `Only where the product has existing users or live metrics:`; **Build for a real need** sharpens to question each stated requirement first.
- **Working practice:** a new unconditional **Price ownership cost, not build effort**; a new one-concern **Fix real defects now; defer additions and nits** under `Only where agents act on ongoing reviewer, QA, stakeholder, or colleague-agent feedback:` — each round fixes the real correctness, security and usability defects it raises, moves the features and UX additions it proposes to follow-ups even when approved, and holds cosmetic nits for one pass once the loop converges, unless a person with authority keeps an item in scope after seeing its cost. Defects found in a round are fixed, never deferred, as **Fix problems met on the way** asks.
- **Agent behavior:** a new line of its own, **AI checks only tighten**, under `Only where a model's verdict blocks, passes, or routes work:`, rather than a clause added to **Put meaning in prompts, exact rules in code**.
- **Evaluation:** a new **Match evaluation machinery to stakes** under `Only where the project builds or evaluates model-backed features:`; **Read the moving items before acting** reads every arm that ran to the end, not only the winner's; **Pair target gains with opposite-failure checks** adds the downstream outcome a metric stands for.
- **Writing:** a new unconditional **Reports end at the destination**, worded to keep what was worked around and what is still blocked or left undone; a new **Verify external schemas before documenting them** under `Only where the project documents tools, APIs, or external interfaces:`; a new **Explain systems as a problem-driven progression** under `Only where the project writes architecture docs, guides, or explanatory narratives:`, which **Lead with what the reader must decide or do** already exempts as a narrative that builds step by step; **Write in the reader's vocabulary** becomes **Match the reader's vocabulary and detail level**, keeping internal plumbing such as commit hashes, internal IDs and file paths out of non-technical text.
- **Design:** **Test against worst real content** becomes **Inspect real renders against worst real content**, checked in actual renders across the surface's target viewports rather than judged from code.

Each new or changed line keeps one concern and one clean yield. A project at the previous surfaces version is offered, per area skill it keeps, the lines whose condition it meets and whose substance its skill lacks, each sharpening in place on the nearest line. This repository takes nineteen of the twenty-one into its own principles skills, in its own words; it leaves out the cross-team `Choice —`, whose condition it does not meet (one team, and generated copies built and checked in one change), and the fallback sharpening, because its context file's "Fail loud" rule already holds that principle, and setup leaves out a starter line the context file holds.

## Alternatives Considered
- **Fold the AI-check rule into Put meaning in prompts, exact rules in code** — rejected by the owner: it is its own concern, and a clause there would give that line two yields.
- **Keep the feedback-loop proposal as written** (deletion pass, ground-truth check, checklist distillation, pushback and overreach removal in one line) — revised by the owner to its one concern, acting on real defects and holding nits until convergence; the other clauses are covered by existing lines.
- **Split the feedback-loop line into an audit line and a milestone-gating line** — rejected by the owner: the audit point is carried by **Build for a real need**'s sharpening and the word "real", and a gating line that batched non-blocking defects to follow-ups would contradict **Fix problems met on the way**; the one line widens instead to move additions, approved ones included, out of the loop.
- **Put ownership cost into the sizing choice's default side** — rejected by the owner: a team on the fixed-cycle side would not inherit it.
- **Put Match evaluation machinery to stakes in the agent set** — not chosen by the owner: it governs how a project evaluates, so it sits with the evaluation lines.
- **Add the ownership-fit and planned-migration proposals as new lines** — revised by the owner into sharpenings of the existing lines that already own those concerns, so a project's skill does not grow two lines on one concern.

## Consequences

### Positive
- Projects are offered lines for failures seen in real use, each scoped by its condition so a project that cannot meet it is not offered it.
- Sharpenings land in place on lines projects already hold, so an update grows no sibling lines.

### Negative
- A project at the previous version reviews one more batch of starter offers across the areas it keeps.
- Eight sharpened lines run past the 55-word aim, by 4 to 20 words, because each carries the owner's added case, and four new lines (one a choice side) by 2 to 13; the longest is **Extend the existing concern owner**, at 75 words.

## Enforced by
partly — `tests/test_starter_principles.py` holds every line's shape (bold handle, reason after ` — `, one clean yield, well-formed `Only where` and `Choice —` lines); `tests/test_setup_project_versions.py` pins the starter sets' digest to the newest surfaces version, so the change reaches projects only through a version with its changes file and upgrade guide; whether a project is offered exactly the lines whose conditions it meets is judgment, checked on demand by `verification/recipes/setup-project.md`.

## Revisit when
Adopting projects repeatedly strike one of the new lines, or a drive or review shows a sharpened line read as two rules (read in `verification/evidence/setup-project/` and in `doodledood/manifest-dev` GitHub Issues).

## Source
- Session: the assignment that ruled on issue #494 and its follow-up comment, 2026-12-11.
- Related: 20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32, 20261203-starter-principles-fit-pass-and-concern-ownership, 20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines
