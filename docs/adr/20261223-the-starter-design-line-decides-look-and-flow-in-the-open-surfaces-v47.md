# ADR: The starter design line has the agent decide look and flow in the open (surfaces v47)

## Status
Accepted

## Area
Project context

## Decided by
The user, for the direction this line now follows: a person steers with their aims and the agent
decides how the result looks and flows. An agent in an unattended run, with no review, for changing
the starter line to match in the same change, for its words, and for the release that carries it.

## Context
`setup-project` offers every project a design line on who settles how its surfaces look and flow.
Where no designer owns them, the default was **Show rendered options for look and flow.**: the owner
chooses the overall look and flow from rendered options, because people judge best by looking.

20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way moved that choice to
the agent in `figure-out`, `define`, `design` and `write-goal`, except where a project rule gives it to a
person. The starter line is such a rule. A project that accepted it would keep asking its owner to
pick a look, and following it would be right. In a paired run on a made-up pottery's page, with the
same skills, the goal written under the old line said "The owner chooses the overall look and flow
of the page from rendered options you show them". Under the new line it left the look to the agent.

## Decision
- The default side becomes **Decide look and flow in the open.** The agent settles the overall look
  and flow from what the owner wants to come of the surface, lists those choices so one word changes
  any of them, and shows a rendered draft where the owner's taste matters.
- The reason for the old line stays inside the new one: people judge a render more surely than prose.
  They now react to one, rather than pick between several.
- An owner who asks to choose still does. Calls that change what people can do or pay still go to
  the owner. The other side, a designer's specification, and the line's condition stay.
- It ships as surfaces v47. A project that holds the old line is offered the new one with what it
  changes for the owner, and keeps the old one if they would rather pick. This repository takes the
  new line into its own design principles.

## Alternatives Considered
- **Leave the starter line**: no new surfaces version — Not chosen: every project that takes it gets
  the old behavior back.
- **Tell the skills to ignore the line**: no project needs an update — Not chosen: a project's own
  rules outrank the skills, and a person accepted this one.
- **Drop the choice from the starter set**: one line fewer — Not chosen: a project with a designer
  still needs the other side, and other work in the project, outside the four skills, reads the line
  too.

## Consequences

### Positive
- A project set up from now on, or updated, gets the same behavior from its rules and from the skills.

### Negative
- Projects at v46 get one update offer, which asks for a change only where they hold the old line.
- An owner with firm taste who does not say so meets the agent's pick before their own.

## Enforced by
`tests/test_principles_skills.py::test_v47_look_and_flow_starter_line_and_upgrade_are_pinned` holds the line and the
upgrade guide, and `tests/test_setup_project_versions.py` holds the version. The
`look-in-a-set-up-project` scenario in `verification/recipes/write-goal.md` exercises the line, and
`one-version-behind` and `update-one-behind` the offer.

## Source
- Session: an unattended run on https://github.com/doodledood/manifest-dev/issues/568
- Related: 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way
- Amends 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42: the
  default side of the look-and-flow choice it moved into `design.md` changes; its place and the
  other side stand
