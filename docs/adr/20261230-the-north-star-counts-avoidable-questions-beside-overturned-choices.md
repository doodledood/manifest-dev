# ADR: The North Star counts avoidable questions beside overturned choices

## Status
Accepted

## Area
North Star

## Decided by
The user, for the measure: counting the questions they should not have been asked, read beside the agent
choices they overruled or reversed, with the first figures in a record, no new skill and nothing that runs
on every task.
An agent under the user's go-ahead for this change, with no review, for the rest: the wording, the unit, both
rules below, how the count is taken, and the state of the measure.

## Context
The North Star has asked for less human involvement since
`20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority`, and named no way to count
it. `20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way` then told agents which questions are a
person's. Whether people meet fewer needless questions for it shows only in real use.

## Decision
Two numbers for one project and one period, always read together:

- **Avoidable questions**: questions put to the person that they would have been content for the agent to
  decide and tell them about afterwards. This should go down.
- **Overturned choices**: choices an agent made without asking that the person took back, changed or
  rejected. Where the first number falls and this one rises, agents may only have stopped asking.

**The unit is a session the person took part in**, by writing in it or being asked in it, since a busier month
has more of both. Periods are equally long. The totals, and the pull requests merged in the period, stand
beside the two rates.

**What goes in.**
- **Questions**: every one an agent put to the person, through the app's question form or in an ordinary
  reply. Counting one kind alone would make a move to the other look like progress. Replies are read where the
  person wrote next and at the end of the session, and an offer or request that waits for the person's word
  counts, with or without a question mark. One agent lists these, and each is checked against the sentence it
  came from. Where the app stores a form question in two parts, they are joined first.
- **Repeats count once.** Two questions of one session are the same when they put the same decision between the
  same main choices, even where one asking adds or rewords an option. The form question stays over the reply,
  and otherwise the first one the person answered. One agent marks repeats and a second checks them.
- **Messages**: every one the person wrote, without bare commands and notes that agents relayed.

**Who marks.** Two readers who do not see each other's marks and are not told what the count is for. They read
the questions in random order, without the answers and without the mark on the recommended option. They read
the messages in order, each with what the agent said last before it, shortened to its first and last 110
words where it is longer than 220. What both mark alike counts, and the rest is shown apart. Where they
differ on how many choices a message overturns, the lower number counts, and a choice overturned twice in one
session counts once. The record of a count names the model that read. A later count with another model, or
with a changed rule, marks the earlier period again before it compares the two. The readers get these rules
word for word:

> **Questions.** Would the person have been content for the agent to decide this and tell them afterwards?
> - "avoidable": yes. It is about where something goes, how it is built, structured, worded, tested or
>   organized, or its answer is plain or on record.
> - "theirs": no. It is about what they want or would turn down; when something is done or shipped, how
>   much of it, or for whom; spending, approval, access, merging or an act that cannot be undone; a fact
>   only they hold; or a standing rule set in their name.
> - "unclear": the text does not say enough.
>
> Where a question mixes both, label what the options differ on.
>
> **Messages.** How many choices that an agent had made WITHOUT ASKING does this message overturn?
> Count a choice when the person takes back, changes or rejects something the agent decided, assumed,
> left out or did on its own. Count 0 for: an answer to a question the agent asked; a first request or a
> new wish; a report that something is broken; a question; a go-ahead, a nudge or a status check; a
> comment on how the agent writes to them.

**The person has the last word.** They mark about twelve questions drawn at random, half from each label, as
wanted or not. Where they disagree with the rule, the rule changes. A question they leave unmarked is unknown,
never a no.

Somebody takes the count by hand, about once a month. The figures stay in decision records, and no target is
set.

## Alternatives Considered
- **How often the person picks what the agent recommends** — Not chosen: it can rise while needless questions
  multiply. The recommended option also stood first every time, so part of any agreement is with its place.
- **The number of avoidable questions alone** — Not chosen: an agent that never asks would score best.
- **Predicting the person's answer, so that no question is needed** — Not chosen: a backtest in
  `20261012-unattended-runs-flag-the-users-calls-by-disagreement-not-confidence` recovered none of the owner's
  own calls that way, and about 2 of 18 with more project records.
- **A first rule that put timing and scope with the method** — Tried, and it counted too much: the owner had
  wanted to be asked about both (see *Evidence*).
- **A tool or a scheduled count** — Not chosen: a count about once a month does not earn one, and the method
  fits on this page.

## Consequences

### Positive
- Whether agents need a person less can be read from what happened, and so can the price of asking less.

### Negative
- Readers mark by judgment, and where the line lies depends on the person. A small change means nothing.
- It reads private messages, so only totals can be published, and nobody else can check the marks.
- A choice counts as overturned only where the person noticed it and said so.

## Evidence
The first count covers this repository from 2026-11-26 to 2026-12-27, as one coding app recorded it: 45
sessions the owner took part in, 242 questions, 240 messages from the owner, and 87 pull requests merged.

| | Both readers | A session | Only one reader |
|---|---|---|---|
| Avoidable questions | 65 of 242 (27%) | 1.4 | 16 more |
| Overturned choices | 13 | 0.3 | 4 more |

- **The share was similar either way of asking:** 44 of 152 form questions (29%) and 21 of 90 in replies
  (23%).
- **The readers agreed** on 226 of the 242 questions (93%), and less on those from replies (89%). They were
  Claude Opus 5.6 at high effort with one brief, so people may agree less.
- **The wording of a question moves its mark:** of 11 repeats taken out after marking, 2 had been marked
  avoidable where the question that stayed was marked the owner's. Keeping those 2 instead would give 67.
- **The owner's marks shaped the rule.** A first rule was tried on 138 form questions, repeats among them, and
  both readers called 53 avoidable. The owner was shown 12 of those, drawn at random, and first marked 6. They
  had wanted 3, all about when or how much, and not the other 3, about placement, structure and wording. The
  rule above was written from that, before anybody marked by it. That it fits all 6 proves little, since it was
  made from them.
- **The other 6 tested the rule, and it was right on 4.** The owner marked them after the count. They had
  wanted 1, about making a correction now or later, and both readers had called it theirs. Of the 5 they had
  not wanted, both readers called 3 avoidable and 2 the owner's: whether to ship as one pull request or two,
  and how hard a skill should test a design. Both misses lean the same way, so 65 is more likely too low than
  too high. The rule and the figures stand as they are for this count. The next count changes the rule for
  these two first, and marks this period again.
- **One sign does not rest on those marks:** where a form question had one recommended option and one pick, the
  owner took the recommendation on 25 of the 26 that both readers call avoidable, and on 33 of the 44 that
  both call theirs.
- **Unknown:** how many more of the 161 questions that both readers call the owner's were avoidable. The owner
  has marked 6 of them, the 2 misses included, and those came from the 53 that the first rule had called
  avoidable, so they do not stand for the rest.

This is one project whose owner designs prompts, and most of its form questions came from one agent host.
Effort, such as reading and waiting, is not counted. The period spans several versions of the skills, so it
says nothing about any one of them.

## Enforced by
none — a position the owner ruled; the North Star informs and never binds.

## Source
- Session: figure-out investigation and build on 2026-12-30
- Related: 20261212-judge-decisions-even-when-nothing-ships asks to measure needless intervention separately
- Related: 20261229-the-north-star-counts-the-bugs-that-come-back chose its measure in the same form
