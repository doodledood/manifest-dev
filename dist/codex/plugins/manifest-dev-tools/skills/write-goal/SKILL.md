---
name: write-goal
description: 'Write or update one standalone goal defining what done means, in at most 4,000 characters, from a Manifest, a figure-out read, a Ticket, a handoff, a plain request, an earlier goal or several of them, interviewing the person first where the result they want is not yet precise. Use when the user wants to turn this work into a goal, update or rewrite a goal already written, or paste one into a goal field with no file reference behind it.'
argument-hint: '<Manifest, figure-out read, Ticket, handoff, request or earlier goal: a path or inline text>'
user-invocable: true
---

Turn the supplied sources into one standalone goal of at most 4,000 characters. The goal replaces
them: the executing agent has none of the sources or this conversation, so any obligation you drop
vanishes and any requirement you invent becomes binding.

**Sources.** Read every source named in the request or conversation — a Manifest, a figure-out read
(in conversation or its log), a Ticket, a handoff, a plain request, an earlier goal, or several
together — plus references needed to understand their intent; ask if missing or ambiguous. Apply
explicit user amendments, keeping settled decisions distinct from suggestions still under
discussion. On a plain request in a project, check any saved goal for the page or feature it touches
(in its recipe, product spec, design doc, or `docs/goals/`): confirmed lines hold unless the person
confirms moving them (surface any conflict or loss rather than re-asking settled lines), while an
unconfirmed saved goal stays a guess to confirm.

What each source owes:
- **Manifest:** its Outcome and every current Acceptance Criterion and Global Invariant with exact
  authority preserved. Hard claims (stated user requirements or applicable project, safety, or
  permission obligations) change only with their source's authorization; working claims and working
  evidence methods remain revisable on evidence while preserving the Outcome and hard requirements.
  Preserve whether review findings are evidence the executor adjudicates or a deliberately required
  threshold/approval, and carry granted disposition authority with its duty to record support (real
  unmet claims and material uncertainty stay unresolved). Rationale, Process Guidance, and Initial
  Approach bind nothing; overall plan approval never hardens working choices, and missing authority
  is a source gap rather than a license to reclassify.
- **Read:** its conclusion, intended result, settled requirements, and proposed assessment, keeping
  hard vs working force intact. Carry only authorized delivery exclusions (not excluded
  investigation branches); evidence, rival explanations, overturn conditions, unaccepted offers, and
  illustrative before/after examples are grounds, not requirements.
- **Earlier goal or other source:** every settled requirement with its original force as the
  person's updates leave it; ideas stay ideas, revisable choices stay revisable, and suggestions
  owe nothing.

**Settle gaps.** Resolve contradictions before drafting. A reader of the goal alone must know the outcome, how to tell done from not done,
scope and exclusions, approval or irreversible boundaries (a PR never grants merge authority), and
where work stops. Leave open methods and verification techniques where the outcome already states
what must hold, and invent no numbers for a rough aim. For a gap requiring investigation or not yet
ready as a question, hand the open question to `figure-out` and use its Read as a source; if
unavailable, say so and ask directly or stop without a goal. Never invent missing answers.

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

**How `write-goal` delegates method and prototypes.** Leave execution method open to the agent that
does the work. New or reworked look-and-flow prototypes belong to that executing agent too: where
look and flow are open and nobody has picked yet (and it is not a narrow tweak within an existing
design, a one-off explainer, or explicitly left to the agent), write the goal so the executing
agent shows the person two or three distinct prototypes — each taken as far as it can go toward the
whole outcome, recommending one with trade-offs — and builds the picked one (or, unattended, the
recommended one, naming it first). Build prototypes yourself only when the person explicitly asks
you to. On updates, ask only where the outcome changes (or where faults share an unstated quality);
treat a Manifest's hard claims as settled unless flagged unconfirmed. Turn a released feature or
method into an idea beside its purpose, omit a released testing routine once its outcome is stated,
and state required-for-itself choices explicitly so later runs do not re-ask. Ask in plain words
with recommendations (using structured options where offered, grouping independent asks).

After an interview that shaped the outcome (unless the person left the rest to you or said to write
it now), play it back in a few plain lines — outcome points, user moments in order, requested items
as fixed or free, open look-and-flow delegated to prototypes unless settled, and your guesses — and
end the turn for correction before drafting. When nobody can answer, keep every unreleased
requirement and check, encode your recommendations as revisable working choices, and list what
stayed unconfirmed in the note below the goal. Stop without a goal if the outcome remains too open
to judge done or lacks an approval boundary.

**List, then draft.** Before drafting, list every obligation, scope limit, exclusion, stopping
condition, and approval boundary the sources owe (applying amendments across dependencies, dropping
removed items and checks that would revive them, merging items sharing one check only if every
condition survives). If the list cannot fit in 4,000 characters without dropping or weakening an
item, ask the user which to cut before drafting.

Draft from the list: open with the finished outcome, then preserve each item's exact force in plain
language (fixed, revisable on evidence, or advisory) with zero IDs, workflow jargon, or source
pointers — except reference files the result will be held beside, which the goal names and instructs
the agent to open. Concrete commands, skills and artifact names may define success when the source
requires them. Keep guiding purpose, boundary examples, and qualified assumptions. State that
done means everything required is seen to hold by agent-chosen evidence plus any source-required
checks and bounded build work (passing a proxy alone never suffices; material working revisions are
explained with affected evidence refreshed; supplied continuation dispositions and reopen rules
stay intact). Explicitly leave open methods, suggestions, and internal design choices free to
replace unasked with anything serving the outcome better (putting each idea beside its purpose),
while preserving human-picked prototypes, retained choices, spending/publishing/removal/irreversible
boundaries, and evidence-backed working-claim rules. Add no unrequested metric, budget, format,
testing routine, review step, or destination-supplied policy. Count characters programmatically
(spaces and punctuation included) to at most 4,000; the ceiling is not a target.

**Cold read (one fresh context, goal first).** Give one fresh context the goal alone plus this file
as the standard — reviewing only, drafting nothing — and ask what it would build, its limits, a
substantially different valid solution it could still choose, and how it would judge done. Then
supply the sources as text (Manifest file, read text + log path, or quoted settling conversation
messages), user amendments, and your list (as a claim to check, not truth, and the sources as the
reference rather than the subject of review) and ask it to work out from the sources what the goal
owes and check for:
- dropped or weakened obligations, invented requirements, or flipped hard/working authority;
- review grades turned into vetoes, erased required approvals, lost disposition authority, advice
  stated as obligation, revived removed scope, or stray source IDs/pointers;
- conditions the sources settle that the goal leaves unjudgeable, or plausible wrong results the
  goal allows that a source check or requester would reject;
- when no Manifest is among the sources, contradictions across conditions and contract holes
  (requirements omitted from done, or checks passing already while the outcome is missing; note
  that a command-verifiable requirement counts as settled).

Settle every finding in one pass (fix or reject with reason) and recount — closing holes by naming
the missing result in done rather than prescribing method, filling genuine source gaps without
invention, and asking the user before cutting if a fix exceeds 4,000 characters. No second review
follows. Without an isolated context, run both readings yourself, goal first, and label the review
self-graded.

**Output.** Return the goal as one paragraph inside a single bare plain-text code fence (no `/goal`
or command prefix). Add a brief note below only if a reference file must be sent alongside the
goal, a finding was rejected (with reason), something stayed unconfirmed, or the review was
self-graded; otherwise return the fence alone. Apart from drafts or prototypes explicitly requested
outside the project's files, this skill drafts text only — never editing sources, setting a running
goal, or starting the work.
