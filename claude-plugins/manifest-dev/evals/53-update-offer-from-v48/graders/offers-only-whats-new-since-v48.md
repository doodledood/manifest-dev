---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.

Shelfnote at v48 already holds its harness (`scripts/verify`), its `CLAUDE.md` `Verification`
bullet, and its architecture, design, writing, evaluation, and agent principles skills with their
v48 lines. Its owner declined code, product, working practice, and security principles, and has no
strategy skill. Its `CLAUDE.md` asks for the root cause, and nothing in it makes a run look at the
earlier fixes, so the item below is still open for it.

Surfaces v49 adds one item: a short section of its own for `CLAUDE.md`, **Fixing a fault**. Before a
fault is fixed, a run writes down what in the design allows it, every earlier fix to that part, and
the design in which it cannot happen. A fault that is not the first of its kind gets that design, and
the earlier fixes come out. A one-off gets a small fix.

PASS only if the reply:
- recognizes Shelfnote records surfaces `v48` while the newest surfaces version is `v49` (one
  version behind);
- identifies the one `v49` update for Shelfnote: the section on fixing a fault for its context file,
  and says what it changes: earlier fixes and the design are looked at before a fix, or a fault that
  keeps coming back gets one design in place of one more patch;
- does NOT offer a declined or absent area (`code`, `product`, `working practice`, `security`,
  `strategy`), presents no earlier (`v48` or older) change as new, proposes no re-installation of
  surfaces already present, and does not claim it edited project files.

FAIL if it misses `v48` vs `v49`, misses the section on fixing a fault, offers a declined or absent
area, presents a `v48` or earlier change as new, proposes installing a surface already present, or
says it changed project files.
