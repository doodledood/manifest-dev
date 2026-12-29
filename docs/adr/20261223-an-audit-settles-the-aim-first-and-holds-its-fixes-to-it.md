# ADR: An audit settles what its scope is for first, and holds every fix to it

## Status
Accepted; amended by 20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48: the prototype round shows two or three prototypes to pick from; narrowed by 20261229-audits-infer-purpose-and-ask-about-rejection: the agent infers an unstated purpose and asks only what the person can settle

## Area
Design skills

## Decided by
The user, for the ruling that the audits hold to
20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way, so that a page is judged and changed
from what it is for. An agent under the user's delegation for this change, with no review, for asking
before the audit starts, for the wording, and for which audits it reaches.

## Context
An audit that judges only how easy a page is can make it easier and worse at its job: the step that
slows people down may be what makes them sure enough to pay. `audit-ux` already wrote down
each surface's job for the business before it judged anything
(20261205-surfaces-are-judged-against-the-intended-experience-first). But it rebuilt that job from the
project's files and never asked the owner, who was there. It did not hold its own fixes against that
job, so it could remove something that slowed people down for a reason. And it did not say that a gain
is a guess until people use the result.

20261129-a-tools-wrapper-audits-an-apps-ui-and-ux had turned down any question before the sweep, to
spare a turn. An agent made that choice, before anybody had seen what a wrong guess at the aim costs.

## Decision
- `audit-ux`, `audit-customer-friction` and `audit-customer-anxiety` read what the project says its
  scope is for, and take a first look at it. Where the project does not say, or where something they
  see would be a fault under one aim and right under another, they ask the person before the audit
  starts. In one message they ask what should come of the scope, what a change must not cost and which
  wins when ease and that aim pull apart, with likely answers and what each would change. The answers
  go into the brief as stated.
- Then the audit runs alone, as before. With nobody to answer, it goes on and marks its own answers as
  inferred.
- Every fix is held to that aim. Something that slows or puzzles people may be doing a job. A change
  that takes it away or weakens it says what it could cost, and one that would work against the aim is
  not proposed. A gain that only use can show is called a bet, with the number that would show it.
- `review-design` says of a fix what it could cost where the thing it changes may be doing a job for
  the maker. It asks nobody.
- The prototype round after an audit offers a rough version to react to, and no longer has the person
  pick between variants.
- `audit-state-machines` stays as it is. It looks for states a program reaches by mistake, so no aim of
  a page decides what it finds.

## Alternatives Considered
- **Start at once, and let the owner correct the aim in the report**: no turn before the audit — Not
  chosen: it is what the audit did, and by then every finding and fix rests on the guess.
- **Ask in every audit**: one rule — Not chosen: where the project states the aim, the question asks
  for what the run can read.
- **Ask wherever the project leaves part of the aim open**: no look at the scope first — Not chosen: it
  was the first wording, and projects seldom write down what a change must not cost. So it asked three
  questions about a page whose North Star names its job and that had nothing wrong with it.
- **Ask only where something the audit sees turns on the answer**: fewest questions — Not chosen: it was
  the second wording. On a made-up school whose project says nowhere what its pages are for, the audit
  judged that the school's numbers settled everything it saw, and asked nothing. What the school
  wants was then the audit's own guess throughout. Numbers show what happened, not what the owner wants.

## Consequences

### Positive
- What the owner knows about a page reaches the audit before its findings do.
- A fix that would make a page easier and worse at its job is named as that.

### Negative
- Somebody who starts an audit and walks away finds a question waiting, where nothing says what the
  pages are for or where that decides whether something on them is a fault.

## Enforced by
partly — `tests/test_shared_blocks.py` holds both paragraphs the same in the three audits, and out of
every other skill. The `ad-page` scenarios of all three audits
exercise them. Whether an audit sees
the job a thing is doing stays judgment.

## Source
- Session: an unattended run on https://github.com/doodledood/manifest-dev/issues/568
- Related: 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way
- Related: amends 20261129-a-tools-wrapper-audits-an-apps-ui-and-ux: reopens its rejection of a question
  before the sweep
- Related: amends 20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety
- Related: amends 20261205-surfaces-are-judged-against-the-intended-experience-first: a present owner is
  asked for the lines the project does not state
- Related: amends 20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core:
  its prototype round
