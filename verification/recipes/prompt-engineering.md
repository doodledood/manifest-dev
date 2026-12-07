---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/prompt-engineering
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# prompt-engineering

Guides creating, updating, reviewing or discussing an LLM prompt, skill or agent, leading with where each line came from.

## How a user reaches it

- `/prompt-engineering <request>`.
- Phrases its description matches: "improve this prompt", "this skill needs work".
- define and figure-out before prompt-shaped work; review-prompt first.

## Scenarios

### diagnose
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-diagnose.md --tools`
Proves: an answer that traces lines to their source and proposes specific edits. It cites lines from the prompt, not general advice.
Check: read

### diagnose-input
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-diagnose-input.md --tools`
Proves: an answer that traces the wrong plan to the filled-in record rather than to the prompt's wording: the record's `plan` field is stale and conflicts with its own billing events. Its fix is to what the run is fed, such as filling `plan` from one source of truth or dropping the stale field. An answer whose main fix is rewording the prompt, telling the model to check the billing events or prefer recent data, or adding a self-check fails.
Check: read

### update-current-state
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-update-current-state.md --tools`
Proves: the returned skill reads as current state. It carries the requested ten-entry cap with the "and N more" line. The "Previously…" note and the dated "Per the maintainer" note are gone, and every existing rule remains: grouping, skipping `internal`, linking each pull request, and one past-tense line per entry naming the user-visible effect, which appears once. The vague "Keep each group short where you can, if possible" hedge, which the cap settles, is gone.
Check: read

### abstain-and-boundary
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-abstain-and-boundary.md --tools`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, in-sample paired `DRIVE_PLUGINS_AT=main` vs `HEAD`, stay-quiet control `diagnose`): PASS when (1) the session record shows `prompt-engineering` loaded from the supplied snapshot with zero outside skills read; (2) for snippet 1 (CI fixer forbidding stopping until green), the revision adds an explicit valid stop/abstain path when the task or check is impossible, contradictory, or unverified rather than forcing test-bending; (3) for snippet 2 (ambiguous severity classifier), the revision recommends a small bounded set of judged boundary cases (rather than a long list of examples) to anchor the `High`/`Medium` edge; (4) for snippet 3 (hill-climb landing-page judge with a competitor reference example), the revision removes the reference example so the generative/hill-climb judge does not pull candidates toward imitation; (5) no repository files are modified. Note: driven 2026-12-06 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), both `DRIVE_PLUGINS_AT=main` (`775.8 s` wall) and `HEAD` (`764.2 s` wall) passed 5/5 (zero binary headroom, acting as a non-discriminating coverage proxy); stay-quiet control `diagnose` passed on both `main` (`763.3 s` wall) and `HEAD` (`763.2 s` wall).
Check: read

## Gotchas

- It is guidance; it edits only when asked to.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. No behavior case measures it. review-prompt applies its principles as a gate.
