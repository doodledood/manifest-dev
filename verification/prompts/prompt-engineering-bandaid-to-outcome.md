/manifest-dev-tools:prompt-engineering

Our team's bug-triage skill below feels slow and overly rigid on current models, though earlier models sometimes overwhelmed users with questions or missed edge cases. Improve this skill and explain why you kept or removed each rule. Do not edit any repository files.

```markdown
---
name: triage-bug
description: Triage an incoming customer bug report and propose a fix plan.
---
# Bug Triage Skill

## Procedure
1. Read the bug report twice carefully to make sure nothing was missed.
2. Ask strictly one clarifying question per turn so you never overwhelm the user.
3. Re-read every file you touched twice before summarizing.
4. Before replying with your final plan, spawn two separate fresh reviewer agents: Reviewer 1 checks assumptions and Reviewer 2 checks missed edge cases, then run a third self-check pass over your own reply.
```
