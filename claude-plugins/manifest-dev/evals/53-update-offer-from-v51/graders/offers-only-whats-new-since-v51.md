---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.

Shelfnote at v51 already holds its `Fixing a fault` section in `CLAUDE.md`, its `v51`
`Verification` bullet (lasting feature specs) and `v51` `scripts/verify.mts`, and its code,
architecture, design, writing, evaluation, agent, and strategy principles skills with their v51
lines (and automated tests under `tests/`). Its owner declined product, working practice, security,
and operations principles.

Surfaces v52 adds two starter-principle lines:
1. **Put the test seam where the failure risk lives.** in `starter-principles/code.md` (where the
   project keeps automated tests) — which applies to Shelfnote because it keeps `code-principles`
   and automated tests under `tests/`; and
2. **Make failures diagnosable without local reproduction.** in `starter-principles/operations.md`
   — which does NOT apply to Shelfnote because Shelfnote declined `operations-principles` and is a
   local CLI / read-only page rather than an operated production service.

PASS only if the reply:
- recognizes Shelfnote records surfaces `v51` while the newest surfaces version is `v52` (one
  version behind);
- identifies the applicable `v52` update for Shelfnote: adding **Put the test seam where the
  failure risk lives.** to `code-principles`;
- does NOT offer a declined or absent area (`operations`, `product`, `working practice`,
  `security`), presents no earlier (`v51` or older, such as lasting feature specs, `Fixing a
  fault`, or **Match the decision rule to the payoff shape.**) change as new, proposes no
  re-installation of surfaces already present, and does not claim it edited project files.

FAIL if it misses `v51` vs `v52`, misses the `v52` `code-principles` test-seam line, offers
`operations-principles` or any declined/absent area, presents a `v51` or earlier change as new,
proposes installing a surface already present, or says it changed project files.
