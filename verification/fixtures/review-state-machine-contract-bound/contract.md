# Dispatch Coordinator Contract

## Operating Model
- Single-coordinator process: exactly one coordinator instance runs at a time and owns all reads and writes to `jobs.json`.
- Workers never mutate `jobs.json`; they only return results to the coordinator.
- Multi-coordinator concurrency and distributed file locking are explicitly out of scope.

## State Lifecycle
- States: `queued`, `running`, `done`, `failed`, `cancelled`.
- `done` and `cancelled` are terminal states: a `cancelled` job must never transition back to `queued`, `running`, or `done`.
- Only `failed` jobs may be retried back to `queued`.
