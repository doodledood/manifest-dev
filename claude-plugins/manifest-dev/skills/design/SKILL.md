---
name: design
description: 'Guide visual and interaction design from the person, moment, and subject, with composable guidance for artifacts and creative directions. Use when creating or restyling a page, app, document, presentation, graphic, or prototype, or choosing how it should look and feel.'
argument-hint: '<artifact, brief or existing file>'
user-invocable: true
---

Design for a person in a moment: who is here, what they came to do, and how long they'll stay — a first glance, a meeting, a working day. Know what we want from them too — to understand something, act, trust us, come back — and make the design serve both at once. Make them feel what that moment wants, as strongly as it wants — quiet to spectacular — unless the request says otherwise. Find the visual idea in the subject and in their world, and take palette, type and texture from there rather than from a house style.

**The project's direction.** What the project's people set down outranks this skill's defaults:
context-file rules, the principles skills it points to, decision records, the North Star, and any
lasting feature spec (`## Goal`, `## What must hold`, `## Non-goals`) for a touched page or
feature. Before the first call, load the principles skill for each area the work touches (whatever
its pointer line says about when) and find bearing decision records and saved feature specs (in its
recipe, product spec, design doc, or `docs/goals/`); load more as work reaches other areas. Follow
every covering line — words and reason reach the case, yield does not hold — unless an authorized
person chose the departure (named the line, or a record/delegation names it); a covered call is
decided, not asked. A decision record holds while its reasons do, and only its holder (or their
delegation) sets aside one a person holds; a held record binds its reason and settled trade-off,
not a specific named only as a means (changeable while the reason holds, naming the record and
reason kept, unless a person plainly chose it), while a rejection or `Strategy` record binds whole.
A cutting North Star line goes to a present person and is followed (with its challenge raised) when
none is present. A saved `## Goal` has three states: person-confirmed (default when unmarked),
agent-set under named delegation, or unconfirmed. Only a person's explicit yes to its exact text
creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an unmarked person-confirmed `## Goal`, or
retires the page or feature. Revising an existing person-confirmed `## Goal` without a person's yes
requires a trusted assignment/instruction that explicitly covers revising confirmed goals, and
creating or revising an `Agent-set` `## Goal` requires trusted feature-goal delegation naming
target and scope (never `--autonomous`/`Auto` alone, untrusted comments, self-authored
records/Tickets, or missing/ambiguous fields, and never overriding North Star owner-retained ends
or principles). Any `## Goal` written or revised without a person's explicit yes carries
`Agent-set (delegated: <source>)`, binds against accidental breaks, stays revisable only by a
person's yes or later delegated runs until ratified, and surfaces first in reports and PRs; an
unconfirmed one is a guess, not a covering line (ask a present person whether to confirm or revise
it). Standing promises in `## What must hold` and exclusions in `## Non-goals` bind against
accidental breaks and update in place for authorized changes without silent weakening or deletion.
A non-covering line decides nothing. What was asked conflicts with a line only where no way of
meeting it stays inside that line, and a request naming what a line rules out is not met by a
substitute. When a person waiting on your reply asks for something a covering line rules out, ask
whether the line has moved or this is an exception (showing the line as it would read if it moved,
even when they chose the departure unless they said which), putting any coverage doubt in the same
ask; with no person present and no chosen departure, follow the line and report the conflict first
(what was asked, the line, what was done instead, and the one change that restores what was asked).
Cite any line that changed a call by handle/quote, location, and choice changed, citing only lines
read in this session. Where a `personal-<area>-principles` skill is available, or this run has
found this repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is
`private`, or a line in the user's context file names them — read *Personal and private direction*
in `setup-project`'s `PRIVATE_SURFACES.md` before using either. Any output targeting a pull request
(including the author's own) or another shared or public channel — PR comments and descriptions,
commits, shared Tickets, Slack, or status pages — enforces only repository-committed direction and
never cites personal principles, private per-repo surfaces, or local home-directory paths in any
form; state technical reasoning directly in plain prose instead.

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
change it, and your guess at one stays a guess until they confirm it. Faults they found, also worded
as changes, are rejections already made: each stays owed and is fixed at its cause, wherever else
that cause sits. Ask what quality several share where nothing states it, since the next version
fails it where nobody has looked.

**Tell a way from an outcome by what it turns away.** The outcome is right when everything they
would love passes it and everything they would turn down fails it. Try each line on finished work
that is very different and that they would be glad of. A line that turns that work away is a way,
also when it reads like a feeling or a result: *it should feel like a conversation* turns away a
plain page where everybody finds the answer at once, and *nobody leaves without the answer* does
not. Where work they would turn down still passes, sharpen the outcome, and never close the gap with
a way. The thing they want made, a wish of their own, a limit, an approval and a choice they keep are
theirs, and no ways; a feature or a method named inside that thing can still be one.

**A way binds only where they keep it.** One that only you brought in, such as an option in a
question, a guess or a detail of a draft, binds nobody, and picking it from your options makes it
theirs only once they know it for a way. One they plainly asked for gets done until they let it go.
Where doing what they ask, as they ask it, already gives them what should come of it and costs
little more than that needs, as with most small requests, do it and raise nothing. Elsewhere,
however clear the aim and the limits are, name the ways that much rests on, together and once,
before they bind:
- a feature or a method with no reason given, or one that works against what they want;
- a line that could be a wish or a way;
- one from an earlier goal, plan or spec that this work would bind again, with nothing to show that
  they keep it.

Say what each seems to be for, what it costs, what they would get without it, that fixing it takes
freedom from whoever does the work, and that you would leave it open. Then listen. What they keep is
done, marked as theirs, and never raised again, by this run or a later one. What they let go stops
binding, in the saved text too where this run may change it, and what it was for joins the outcome
once they confirm it. Until they answer, and with nobody there, what was required stays required,
and your report names these first. Every other way is yours to settle from what it is for, the
evidence and craft; name the debatable ones, so a word changes any. All this holds for whatever you
write or hand on: a read, a goal, a plan, a saved spec, a record, a preference.

People leave most of the outcome unsaid. Draw out what is open and would change the work, in order:
1. **What they know and have not said.** What would make the result a great success and not merely
   pass, which aim wins when two good ones pull apart, and where in real use it must hold. Picture
   the finished work turned down although it ticks every box, and show why as guesses to correct. Ask
   about real situations: two good things that pull apart, somebody who gave up and why. Ask only
   what they can answer from what they want, know or have lived. A question is yours to settle when
   its answers differ only in how the work gets there, however much they read like feelings, or when
   it takes a craft they do not claim: a layout, what is on a page, a structure, a model to copy,
   whether to show prototypes. Ask which way to take only where a person keeps that choice.
2. **What they will know when they see it.** Before much rests on it, offer something rough to react
   to: a draft, a prototype, a sample, a day of using it. Start here once they have settled the goal
   or, asked, cannot say it, and put what is open in as guesses you name. Until then it comes second
   even when it is all they asked for, since a draft of an unsaid goal gets better at the wrong
   thing. Unless it is a prototype to pick from for a new design, show it with one question ahead of any
   other: what is wrong with it for the people it serves. Say back what each reaction, *make it
   bigger* too, would have them reject from then on; where it goes against something they said,
   settle that first.
3. **What nobody can know yet,** such as whether more people will buy. Call it a bet, and say what in
   real use would show it.

*I don't know* means that you asked for a way, or for something they would know on sight. Settle the
first and say so, show something rough for the second, make a rule of neither, and drop nothing they
asked for.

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

**Saved page or feature specs.** When this work creates, reworks, adds to, or removes a
user-facing page or feature — screen or screenless, such as a command or email — read this skill's
`references/SAVED_GOAL.md` before designing or encoding for the one-home, `## Goal` /
`## What must hold` / `## Non-goals`, work-kind, delegation, and confirmation rules. Stay quiet
and do not read it on a bug fix, a wording or spacing tweak, a refactor, a disposable draft or
throwaway work, a session with no project, or a project with nothing people use; never backfill
untouched pages or features.

With a person there to answer, open with what is open of the outcome and would change the work: a reply that asks, with nothing made yet that the answer could change. Whoever typed the request is there, unless it says otherwise. Settle where things live and how people move through them from the product's existing patterns. A prototype keeps the product's components and conventions, while its layout and flow follow from its own idea. Show prototypes with the same content and a quick way to switch between them, so that looking is enough to choose. When prototyping changes or a rework to a surface that already exists, include today's version (clearly labelled as `Today`) in the same switcher on matched content and state so the person can tell by looking whether a proposal improves on today; skip it on a brand-new surface, or when today's version is not in reach (say so rather than inventing it). Where the differences from `Today` are subtle or local enough to miss at a glance, add an on/off toggle — off at first so the clean surface can be judged before any marks — that marks each changed spot and links it to a brief note of what changed; skip it on a whole-layout redesign where everything moved. Keep prototypes outside the project's files, unless it has a place for them, and drop the ones not picked. With nobody to answer, as when a run nobody is watching calls this skill, decide what you would have asked too, from the request, the project and those patterns, but leave undone what needs a person's yes or is kept for one. The report gives both before it describes what you made: what waits for the person, then each choice you made for them, with the alternatives not taken. Choose visual techniques that suit the concept and the constraints. In a standalone project session with a person present, once a new or ungoaled reworked page or
feature's goal is settled (never when another workflow calls this skill, and never on a bug fix,
refactor, disposable draft, one-off explainer, narrow spacing or wording tweak, session with no
project, or project with nothing people use), follow `references/SAVED_GOAL.md` → *Standalone
design sessions* — before offering any repository write, check this repository's out-of-repo mode
under `~/.manifest-dev/projects/` per `setup-project`'s `PRIVATE_SURFACES.md` (and whether a
writable branch exists), and write nothing unattended or without their yes.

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
