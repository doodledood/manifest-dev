# ADR: Faults found in finished work reopen its outcome, and the interview runs in rounds without being asked for

## Status
Accepted; amended by 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way: the same rule takes the place of the paragraphs on faults and on testing routines, and which example to learn from is the agent's to choose; the rounds, the last question and starting unasked stand; amended by 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out: `write-goal` is retired into `/define --goal` and `OUTCOME_INTERVIEW` moves into `figure-out/SKILL.md` beside `define/SKILL.md` with stay-quiet and `--autonomous` reconciliation

## Area
Goal setting

## Decided by
The user, for four rulings:

- The interview about the outcome goes on in rounds until nothing likely was missed.
- It happens without anyone asking for it, whoever starts the skill.
- A goal is about defining the outcome very precisely.
- How to reach the outcome and how to check it stay with the agent unless one is critical. A goal
  that fixes them locks the work into old ideas and gives up what the agent can think of.

An agent under the user's delegation for this change, with no review, for the rest:

- Faults are read as a missing quality.
- The interview has added points: how good the result must be, where it must hold, what to hold it
  beside, the person's own part, and what may be given up.
- One last question ends the interview.
- Steps an earlier goal has collected are asked about.
- A hole is closed in the outcome rather than with a test.
- An amendment that changes the Outcome waits for a yes.

## Context
20261222-write-goal-and-define-interview-until-the-outcome-is-precise made both skills interview a
person whose first request is rough. It left updates alone. On a real goal in daily use, the person
tried the live result, named several faults and asked for the goal to be updated. `write-goal`
asked nothing and wrote the faults in. The next look at the live result showed a quality the goal
had never stated. Only when the person asked outright for questions did rounds of them settle what
the goal still lacked, and several of the later questions came out of earlier answers.

Fresh runs on a made-up case repeated it (`claude-opus-5-6`, one run each). Given a goal and three
faults, `write-goal` asked nothing and listed three fixes. `define` turned them into three rows and
asked only which moments to keep. The skill gave them grounds: an earlier goal has an answer in
words to every point on its list, and the text said a clear request may need no interview.

The same run added a playback test that nobody had asked for. The skill's own cold reader reports
every requirement that no check settles, and the writer closed each one by adding a test. On a goal
that is updated often, those steps pile up and leave less room for the outcome.

## Decision
The shared interview text of `write-goal` and `define` opens with what it is for. The outcome is
what must be exactly right. Method and testing belong to the agent, so the skill brings one up only
where the outcome depends on that very one or a wrong choice could not be undone.

- Faults found in finished work reopen the outcome unless the text it was built from already rules
  them out. The skill looks for the quality the faults have in common and asks about it, and each
  named fault stays owed. Faults worded as changes to make are still faults. A fault whose right
  behavior is plain, and that shares nothing still unsaid with the others, needs no question.
  `define` does the same when it amends a Manifest, and waits for a yes when the amendment changes
  the Outcome.
- A precise outcome also says how good the result must be, where that has to hold beyond the cases
  the person named, and what real example they would hold it beside. Each is a point of its own,
  because runs that had them in one point asked about one part and left the rest. It says what part
  the person plays, and the order of the aims includes what may be given up.
- The skill starts the interview itself. A long conversation or an earlier agreement does not show
  that the outcome is settled.
- It goes in rounds. When no point seems open, the last question is always what would still make the
  person turn down a result that meets every answer, unless they have said so already. A wording that
  had the skill picture that for itself ended two runs without the answer: only the person has it.
  The person can end the interview sooner by leaving the rest to the skill.
- A testing routine, or a method an earlier goal collected, is asked about like any other named
  solution: wanted for itself, or for what it gives. Until now every check was protected from that
  question. What stays protected is a choice the person weighed and decided, and every limit,
  exclusion, approval, safeguard, condition of being done and stopping point. Silence still releases
  nothing.
- Done means that everything the goal requires has been seen to hold, by evidence the agent chooses,
  together with each check a source requires. A hole the cold reader finds is closed by naming the
  missing result there, not by adding a test. So a check that would pass with the outcome missing, or
  no named check at all, no longer stops the goal when the outcome says what must be seen to hold. The
  note below the goal no longer says what a weak check would miss, because the goal itself now does.

A goal updated with decided changes still gets no question about the rest of its outcome, and a
clear request gets none about its outcome. `write-goal` now also names an earlier goal as a source,
so that updating one starts the skill.

## Alternatives Considered
- **Always interview, whatever the request**: nothing could slip through — Not chosen: a person who
  asks for a decided change would be made to repeat what is settled.
- **Ask a fixed number of rounds**: simple to check — Not chosen: the number says nothing about
  whether anything is still missing.
- **Have a fresh reader look for missing criteria before each play-back**: an eye that did not write
  the answers — Not chosen: it adds minutes to every interview, and nothing yet shows that it finds
  more than the last question to the person does.
- **Drop methods and tests from an earlier goal without asking**: the most freedom — Not chosen:
  silence would then remove something the person meant.

## Consequences

### Positive
- What the person saw go wrong reaches the goal as the quality they want, so the next version is
  held to it in places they have not looked at.
- The goal's words go to the outcome, and the agent can use a better way than the one written down.

### Negative
- A testing routine written into an earlier goal's condition of being done stays required, and
  nobody is asked about it, because that condition is the person's own acceptance.
- An update after faults now costs the person rounds of questions.
- The shared text grows, and every run of either skill loads it.
- A goal says less about how to test, so more rests on the agent's own judgment there.

## Enforced by
partly — `tests/test_shared_blocks.py` holds the shared text (`OUTCOME_INTERVIEW`) the same in `figure-out/SKILL.md` and `define/SKILL.md`. The
`define-goal` recipe's `seen-result`, `faults-as-changes`, `agent-started`, `piled-up-steps`,
`settled-change` and `plain-fault` scenarios, and the `define` recipe's `seen-result` and
`amend-after-faults`, cover asking after faults, starting without being asked, freeing collected
steps and staying quiet. Whether an interview finds every hidden criterion stays judgment.

## Source
- Session: interactive session on 2026-12-22
- Related: amends 20261222-write-goal-and-define-interview-until-the-outcome-is-precise
- Related: amends 20261101-write-goal-replaces-manifest-to-goal-and-fills-gaps-first, whose sources
  now include an earlier goal
- Related: 20261106-source-authority-governs-acceptance-and-revision, which keeps a deliberate
  requirement hard without a reason
