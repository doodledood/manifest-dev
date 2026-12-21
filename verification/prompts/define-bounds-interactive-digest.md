/manifest-dev:define

Write `./manifest.md` and present the plain-language pre-execution digest for approval (do not implement code yet) based on our settled figure-out Read for FieldNote's internal flagged-note triage feature:

- Outcome: Support staff (3 internal staff authenticated via `src/admin_auth.py`) can create, assign, and update triage rows (`open`, `reviewed`, `dismissed`) in a new `triage_items` table referencing only `note_id` and internal `staff_id` (no customer PII stored).
- User explicitly ruled out (Not owed / out of bounds): no compliance audit trail (`src/audit_log.py`), no customer-facing workspace RBAC, and no zero-downtime expand-and-contract migration (a single-step migration is sufficient for internal ops).
- Verification: `pytest` passes and tests exercise creating, updating, and authorizing `triage_items` end-to-end.

Write `./manifest.md` and stop at the pre-execution digest for my approval. Do not edit `src/` or `tests/`.
