---
name: design
description: 'Guide visual and interaction design from the person, moment, and subject, with composable guidance for artifacts and creative directions. Use when creating or restyling a page, app, document, presentation, graphic, or prototype, or choosing how it should look and feel.'
argument-hint: '<artifact, brief or existing file>'
user-invocable: true
---

Design for a person in a moment: who is here, what they came to do, and how long they'll stay — a first glance, a meeting, a working day. Know what we want from them too — to understand something, act, trust us, come back — and make the design serve both at once. Make them feel what that moment wants, as strongly as it wants — quiet to spectacular — unless the request says otherwise. Find the visual idea in the subject and in their world, and take palette, type and texture from there rather than from a house style.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any confirmed goal saved for a page or feature the work
touches. Before the first call or finding, load the principles skill for
each area the work touches, whatever its pointer line says about when, and find the decision records
and any saved goal that bears on the work (in its recipe, product spec, design doc or
`docs/goals/`); load more as the work reaches other areas. At each call or finding, find the
line that covers it — its words and reason reach the case, and its yield does not hold — and follow
it, or hold the work under review to it, unless a person with authority over it chose the departure:
named the line or set it aside, or a record or delegation names it. A call a covering line settles
is decided, not asked. A decision record holds while its reasons do, and only its holder, or a
delegation from them, sets aside one a person holds.
A held record binds its reason and the trade-off it settled, not a specific it names only as one way
to meet them: a run may change that specific while the reason holds, naming the record and the
reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A
North Star line that would cut an option goes
to a person where one is present and is followed, its challenge raised, where none is. A goal saved
in a document written for the project's makers counts as confirmed unless marked unconfirmed; a
confirmed saved goal changes only on a person's yes to its exact text (or their yes to retiring the
whole page or feature), while an unconfirmed one is a guess, not a covering line, and outside a
review the next session with a person working on it asks whether to confirm or revise it. A line
that does not cover the case decides nothing. Outside a review, when a person waiting on your reply
asks for what a covering line rules out, or for something where no way of meeting it stays inside
one, ask them first whether the line has moved or this is an exception, showing the line as it would
read if it moved, unless they already said which; put any doubt about whether the line reaches the
case into that same question. With no such person and no departure chosen, follow the line and
report the conflict first: what was asked, the line, what was done instead, and the one change that
restores what was asked. A review reads the direction as it stood before the change under review,
and reviews any edit the change makes to it. Wherever calls or findings are reported, one that rests
on a line names its handle or quote, where it lives, and the specific choice it changed, citing only
lines read in this session. Where a `personal-<area>-principles` skill is available, or this run has
found this repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is
`private`, or a line in the user's context file names them — read *Personal and private direction*
in `setup-project`'s `PRIVATE_SURFACES.md` before using either. Any review or output
targeting a pull request (including the author's own) or another shared or public channel — PR
comments and descriptions, commits, shared Tickets, Slack, or status pages — enforces only
repository-committed direction and never cites personal principles, private per-repo surfaces, or
local home-directory paths in any form; state technical reasoning directly in plain prose instead.

The person's attention is the budget. At each moment — a first screen, a slide, the step of a task — decide what matters most for what they came to do and what we want from them, and give it the most, boldly where the moment wants it; everything else supports it or waits. Find those moments by walking the person's journeys first: each scenario they arrive with — the first time, the everyday task, something gone wrong — and the steps it takes. Each step shows what that step needs; the rest stays one step away. Designs most often go wrong in the ways below: spending attention badly, giving the idea too thin a form, or inviting interaction slips. These are defaults to avoid, not rules: use one whenever the request asks for it or the subject and moment call for it.

- Prose, including instructions, where a visual, a single line or the design itself would carry the point.
- Saying a thing twice: a second chart, count, button or section that repeats the first.
- Motion that keeps going after it has landed, plays on its own instead of answering the person, or pulls the eye away from what matters.
- A page that sits completely still, or changes that snap: content that appears without settling in, a view, value or state that jumps instead of moving there, a touch or hover that gets no answer.
- Effects (glow, texture, overlays) that make the content harder to see.
- Drawn stand-ins for imagery: people, plants, objects or scenes built from vector shapes, which read as clip art. Depth and richness come from photography, 3D models, light and material, or from type and space alone.
- More parts than the moment needs: sections, cards, badges, pills and small charts a designer would cut.
- Everything visible at once: every panel, filter, stat and action on screen together, instead of what this step needs with the rest a tap away.
- Decoration standing in for hierarchy: coloured pills, icon tiles, emoji, avatars and tinted badges on every row, doing the work that size, weight, position and space should do.
- Every surface on one plane: panels of equal weight side by side, with no layering, light or depth to say what is in front, active or secondary.
- The same ground every time: cream, linen, warm brown or terracotta, or their dark espresso inversion, chosen by habit rather than from the subject.
- Spectacle before the point for someone arriving cold or working a shift.
- A confirmation dialog where undo would work, or a destructive control sitting beside and styled like a safe one or styled as a loud primary action on a screen where another action leads (save primary destructive prominence for the commitment step).
- Hidden modes where a control changes meaning without showing the active mode and target right beside it.
- Screens and controls mirroring internal system structure instead of the person's activity, or coupled controls presented as independent.
- Borders and equal gaps doing grouping's work: boxing every card, row or section in borders instead of separating with space, surface tone or elevation, or using equal inner and outer spacing so labels and headings float ambiguously between neighbors.
- Chrome and viewport width overriding the content: escalating a primary element instead of quieting competing chrome and secondary controls, inflating semantic headings (`h1`–`h2`) into huge titles when an app's content should lead, or stretching narrow forms and reading text across a wide screen.

It's done when, looking once as that person at each of those moments, they get what they came for, we get what we wanted, it feels the way the moment asks, and nothing is left whose removal they'd miss. Take that look as a squint, blurred or shrunk: what the eye lands on first, and the path it follows from there, is what that moment needs, for them and for us, with nothing secondary louder. Stop there; further passes are refinement the requester can ask for.

Establish the intended use, supported claims, available assets, and constraints from the request, conversation, and project, and fill these in where the evidence is clear.

**The outcome is theirs, the way is yours.** The person owns what should come of the work and what
would make them reject it:
- who it is for, what they do, feel or come away with at each moment that matters, and what the
  project behind it gets from that;
- how good it must be, and what it must pass for where they named a likeness;
- whether they have something real of their own that shows it, such as a recording or a photo;
- where it must hold beyond the cases named: other places, people, conditions, ways of using it;
- which aim gives way when two pull apart;
- what the work must never do, use up, disturb or risk, what needs whose approval, when it counts as
  done and where it stops;
- a yes to spending, to taking something away from people and to what cannot be undone;
- what they have weighed and decided, and each choice that they or a rule keep for a person, who
  makes it from drafts or concrete options.

State each so that finished work could be seen to fail it: *a second payment provider is added
without touching checkout*, not *maintainable*. A want needs no defence. A belief beneath it, such as
*our customers won't use chat* or *the last deploy broke it*, is a claim to check, whoever holds it:
where the evidence disagrees, show it and what the line would become. The line stands until they
change it, and your guess at one stays a guess until they confirm it.

Anything concrete, whoever names it — a button's place, a feature, a structure, an example to
follow, a testing routine, a listed fix — is a guess at what gets there. What they did not ask for
or have not settled, settle from what it is for, the evidence and craft, and name the debatable
ones, so a word changes any. What they asked for stays as asked until they let it go; wanted for
itself, it is part of the outcome. Where it works against what they want, say so once, with the cost
and what you would do instead. Where much rests on it, it could be built as asked and still miss the
result or cost far more than the result needs, and nothing shows whether they want it or what it
gives, ask first which it is, saying what rests on it, what they get without it and what you
recommend. Faults they found, also worded as changes, are rejections already made: each stays owed
and is fixed at its cause, wherever else that cause sits. Ask what quality several share where
nothing states it, since the next version fails it where nobody has looked.

People leave most of the outcome unsaid. Draw out what is open and would change the work, in order:
1. **What they know and have not said.** Picture the finished work turned down, and show why as
   guesses to correct. Ask about real situations: two good things that pull apart, somebody who gave
   up and why. Ask which way to take only where a person keeps that choice.
2. **What they will know when they see it.** Before much rests on it, offer something rough to react
   to: a draft, a prototype, a sample, a day of using it. Start here once they have settled the goal
   or, asked, cannot say it, and put what is open in as guesses you name. Until then it comes second
   even when it is all they asked for, since a draft of an unsaid goal gets better at the wrong
   thing. Unless it is a prototype to pick from, below, show it with one question ahead of any
   other: what is wrong with it for the people it serves. Say back what each reaction, *make it
   bigger* too, would have them reject from then on; where it goes against something they said,
   settle that first.
3. **What nobody can know yet,** such as whether more people will buy. Call it a bet, and say what in
   real use would show it.

**They pick a new design from prototypes.** Many designs reach one outcome equally well, and which
of those to have is their taste to say. So once the outcome is settled, how something new or
reworked looks and flows, such as a page, an app or a deck, comes to them by default as two or three
prototypes. Take each as far as it can go toward that whole outcome, for the people it serves and
for the project behind it, by a different idea, and show none that another beats on every aim.
Recommend one, say what each gains and gives up, and ask which they want, with no reason owed, and
what in it is still wrong; then go on with that one. What sits inside a prototype, such as where a
button goes, stays yours to settle, never a question. Show none for a part added to or changed
within a design that stands, for a one-off page made to explain something to them, or where they
leave the look to you or have settled it. With nobody there to pick, show none: go on with
the one you would recommend and say so first, unless they or a rule keep the pick.

With nothing open and nothing working against what they want, raise nothing and go on.

**What a page or feature is for outlives the work.** For a user-facing page or feature — screen or
screenless, such as a command or email — once its goal is settled (who it serves, what they come
away with, what the project gets, what counts as failing and which aim wins when aims pull apart;
never current layout, placement or internal wiring), it lives in one lasting plain-file home that
helps readers with or without manifest-dev and survives after this work's own files are gone:
1. the project's existing goal, product spec or design doc for that page or feature — update it
   there and never start a second home or copy it;
2. else, where the project keeps recipes, that page or feature's own recipe under `## Goal` (one
   goal per page or feature where a recipe covers several; link to the one home where several
   recipes share one; never in a whole-tree suite recipe; omit nonexistent paths from `covers:`
   until the page or feature exists);
3. else a plain file under `docs/goals/` naming the paths or surfaces it covers.
Never save it as a North Star entry, a decision record or a project principle.

Apply it by kind of work:
- **New page or feature, or a rework with no saved goal:** settle the goal before designing as part
  of the outcome conversation above — never a second interview — and persist it to its one home (or,
  in a plan or Manifest, encode saving it as a hard requirement) only on the person's yes to the
  exact text and path, following this skill's project-write rules (with zero repository writes under
  `--no-docs`, `--team`, interview-only mode, `no-repo-writes`, `private` mode, or no writable
  branch — offering and writing no saved goal in interview-only mode, routing accepted goals to the
  private store in `private` mode when no committed repository goal covers the surface, and carrying
  the exact text and path in the report otherwise; with nobody there, write no saved goal file at
  all — carry the proposed goal as unconfirmed in the report and leave any existing unconfirmed file
  marked unconfirmed).
- **Rework with a saved goal:** start from the saved goal and ask at most whether it still holds;
  name each thing people have today that the rework removes, hides or moves out of the way and what
  they lose.
- **Addition:** where a goal is saved, state which part of it the addition serves and ask nothing
  about the goal unless the request conflicts with it; where none is saved, state that no saved goal
  exists and go on without waiting for one.
- **Removal:** state what the saved goal loses.

Stay quiet — ask, write and add nothing about saved goals — on a bug fix, a wording or spacing
tweak, a refactor, a disposable draft or throwaway work, a session with no project, or a project
with nothing people use; never backfill untouched pages or features.

With a person there to answer, open with what is open of the outcome and would change the work: a reply that asks, with nothing made yet that the answer could change. Whoever typed the request is there, unless it says otherwise. Settle where things live and how people move through them from the product's existing patterns. A prototype keeps the product's components and conventions, while its layout and flow follow from its own idea. Show prototypes with the same content and a quick way to switch between them, so that looking is enough to choose. When prototyping changes or a rework to a surface that already exists, include today's version (clearly labelled as `Today`) in the same switcher on matched content and state so the person can tell by looking whether a proposal improves on today; skip it on a brand-new surface, or when today's version is not in reach (say so rather than inventing it). Where the differences from `Today` are subtle or local enough to miss at a glance, add an on/off toggle — off at first so the clean surface can be judged before any marks — that marks each changed spot and links it to a brief note of what changed; skip it on a whole-layout redesign where everything moved. Keep prototypes outside the project's files, unless it has a place for them, and drop the ones not picked. With nobody to answer, as when a run nobody is watching calls this skill, decide what you would have asked too, from the request, the project and those patterns, but leave undone what needs a person's yes or is kept for one. The report gives both before it describes what you made: what waits for the person, then each choice you made for them, with the alternatives not taken. Choose visual techniques that suit the concept and the constraints. In a standalone project session
with a person present — never for a disposable draft, a one-off explainer, a narrow spacing or
wording tweak, a session with no project, or when another workflow calls this skill — once a new or
ungoaled reworked page or feature's goal is settled, before offering any repository write, check
this repository's out-of-repo mode under `~/.manifest-dev/projects/` per `setup-project`'s
`PRIVATE_SURFACES.md` (and whether a writable branch exists): offer to write that exact goal text
to its one lasting home (never a North Star, decision record or project principle) on their yes to
both the text and destination, offering the private store's `docs/goals/` path in `private` mode
when no committed repository goal covers the surface, and carrying the exact text and path in the
report under `no-repo-writes` or without a writable branch. Write nothing unattended or without
their yes.

Explicit requirements and an existing design system outrank this. Make any proposed departure explicit. When refining existing work, keep what works and change what the feedback is about; keep a narrow refinement within its existing direction, reading only guidance bearing on the change.

## Choose before composing

For a new artifact or substantial redesign, base the creative direction on how
people will use it and what they should notice, feel or accomplish. Honor explicit
preferences. For substantial work, briefly state the direction and why it fits
before composing. The indexes below guide selection. Read only the relevant guides.

| Question | Index |
|---|---|
| How will someone use the artifact? | [Artifact guides](references/artifacts/index.md) |
| What feeling and visual character will serve that use? | [Creative directions](references/directions/index.md) |

These are non-exhaustive repertoires, not required categories. Combine or invent approaches when the brief calls for them. In a blend, give the design a coherent center and use supporting qualities where they help; do not stack every guide's instructions as independent obligations. Different parts of an artifact can serve different moments while sharing a visual identity.

## Consult an instrument when it helps

For a concrete question about the design, the [optional instrument index](references/instruments/index.md) offers measurements of supplied artifacts and observations. Read it when such evidence would help; choose only what fits the person, moment and subject, and keep judgment over the result.
