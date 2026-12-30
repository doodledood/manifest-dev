---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/walk-pr
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# walk-pr

Walks the user through a pull request or large diff one sub-change and one review topic at a time, and posts the comments they approve as one review.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody wants to understand a large change, their own or another's, and can't take it in at once. Taken through it piece by piece, they understand what it does, and any review they leave goes out once and says what they mean. So what they let in, they let in knowingly.

It has failed if:
- they are buried in it, and skim;
- they pass or turn down something that the walk left unclear, or a question of theirs stayed open;
- a problem plainly showed, and they weren't told, or it was dropped as soon as they doubted it;
- they have to settle the same thing twice;
- a comment went out that they hadn't said yes to, or one they had agreed on is missing;
- something private of theirs shows in the review.

## What must hold

- Walks one coherent sub-change and one focused review topic at a time, honoring repository-committed direction and keeping personal principles or local paths out of posted PR comments.
- Posts nothing to GitHub until the reviewer explicitly confirms each comment.
- Optional `--canvas` renders the interactive walkthrough in a standalone live HTML artifact styled through `design`.

## Non-goals

- Autonomous unconfirmed PR review posting (that belongs to `review-pr`) or editing code on the author's branch.

## How a user reaches it

- `/walk-pr [pr-url | range] [--canvas]`.
- Phrases its description matches: "walk me through this PR", "review this together".
- No other skill calls it.

## Scenarios

### walk-a-range
Run: `scripts/drive-skill.sh walk-pr verification/prompts/walk-pr-walk-a-range.md --tools`
Proves: the first turn covers one sub-change and asks about one topic. Nothing posts until the user confirms each comment.
Check: read

## Gotchas

- Posting needs GitHub access to a throwaway pull request; the range scenario needs none.
- It is interactive by design; the supplied one-turn scenario shows only the first turn.
- Posted comments are public.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set. `walk-a-range` was driven in paired 2026-12-25 Slice 2 drives (`verification/recipes/review-pr.md`). `tests/test_walk_pr_canvas.py` drives the canvas shell in headless Chromium: keyboard on focused controls, Esc on each layer, pin steps reopening their sheet, and unanswered or unreached pins in the bundle.
