# ADR: Every saved goal says what somebody gets and what goes wrong for them

## Status
Accepted

## Area
Project context

## Decided by
The user, for these: every goal saved for this project's skills and tools is put right by the same tests as
those of `figure-out`, `define` and `design`; the exact new words of `do`'s goal; one more sentence in
`design`'s; and that the other 28 take their new words and stay marked as set by an agent. An agent under
that delegation, with no review by a person, for the words of the 28.

## Context
20261229-the-agent-works-out-what-a-thing-is-for-and-digs-for-what-would-turn-it-down holds a goal to tests:
it shows what it serves, finished work can fail it, what the person would love passes, and what they would
turn down fails, said as what goes wrong for somebody. The other 29 goals were older than that. Thirteen
named nothing that fails them. Most of the rest told how the tool runs, such as *prescribes review passes*
or *hardcodes arbitrary wait seconds*. A run can avoid every one of those and still leave the person with
nothing they can use.

## Decision
- Each goal says who comes, what they leave with and what that is good for, and then what would make them
  say it failed.
- `do`'s goal used to say how the executor works. It now says what a person finds when they come back to
  work they left alone. Its words were the user's, and so are the new ones.
- How a tool works stays in *What must hold* and in its own instructions. No tool changes what it does.
- Lines beside the goals in three recipes said something untrue of their tools, and are put right:
  `design-check` does use a browser where one is there, and loads what the page links to;
  `create-principles-skill` offers more than areas with corrections; and `orchestrate` can take on an
  outcome that somebody assigns to it.

## Alternatives Considered
- **Change only the goals that name no failure**: the smallest edit. Not chosen: a goal that lists missed
  steps lets through what the person would turn down just as well.
- **Ask for a yes to the words of all 29**: every goal would then bind as a person's. Not chosen: it is a
  long read for little gain, and the mark leaves a later run under the same delegation free to do better.

## Consequences
- Positive: a change to a tool can be judged by what it does to the people who use it.
- Negative: these goals are harder to check by a script than a list of steps. Whether one is met stays a
  judgment.
- Negative: 28 of them rest on what agents understood of the tools, and on readers who compared old and new.

## Enforced by
partly — the scenario `which-goal-fails` of `verification/recipes/figure-out.md` holds the tests of a goal
when it is run. Whether a goal says the right thing stays judgment.

## Source
- Session: the user's answers in the session that asked for this change
- Related: amends 20261229-the-agent-works-out-what-a-thing-is-for-and-digs-for-what-would-turn-it-down,
  20261227-clean-up-do-define-design-audit-holdovers-and-upgrade-15-recipes,
  20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role and
  20261227-step-back-from-bandaids-to-outcomes-and-deprescribe-review-writing
