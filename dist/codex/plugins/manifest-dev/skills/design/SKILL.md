---
name: design
description: 'Guide visual and interaction design from the person, moment, and subject, with composable guidance for artifacts and creative directions. Use when creating or restyling a page, app, document, presentation, graphic, or prototype, or choosing how it should look and feel.'
argument-hint: '<artifact, brief or existing file>'
user-invocable: true
---

Design for a person in a moment: who is here, what they came to do, and how long they'll stay — a first glance, a meeting, a working day. Know what we want from them too — to understand something, act, trust us, come back — and make the design serve both at once. Make them feel what that moment wants, as strongly as it wants — quiet to spectacular — unless the request says otherwise. Find the visual idea in the subject and in their world, and take palette, type and texture from there rather than from a house style.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records and its North Star. Before the first call or finding, load the principles skill for
each area the work touches, whatever its pointer line says about when, and find the decision records
that bear on the work; load more as the work reaches other areas. At each call or finding, find the
line that covers it — its words and reason reach the case, and its yield does not hold — and follow
it, or hold the work under review to it, unless a person with authority over it chose the departure:
named the line or set it aside, or a record or delegation names it. A call a covering line settles
is decided, not asked. A decision record holds while its reasons do, and only its holder, or a
delegation from them, sets aside one a person holds.
A held record binds its reason and the trade-off it settled, not a specific it names only as one way
to meet them: a run may change that specific while the reason holds, naming the record and the
reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A
North Star line that would cut an option goes
to a person where one is present and is followed, its challenge raised, where none is. A line that
does not cover the case decides nothing. Outside a review, when a person waiting on your reply asks
for what a covering line rules out, or for something where no way of meeting it stays inside one,
ask them first whether the line has moved or this is an exception, showing the line as it would read
if it moved, unless they already said which; put any doubt about whether the line reaches the case
into that same question. With no such person and no departure chosen, follow the line and report the
conflict first: what was asked, the line, what was done instead, and the one change that restores
what was asked. A review reads the direction as it stood before the change under review, and reviews
any edit the change makes to it. Wherever calls or findings are reported, one that rests on a line
names its handle or quote, where it lives, and the specific choice it changed, citing only lines
read in this session. For any area the project's own principles skills do not cover, load the
user's matching `personal-<area>-principles` skill on local, non-shared work and reviews (and read
any private per-repo surfaces under `~/.manifest-dev/projects/` where configured, filling gaps only);
a project principles skill covering an area supersedes the user's for that area, and every
user-level or private line yields silently to any rule, convention, or record the repository commits
— never flagging or asking whether a personal line moved against a repo rule. Any review or output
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

Establish the intended use, supported claims, available assets, and constraints from the request, conversation, and project. Fill these in where the evidence is clear. Ask focused questions when missing information or unresolved alternatives would materially change the design, offering concrete options for creative choices; wait for those answers before committing to affected choices, and proceed with the rest. When the open alternative is an experience choice — where something lives, how the person moves through it, what each step asks — show two or three variants that differ on that choice, made from the product's existing patterns, and let the requester choose by looking, rather than asking about it in prose. With no person present to answer or choose, as when a run nobody is watching calls this skill, decide each such question and choice from the request, the project and the product's existing patterns, and name each one, with the alternatives not taken, first in what you report. State reasonable assumptions for minor gaps and proceed. Choose visual techniques that suit the concept and the constraints.

Explicit requirements and an existing design system outrank this. Make any proposed departure explicit. When refining existing work, keep what works and change what the feedback names; keep a narrow refinement within its existing direction, reading only guidance bearing on the change.

## Choose before composing

Before composing a new artifact or substantially redesigning one, identify its uses and choose the creative direction or combination that serves its goal. Infer these choices from the request and context, honoring explicit preferences. Use the indexes to select and read only the relevant guides. For substantial work, briefly state the chosen approach and why.

| Question | Index |
|---|---|
| How will someone use the artifact? | [Artifact guides](references/artifacts/index.md) |
| What feeling and visual character will serve that use? | [Creative directions](references/directions/index.md) |

These are non-exhaustive repertoires, not required categories. Combine or invent approaches when the brief calls for them. In a blend, give the design a coherent center and use supporting qualities where they help; do not stack every guide's instructions as independent obligations. Different parts of an artifact can serve different moments while sharing a visual identity.

## Consult an instrument when it helps

For a concrete question about the design, the [optional instrument index](references/instruments/index.md) offers measurements of supplied artifacts and observations. Read it when such evidence would help; choose only what fits the person, moment and subject, and keep judgment over the result.
