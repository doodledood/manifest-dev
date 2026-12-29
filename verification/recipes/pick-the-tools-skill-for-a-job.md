---
kind: walk
covers: claude-plugins/manifest-dev-tools/README.md
ask-first: a fresh AI reader walks the documents, which uses model quota
dry-run: honored
---
# Pick the tools skill for a job

A reader comes to these documents to pick the tools skill for a job, and should end able to name the tools skill that reviews another author's pull request, tends the reader's own, reviews a prompt, hands a session to a fresh agent, improves an existing artifact round after round toward a goal, methodically audits an app's UI and UX, audits live customer operational friction and observability gaps, or audits live JTBD customer trust and conversion anxiety.

## How a user reaches it

`claude-plugins/manifest-dev-tools/README.md` → *Pull requests* and *Improving what exists* and *Prompts* and *People and sessions*

## Scenarios

### fresh-reader
Run: `scripts/walk.sh 'Pick the tools skill for a job. End able to name the tools skill that reviews another author’s pull request, tends the reader’s own, reviews a prompt, hands a session to a fresh agent, improves an existing artifact round after round toward a goal (and say whether it pushes without being asked), methodically audits an app’s UI and UX (and say whether it edits files), audits live customer operational friction and observability gaps from production signals, or audits why real customers hesitate or decline to pay through JTBD forces (and how it splits safe fixes from pricing or product-shape calls). For all three audits, say what happens before they start on a page with no stated purpose, whether they edit files, and when the UX audit may save a correction. Also identify which review helper advises whether landing a change serves the project, whether the reader invokes it directly, and whether its advice binds. The sections to rely on: claude-plugins/manifest-dev-tools/README.md → Pull requests, Improving what exists, Prompts and People and sessions.' claude-plugins/manifest-dev-tools/README.md`
Proves: the reader ends able to name the tools skill that reviews another author's pull request, tends the reader's own, reviews a prompt, hands a session to a fresh agent, improves an existing artifact toward a goal (`/hillclimb`, which pushes nothing unless asked), methodically audits an app's UI and UX (`/audit-ux`, which changes no files during the audit pass and records a line of the intended experience the person corrects only on their yes to its text), audits live customer operational friction and visibility gaps (`/audit-customer-friction`, marking unreachable live sources `UNOBSERVED` and changing no files during the audit pass), or audits live Jobs-to-be-Done customer anxiety (`/audit-customer-anxiety`, splitting safe trust/copy fixes from product-shape, pricing, or deal calls left for a human with no unattended Auto grant and changing no files during the audit pass), explains that all three infer the purpose with reasons and uncertainty and reserve a single exchange for open choices only the owner can make, identifies review-pr-judgment as a helper called by review-pr rather than directly by the reader, describes its project-consequence advice as non-binding, and names nothing it had to guess that blocks the task.
Check: read

## Gotchas

- The reader gets only the named documents, whole, and the sections to rely on; a reader that can browse the code proves nothing about the documents.
- When the document is at fault, not the recipe, report it and fix the document; never weaken the recipe to pass.
