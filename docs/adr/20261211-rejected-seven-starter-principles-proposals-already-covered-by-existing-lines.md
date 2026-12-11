# ADR: Rejected: seven starter-principles proposals already covered by existing lines

## Status
Accepted

## Area
Project context

## Decided by
The user

## Context
Issue #494 proposed eleven new starter lines and eight sharpenings for the shipped starter-principles sets. The owner ruled on each in the assignment that delivered the accepted ones (`20261211-starter-principles-take-the-owners-verdicts-on-fourteen-proposals`). Seven proposals were turned down. The reasons below are the ones the owner accepted when ruling; they are recorded so a later run checks them before proposing the same lines again.

## Decision
These proposals stay out of the starter sets:

- **Thin deterministic core; soft intelligence at the edge** (architecture) — covered by the agent set's **Put meaning in prompts, exact rules in code** and by **Keep caller-specific choices and vocabulary with the caller**.
- **Stress-test cuts against the full consumer map** (product) — covered by **Audit guarantees before replacing a working part** and **Give notice before breaking relied-on behavior**.
- **Accountability follows identity, not interface** (agent) — it holds three concerns in one line, and its enforcement is covered by **Deny unless positively verified** and **Guard irreversible actions outside the model**.
- **Optimize for long-term health, asymmetric by reversibility** (working practice) — covered by **Act on reversible work, ask on irreversible or added spend** and **Fix problems met on the way**.
- **Test prompt edits on real traces** (a sharpening of **Test prompt edits on catch and quiet cases**) — the line already says to inspect inputs, choices, and outputs.
- **Split least privilege for owner-delegated assistants** (a scope or yield on **Grant least privilege to models and started agents**) — least privilege stays strict; **Guard irreversible actions outside the model** already covers broad assistants.
- **Pin tool and config revisions across arms** (a sharpening of **Pin subject and judge versions**) — covered by **Isolate one change per comparison** and **Keep raw outputs and settings**.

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
- Session: the assignment that ruled on issue #494, 2026-12-11.
- Related: 20261211-starter-principles-take-the-owners-verdicts-on-fourteen-proposals
