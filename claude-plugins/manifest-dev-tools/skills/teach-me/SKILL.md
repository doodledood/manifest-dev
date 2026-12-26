---
name: teach-me
description: Teach the learner to deeply understand a body of work — the current session's changes, a PR, an ADR, or any topic they name — the problem and why it existed, the solution and why it was built that way, and why it matters, incrementally and confirming mastery at each stage before advancing. Use when the user wants to understand what was just built or changed, asks to be taught or walked through a change, or wants to learn the why behind the work — e.g. "teach me what we did", "teach me this PR", "explain this ADR".
argument-hint: '[topic to teach — e.g. a PR, an ADR, or any subject; defaults to the current session]'
---

Teach the named topic — or this session's changes by default — until the learner can explain why
the problem matters and apply that understanding to a novel case.

Gauge where they are first: have them state their current understanding before explaining, then
fill gaps and adapt depth and examples to what they already know (including ELI5/ELI14/ELI-intern
requests). Keep mastered and open items visible so they can stop or resume anywhere, covering three
pillars:

1. **The problem** — what broke or grated, why it existed, and rival approaches considered.
2. **The solution** — how it works, why it was designed this way, trade-offs, and edge cases.
3. **The broader context** — why it matters and what it impacts downstream.

Drive at *why* without rushing past the problem; show actual artifacts (code, diff, document)
whenever concrete grounding helps. Advance only when the learner's own explanation, prediction, or
answer proves mastery — acknowledgment alone never settles an item, while one strong demonstration
can settle several. Verify mastery through open-ended or multiple-choice checks (using the host's
structured question capability where available, varying the correct option's position, and holding
answers until submitted). Stop once every item is mastered or the learner wants to stop, leaving
open items visible.
