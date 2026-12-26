# ADR: write-goal and define interview until the outcome is precise, and ask what a named solution is for

## Status
Accepted; amended by 20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds: faults found in finished work reopen the outcome, the interview goes in rounds until nothing likely is missing, and testing routines are asked about like other named solutions; amended by 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way: one rule on what is the person's and what is the agent's takes the place of the list of points and the paragraph on named solutions, and holds in figure-out and design too; amended by 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out: `write-goal` is retired into `/define --goal` and `OUTCOME_INTERVIEW` moves into `figure-out/SKILL.md` beside `define/SKILL.md` with explicit stay-quiet restraint on clear requests

## Area
Goal setting

## Decided by
The user, for the rulings that a goal should hone the outcome through questions, that the interview
be thorough, test assumptions and bring out criteria the person has not said, that everything else
be left to the agent with full freedom except limits on the work that matter, that the goal print
without a command, and that `define` be looked at too because a Manifest is a goal of its own. An agent under the user's delegation for this
change, with no review, for who conducts the interview, the list of what an outcome needs, the
play-back, sharing one text between the two skills, and what happens when nobody can answer.

## Context
`write-goal` guarded hard against losing what a source says. It listed every obligation, drafted
from the list and had a fresh reader hunt for anything dropped. It asked about a missing done check
or stop point, but it let "a rough aim" stay open and had no rule for a request that names a way
to reach a result. `define` opened every Manifest with an Outcome, and had no rule for one the
person had only half described.

People often do both at once: they describe a result loosely and name a few features that they
think will get there. On one real request, three features the person had offered only as ideas were
carried as fixed requirements through several rewrites. The person's actual goal appeared only when
they asked to be questioned about the outcome. One fresh run of each skill showed the same default (`claude-opus-5-6`):

- Asked for a goal to bring first-time visitors to a library, `write-goal` made a carousel, a chatbot
  and a weekly email mandatory. Its own review raised that they might only be ways to get visits,
  and it rejected that because the person had "asked for each one outright".
- Asked for a museum page that "really moves people", `define` went through `figure-out`, asked
  whose story to tell, and wrote a plan that listed the map and the slider as fixed by the person.
  It never asked who the page was for or what would be unacceptable, and filled in a visitor of its
  own.

`figure-out` already looks for the problem behind a stated solution
(20260714-figure-out-roots-crux-tree-above-solution-shaped-topics). Its read can still end with
these answers open, because a read aims at understanding.

## Decision
`write-goal` and `define` treat an imprecise outcome as a gap and interview the person until it is
closed. Both carry one text, which names what a precise outcome answers: who it is for, what they go
through from start to finish and do or feel when it works, which aims come first, what would make the
person reject work that meets every stated line, and what the work must not use up or disturb while
it runs. A word such as "amazing" answers none of these until the person says what they would see.
The skills ask only what could change the work and what the sources do not answer, so a clear
request may need no question, and they stop asking once the person leaves all the rest to them. An
answer the skill recommended and the person did not choose is a working choice, which the agent may
revise on evidence.

A requested feature, design or method that much of the work rests on is asked about unless the
sources show whether the person wants the thing or what it gives. Having asked for it does not
answer that. Kept, it is hard and needs no reason, as
20261106-source-authority-governs-acceptance-and-revision requires. Released by the person, it
becomes an idea beside what it was for: advice in a goal, a suggestion in a Manifest's Initial
Approach. Silence never releases it. With nobody to answer, it stays required, and the goal's note
or an assumption in the Manifest says it was not confirmed.

A goal then says that what the sources leave open or only suggest is the agent's to replace with
anything that serves the outcome better. That freedom covers method, never spending, publishing or
an approval.

Each skill conducts the interview itself. `write-goal` keeps `figure-out` for a gap that needs
investigation or cannot yet be put as a question, which is the line
20261101-write-goal-replaces-manifest-to-goal-and-fills-gaps-first drew. `define` still starts from
`figure-out` when understanding is missing, and asks what the read left open. An interview that
shaped a goal ends by playing every answer back for the person to correct: the experience as its
moments in order, each requested feature as fixed or free, and what the skill guessed. `define`'s
digest now marks its guesses about the outcome for the person to confirm.

The goal prints as its words alone, with no `/goal` or other command in front, so it can be pasted
into any goal field.

## Alternatives Considered
- **Run `figure-out` for every imprecise outcome**: it presses assumptions well — Not chosen: a read
  can stay looser than a goal needs, as the museum run showed, and a question that can already be
  asked does not need an investigation.
- **Put the rule in `figure-out` instead of `define`**: one place, and other users of a read gain it
  — Not chosen: `define` also runs from a conversation or a read made earlier, and most
  investigations end in no build, so they would carry the text for nothing.
- **Treat every named feature as an idea unless the person says it is fixed**: it gives the most
  freedom without a question — Not chosen: silence would then drop something the person meant.
- **Keep every named feature as a requirement and mark some as advice**: this was the behavior —
  Not chosen: the skill cannot tell which is which without asking.

## Consequences

### Positive
- A rough request reaches a goal or a plan that states what the person wants rather than their first
  idea of how to get it.
- The working agent knows what each idea was for, so it can recognize a better one.

### Negative
- A rough request now costs the person one or more rounds of questions first. On the one rough
  request both skills were tested on, `write-goal` took two rounds and a play-back, and `define` took
  five rounds.
- Both skills' text grows, and every run loads it.

## Enforced by
partly — `tests/test_shared_blocks.py` holds the shared text (`OUTCOME_INTERVIEW`) the same in `figure-out/SKILL.md` and `define/SKILL.md`; the
`define-goal` recipe's `names-solutions`, `hidden-outcome`, `clear-request` and `unattended-solution`
scenarios and the `define` recipe's `hidden-outcome`, `clear-request` and `unattended-solution` cover
asking, staying quiet and never releasing by silence; no scenario requires the `figure-out` route for
a gap that needs investigation; whether a run finds every hidden criterion stays judgment.

## Source
- Session: figure-out read and `/auto` run on 2026-12-22
- Related: narrows 20261101-write-goal-replaces-manifest-to-goal-and-fills-gaps-first, whose
  direct questions covered only the outcome's presence, the done check, the limits and the stop
- Related: 20261116-figure-out-presses-on-need-by-what-rests-on-it
