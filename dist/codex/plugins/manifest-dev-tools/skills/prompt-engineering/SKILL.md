---
name: prompt-engineering
description: 'Create, update, review, or discuss an LLM prompt — a system prompt, a skill, or an agent. Use when writing or improving a prompt, discussing a skill or agent, diagnosing prompt failures, or when the user says a prompt needs work.'
argument-hint: '<request>'
user-invocable: true
---

Write, change or diagnose a prompt — a system prompt, a skill, an agent — so that the model that runs it
gets the result its owner wants, and no line costs that run more than it buys. Every line is load: spent
on every run, taken from the attention the model would put on the work.

## The contract

An action prompt or skill states four things and gets out of the way:

1. **Goal:** what should come of the run.
2. **Sharp falsifiable acceptance criteria,** or rejection bars: concrete checks a reader could see
   finished work fail. *Every migrated route returns 200 with zero stale imports*, never a quality
   adjective such as *clean*, *thorough*, *reliable* or *trustworthy*.
3. **Hard safety, permission and irreversible invariants, and stop conditions,** with a valid way to
   stop or abstain when the task cannot be met.
4. **Shared data or interface formats.**

It says nothing of how: that is the model's, wherever different ways can serve the outcome. The name of a
discipline the model already knows (*adversarial verification*, *rival explanations*) recruits it, where
pages of spelled-out process hold a capable model to one path. A knowledge skill, which supplies data the
model cannot have, turns this trade round: `references/mechanics.md`.

## What fails a prompt

- **Wording covers for bad input.** See *What the run has in front of it*.
- **A line has no source.** Beyond the contract, a line is there because the requester ruled it, because
  it is a fact the run will lack, or because somebody watched a model go wrong without it. Your own
  conclusion over what the run will read anyway is none of these, and neither is a guess at what a model
  might miss; a documented failure to reach or apply that conclusion is. *Would the model do this
  anyway?* can remove a line that has a source, never give it one.
- **It says how, and nothing demands it:** steps, passes, a routine order or dependency the model would
  derive, or the same thing disguised as a *"helpful default"*, *"recommended workflow"* or *"typical
  flow"*. A default value for a parameter is no how. What demands it is hard safety or irreversibility,
  law, an explicit user ruling, or a live test in which current models still fail the sharpened criteria
  without it. So before a mechanism answers a failure, state the outcome behind it with criteria that
  fail the bad result, and try those first. Where one survives, keep the trigger and timing that made it
  work, and remove it once newer models pass without it. On weak evidence, a protection against something
  rare stays only where it guards safety, permission or what cannot be undone.
- **It settles what was not its author's to settle.** The requester's rulings, and the limits on who may
  decide, stand. A choice left to the executor stays open to them. A proposal, a default or an overall
  approval gives nobody permission to change an end or commit someone else's resources.
- **A rule breaks at its edge.** An absolute sits on a judgment call: *always ask before assuming*
  over-fires, while *when the missing fact would change the action, ask; otherwise proceed and label the
  assumption* can be applied. A qualifier quietly excludes cases the principle covers (*under mode X*,
  *by another reviewer*). A tool, scheduler or CLI of one harness is named where the capability in plain
  words would do.
- **It carries what buys nothing.** One meaning in two places, which drift apart; what `package.json`, a
  config file or `--help` already answers, which goes stale; a line that is true and no longer bears on
  the job; an instruction the model follows anyway. Delete the whole sentence rather than trim its words.
- **It reads as a history.** See *Updating*.

Length alone settles nothing. Where a choice matters, see what a fresh reader does with the prompt: hold
the task and inputs fixed, try a valid alternative and a tempting failure, include a case where the
instruction should stay quiet, and judge the result and the actions.

## What the run has in front of it

A run's result is bounded by what it has in front of it: the prompt and everything fed into it — the
inputs filled into a template, the files it reads, retrieved material, tool output, the conversation so
far, what a handed-off agent receives. The model is usually capable enough, so bad output usually traces
to that input. When a run underperforms, read what it actually had, the trace or the filled-in input and
not the template alone, before you change any wording, and look for four faults:

- **Missing** — a piece the task needs is not there, so the run guesses.
- **Conflicting** — two pieces disagree, so the run picks one.
- **Wrong or stale** — a piece is untrue or out of date, so the run repeats it.
- **Noise** — what matters is there, buried under material that does not bear on the task.

Look too at when each piece arrived: a rule read after the act needs an earlier place, not other words.

Fix the input first, at its source: supply the piece or a pointer that reaches it in time, choose one
source where two disagree, correct or drop what is wrong, cut what buries the signal. Complete means
complete for the task, so a fix usually trades noise for the missing piece and adds little. Wording edits
and after-the-fact corrections — a review pass, a self-check, a rule added after a failure — come second:
one that makes up for faulty input leaves the fault in place, and the next run meets it again. Look to the
instructions when the input is already complete, consistent and clean; when the model lacks a capability
no input can supply, change the architecture instead.

## Where a line sits

A line spends one of two budgets. **Context load** is always-loaded material, such as a skill's
description or a rule in an `AGENTS.md`, paid every turn whether or not it fires. **Cognitive load** is
what a person has to hold: which documents exist, and when to reach for each. It buys human judgment, so
spend it where judgment matters. Material behind a pointer costs the pointer's own line; material with no
pointer rides on a person remembering it.

Inline what every path needs, the contract first; put behind a pointer what only some paths reach, unless
it is hardly longer than its pointer. Too much moved down hides what the run needs. Keep a rule, its bounds
and its exceptions together under one heading. A fact that a maintained file holds stays there, behind a
pointer the run can follow in time.

A **pointer** names the material and the condition for reaching it, and its wording decides whether the run
gets there: lead with the word that triggers it, give one trigger per distinct case, and cut what the target
says about itself. Being listed somewhere says little about what a run reads. When a needed target is
missed, sharpen the pointer before you inline the target.

## Wording

- **Reach for a word the model already holds.** *Relentless*, *tight*, *adversarial* anchor a region of
  behavior in one token. When a directive is too weak, use a stronger word rather than more words; a
  coined term recruits nothing and has to be defined.
- **State the target, not the ban.** Naming a behavior makes it available: *write one-line comments*
  beats *don't write long comments*. Keep a prohibition only as a guardrail that cannot be phrased
  positively, beside its positive target. MUST and NEVER are for real invariants.
- **End a phase that has to come first on a condition the run can check.** *Understanding reached*
  invites stopping early, and later phases in view pull toward being done; splitting them helps only
  across a real context boundary. The wording also sets how much work is done: *every caller enumerated*
  forces the sweep that *list the callers* does not.
- **Anchor a slippery rubric with a few judged boundary cases** (input, verdict, short reason) where
  prose still leaves borderline calls inconsistent. Not in a generative or hill-climb judge, where an
  example pulls candidates toward imitating it.
- **Keep the arousal low.** Urgency, all-caps imperatives and heavy praise push toward corner-cutting and
  agreement, and the opening sets the register for the rest. Treat failure as normal in anything
  iterative: *if this approach doesn't work, try another*.

## Updating

After a bad result, start with the input. Then find the gap a line closes before you change anything near
it, and check whether stating the outcome clearly retires an old procedural bandaid. The best patch
usually replaces a line rather than adding one beside it, and a new explicit rule often retires an older
vague hedge. One observed failure earns a fix, never a section.

The updated prompt reads as if written today for what it now does. What a line used to say, when or why it
changed and who asked for it go in the commit message or a decision record, outside the prompt's file: in
the prompt they cost load on every run and can be followed as instructions. Why a rule holds can stay.
Reread the whole file as a newcomer would, not only the lines you touched: each rule stated once, nothing
that contradicts or repeats the new line, the opening still describing what the prompt does. Remove history
notes and the hedges a new rule retires wherever they sit: that changes no rule, so it is not a choice left
to the requester.

## What loads

Read each reference when its condition comes to hold, before you act on it, and none before; after a
compaction, read again the ones you still work by.

| Reference | Loads when |
|---|---|
| `references/DIRECTION.md` | you write, change, review, diagnose, discuss or advise on a prompt that belongs to a project or is meant for one, pasted text too, or a `personal-<area>-principles` skill is available: before the first call, since what the project's people set down outranks this skill's defaults, unless its block, *The project's direction*, is in your context word for word, from this skill or another. The one meant is the full block, where *a covered call is decided, not asked*; a review skill's is shorter. Not when another skill, such as `review-prompt`, loaded this one for its prompt principles only |
| `references/mechanics.md` | the artifact is a skill, an agent or a knowledge skill: frontmatter, naming and layout; isolation and capability declarations; a gap that is data rather than behavior |
| `references/system-prompts.md` | the artifact is a system prompt that ships in a deployment loop, and only then: ready-made blocks for a confirmation before risky or irreversible steps, tool-call budgets, ambiguity, output contracts and high-risk claims, and which blocks depend on the model |
| `references/metaprompting.md` | a prompt is failing and there are logged traces to diagnose it from |

Whatever goes to a pull request or another shared or public place names no personal principle, private
surface or home-directory path.
