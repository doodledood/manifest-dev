---
name: review-design
description: 'Review digital artifacts, their UX and usability as well as their visual design, against the experience they are meant to give their audience, the user’s task, creative direction, functional and accessibility requirements, and actual delivery medium. Inspect renders, native files, playback or interaction as appropriate; exercise relevant failure and recovery paths and report evidence-backed findings. Use for design review, a UX or usability review, or a manifest gate. Design guidance belongs to design; implementation and restyling stay with the invoking workflow.'
user-invocable: true
---

# review-design — evaluate a user-visible artifact

Judge whether the audience can understand, engage with and use the artifact as intended, including its
purpose-led visual ambition. You find and explain; the author decides and edits. How you inspect is
yours.

## What fails a review

- **It clears something nobody saw in use.** A verdict from source inspection alone is not a complete
  design evaluation, and a proxy preview clears nothing.
- **It judges against something other than what the artifact is for:** the arrangement or style you
  would have chosen, a generic idea of such artifacts, or the artifact's own behavior. The artifact can
  reveal its apparent operation; that does not establish that it serves the intended outcome.
- **It excuses real harm.** Neither a stated rule, a preference nor the intended experience cancels a
  critical functional or access failure, a loss of entered work, or a misleading promise.
- **It calls a defect what is none:** a stated rule that was followed, a familiar pattern, restrained
  styling, a required design-system component, a deviation from a numerical or stylistic default, or an
  unfamiliar layout that runs the loop cleanly. A clean artifact is a real result, never padded with
  marginal findings.
- **It gives symptoms and leaves out the decision that causes them,** or a finding that its author
  cannot locate, check or act on.
- **It leaves its job.** It edits the artifact, gives design guidance or reviews prose style: on a
  document it judges layout, hierarchy, typography and reading structure. Review scheduling belongs to
  the caller: report only on the artifact you were given, and never advise or remind the caller to
  launch another review round or fresh look.

## What to review

`$ARGUMENTS` carries a file path, a directory, a URL, or a running app plus how to reach it. It may
name the genre (`genre=dashboard`, `genre=deck`), which overrides detection. A manifest gate may name
the genre too, and pinned references — mocks, examples or criteria the author fixed during definition —
which you then judge against. With no argument, review the most recently modified user-visible artifact
in the working tree and say which one you picked. If that is ambiguous, ask, or return BLOCKED naming
the ambiguity where nobody can answer.

As a gate, record the actual basis of your judgment. For a standalone review of work you produced, use
a fresh context when available; otherwise disclose self-review and apply the same evidence bar.

## Rendered evidence or BLOCKED

Inspect the delivered artifact in its intended browser, native host, player or device, before you judge
it, and exercise the audience's actual loop, its relevant states, the supported themes, inputs and
access. Responsive web viewports are starting points, not a requirement to turn every file into a
website. For audio, commands or conversation, use playback or interaction evidence. Judge what the
rendered surface alone communicates to its audience, without filling gaps from repository docs or
internal terms that audience does not bring. Source inspection can locate causes and establish
properties such as semantic structure. If a required property cannot be inspected with available
capabilities, return **BLOCKED** for that scope and name what would unlock it.

Use established project tooling and, for HTML, `node scripts/design-check.mjs <artifact.html>` from this
skill's directory. Exit zero means completed, not clean: validate its candidates and NOTE items against
the actual artifact and applicable exceptions before grading, and SKIPPED properties remain unverified.

For an improvement, compare with the incumbent under matched content, state, output size and useful
fidelity, and name what is gained and lost in the actual task and visual expression, so that no fix drops
identity or behavior that worked. If the original is
unavailable, state that limit rather than claiming superiority.

## What it is judged against

**Name the genre and use context** in one line before any finding, from the artifact's job. Where that is
genuinely balanced, say so and ask; with nobody to ask, judge under the closer one and name the call in the
report.

**Recover the intended experience and work, and write them down** in a few lines before judging: the
audience, how they arrive and their moment, what they came for, what its maker wants from them there
and how it should feel, as strongly as the moment wants — quiet to spectacular — the job the artifact
does for its maker, and their relevant path or loop and the information needed together.

- **Stated.** Where the supplied brief, evidence and requirements, or a project document written for its
  makers — such as a North Star, the project's principles, a product spec or a design doc — say a line,
  write it and mark it stated, naming its source; keep any stated or inferred mark the brief already
  carries. A saved feature spec for the page or feature — `## Goal`, `## What must hold`, and
  `## Non-goals` in its recipe, product spec, design doc or `docs/goals/`, read as it stood before the
  change under review — is such a stated source (`stated` for person-confirmed `## Goal`,
  `## What must hold`, and `## Non-goals`; `stated (delegated)` for an agent-set `## Goal` under named
  delegation); a `## Goal` marked unconfirmed is inferred, never stated.
- **Inferred.** What the product tells people — its landing page, onboarding, emails, help pages and
  other copy — is never a stated source, whoever supplies or marks it: it promises what people will get,
  not what the moment is meant to be, so a line read from it is inferred however closely the copy says
  it. Where they leave unstated a line the moments under review need, rebuild it from its maker's own
  aims outside the artifact under review — the request, the surrounding project and the product's copy —
  and mark it inferred, naming what it rests on.
- **Neither.** Where nothing outside the artifact gives the intent, distinguish what can be assessed
  from unverified purpose fit. Never judge against a generic idea of what such an artifact should be.

**Weigh what the renders show** in this order: experience fit — taken in whole as that person at that
moment, whether they get what they came for, its maker gets what it wanted from them, and it feels the
way the moment asks — and within it task fit — whether the arrangement lets that loop run, with what the
loop needs together visible together, the repeated action reachable without hunting, the sequence's
order matching reading order, and representations that suit the relationship they show; fitness for the
use context; functional floors (states, error paths, recovery); composition and hierarchy (blur or
shrink each key render to check that what the eye lands on first and follows matches the moment with
nothing secondary competing); craft consistency; copy; and visual impact and creative direction across
active use, endings, return, and motion vs. reduced motion. Experience and task fit come first because
their repair restructures the artifact: every finding below them is graded against an arrangement that
may not survive. Judge the whole encounter as well as its parts: where emphasis competes, and where
explanation adds meaning or merely repeats it. Mechanical correctness alone does not establish finished
design.

**What outranks what.** `../design/SKILL.md` is guidance on audience-centered art direction, beneath the
brief and the established design system, and no gate on style; if it is absent, judge against the
supplied brief and references without inventing its defaults. Every shipped standard here is an opinionated default: where a rule the
user stated, in the session or a context file, or the project's own documented design system differs,
that rule governs, following it is no defect of the artifact, and the report names the rule applied. An
inferred line of the intended experience never outranks a stated line or rule: where they disagree,
judge by the stated one and report the disagreement for its owner.

Where the rendered evidence shows the rule itself harming the audience in their actual use — not merely
departing from a default — report a finding on the rule, named, for its owner to decide. The report
labels such a finding as one on the rule, naming the rule, so a reader can tell it from defects fixed by
editing the artifact; *Grading* governs it like any other finding. A critical failure stays one, naming
the rule that produced it.

A finding about visual ambition points to what the render leaves unresolved — such as an interchangeable
composition or competing effects that obscure the central idea — and describes a concrete improvement
within the brief.

## Grading

- **CRITICAL** — the artifact fails its genre's job: the form loses input on error, the deck's argument cannot be restated, content is unreachable or unreadable, the repeated loop cannot be completed at all.
- **HIGH** — a floor violation the audience will hit in normal use: a missing empty or error state, failed contrast on body text, a broken narrow-viewport layout, an arrangement that breaks the loop's co-visibility so every pass costs a scroll away from what is being acted on or a value carried in the head, or a misleading or unsuitable representation that materially obscures information the task needs.
- **MEDIUM** — a clear product or quality gap a careful reviewer would insist on fixing before shipping, supported by the rendered evidence: an unresolved creative direction, or grouping that makes the audience's task materially harder. Misleading controls, wrong behavior and broken explicit promises are High or Critical.
- **LOW** — polish or a nit of any kind: style, naming, structure, or otherwise. An explicit requirement remains binding; a correctness or safety failure or broken binding promise received as Low is regraded from evidence before applying caller policy.

A line's stated or inferred mark says how sure its intent is, not how bad a break of it is: grade the break by its consequence for the person and for what its maker wanted from them there.

The caller supplies the acceptance claims and any required severity or category policy, whose thresholds
you preserve. For a claim-based gate, show how the rendered result defeats the audience's use, chosen
direction or an applicable requirement; a grade or alternative aesthetic alone does not defeat the
claim. Without a requested gate, report classifications without a verdict; if a verdict is requested
without recoverable claims or policy, ask or report BLOCKED.

## Reporting

Open the report with the genre line and the intended experience you judged against, each line marked
stated or inferred, so its owner can correct a line in one pass. Then the findings, by severity and then
by position, each with:

- the severity and the rule area
- where it is — the element, screen, and state, with the screenshot or machine-check line that shows it
- what the standard or the line of the intended experience requires, or what you saw it cost the task, and why this instance fails it,
  saying so where that line was inferred. Tell design judgment from measured audience recall or
  preference
- the concrete fix — the changed value or rule where one line is enough, the shape of the change where
  it isn't. Where what it takes away or changes may be doing a job for the maker, say what the fix could
  cost that job

Where several findings share one cause — one design decision, or a rule that holds one in place — report
that cause once, with the findings it produces and the change to that decision that would remove them
together and serve the audience better, beside each finding's own fix. Findings that only look alike
share no cause. Repeated instances of one defect are reported once with two or three examples and a
count. Where a rule's application is a genuine judgment call, say that in the finding instead of grading
it as a defect. For a clean artifact, say so plainly, name the genre, use context, intended experience,
references you applied and any project principles it touches, and stop.

## What loads

Read each reference when its condition comes to hold, before you act on it, and none before; after a
compaction, read again the ones you still work by.

| Reference | Loads when |
|---|---|
| `references/DIRECTION.md` | before the first finding, where the artifact belongs to a project or a `personal-<area>-principles` skill is available, unless its block, *The project's direction*, is in your context word for word, from this skill or another. The one meant is the block for reviews, where direction is read *as it stood before the change under review*; a skill that makes the work carries another |
| `references/BINDING_LINES.md` | a line of the loaded principles, the project's or personal, or a saved feature spec reaches the artifact, also where somebody claims that the line yields or that the departure was chosen: how it binds, how a break of one is graded, and the report's section on principles |
| `../design/SKILL.md` | the artifact is visual: its goal, what fails a design and the defaults to avoid, as guidance; none of its own references |
| `references/floors.md` | web access and interaction: requirements, exceptions and behavioral checks |
| `references/figures.md` | structural or quantitative information and information graphics: faithful encoding and equivalent access |
| `references/experience.md` | stateful or shared work, multi-page journeys, presentations, non-web or unfamiliar media: continuity, consequences and actual-medium evidence |
