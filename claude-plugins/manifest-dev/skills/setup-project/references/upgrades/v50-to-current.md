# Upgrading a project from v50: what v51 gives it

Offer only the items below that apply to the project's verification setup, preserving customized
project wording and never backfilling `## Goal`, `## What must hold`, or `## Non-goals` on existing
untouched recipes:

- **Context-file Verification bullet (`../NORTH_STAR_FORMAT.md` → *The project-surfaces section*):**
  - Offer adding the lasting feature-spec sentence to the Verification bullet (harness form for
    projects keeping a verification harness; own-way form for projects verifying their own way),
    explaining `## Goal`, optional `## What must hold`, and optional `## Non-goals`, keeping a
    person-confirmed `## Goal` fixed unless its owner or an explicit trusted delegation changes it,
    and keeping standing promises current without silently weakening them.
- **Verification harness (`../harness/verify.mts` — only for projects keeping a verification harness):**
  - Offer syncing `verify.mts` so `verify --help` documents lasting feature-spec sections
    (`## Goal`, `## What must hold`, `## Non-goals`) above `## How a user reaches it` (entry points)
    and `## Scenarios`, plus their split governance and non-backfill rule, preserving any
    project-specific customizations in `verify.mts`.

Record the newest surfaces version in the project context file once every applicable project offer
has an answer.
