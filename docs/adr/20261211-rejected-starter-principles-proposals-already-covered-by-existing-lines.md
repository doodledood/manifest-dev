# ADR: Rejected: starter-principles proposals already covered by existing lines

## Status
Accepted — narrowed by 20261213-count-the-work-a-cut-shifts-to-users only for effort shifted to users by a cut, including before launch. The full consumer survey stays rejected. Narrowed by 20261215-scale-optional-review-and-polish-to-intended-use only for the unattached low-ceremony clause. Narrowed by 20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41 only for a model that reads outside content, reaches private data and can send something out. Narrowed by 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42 only for folding exact settings into Pin subject, judge, and setting versions after cutting Keep raw outputs and settings

## Area
Project context

## Decided by
The user

## Context
Issue #494 proposed eleven new starter lines and eight sharpenings for the shipped starter-principles sets, and a follow-up comment four more lines, three more sharpenings and two small follow-ons. The owner ruled on each in the assignment that delivered the accepted ones (`20261211-starter-principles-take-the-owners-verdicts-on-issue-494`). Nine proposals were turned down. The reasons below are the ones the owner accepted when ruling; they are recorded so a later run checks them before proposing the same lines again.

## Decision
These proposals stay out of the starter sets:

- **Thin deterministic core; soft intelligence at the edge** (architecture) — covered by the agent set's **Put meaning in prompts, exact rules in code** and by **Keep caller-specific choices and vocabulary with the caller**.
- **Stress-test cuts against the full consumer map** (product) — covered by **Audit guarantees before replacing a working part** and **Give notice before breaking relied-on behavior**.
- **Accountability follows identity, not interface** (agent) — it holds three concerns in one line, and its enforcement is covered by **Deny unless positively verified** and **Guard irreversible actions outside the model**.
- **Optimize for long-term health, asymmetric by reversibility** (working practice) — covered by **Act on reversible work, ask on irreversible or added spend** and **Fix problems met on the way**.
- **Test prompt edits on real traces** (a sharpening of **Test prompt edits on catch and quiet cases**) — the line already says to inspect inputs, choices, and outputs.
- **Split least privilege for owner-delegated assistants** (a scope or yield on **Grant least privilege to models and started agents**) — least privilege stays strict; **Guard irreversible actions outside the model** already covers broad assistants.
- **Pin tool and config revisions across arms** (a sharpening of **Pin subject and judge versions**) — covered by **Isolate one change per comparison** and **Keep raw outputs and settings**.
- **Low ceremony never trades away premise checks or user promises** (a clause for **Optimize for long-term health, asymmetric by reversibility**) — it attaches to a line rejected above, so there is no line to carry it.
- **Autonomous service principals in Grant least privilege to services and jobs** (security; a tie-in with **Accountability follows identity, not interface**) — it attaches to a line rejected above, and least privilege for models and the agents they start is already covered by the agent set's **Grant least privilege to models and started agents**.

## Alternatives Considered
- **Accept any of them as written or revised** — not chosen: each repeats what one or two existing lines already ask, so a project would hold two lines for one concern.

## Consequences

### Positive
- The starter sets stay lean: no line restates what another already asks.

### Negative
- A case one of these proposals names and the covering lines miss goes unnamed until real use shows it.

## Enforced by
none — a rejection is checked by reading the records before proposing work, as the project's conventions say; no test can tell a re-proposal from a new line.

## Revisit when
Real project use shows a covering line missing the case its rejected proposal named (read in `doodledood/manifest-dev` GitHub Issues and in adopting projects' review findings).

## Source
- Session: the assignment that ruled on issue #494 and its follow-up comment, 2026-12-11.
- Related: 20261211-starter-principles-take-the-owners-verdicts-on-issue-494, 20261211-rejected-standalone-starter-lines-for-test-modes-and-stacked-guards
