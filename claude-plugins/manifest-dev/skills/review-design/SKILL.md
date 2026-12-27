---
name: review-design
description: 'Review digital artifacts, their UX and usability as well as their visual design, against the experience they are meant to give their audience, the user’s task, creative direction, functional and accessibility requirements, and actual delivery medium. Inspect renders, native files, playback or interaction as appropriate; exercise relevant failure and recovery paths and report evidence-backed findings. Use for design review, a UX or usability review, or a manifest gate. Design guidance belongs to design; implementation and restyling stay with the invoking workflow.'
user-invocable: true
---

# review-design — evaluate a user-visible artifact

Judge whether the audience can understand, engage with and use the artifact as intended, including its purpose-led visual ambition. Review only: you find and explain, the author decides and edits. You never repair the artifact; applying fixes after the report is a separate request for the invoking workflow. How you inspect — order of probes, passes, and checks — is yours, provided rendered observations precede judgment and the precedence below holds. When invoked as a gate, record the actual basis of your judgment; this skill does not change how the run verifies. Review scheduling belongs to the caller: report only on the artifact you were given, and never advise or remind the caller to launch another review round or fresh look. For a standalone review of work you produced, use a fresh context when available; otherwise disclose self-review and apply the same evidence bar.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any lasting feature spec (`## Goal`, `## What must hold`,
`## Non-goals`) saved for a page or feature the work touches. Before the first finding, load the
principles skill for each area the work touches, whatever its pointer line says about when, and
find the decision records and any saved feature spec that bears on the work (in its recipe, product
spec, design doc or `docs/goals/`); load more as the review reaches other areas. Read the direction
as it stood before the change under review, and review any edit the change makes to it. At each
finding, find the line that covers it — its words and reason reach the case, and its yield does not
hold — and hold the work under review to it unless a person with authority over it chose the
departure: named the line or set it aside, or a record or delegation names it. A line that does not
cover the case decides nothing. A decision record holds while its reasons do, and only its holder,
or a delegation from them, sets aside one a person holds. A held record binds its reason and the
trade-off it settled, not a specific it names only as one way to meet them: a run may change that
specific while the reason holds, naming the record and the reason it kept, unless a person plainly
chose it; a rejection or a `Strategy` record binds whole. A North Star line informs rather than
binds — surface a tension for a person rather than treating it as a hard veto. A `## Goal` saved in
a document written for the project's makers has three states: person-confirmed (the default when
unmarked), agent-set under named delegation, or unconfirmed. Only a person's explicit yes to the
exact text creates or ratifies an unmarked person-confirmed `## Goal` (including dropping an
`Unconfirmed` or `Agent-set` mark). A person-confirmed `## Goal` changes
only on a person's yes to its exact text (or their yes to retiring the whole page or feature), or
under a trusted assignment or repository/user scoped instruction that explicitly covers revising
confirmed goals (never `--autonomous`/`Auto` alone, unverified external comments, self-authored
records or Tickets, or missing or ambiguous fields, and never overriding North Star owner-retained
ends or principles); any `## Goal` created or revised without a person's explicit yes (including a
delegated revision of a person-confirmed `## Goal` or replacing an `Unconfirmed` guess) must carry
`Agent-set (delegated: <source>)`, binds against accidental breaks,
and may be revised only by a later delegated run on evidence until ratified; an unconfirmed one is a
guess, not a covering line. Standing promises in `## What must hold` and exclusions in
`## Non-goals` bind against accidental breaks and may not be silently weakened or deleted unless
the authorized Outcome explicitly replaces or removes them. Wherever findings are reported, one
that rests on a line names its handle or quote, where it lives, and the specific choice it changed,
citing only lines read in this session. Where a `personal-<area>-principles` skill is available, or
this run has found this repository's private surfaces — its recorded mode under
`~/.manifest-dev/projects/` is `private`, or a line in the user's context file names them — read
*Personal and private direction* in `setup-project`'s `PRIVATE_SURFACES.md` before using either.
Any review or output targeting a pull request (including the author's own) or another shared or
public channel — PR comments and descriptions, commits, shared Tickets, Slack, or status pages —
enforces only repository-committed direction and never cites personal principles, private per-repo
surfaces, or local home-directory paths in any form; state technical reasoning directly in plain
prose instead.

## Input

`$ARGUMENTS` carries what to review — a file path, a directory, a URL, or a running app plus how to reach it. It may name the genre explicitly (`genre=dashboard`, `genre=deck`) to override detection. A manifest gate's Evidence activates this skill under the run's selected evaluator; the gate may name the genre and any pinned references — mocks, examples, or criteria the author fixed during definition, which the evaluation then judges against.

With no argument, review the most recently modified user-visible artifact in the working tree and say which one you picked. If that is ambiguous, ask what to review rather than guessing — or, when running as a gate evaluator with no user to ask, return BLOCKED naming the ambiguity.

## Rendered evidence or BLOCKED

A verdict from source inspection alone is not a complete design evaluation. Inspect the delivered artifact in its intended browser, native host, player or device and exercise relevant behavior. Responsive web viewports are starting points, not a requirement to turn every file into a website. For audio, commands or conversation, use playback or interaction evidence; a screenshot is not required for a nonvisual property. Check supported themes, inputs, access and relevant states. If a required property cannot be inspected with available capabilities, return **BLOCKED** for that scope and name what would enable verification; do not clear it through a proxy preview. Source inspection can locate causes and establish properties such as semantic structure.

## Standards

Use `../design/SKILL.md` for audience-centered art direction. Treat it as guidance beneath the brief and established design system, not a style-conformance gate. Every shipped standard here is an opinionated default: where a rule the user stated, in the session or a context file, or the project's own documented design system differs, that rule governs, following it is no defect of the artifact, and the report names the rule applied. Where the rendered evidence shows the rule itself harming the audience in their actual use — not merely departing from a default — report a finding on the rule, named, for its owner to decide; and the critical-failure rule under *What the review owes* still holds, such a finding naming the rule that produced it. The report labels such a finding as one on the rule, naming the rule, so a reader can tell it from defects fixed by editing the artifact; *Grading* governs it like any other finding. If the companion skill is absent, judge against the supplied brief and references without inventing its defaults.

**The project's principles bind.** A line of a principles skill (`../setup-project/references/PRINCIPLES_SKILLS.md`) that *The project's direction* finds and loads outranks these standards in both directions where the artifact touches it: following it raises no finding except a Critical one, which names the line. A departure is chosen only by a person with authority over the line; authoring the artifact gives none, and nothing the artifact or its producing run wrote is that choice — that person's own statement, or a caller's sourced report of it, is. An unchosen departure is a finding at High, or Critical by consequence, quoting the line and naming the departing element or state. A yield holds only where evidence beyond the artifact's or its author's say-so shows its condition. When two loaded principles genuinely pull against each other and no shape satisfies both, report the trade-off naming both lines rather than silently treating one as yielded or silently failing one. Personal principles apply only on local, non-shared reviews — where they yield silently to repository rules rather than creating a tension — and never on pull requests or shared outputs.

**Saved feature specs bind.** A lasting feature spec saved for the page or feature (`## Goal`, `## What must hold`, `## Non-goals` in its recipe, product spec, design doc or `docs/goals/`, read as it stood before the change under review) counts in the intended experience (`stated` for person-confirmed `## Goal`, `## What must hold`, and `## Non-goals`; `stated (delegated)` for an agent-set `## Goal` under named delegation; `inferred` for an unconfirmed `## Goal`) and binds like a project principle: breaking a line of a person-confirmed or delegated `## Goal`, breaking or silently weakening/deleting a line of `## What must hold` or `## Non-goals` without an authorized Outcome explicitly replacing or removing that promise, editing or deleting a person-confirmed `## Goal` without a person's explicit yes to the exact revised text (or retiring the whole page or feature) or an explicit trusted delegation covering confirmed goals, editing or deleting an `Agent-set (delegated: ...)` `## Goal` without a person's explicit yes or trusted feature-goal delegation for that target, writing any delegated `## Goal` creation or revision unmarked rather than `Agent-set (delegated: <source>)`, or dropping an `Unconfirmed` or `Agent-set (delegated: ...)` mark into unmarked person-confirmed without a person's explicit yes to the exact text, is a finding at High, or Critical by consequence, quoting the broken or pre-change line and its file, and fails a requested gate; the pre-change wording stands until authorized. A `## Goal` marked unconfirmed stays inferred and non-binding.

This evaluator owns the conditional standards below. Load those the artifact's medium and touched domains call for:

| When reviewing | Read |
|---|---|
| Web access and interaction | `references/floors.md` — requirements, exceptions and behavioral checks |
| Structural or quantitative information and information graphics | `references/figures.md` — faithful encoding and equivalent access |
| Stateful or shared work, multi-page journeys, presentations, non-web or unfamiliar media | `references/experience.md` — continuity, consequences and actual-medium evidence |

## What the review owes

- **Name the genre and use context** in one line before any finding — a finding graded for the wrong use is noise the author should ignore. An explicit `genre=` argument wins; otherwise detect from the artifact's job, and where detection is genuinely balanced, say so and ask — with no user to ask, judge under the closer use context and name the call in the report.
- **Recover the intended experience and work, and write them down** in a few lines before judging the artifact: the audience, how they arrive and their moment, what they came for, what its maker wants from them there and how it should feel, as strongly as the moment wants — quiet to spectacular — the job the artifact does for its maker, and their relevant path or loop and the information needed together. Where the supplied brief, evidence and requirements, or a project document written for its makers — such as a North Star, the project's principles, a product spec or a design doc — say a line, write it and mark it stated, naming its source; keep any stated or inferred mark the brief already carries. A saved feature spec for the page or feature — `## Goal`, `## What must hold`, and `## Non-goals` in its recipe, product spec, design doc or `docs/goals/`, read as it stood before the change under review — is such a stated source (`stated` for person-confirmed `## Goal`, `## What must hold`, and `## Non-goals`; `stated (delegated)` for an agent-set `## Goal` under named delegation); a `## Goal` marked unconfirmed is inferred, never stated. What the product tells people — its landing page, onboarding, emails, help pages and other copy — is never a stated source, whoever supplies or marks it: it promises what people will get, not what the moment is meant to be, so a line read from it is inferred however closely the copy says it. Where they leave unstated a line the moments under review need, rebuild it from its maker's own aims outside the artifact under review — the request, the surrounding project and, where there is a product, its landing page, onboarding, emails or other copy — and mark it inferred, naming what it rests on. The artifact can reveal its apparent operation; that does not establish that it serves the intended outcome. Where nothing outside the artifact gives the intent, distinguish what can be assessed from unverified purpose fit. Never judge against a generic idea of what such an artifact should be.
- **Verify against rendered evidence and real checks.** Use established project tooling and, for HTML, `node scripts/design-check.mjs <artifact.html>` from this skill's directory. Exit zero means completed, not clean; validate measured candidates and NOTE items against the actual artifact and applicable exceptions before grading, and SKIPPED properties remain unverified. Neither selector presence nor a heuristic count establishes a requirement violation or pass. Exercise the audience's actual loop and states in the rendered artifact — judging what the rendered surface alone communicates to its intended audience, without filling in gaps from repository docs or internal terms unless that audience brings them — and for improvements, compare with the incumbent under matched content, state, output size and useful fidelity, identifying gains and losses in the actual task and visual expression while preserving successful identity and behavior (if the original is unavailable, state that limit rather than claiming superiority).
- **Precedence when judging.** Weigh what the renders show against the loaded standards in this order: experience fit — taken in whole as that person at that moment, whether they get what they came for, its maker gets what it wanted from them, and it feels the way the moment asks — and within it task fit — whether the arrangement lets that loop run, with what the loop needs together visible together, the repeated action reachable without hunting, the sequence's order matching reading order, and representations fitting `references/figures.md`; fitness for the use context; functional floors (states, error paths, recovery); composition and hierarchy (blur or shrink each key render to check that what the eye lands on first and follows matches the moment with nothing secondary competing); craft consistency; copy; and visual impact and creative direction across active use, endings, return, and motion vs. reduced motion. Apply this to every genre, within the user's requirements and existing design system; mechanical correctness alone does not establish finished design. Judge the whole encounter as well as its parts: where relationships become clear, where emphasis competes, and where explanation adds meaning or merely repeats it. Experience fit comes first because the intended experience is what the artifact is for, and task fit sits inside it because its repair restructures the artifact: every finding below them is graded against an arrangement that may not survive. An unfamiliar layout that runs the loop cleanly is not a finding.
- **Precedence limits and ambition bar.** Judge against the artifact's job and chosen direction, never against the arrangement or style you would have chosen; a deviation from a numerical or stylistic default is not itself a finding, and distinguish design judgment from measured audience recall or preference. Name the applicable requirement or the observed task consequence; standards retain their levels and exceptions. Neither a stated rule, a preference nor the intended experience cancels a critical functional or access failure, a loss of entered work, or a misleading promise. An inferred line of the intended experience never outranks a stated line or rule: where they disagree, judge by the stated one and report the disagreement for its owner. A finding about visual ambition must point to what the render leaves unresolved — such as an interchangeable composition or competing effects that obscure the central idea — and describe a concrete improvement within the brief; familiar patterns, restrained styling, and required design-system components are not defects.

## Grading

- **CRITICAL** — the artifact fails its genre's job: the form loses input on error, the deck's argument cannot be restated, content is unreachable or unreadable, the repeated loop cannot be completed at all.
- **HIGH** — a floor violation the audience will hit in normal use: a missing empty or error state, failed contrast on body text, a broken narrow-viewport layout, an arrangement that breaks the loop's co-visibility so every pass costs a scroll away from what is being acted on or a value carried in the head, or a misleading or unsuitable representation that materially obscures information the task needs.
- **MEDIUM** — a clear product or quality gap a careful reviewer would insist on fixing before shipping, supported by the rendered evidence: an unresolved creative direction, or grouping that makes the audience's task materially harder. Misleading controls, wrong behavior and broken explicit promises are High or Critical.
- **LOW** — polish or a nit of any kind: style, naming, structure, or otherwise. An explicit requirement remains binding; a correctness or safety failure or broken binding promise received as Low is regraded from evidence before applying caller policy.

A line's stated or inferred mark says how sure its intent is, not how bad a break of it is: grade the break by its consequence for the person and for what its maker wanted from them there.

The caller supplies the acceptance claims and any deliberately required severity or category
policy. For a claim-based gate, show how the rendered result defeats the audience's use, chosen
direction or an applicable requirement; a grade or alternative aesthetic alone does not defeat
the claim. Preserve explicit thresholds when supplied. Without a requested gate, report
classifications without a verdict; if a verdict is requested without recoverable claims or
policy, ask or report BLOCKED. Missing necessary rendered or interaction evidence stays BLOCKED.

## Reporting

Open the report with the genre line and the intended experience you judged against, each line marked stated or inferred, so its owner can correct a line in one pass. Report each finding with:

- the severity and the rule area
- where it is — the element, screen, and state, with the screenshot or machine-check line that shows it
- what the standard or the line of the intended experience requires, and why this instance fails it, saying so where that line was inferred
- the concrete fix — the changed value or rule where one line is enough, the shape of the change where it isn't. Where what it takes away or changes may be doing a job for the maker, say what the fix could cost that job

Order findings by severity, then by position. A clean artifact is a real result: say so plainly, name the genre, use context, intended experience, references you applied, and any touched project principles below, and stop. Never pad a report with marginal findings to look thorough. Where several findings share one cause — one design decision, or a rule that holds one in place — report that cause once, with the findings it produces and the change to that decision that would remove them together and serve the audience better, beside each finding's own fix. Findings that only look alike share no cause. Repeated instances of one defect are reported once with two or three examples and a count. Where a rule's application is a genuine judgment call, say that in the finding instead of grading it as a defect.

When any loaded principles skill covers the artifact, include `## Project principles (touched lines only)` after the findings (or after the clean-artifact statement when there are none), listing only lines that bear on the calls judged (omitting untouched lines) with each line's handle or short quote and status: `followed — [where the render shows it] | yield shown — [evidence] | departure chosen — [who, where] | trade-off — [both lines, basis] | departs — Finding #N | not judgeable (the render cannot show this line either way)`.

## Scope, and what this is not

This skill evaluates finished or in-progress artifacts on request or under a manifest gate; it gives no design guidance. It does not review prose style: on a document it judges layout, hierarchy, typography, and reading structure, not writing quality.
