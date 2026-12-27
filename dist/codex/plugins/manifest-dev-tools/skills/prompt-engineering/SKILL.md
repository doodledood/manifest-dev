---
name: prompt-engineering
description: 'Create, update, review, or discuss an LLM prompt — a system prompt, a skill, or an agent. Use when writing or improving a prompt, discussing a skill or agent, diagnosing prompt failures, or when the user says a prompt needs work.'
argument-hint: '<request>'
user-invocable: true
---

A prompt states a goal and gets out of the way. Everything else in it is load — spent on every run, taken from the attention the model would otherwise put on the work — so each line has to buy more than it costs. What follows decides four things: what the run is given, whether a line exists, where it sits, and how it is worded.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any lasting feature spec (`## Goal`, `## What must hold`,
`## Non-goals`) saved for a page or feature the work touches. Before the first call, load the
principles skill for each area the work touches, whatever its pointer line says about when, and
find the decision records and any saved feature spec that bears on the work (in its recipe, product
spec, design doc or `docs/goals/`); load more as the work reaches other areas. At each call, find
the line that covers it — its words and reason reach the case, and its yield does not hold — and
follow it unless a person with authority over it chose the departure: named the line or set it
aside, or a record or delegation names it. A call a covering line settles is decided, not asked. A
decision record holds while its reasons do, and only its holder, or a delegation from them, sets
aside one a person holds. A held record binds its reason and the trade-off it settled, not a
specific it names only as one way to meet them: a run may change that specific while the reason
holds, naming the record and the reason it kept, unless a person plainly chose it; a rejection or a
`Strategy` record binds whole. A North Star line that would cut an option goes to a person where
one is present and is followed, its challenge raised, where none is. A `## Goal` saved in a
document written for the project's makers has three states: person-confirmed (the default when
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
may be revised by a later delegated run on evidence until a person ratifies or revises it, and is
surfaced first in reports and pull requests; an unconfirmed one is a guess, not a covering line,
and the next session with a person working on it asks whether to confirm or revise it. Standing
promises in `## What must hold` and exclusions in `## Non-goals` bind against accidental breaks
too: an authorized feature change updates them in place in its diff, never silently weakening or
deleting a standing promise unless the authorized Outcome explicitly replaces or removes it. A line
that does not cover the case decides nothing. When a person waiting on your reply asks for what a
covering line rules out, or for something where no way of meeting it stays inside one, ask them
first whether the line has moved or this is an exception, showing the line as it would read if it
moved, unless they already said which; put any doubt about whether the line reaches the case into
that same question. With no such person and no departure chosen, follow the line and report the
conflict first: what was asked, the line, what was done instead, and the one change that restores
what was asked. Wherever calls are reported, one that rests on a line names its handle or quote,
where it lives, and the specific choice it changed, citing only lines read in this session. Where a
`personal-<area>-principles` skill is available, or this run has found this repository's private
surfaces — its recorded mode under `~/.manifest-dev/projects/` is `private`, or a line in the
user's context file names them — read *Personal and private direction* in `setup-project`'s
`PRIVATE_SURFACES.md` before using either. Any output targeting a pull request (including the
author's own) or another shared or public channel — PR comments and descriptions, commits, shared
Tickets, Slack, or status pages — enforces only repository-committed direction and never cites
personal principles, private per-repo surfaces, or local home-directory paths in any form; state
technical reasoning directly in plain prose instead.

## What the run has in front of it

A run's result is bounded by what it has in front of it: the prompt and everything fed into it — the inputs filled into a template, the files it reads, retrieved material, tool output, the conversation so far, what a handed-off agent receives. The model is usually capable enough, so bad output usually traces to that input. When a run underperforms, read what it actually had — the trace or the filled-in input, not the template alone — before you change any wording, and look for four faults:

- **Missing** — a piece the task needs is not there, so the run guesses.
- **Conflicting** — two pieces disagree, so the run picks one.
- **Wrong or stale** — a piece is untrue or out of date, so the run repeats it.
- **Noise** — what matters is there, buried under material that does not bear on the task.

Fix the input first: supply the piece or a pointer that reaches it, choose one source where two disagree, correct or drop what is wrong, cut what buries the signal. That usually moves the result more than any other change. Wording edits and after-the-fact corrections — a review pass, a self-check, a rule added after a failure — come after it. A correction that makes up for faulty input leaves the fault in place, and the next run meets it again.

Complete means complete for the task: the fix usually trades noise for the missing piece rather than adding volume. Look to the instructions when the input is already complete, consistent and clean; when the model lacks a capability no input can supply, change the architecture instead.

## Where a line came from

Start from the goal. Each line beyond it needs a source.

- Preserve the requester's rulings and the limits on who may decide. A choice delegated
  to the executor remains open to them. A proposal, default or overall approval gives
  nobody permission to change an end or commit someone else's resources.
- Supply facts the run will lack. Prefer a durable pointer where the run can actually
  follow it in time. Availability in a catalogue says little about what the run reads.
- Counter a default someone observed — starting from the outcome, not the bandaid. Locate the failure first: a missing input, a missed pointer, and a rule read too late need different repairs. Before adding or keeping a procedural mechanism ("how") to patch a model failure (a fixed sequence, an extra review pass, a strict turn-by-turn rule), step back one level and ask what human or product outcome that bandaid was trying to buy; state that underlying outcome clearly first, and keep a concrete mechanism only where testing shows current models still fail the clearly stated outcome without it. Preserve the trigger and timing that made a surviving correction work.

Cut a conclusion supported only by your reasoning over what the run itself will read.
A documented failure to reach or apply that conclusion is independent evidence.
A prediction about what the model might miss is not. The question “would the model
do this anyway?” can remove an otherwise justified line, never supply its provenance.

## Author upward

Build outward from the requested result. State what counts as success, the real
constraints and when to stop. Leave technique open where different approaches can
serve them. Require a sequence only where the source, safety or a dependency demands
it, or the order itself prevents an observed failure.

Where the choice matters, see what a fresh reader does with the generated prompt.
A useful comparison holds the task and available inputs fixed, tries a valid alternative
and a tempting failure, and checks the result and actions. Include a case where
the instruction should stay quiet. Keep rare protections when evidence is weak.
Length alone settles nothing.

## Two budgets

Everything you add spends one of two things:

- **Context load** — always-loaded material, paid every turn whether or not it fires. A skill's description, a rule in an `AGENTS.md`, anything resident.
- **Cognitive load** — what a person has to hold: which documents exist, and when to reach for each. Not a cost to drive to zero — it is what buys human judgement. Spend it where judgement matters.

Material behind a pointer escapes context load for the price of the pointer's own line. Material with no pointer rides entirely on a person remembering it.

## Where a line sits

Three rungs, ordered by how immediately the run needs the material: the **core contract** (goal, hard bounds, stop condition, and only genuinely required sequence), **reference** it consults on demand, and **disclosed reference** in a separate file reached by a pointer. Moving material down keeps the top legible; moving too much down hides what the run actually needs. Branching decides it — inline what every path needs, disclose what only some paths reach.

Keep a rule's statement, its bounds, and its exceptions together under one heading, so reading one brings the others. A rule split across a document is one rule that can drift into two.

A **pointer** is the line naming out-of-context material and the condition for reaching it: a skill description, a reference link. Its wording, not its target, decides whether the run gets there — so lead with the word that triggers it, give one trigger per distinct case, and cut what the target already says about itself. If material must be reached and the pointer is weak, sharpen the wording before inlining the material.

## Wording

**Reach for a word the model already holds.** A pretrained word — *relentless*, *tight*, *adversarial* — recruits priors and anchors a region of behaviour in one token, where a phrase spends several and lands weaker. When a directive is too weak, the fix is a stronger word rather than more words. A coined term recruits nothing, so you pay in definition what a real word gives free.

**The same activation scales from a word to a discipline.** A pretrained concept — *adversarial verification*, *rival explanations*, *goal-based* — activates everything the model already holds about practising it, so a firm goal plus a few such concepts can stand in for pages of process the model would re-derive anyway. Prefer that shape for a whole prompt: state the goal and the rulings that bind, name each discipline by the words that recruit it, and leave the manoeuvring to the model. The backbone stays firm because the goal and rulings bind — not because every step is written down; spelled-out process constrains a capable model to one path where the latent discipline covers them all.

**State the target, not the ban.** A prohibition names the behaviour it forbids and thereby makes it available — the negation is a weak modifier on a strongly activated concept. *Write one-line comments* beats *don't write long comments*. Keep a prohibition only as a guardrail that cannot be phrased positively, and pair it with the positive target.

**End any genuinely required phase on a condition the run can check.** Where safety, a hard dependency, or a proven failure demands sequential phases, *understanding reached* invites stopping early, because later phases still visible ahead pull attention toward being done. Sharpen the bound first; splitting the sequence only helps across a real context boundary, since an inline mention leaves the later phases in view. Wording also sets how much work the phase demands: *every caller enumerated* forces the sweep that *list the callers* does not.

**Give judgment calls a rule, not an absolute.** *Always ask before assuming* over-fires; *when the missing fact would change the action, ask — otherwise proceed and label the assumption* can be applied. Reserve MUST and NEVER for real invariants.

**Anchor slippery rubrics with bounded boundary cases.** On a high-ambiguity rubric or classifier where prose rules still leave borderline calls inconsistent, anchor the boundary with a small bounded set of judged boundary cases (input, verdict, and short reason) rather than stacking more rules — keeping examples out of generative or hill-climb judges where an example pulls candidates toward imitation.

**Keep the arousal low.** Urgency framing, all-caps imperatives and heavy praise measurably shift behaviour — toward corner-cutting under pressure, toward agreement under flattery. Normalize failure in anything iterative: *if this approach doesn't work, try another*, and give tasks with a correctness bar an explicit valid stop or abstain path when the task cannot be met. The opening sets the register for everything after it.

## Pruning

- **One meaning, one place.** The same rule in two files is two texts that drift, and only one of them will be read. (Repeating a *word* on purpose is the opposite move and is fine.)
- **The environment is a source of truth.** A prompt restating what `package.json`, a config file, or `--help` already answers is a cache that goes stale. Cache only what no file confesses: the unwritten convention, the reason, the gotcha.
- **Check every line for relevance**, not just correctness — a line can be true and no longer bear on what the document does. Left unchecked, a prompt accretes layers nobody dares remove.
- **Hunt no-ops sentence by sentence.** An instruction the model already follows pays load to say nothing. Delete the whole sentence rather than trimming its words.

## Edges

A line can earn its place and still break where the prompt actually runs. Check each against the conditions it will meet:

- Naming a harness-bound primitive — a specific tool, scheduler, or CLI — where the capability should be stated in plain language and the model left to find it.
- A qualifier that quietly excludes cases the principle covers (*under mode X*, *by another reviewer*).
- A mechanism stated as the only path — a fixed sequence, a hardcoded number — where the principle should stand and the number be a default.

## Updating

When the change follows a bad result, start with *What the run has in front of it*, and change the prompt's lines only for what the input does not explain. Find the gap a line closes before changing anything near it, and check whether stating the underlying outcome clearly can retire an old procedural bandaid rather than stacking a new guard beside it. The best patch usually replaces a line rather than adding one beside it, and a new explicit rule often retires an older vague hedge. Net change can be positive or negative; the target is balance, not direction.

The updated prompt reads as if written today for what it now does. What a line used to say, when or why it changed, and who asked for it go in the commit message or a decision record, outside the prompt's file: in the prompt they cost load on every run and can be followed as instructions. Why a rule holds can stay. Keep the ruling, not the note that it was ruled.

After the edit, reread the whole file as a newcomer would, not only the lines you touched: each rule stated once; nothing that contradicts or repeats the new line; the opening still describing what the prompt does. Remove history notes and the hedges a new rule retires wherever they sit: removing them changes no rule, so it is not a choice left to the requester.

Guard against building a wall around a single observed failure. One instance is a fix; a section is over-correction.

## References

- `references/mechanics.md` — the shapes: a skill's frontmatter, naming and layout; an agent's isolation and capability declarations; a knowledge skill whose gap is data rather than behaviour.
- `references/system-prompts.md` — a system prompt that ships in a deployment loop, and the ready-made blocks for one: a confirmation before risky or irreversible steps, tool-call budgets, ambiguity handling, output contracts, high-risk claims, and which blocks depend on the model. For that artifact only.
- `references/metaprompting.md` — diagnosing a failing prompt against logged traces.
