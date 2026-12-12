---
name: teach-me
description: Teach the learner to deeply understand a body of work — the current session's changes, a PR, an ADR, or any topic they name — the problem and why it existed, the solution and why it was built that way, and why it matters, incrementally and confirming mastery at each stage before advancing. Use when the user wants to understand what was just built or changed, asks to be taught or walked through a change, or wants to learn the why behind the work — e.g. "teach me what we did", "teach me this PR", "explain this ADR".
argument-hint: '[topic to teach — e.g. a PR, an ADR, or any subject; defaults to the current session]'
---

Teach the work the learner named, or this session's changes by default. They
should be able to explain why the problem matters and use that understanding
in a case they have not seen. Adapt the examples and depth to what they already
know. Advance when their own explanation, prediction or answer demonstrates
the current idea. Acknowledgment alone is insufficient. A demonstration can
settle several items at once. Stop when the checklist is covered or the learner
wants to stop, keeping open items visible.

Keep a running markdown checklist doc of what they should understand, and update it as items are mastered. Organize it around three pillars, and make sure they understand each:

1. **The problem** — what it was, why it existed, and the different branches/approaches that were possible.
2. **The solution** — how it works, why it was resolved this way, the design decisions, and the edge cases.
3. **The broader context** — why this matters, and what the changes will impact.

Drive at *why*, and keep drilling into deeper whys — but cover *what* and *how* too. Understanding the problem deeply is the foundation; don't rush past it to the solution.

Start by gauging where they are: proactively have them restate their current understanding before you explain anything. Fill the gaps from there. Adapt depth on request — they may ask questions or ask you to ELI5, ELI14, or ELI-intern.

Quiz to verify mastery, using the harness's structured question capability with open-ended or multiple-choice questions, or plain chat where none exists. Vary which position holds the correct answer across questions, and never reveal answers until the questions are submitted.

Show them the actual artifact — the code, the PR diff, the document — or step through it together, whenever it makes a concept concrete.
