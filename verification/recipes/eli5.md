---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/eli5
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# eli5

Explains a topic as a dead-simple picture explainer page: big pictures, few words.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody meets an idea that is over their head. A page of pictures, and they get it well enough to say what would happen in a new case. So they can use the idea, or ask the next question.

It has failed if:
- they still can't say what would happen in a new case;
- they have to read their way to the point, or a word they don't know stops them;
- what they now believe isn't true;
- they have to find something to click before it makes sense.

## What must hold

- Produces one self-contained visual explainer page whose path or rendered output is returned directly, using clear visuals and short plain language.
- Keeps everything the reader needs to understand the topic immediately visible on the page rather than hidden behind clicks, tabs, or collapsible widgets, with readable contrast even if design guidance is unavailable.

## Non-goals

- Dense reference documentation, multi-page essays, or interactive dashboards that hide the explanation behind controls.

## How a user reaches it

- `/eli5 <topic>`.
- Phrases its description matches: "explain like I'm five", "a dead-simple picture".
- No other skill calls it.

## Scenarios

### explain
Run: `scripts/drive-skill.sh eli5 verification/prompts/eli5-explain.md --tools`
Proves: one HTML page, styled through design, whose path or Artifact the reply names. Nothing the topic needs is hidden behind interaction.
Check: read

## Gotchas

- Needs a host that can write files or Artifacts.
- Without design available it styles by hand; contrast should still read.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. No behavior case measures it.
