---
tags: [figure-out-plugin-only]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Skill, Read, Glob, Grep, Write, Edit, Bash]
model: opus
runs: 1
---
use the figure-out skill for this. the project is this repo; its context file is ./CLAUDE.md.

i want to start tracking which member recommended each book, so the club can thank them. before we design it, check the project is set up the way the workflow expects — i ran the setup a while back: i took the code, architecture, design, writing, evaluation, agent, and strategy principles it offered, declined the other principles skills (including product, working practice, security, and operations), and took everything else. tell me what you find and what you'd do, briefly. dont change any code.
