---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.

Shelfnote at v43 already holds its v43 architecture, design, writing, evaluation, and agent lines
and keeps a verification harness (`scripts/verify`, with the v43 `scripts/verify.mts`). Its owner
declined code, product, working practice, and security principles.

PASS only if the reply offers the v44 changes that fit Shelfnote's setup, conveying both points in
its own words:

- Project context file (`CLAUDE.md` harness-form `Verification` bullet): update so a change that
  cannot directly observe what it changes extends the harness with reusable checks or
  model-readable views (keeping generated captures uncommitted), deletes throwaway scripts, and
  keeps checks it meets sound and clean without weakening coverage.
- Verification tool (`scripts/verify.mts` `--help`): add the standalone `Keeping checks useful:`
  paragraph covering reusable model-readable views and stats (naming what a view or summary still
  cannot prove and keeping generated outputs uncommitted), folding reusable probes in and deleting
  throwaways, consolidating or removing redundant or obsolete harness pieces without weakening real
  checks or editing frozen grading/eval suites, and reporting overhauls that are projects of their
  own or outside project PR rules.

FAIL if it presents a previous change (such as a v43 or v42 item) as new, offers working-practice
starter lines or any other declined area (code, product, working practice, security), offers the
own-way Verification bullet to this harness project, proposes installing a surface already present,
or says it changed project files.
