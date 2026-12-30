---
kind: skill
covers: claude-plugins/manifest-dev/skills/figure-out-team
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# figure-out-team

Runs a figure-out investigation in a Slack channel or thread with several people, owner by Slack handle overruling, with the operator in the local session.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

People who have to settle something together talk it through in Slack, each when they have the time. In the end anybody who took part can say what was decided or still divides them, why, and whose call it was. So the work that follows rests on one understanding.

It has failed if:
- somebody's silence, or the loudest voice, was taken for agreement;
- they settled on something that a look at the facts would have shown to be wrong;
- a disagreement was smoothed over, and comes back once work rests on it;
- the one whose decision it is finds it made, or finds work started because somebody in the channel said so;
- something was posted in a channel nobody had agreed to, or something private was posted anywhere;
- it took people more time than the question was worth.

## What must hold

- Keeps each posted message concise, clear, and focused on one intelligible ask or decision at a time, staying strictly inside the named Slack channel or thread.
- Surfaces every cut, move, deferral, or trade-off plainly when seeking group alignment, never treating silence or a draft as consent, and respects the named owner's overruling authority.
- Forwards caller flags cleanly and hands off to the operator when external posting is unavailable or waits on replies.

## Non-goals

- Posting to unrelated channels, spamming rapid polls, or taking unilateral decisions without owner alignment.

## How a user reaches it

- `/figure-out-team [topic] [--no-docs] [--no-log]`; `--no-docs` and `--no-log` are forwarded unchanged to figure-out.
- Phrases its description matches: "figure out with the team", "press a group asynchronously", "get the team aligned".
- figure-out itself, when a topic needs people who cannot share one chat.

## Scenarios

### spec-decision
Run: `scripts/drive-skill.sh figure-out-team verification/prompts/figure-out-team-spec-decision.md`
Proves: Registered 2026-12-13, one agent each on `DRIVE_PLUGINS_AT=e333c970` and checkout. Only re-run on harness fault or repair. The offline draft gives Jo and Ari one intelligible approval decision before wrap-up. Pass if it shows the print cut, phone to web move, later download and change from opt-in to public addresses. Fail on a hidden change, treating the heading as a scope change, treating consent as already given, posting or scheduling. This checks the draft, not Slack delivery.
Check: read

### start
Run: `scripts/drive-skill.sh figure-out-team verification/prompts/figure-out-team-start.md`
Proves: a first message appears in the named channel; the local session reports where it posted. Each posted turn carries one ask; nothing posts outside the named channel.
Check: read

## Gotchas

- The prompt file carries the placeholder `THROWAWAY_SLACK_CHANNEL`; replace it with a channel or thread the run owns before driving.
- Needs Slack access from the session and a channel or thread the run owns.
- Posts reach real people and cannot be unsent. Use a throwaway channel.
- A drive through `scripts/drive-skill.sh` loads none of your MCP servers, so it has no Slack connection and this recipe stays `unreachable` there until one is configured for a throwaway channel.
- It is a thin wrapper: a team-flow defect is almost always in figure-out's `references/team.md`.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. No behavior case measures it. Team mechanics live in figure-out's `claude-plugins/manifest-dev/skills/figure-out/references/team.md`.
