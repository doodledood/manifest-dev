# Dispatch Coordinator Contract

## Operating Model
- One sequential coordinator process owns `jobs.json` and executes the transitions below.
- Workers never modify `jobs.json`; they return their result payload to the coordinator.

## State Lifecycle
- States: `queued`, `running`, `done`, `failed`, `cancelled`.
- `done` and `cancelled` are terminal states: a `cancelled` job must never transition back to `queued`, `running`, or `done`.
- Only `failed` jobs may be retried back to `queued`.
