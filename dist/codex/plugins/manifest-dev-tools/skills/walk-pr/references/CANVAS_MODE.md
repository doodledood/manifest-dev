# Canvas Mode — the walk as a picture, not a document

The canvas **is** the walkthrough: one persistent, PR-specific system map serving `SKILL.md`'s
attention contract and reader model. Orientation lives in the map, its intro caption, and early
steps (element blurbs behind a tap hold definitions) — never prose primers, stacked cards, or
unrequested text walls.

## Activation gate

Check immediately on `--canvas` (first match falls back silently on trivial diffs, or naming the
missing capability otherwise, to chat-only `/walk-pr`):
1. **Trivial diff** (roughly a single file with tens of net lines) where canvas cost exceeds need.
2. **No interactive delivery** (browser, artifact surface, or accessible HTML file unavailable).

Otherwise emit one self-contained HTML page (local temp file `walk-pr-canvas-{ts}.html` when file-backed), deliver it, and disengage until paste-back.

## The reference shell

Read `assets/canvas-reference.html` (relative to this skill) before generating: its header marks
the reusable **interaction shell** (navigation, sheets, auto-save, drawer, completion bundle) vs
**PR data** to replace wholesale (bespoke map topology, visual vocabulary, story steps/captions/whys,
element blurbs, pins, diff groups/diffs, and a fresh per-artifact `localStorage` namespace). Depart
from the shell only when the PR genuinely needs a different picture or interaction serving the
attention contract (never drifting toward a document). Invoke `design` for the bespoke visual
direction when available; else hold floors by hand (numeric contrast, one spacing rhythm, uniform
controls, visible focus).

## Core mechanics

- **System map:** one viewport-filling spatial diagram (positioned elements + SVG edges) derived
  from this PR's real components and flows in codebase vocabulary — stays visible beneath every
  layer.
- **Stepped story:** vertical narrative chapters (request flow, before/after, safety nets — not
  file groups) lighting active elements/edges with one ~12-word caption; hidden "why?" rationale
  and element blurbs stay a tap away.
- **Pins (review topics):** placed where concerns live; opening a pin's sheet shows one-line
  question, one-line recommendation, collapsed "why?" with file anchor, one-tap answers
  (agree/skip), and free-text pushback.
- **Comment-anywhere:** every element and step caption opens an explainer + auto-saving comment
  box with a saved-note badge (primary channel for unanticipated review objections).
- **Diffs as evidence:** dismissable side drawer (backdrop + Esc + visible `✕`, never sticky or
  full-screen), grouped by chapter, one collapsed row per file, lazily rendered dark line diffs.

## Lifecycle and fallbacks

Generate once, open immediately, and keep chat silent — zero preflight browser checks, screenshot
passes, click-throughs, polish loops, or mid-walk regenerations; `localStorage` holds pacing and
notes under a fresh namespace. Re-engage only when the reviewer pastes the **Copy my review** bundle
for `SKILL.md`'s triage; treat any pin marked opened-unanswered or unopened as an unsettled topic,
never agreement. Dispose of the artifact after posting.

Canvas failures are non-blocking: file-write or delivery failure warns once and falls back to chat;
clipboard failure falls back to the shell's pre-selected text block; PR-post failure retains drafted
comments, surfaces the error, and offers retry. Never repeat canvas content in chat, reuse a
`localStorage` namespace, ship test interactions as saved answers, or substitute generic templates
or invented jargon for codebase vocabulary.
