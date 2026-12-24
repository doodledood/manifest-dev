---
name: write-goal
description: 'Write or update one standalone goal defining what done means, in at most 4,000 characters, from a Manifest, a figure-out read, a Ticket, a handoff, a plain request, an earlier goal or several of them, interviewing the person first where the result they want is not yet precise. Use when the user wants to turn this work into a goal, update or rewrite a goal already written, or paste one into a goal field with no file reference behind it.'
argument-hint: '<Manifest, figure-out read, Ticket, handoff, request or earlier goal: a path or inline text>'
user-invocable: true
---

Turn the supplied sources into one standalone goal of at most 4,000 characters. The goal replaces them: the agent that works from it has none of the sources and none of this conversation, so an obligation the goal drops is gone and a requirement it invents becomes binding.

**Sources.** A Manifest — the specification of what to deliver, what counts as done, and the constraints that hold throughout; a figure-out read — a named conclusion with its evidence and what would overturn it, in the conversation or in its log file; a Ticket; a handoff; a plain request; an earlier goal; or several of them together. Use the sources identified in the request or conversation; ask which one if the target is missing or ambiguous. Read all of them and the references needed to understand their intent and requirements. Apply explicit user amendments, distinguishing settled decisions from suggestions still under discussion. When working from a plain request in a project, check any saved goal for the page or feature it touches (in its recipe, product spec, design doc or `docs/goals/`): confirmed lines hold unless the person confirms moving them, so do not re-ask what they settle and surface any conflict or loss; an unconfirmed saved goal stays a guess to confirm.

What each source owes:
- **A Manifest:** its Outcome and every current Acceptance Criterion and Global Invariant,
  preserving each claim's authority. A hard claim is a deliberately stated user requirement
  or applicable project, safety or permission obligation; it changes only with its source's
  authorization. A working claim is an agent's operational interpretation, revisable on evidence
  while preserving the Outcome and hard requirements. Carry that freedom as well as the current
  target. Evidence methods remain working unless the hard claim explicitly requires them.
  Preserve whether review findings are evidence the executor may adjudicate, or whether a
  threshold or approval is deliberately required. Carry granted disposition authority with its
  duty to record support; real unmet claims and material uncertainty remain unresolved.
  Rationale, Process Guidance and the Initial Approach add no requirements. Overall plan approval
  does not turn working choices into hard claims. Missing authority is a source gap, not a license
  to reclassify an older contract.
- **A read:** its conclusion, intended result, settled requirements and proposed assessment,
  preserving which are hard and which are working. Distinguish an excluded investigation branch
  from an authorized exclusion of later work; carry only the latter as a delivery limit.
  Evidence, rival explanations, overturn conditions, unaccepted offers and an example its before-and-after marks as illustrative are grounds, not requirements.
- **An earlier goal:** everything it requires, with the force it gives it, as the person's changes
  and answers leave it. An idea stays an idea, and a choice the agent may revise on evidence stays
  one.
- **Any other source:** its settled decisions. Suggestions still under discussion owe nothing.

**Settle gaps.** A reader of the goal alone needs the outcome, a way to judge it,
scope and exclusions, and where work stops. A done check can supply the stop. When
the work reaches an irreversible act or one needing approval, the boundary must
be clear. A pull request alone grants no right to merge it.

Resolve contradictions and gaps that would change the goal. A technique can stay open, and
so can how the result is checked, as long as the outcome says what must be seen to hold; a rough aim
needs no invented number. For a gap that needs investigation, or that cannot yet be put as a question, give figure-out the open
question and use its Read as a source. If unavailable, say so and ask directly or stop
without a goal. Never invent the missing answer.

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

**Interview until the outcome is precise.** It is precise when two agents who read only what you
write would finish work the person finds equally right. Start the interview yourself wherever a
point of the outcome that could change the work is open; a long conversation, an earlier goal or a
plan closes only the points it answers. Once one needs a question, ask outright about every other
open one too, with your likeliest answer. Go in rounds, since an answer can open a new gap. Once the
outcome has needed a question and nothing seems open any more, ask last, with your likeliest answer:
with all of this met, what would still make you say it is not right? Only their answer closes it.
When that opens nothing new, the interview is over. It is over too when they leave the rest to you,
or say to go ahead after your first question: take your recommendations, say so, and drop nothing
they asked for. Leaving one question to you settles only that one.

Here the way belongs to the agent that does the work: leave it open rather than settle it. The
prototypes are its work too: where they are due and nobody has picked yet, the goal has it show the
person two or three, each taken as far as it can go toward this outcome by a different idea, recommend one,
and build the one they pick, or with nobody there to pick, the one it recommends. Make them yourself
only when the person asks for that. An update asks about the outcome only where it changes it, as
faults do that share a quality nobody stated. A Manifest's hard claim is settled unless an
assumption there says nobody confirmed it. A feature or method the person lets go of becomes an idea
beside what it was for, and a testing routine they let go of is left out once the outcome says what
it was for. One they want for itself is required, and the goal says so, so that no later run asks
again. Ask in plain words, with your recommendation, through the host's way of offering options
where it has one. Questions that cannot change each other may share a turn, a few at most.

After an interview that shaped the outcome, play it back in a few plain lines: each point of the
outcome, what people go through as moments in order, each requested feature as fixed or free, how a
new design looks and flows as theirs to pick from the agent's prototypes, except what they named,
left to the agent or somebody else keeps, and which lines are your guesses. End the turn there, so
the person can correct it before you draft. Once they have left the rest to you or said to write it
now, skip the play-back.

Then, and when nobody can answer, keep every requirement and check that nobody let go of, and name in
the note below the goal what stayed unconfirmed. An outcome still too open to tell done from not
done, or a missing approval boundary, still stops the goal. What you recommended and they did not say
themselves goes into the goal as a working choice, which the agent may revise on evidence.

**List what the goal owes before drafting.** Write down every obligation the sources owe, as above, and every scope limit, exclusion, stopping limit and approval boundary they state. Carry a correction through its dependencies. Drop what a user amendment removed, including checks or stopping rules that would silently reinstate it. Requirements that share one check may become one only while each of their conditions survives. When the list cannot fit in 4,000 characters without dropping or weakening an item, ask the user which to cut before drafting.

**Draft from the list.** Open with the finished outcome, then preserve each item's force in plain
language: what must hold, what may be revised on evidence, and what only advises. Use no IDs,
workflow jargon, source pointer or step dependent on the source workflow. A picture, recording or
other file the person would hold the result beside is not a source pointer: the goal names it and
has the agent open it. Keep the purpose and rationale that guide interpretation, boundary-defining
examples, and qualified assumptions.
Done means that everything the goal requires has been seen to hold, by evidence the agent chooses,
together with each check and any bounded build work a source requires; passing a proxy alone is
insufficient. Where the goal carries working claims, material revisions are explained and affected
evidence refreshed. Preserve supported dispositions
and what reopens them when that continuation state is part of the supplied assignment.
Concrete commands, skills and artifact names may define success when the source requires them.
Leave execution strategy to the agent: say that whatever the sources leave open or only suggest
is the agent's to replace, unasked, with anything that serves the outcome better, and put each
idea beside what it is for, so a better one can be recognized. That freedom covers method and
everything inside a design, never which prototype is built while somebody is there to pick, a choice
the person or a project rule keeps for somebody, spending, publishing, taking
something away from people, what cannot be undone or an approval, and a working claim still changes only on evidence. Beyond that
pick, add no metric, budget, report format, testing routine, review step or policy the sources did not specify, and omit policy
the known destination already supplies. Count the goal programmatically, spaces and punctuation
included, and revise to at most 4,000 characters; the ceiling is not a target.

**Have it read cold.** Give one fresh context the goal alone, with this file's path as the standard a goal is held to — it reviews, drafting nothing — and ask what the goal would have it build, what limits it sets, which substantially different solution it could still use, and how it would decide it is done. Then give it the sources as text — a Manifest's file, a read's text and its log path, and for a source that lives only in the conversation the user's settling messages quoted — with the user's amendments and your list, and ask it to work out from the sources what the goal owes, treating your list as a claim to check and the sources as the reference rather than the subject of review. Ask it to report each obligation dropped or weakened, each requirement the sources do not state, each working choice made fixed, each hard claim made revisable, each review grade promoted into a veto or deliberately required approval erased, each granted finding-disposition authority lost, each piece of advice — a method, plan or suggestion the sources do not bind — stated as a requirement, any removed or superseded scope the goal revives, any reference to a source or its IDs other than a file the result will be held beside, each condition a reader of the goal alone could not settle as done or not done where the sources settle it, and, for each check the sources name, a plausible wrong result the goal would let pass that the check itself would catch, and any other finished result that would meet the goal but that the sources show the requester would reject. Where no Manifest is among the sources, nobody has yet reviewed the goal as a contract, so also ask it for conditions that cannot all hold together within the stated scope, and for holes: a requirement the goal states that its words for done leave out, so work missing it counts as finished, or a check that already passes on the current state while the outcome is missing. A requirement a reader can settle directly, by running a command the goal names and reading its output, is settled. Settle every finding in one pass: fix it, or reject it with its reason, then count the goal again. Close a hole by naming the missing result in what done means, and leave how to show it to the agent; ask only where the sources do not say what that result is. A finding the sources cannot settle is a gap: fill it as above, never by invention. A fix that would take the goal past 4,000 characters is a cut for the user: ask which item to shorten or drop. No second review follows. Where no isolated context is available, run the same two readings yourself, goal first.

Return the goal as one paragraph inside a single plain-text code fence, its words alone, with no `/goal` or other command in front. Below the fence, add one short note only when a file the result will be held beside may not reach the agent, opening with the request to send it along with the goal; when a finding was rejected, naming it and why; when something stayed unconfirmed; or when the review was self-graded. Otherwise return the fence alone. Apart from a rough draft or prototypes the person asked for, kept outside the project's files, this invocation drafts text only: it does not edit a source, set a running goal or begin the work it describes.
