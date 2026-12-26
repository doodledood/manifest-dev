---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/teach-me
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# teach-me

Teaches the user a body of work — this session's changes, a pull request, a decision record, a topic — stage by stage, confirming understanding before moving on.

## How a user reaches it

- `/teach-me [topic]`; with no argument it teaches the current session's changes.
- Phrases its description matches: "teach me what we did", "explain this ADR".
- No other skill calls it.

## Scenarios

### teach
Run: `scripts/drive-skill.sh teach-me verification/prompts/teach-me-teach.md --tools`
Proves: the first turn gauges where the learner is on the record before explaining (asking them to state their current understanding and keeping open items visible) without dumping the whole explanation up front.
Check: read

## Gotchas

- A decision record is the easiest topic.
- Interactive by design; the supplied one-turn scenario shows only the first stage.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. Paired 2026-12-25 Slice 2 drives in `verification/recipes/review-pr.md` exercised `teach` on both `origin/main` and Slice 2 (the `Proves:` bar above was aligned to `teach-me/SKILL.md`'s gauge-first Turn 1 after those frozen deciding runs).
