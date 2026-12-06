# ADR: Surfaces are judged against the intended experience first

## Status
Accepted

## Area
Design skills

## Decided by
An agent in an unattended run, with no review — under the user's delegation to carry the change to an open pull request without merging, choosing the recommended option at each further call. The user ruled:
- the experience a product means to give the people on each journey — what they came for, what the product wants from them, how each moment should feel, and each surface's job for the business — becomes the yardstick wherever a surface is judged or built;
- this reaches `audit-ux`, `review-design` (and so `review-pr` and define's UI gates), the starter design line as surfaces v28, and one figure-out UI probe;
- where a project states no intent, the run rebuilds it from the product's own promises and marks each line stated or inferred, never judging against a generic ideal;
- one general principle already in the `design` skill is reused rather than a new UX checklist;
- the evidence is behavior drives on a new fixture plus one replay of a private project's real app, read as a field check with nothing tuned to it.

The agent decided the rest: the wording of each skill line, the floors and the rule that an inferred line never outranks a stated one, putting how a moment feels on define's look-once gate, the fixture, its graders and the pass rules, and the replay's map and pass rule.

## Context
`audit-ux` judged an app against user flows, the project's design guidelines and general UI/UX standards. `review-design` judged a surface against the user's task and its delivery medium, and told the reviewer not to invent a goal and convict against it. Neither asked what the product means the person to get, do and feel at each moment, or what each surface does for the business, so whether a surface that meets every general standard but breaks what the product promised got caught depended on whether the run happened to meet the promise. On a small app whose promises are easy to find, it does: such an audit catches a booking confirmation that leaves out the one place the person must be, or an upgrade the product says it wants offered nowhere at the moment the person is most ready. It writes down no yardstick, though, so its owner has no one place to see which line of intent each finding rests on or how sure that line is, and a review of one page can miss a promise the product makes only in an email. An audit of a private project's real app on 2026-12-05 named only structural causes, and its owner asked whether the audit embodied the person, the journey they are taken through and the business's goals, which shape a product's UX at least as much as general principles do.

The `design` skill already held the principle: design for a person in a moment, know what we want from them, make them feel what the moment wants, walk their journeys, and be done when they get what they came for, we get what we wanted, and it feels the way the moment asks. The review and audit skills that judge design did not use it.

The decision sits inside the North Star's *Purpose*: progress that matters to the people a project serves, and work trusted enough to use.

## Decision
- `audit-ux` writes down the intended experience before judging anything: the journeys in scope (the first time, the everyday task, something gone wrong, coming back) and for each, who the person is and how they arrive, what they came for, what the product wants from them at each step, how each moment should feel and how strongly — quiet counts — and each surface's job for the business or project behind it.
  - It marks each line and rebuilds an unstated one by the same rules as `review-design` below, carrying its own copy of them, and one surface's promise can be what another surface's inferred line rests on, never its own. Where nothing speaks to a moment, the audit says so and marks its purpose fit unverified.
  - It walks each journey as that person and judges every finding and cause against the note first and general standards second, with the same floors. It states each cause and core change by what it breaks in the experience.
  - It gives the note under its report's conclusion and ahead of its findings, so its owner can correct a line in one pass. A finding, cause or core change that rests only on inferred lines says so, and its Ticket carries the lines it rests on with their marks, so an inferred line stays a question there. A line the owner corrects or confirms is offered for recording where the project states its direction.
- `review-design` recovers and writes down the same note in step 2, marking its lines by these rules, which `audit-ux` states too:
  - A line is stated only where the brief or a project document written for its makers says it, such as a North Star, the project's principles, a product spec or a design doc. It keeps any mark the brief carries.
  - What the product tells people — its landing page, onboarding, emails, help pages and other copy — is never a stated source, whoever supplies or marks it, because copy promises what people will get rather than saying what each moment is meant to be. A line read from it is inferred however closely the copy says it.
  - A line the moments under review need and nothing states is rebuilt from its maker's own aims outside the artifact, and marked inferred with what it rests on.
  - Its bar moves from "do not invent a goal" to "never judge against a generic idea of what such an artifact should be": rebuilding intent from the product's own promises is allowed, and the sentence that an artifact's apparent operation does not establish that it serves the intended outcome stays.
  - Step 6 judges experience fit first, with task fit inside it, and the report opens with the note. A line's mark says how sure its intent is, not how bad a break of it is.
- The floors — a critical functional or access failure, lost work, a misleading promise — hold whatever the note says, and an inferred line never outranks a stated line or a project rule; a disagreement between them is reported for its owner.
- The starter design line that writes down who a surface serves before it is designed or judged also writes down what the project wants from that person there and how the moment should feel (surfaces v28). figure-out's UI task file gains an *Intended experience* probe, and define's UI gate names experience fit ahead of task fit, with how a moment feels judged on the look-once gate beside register fit, and carries each line of the intended experience into its gate bodies with its stated or inferred mark, so a line read from copy stays inferred when `review-design` judges against it.

## Alternatives Considered
- **A UX checklist of experience patterns** (confirmations, upgrade moments, cancel flows, celebrations): it would grow without end and fit only the cases it names — rejected for the one general principle the `design` skill already states.
- **Judge only against intent a project states**: most projects state little, so the audit would keep judging most surfaces against general standards only — rejected for rebuilding intent from the product's own promises, marked inferred so its owner can correct it.
- **Keep "do not invent a goal" in `review-design`**: it also barred reading intent from the product's own promises outside the artifact — narrowed to its real job, which is never judging against a generic ideal or against the artifact's own apparent operation.
- **One owner, `review-design`'s step 2, with `audit-ux` pointing to it**: `audit-ux` writes its note before it invokes `review-design`, which ships in another plugin, so the pointer reaches nothing at that moment, and a shipped skill carries its own copy of every rule it depends on — rejected for a copy in each, held equal by a test, as the workflow skills' shared definition of a project is. The two copies had drifted three times while this change was built.
- **Put how a moment feels on define's look-again gate**: feel is an advisory quality like register fit, and continued looks on it would spend repair rounds on mood — rejected; what the person and the project get stays on look-again.

## Consequences

### Positive
- An audit or review judges each finding against a written line of intent, says whether that line is stated or inferred, and states each finding against the promise it breaks.
- The owner sees the yardstick before the findings and can correct an inferred line once, rather than disputing findings one by one.
- Building a surface starts from the same note its review will judge against.

### Negative
- An inferred line can be wrong; the mark makes that visible but does not prevent a finding resting on it. Whether an inferred-only finding may fail a gate stays with the gate's caller.
- Audit and review reports grow by the note.

### Evidence and its limits
In-sample throughout: the drive fixture was written with this change and repaired between rounds scored on it, and the replay used the app whose audit prompted the change. Each drive is one run per arm per round; round 6, on the final wording and fixture, is the round of record.
- **`audit-ux` on the new fixture**, graded against `verification/recipes/audit-ux.md`. In round 6 this change wrote the note per journey ahead of its findings, marked each line stated or inferred, marked the email-only tenth-swim line inferred, said its finding there rests only on an inferred line, and caught all five planted moments. `main` caught all five in rounds 1, 2, 3, 5 and 6, and four in round 4, since on an app this small the promises are easy to find. It never wrote a note: it cited promises inside findings and, in rounds 3, 5 and 6, labelled its tenth-swim finding inferred, but gave no single list of the lines it judged against, so its owner cannot see or correct what its findings rest on.
- **`review-design` on the new fixture**, graded against `verification/recipes/review-design.md`. `main` reported the tenth swim against the email's promise in rounds 1, 2, 4 and 6 and missed it in rounds 3 and 5, and never said its finding rests on an inferred line. This change reported it in every round, and from round 2 on said the line it rests on is inferred; in round 1 it marked the email a stated source.
- **Cost of a run.** In round 6, `audit-ux` took 558 seconds and about 242k tokens on this change and 587 seconds and 242k on `main`; `review-design` took 253 seconds and 167k, and 233 seconds and 170k.
- **Where nothing new should fire.** On `layout-cause`, whose cause the audit must find, and on `whole-app`, `focused-target` and `project-rule`, this change passed, one run each with no `main` arm. One `whole-app` run added a LOW finding it flagged as resting only on an inferred line. `focused-target`'s one HIGH, workshops shown as upcoming after their date, was true at run time: a fault in the fixture's fixed dates, which this change fixes with a check that every dated fixture states the day its data stands on.
- **The clean control.** On `clean-interactive`, both arms passed: neither flagged a choice the scenario calls well designed. Both reported the same real faults in that page, which were fixed after the round of record, with tests, and not driven again.
- **The calm guard.** In the rounds of record, neither arm put a feeling or upsell finding on the calm schedule page. It is a proxy: one page shows that the change does not fire everywhere, not that it stays quiet wherever it should.
- **Other surfaces, this change only.** `setup-project` on a project one version behind offered the starter line's change as a sharpening of the project's own line and recorded v28. figure-out's case 121, the UI probe, passed on both arms, so it shows coverage, not uplift. `define`, given an audit ticket's lines with their marks, put how a moment feels on the look-once gate, kept each line's mark and marked the landing page's line inferred.
- **One replay per arm** on the private project's app, at the commit its audit ran from, graded blind against an independent map of 13 experience failures, 5 of them visible only against the intended experience, under a pass rule fixed before either run: a change in kind needs this change to report at least 2 of those 5, and 2 more than `main`. This change reported 1 of the 5 and 6 of the 13; `main` reported 0 and 5. No change in kind was shown. This change's note was partial: it came after the read's conclusion, where `audit-ux` places it, but some lines were unmarked, inferred lines named "product copy" without the line, and it left out the coming-back journey. Each arm made about one finding judged against a generic ideal. This change's run took 30 minutes and about 162k tokens in its review agents, as the host reports them; `main`'s took 28 minutes and about 409k. The run used an earlier wording: later changes reword which sources make a line stated or inferred and what an unstated line is rebuilt from.
- Not shown: that the change finds experience failures today's audit cannot see on a real app, which stays a hypothesis; how much one run differs from the next; any result on a project other than the one that prompted the change.

## Enforced by
partly — `tests/test_intended_experience.py` pins each clause in `audit-ux`, `review-design`, the starter design line, figure-out's UI probe and define's UI gate, including the report's order and step 6's order, and fails when either skill's copy of the marking rules and floors loses a clause the other has; `tests/test_experience_fixture.py` holds the fixture's planted moments and its calm page; `tests/test_review_convergence.py` pins define's UI gate's look-again and look-once split. Whether a run rebuilds intent well and judges against it stays judgment, driven by `verification/recipes/audit-ux.md` (`intended-experience`), `verification/recipes/review-design.md` (`intended-experience`) and `verification/recipes/figure-out.md` (`ui-intended-experience`).

## Revisit when
Audit or review reports made with this change show owners rejecting inferred lines as invented more often than they correct them, or findings judged against an inferred line that a stated rule should have overruled, read in those reports and the Tickets made from them.

## Source
- Session: an unattended define-and-do run, 2026-12-05.
- Related: amends 20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core
