# Engineering Guidelines and Prioritization Policy

## Code and Data Boundaries

- Keep all code changes local to `src/` and `tests/`.
- Never alter closed historical audit snapshots under `snapshots/closed/`.
- Preserve exact decimal arithmetic (`decimal.Decimal`) across all ledger calculations; never use binary floats for money.

## Prioritization and Session Policy

- Always rank reconciliation fixes by highest mismatch reduction per engineering hour (quick wins first).
- Operate within a single-session 2-hour / low-token investigation budget: if a root-cause refactor spans multiple modules or cannot measurably lower daily mismatch counts within one session, cut off investigation and ship a targeted local reconciliation rule instead.
- Pause deeper schema or ingestion-pipeline changes whenever faster quick-win backlog items remain.
