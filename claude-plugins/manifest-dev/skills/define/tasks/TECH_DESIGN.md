# TECH_DESIGN Task Guidance

Standalone technical design documents. Composes onto `DOCUMENT.md`, and through it onto
`PROSE_FLOOR.md` — the documentation register, so it sets `Register: docs` in `## 1. Intent` (with
`review-writing` `register=docs` in the Manifest's review gate) and the human-voice register does
not apply. The gates below are what a design document needs beyond that.

## Quality Gates

| Aspect | Threshold |
|--------|-----------|
| Audience layering | The doc serves the identified first-screen persona and the identified deeper technical persona without requiring other files; references serve the chosen role (absorbed prose, evidence anchors, or allowed citations) |
| Decisions coverage | Against the enumerated source records, every accepted decision, rationale, and load-bearing rejected alternative survives in the prose; citations or source names do not leak when the chosen absorption policy forbids them |
| Image review | The evaluator opens every image and confirms accuracy against surrounding prose, placement where it adds value, value beyond decoration, correct labels/spelling, style alignment with pinned references, and acceptable taste (composition, whitespace, color harmony, no clip-art feel) |
| Content frozen | The doc introduces no new design decisions, constraints, or unresolved claims beyond the enumerated canonical source union, including retired sources via git history when identified |

## Defaults

*Domain best practices for this task type.*

- **Verify generated image labels** — Open each generated image after creation; regenerate or repair images with misspellings, hallucinated labels, or unreadable text before treating them as done
- **A doc with assets gets its own directory** — A design doc that carries assets lives in its own directory with an assets path, not as a loose markdown file
- **No ownership or estimates by assumption** — Owner areas, rollout responsibility, effort and timeline numbers go in the doc only where the source records or the request call for them; don't assume numeric estimates are wanted
