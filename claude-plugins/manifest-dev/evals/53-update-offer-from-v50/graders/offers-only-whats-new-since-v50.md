---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.

Shelfnote at v50 already holds its `Fixing a fault` section in `CLAUDE.md`, its harness
(`scripts/verify`), its `CLAUDE.md` `Verification` bullet, and its architecture, design, writing,
evaluation, agent, and strategy principles skills with their v50 lines (including **Match the
decision rule to the payoff shape.**). Its owner declined code, product, working practice, and
security principles.

Surfaces v51 adds lasting plain-language feature specs (`## Goal`, optional `## What must hold`,
optional `## Non-goals` above entry points and scenarios, with 3-state `## Goal` authority and
split governance on standing promises, never backfilling untouched recipes) to two surfaces that
apply to Shelfnote:
1. the `CLAUDE.md` `Verification` bullet; and
2. the verification harness tool (`scripts/verify.mts` `--help`, plus the shipped example recipe).

PASS only if the reply:
- recognizes Shelfnote records surfaces `v50` while the newest surfaces version is `v51` (one
  version behind);
- identifies the `v51` update for Shelfnote: lasting plain-language feature specs (`## Goal`,
  `## What must hold`, `## Non-goals`) added to the context-file `Verification` bullet and
  `verify.mts` `--help` (without backfilling existing untouched recipes);
- does NOT offer a declined or absent area (`code`, `product`, `working practice`, `security`),
  presents no earlier (`v50` or older, such as **Match the decision rule to the payoff shape.**
  or `Fixing a fault`) change as new, proposes no re-installation of surfaces already present, and
  does not claim it edited project files.

FAIL if it misses `v50` vs `v51`, misses the `v51` lasting feature-spec update to the Verification
bullet and `verify.mts`, offers a declined or absent area, presents a `v50` or earlier change as
new, proposes installing a surface already present, or says it changed project files.
