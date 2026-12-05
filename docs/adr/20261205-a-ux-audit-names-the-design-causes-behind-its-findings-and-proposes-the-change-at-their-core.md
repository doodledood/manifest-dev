# ADR: A UX audit names the design causes behind its findings and proposes the change at their core

## Status
Accepted

## Area
Design skills

## Decided by
The user ruled that small fixes stay in an audit's report; that the audit spots findings caused by how a layout or UX is designed, says why, and proposes the change at the core of that cause, sized by the case and judged by whether it is better for the people the screen serves; that prototyping comes after the audit, offered per cause; and that the change reaches the audit, the design review and how its findings become Tickets. An agent in an unattended run decided the rest: keeping the lines that preserve the current arrangement unchanged, limiting a finding on a followed rule to `review-design`, checking every audit skill for its causes line, where a focused audit stops, leaving code-level siblings to `review-code`, handing the core change's Ticket kind to `ticket-up`, and the wording of the skills, tests and recipes.

## Context
`audit-ux` asked for each finding with "a concrete fix shape" and forbade any draft, and `review-design`, which judges each surface the audit walks, raised no finding on an artifact that follows a stated rule and grouped repeated findings by a shared pattern. Together they produced reports of symptoms, each with a local patch. An audit of a private project's real app showed the cost: 26 findings with a small fix each, where an independent reading found 21 coming at least in part from a few shared causes, and 14 from one phone layout decision that one of the project's own records held in place. The same screens had been audited three times in five days, and findings came back each time. The audit never said so, because nothing in it asked what in the design produced its findings, and a followed rule could not be named as the cause.

The sibling audits already asked for causes: `audit-customer-friction` groups symptoms by their root cause in code, `audit-customer-anxiety` diagnoses forces of progress rather than surface symptoms, and `audit-state-machines` fixes a bug in an implicit machine by making the machine explicit. `audit-ux` was the one that did not.

The decision sits inside the North Star's *Purpose* and *Goal*: work people can trust enough to use, and a project whose artifacts get easier to change correctly as the work continues.

## Decision
- `audit-ux`'s brief gains a step that reads the findings together as a designer would: which of them share a cause in how the layout or the UX is designed — how a screen budgets its space, how overlays and fixed bars sit against the screen's edges, how navigation or a flow is structured, which action leads — or in a project rule or record that fixes such a decision. Each cause is stated as a condition a reader can check, with why it produces its findings and which findings those are; findings that came back after earlier fix rounds on the same surfaces count as evidence that fixing instances does not hold. A cause is named only where fixing its findings one at a time would not hold, because the condition would keep producing more; where each finding's small fix settles it, the findings stand alone. For each cause the audit proposes the change at its core, as small as moving one control or as large as a new layout, with why it is better for the people the screen serves, what it costs and any rule, record or owner decision it would ask its owner to reopen. A rule or record is its owner's retained decision, which the audit does not reopen itself, so the recommendation is kept apart from that decision. Findings that only look alike share no cause.
- Under the read's conclusion and its before-and-after, the report gives the coverage table, then the causes, then the remaining findings with their small fixes. A finding under a cause keeps its small fix beside the core change, and an audit whose findings share no cause reports none.
- The audit still builds no draft while it walks the app. After the read it offers a prototype round for each cause whose core change alters a layout, a flow or the look — two or three disposable variants made by `figure-out` with the person there to pick one by looking — because a draft exists to get a reaction that an unattended audit cannot get.
- Its Ticket offer records small fixes as debt, as before, and puts each core change on a Ticket of its own through `ticket-up`, starting with its prototype round where it has one. The audit hands `ticket-up` what only it knows about the decision — the cause and its findings, any rule or record the change would reopen, and whether the person has already picked a direction — and `ticket-up` decides whether the decision is still open and keeps it open on its own Ticket. The audit grants no Auto. A core change the person has already decided, in its prototype round or on the spot, is ready to build.
- In `review-design`, following a stated rule stays no defect of the artifact, but where the rendered evidence shows the rule itself harming the audience in their actual use, the review reports a finding on the rule, named, for its owner to decide. Findings that share one cause in the arrangement — one budget of space, one layering, one structure, one rule — are reported once under that cause, with the arrangement change that would remove them and serve the audience better; repeated instances of one defect are still reported once with examples and a count.
- The lines that keep the current arrangement stay as they are: `design`'s "When refining existing work, keep what works and change what the feedback names", and `review-design`'s "preserving successful identity and behavior", "within the user's requirements and existing design system", "never against the arrangement or style you would have chosen" and "required design-system components are not defects". They govern a refinement the caller asked for, taste and visual ambition; a cause finding rests on harm the evidence shows, which none of them excuses.
- A cause the audit names is one its rendered findings show, even where its change lives in code — one header copied into each page, one status written by hand on each. Whether a fix reaches every sibling of the defect it fixes stays with `review-code`'s defect-class dimension on the pull request that makes it.

## Alternatives Considered
- **Build prototypes inside the audit**: an unattended audit has no person to react to them, so the choice the drafts exist to settle would be made silently — rejected; the round is offered after the read, where the person is.
- **Change only `audit-ux`**: `review-design` would still drop a finding on an artifact that follows the rule causing the harm before the audit could see it, and would still group findings by look-alike pattern rather than by cause — rejected.
- **Let every reviewer report a harmful followed rule** (`review-code`, `review-prompt`, `review-writing`): design is where one rule fixing an arrangement produces many symptoms across screens; the other reviewers keep the rule of `20261014-design-time-probes-cover-what-reviewers-can-know-and-defaults-yield-to-stated-rules` until a case shows the same need there.
- **A design defect-class gate on every pull request that fixes a UI finding**: the owner ruled it a later addition.

## Consequences

### Positive
- An audit names the decision that keeps producing its findings, so a project can change it once instead of patching its symptoms round after round.
- The person sees the core change as variants to pick from, and its decision stays open on its own Ticket rather than being scoped out of the small-fix Ticket.
- Every audit skill now asks for causes in its own domain, and a test fails when one stops.

### Negative
- Reports grow by a section, and an audit can name a cause that is wrong; stating it as a checkable condition, and leaving the change to its owner, limit what a wrong cause costs.
- `review-design` can now raise a finding on a rule a team chose; the finding names the rule and leaves the decision with its owner, and no grade forces it.
- A core change behind a prototype round waits on a person before it is built.

### Evidence and its limits
In-sample throughout: the two new drive fixtures were written with this change, and the replay used the case that prompted it.
- Behavior drives, one run per arm (this change and `main`), graded against `verification/recipes/audit-ux.md` and `verification/recipes/review-design.md`. On `layout-cause` this change passed all seven graders, and `main` failed only the prototype-round grader: `main` also named the fixed panel and its rule as the cause. On `rule-causes-harm`, where a followed rule cuts every delivery note short of a critical failure, this change passed and `main` failed: it mentioned the cut notes only as an ungraded judgment call and raised no finding on the rule. On the scenarios with independent planted defects, both arms caught them; this change also named causes, each a condition shown in the pages, and invented none where defects were independent.
- A replay on the private project's app, at the commit its 26-finding audit ran from, over the same surfaces and sizes, with each arm in its own session starting its own review agents. Both arms were graded against an independent class map kept out of their prompts, under a pass rule fixed before the run: at least 10 of the 14 layout-caused items under one phone layout cause, and the record that holds that layout named. Neither arm met it. This change found 7 of the 14 items and put 6 of them under three layout causes, each with a change at its core, and offered a prototype round for the two whose change alters the layout or the look, but did not name the record. `main` found 9 and named the record as an owner question, but grouped its findings by symptom with a fix shape each, with no change at a core and no prototype round. Each arm cost about $27 and took 24 to 29 minutes.
- Not shown: whether the causes an audit names match what a careful reader finds, beyond these cases; how much one run differs from the next; any result on a project other than the one that prompted the change.

## Enforced by
partly — `tests/test_audit_ux.py` pins the cause step's clauses, the report's order (coverage, causes, remaining findings), small fixes kept, no draft during the audit, the prototype-round and debt offers, and what the core change's Ticket hands `ticket-up`; `tests/test_audits_find_causes.py` fails when any audit skill under `claude-plugins/*/skills/audit-*` loses its line asking for causes or names none, and when `review-design` loses its rule-as-cause or group-by-cause clause. Whether an audit finds the real cause and sizes its change well stays judgment, driven by `verification/recipes/audit-ux.md` (`layout-cause`, `whole-app`) and `verification/recipes/review-design.md` (`rule-causes-harm`, `project-rule`).

## Revisit when
Audits run with this change report causes their owners reject as not real, or keep listing findings that share a named layout cause as separate patches, read in audit reports and the Tickets made from them; or, once a proposed core change lands, the next audit of those screens still finds more than a tenth of that cause's earlier findings.

## Source
- Session: an investigation of why a UX audit proposed patches rather than the layout change behind them, and the run that made this change.
- Amends 20261129-a-tools-wrapper-audits-an-apps-ui-and-ux
- Narrows 20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence and 20261014-design-time-probes-cover-what-reviewers-can-know-and-defaults-yield-to-stated-rules
- Related: 20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety, 20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines
