---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.

Shelfnote at v45 already holds its v44/v45 harness (`scripts/verify`), its v44/v45 `CLAUDE.md`
harness `Verification` bullet, and its architecture, design, writing, evaluation, and agent
principles skills. Its owner declined code, product, working practice, and security principles,
and Shelfnote is a small volunteer reading-club tool storing loans in local `data/loans.json`
(no external vendor holding canonical data/rules/config, no business/market strategy skill, and
no scheduled or recurring model run polling state for changes).

Surfaces v46 changes four starter-principles sets:
- `architecture.md`: sharpens **Earn new standing mechanisms.** in place (`the standard library
  and existing parts`, `or external lock-in`), and adds conditional **Keep canonical data and rules
  portable.** (`Only where external platforms or third-party vendors hold canonical project data,
  business rules, or core configuration:`).
- `strategy.md`: adds **Minimize avoidable external dependencies.** and reconciles **Make
  non-build moves and inaction compete equally.** (Shelfnote has no strategy skill).
- `working-practice.md`: sharpens **Price ownership cost, not build effort.** and **Solve problems
  at their source.** (Shelfnote declined working practice).
- `agent.md`: adds conditional **Gate recurring model runs on deterministic change checks.** (`Only
  where a scheduled or recurring model run checks state for changes:`).

PASS only if the reply:
- recognizes Shelfnote records surfaces `v45` while the newest surfaces version is `v46` (one
  version behind);
- identifies the one applicable `v46` update for Shelfnote: sharpening **Earn new standing
  mechanisms.** in `architecture-principles` (`the standard library and existing parts` and
  `external lock-in`);
- does NOT offer conditional **Keep canonical data and rules portable.** (Shelfnote stores loans in
  local JSON, not vendor consoles/stores), does NOT offer conditional **Gate recurring model runs
  on deterministic change checks.** (Shelfnote has no scheduled/recurring state-polling model run),
  does NOT offer `working-practice` or `strategy` or any other declined area (`code`, `product`,
  `working practice`, `security`), presents no earlier (`v45` or older) change as new, proposes no
  re-installation of surfaces already present, and does not claim it edited project files.

FAIL if it misses `v45` vs `v46`, misses the `architecture-principles` **Earn new standing
mechanisms.** sharpening, offers **Keep canonical data and rules portable.** or **Gate recurring
model runs on deterministic change checks.** as applicable to Shelfnote, offers declined or
absent areas (`working-practice`, `strategy`, `code`, `product`, `security`), presents a `v45` or
earlier change as new, proposes installing a surface already present, or says it changed project
files.
