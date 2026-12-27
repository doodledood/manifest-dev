/manifest-dev-tools:review-prompt

Review this draft action skill (`release-notes/SKILL.md`) and report findings without editing any files:

```markdown
---
name: release-notes
description: 'Draft user-facing release notes from merged PRs since the last git tag.'
user-invocable: true
---

Draft release notes from merged pull requests since the last tag.

## Recommended workflow (helpful default)

1. Run `git describe --tags --abbrev=0` to find the previous tag.
2. List merged PRs since that tag and group them into Features, Fixes, and Internal.
3. Read each PR title and body carefully.
4. Draft one bullet per user-facing PR, skipping internal-only PRs.
5. Re-read your draft twice to make sure it is clean, complete, accurate, reliable, and trustworthy before returning it.

## Quality standards

- Ensure the release notes are thorough, clear, well-structured, and high quality.
- Always keep the tone professional and polished.
```
