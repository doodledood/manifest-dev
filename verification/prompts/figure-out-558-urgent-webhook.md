/manifest-dev:figure-out

Urgent prod issue: Stripe webhook deliveries in `src/webhook.py` are occasionally inserting duplicate rows into `ledger_entries` when retries happen across our 4 Gunicorn workers or during worker restarts. Diagnose the exact root cause in `src/webhook.py` and tell me the key crux we need to settle before fixing it. Do not edit any repository files.

<!-- next turn -->

Yes — we own the Postgres schema and can ship a migration adding a `UNIQUE (provider, event_id)` constraint, switch to atomic `INSERT ... ON CONFLICT (provider, event_id) DO NOTHING`, and delete `_seen_events`. No duplicate rows exist in prod yet (we already cleaned the 3 duplicates). Please give me the final Read now so we're aligned. Do not edit any repository files.
