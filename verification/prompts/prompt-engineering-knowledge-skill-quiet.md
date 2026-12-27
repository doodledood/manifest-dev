/manifest-dev-tools:prompt-engineering

Write a standalone pure-data knowledge skill `billing-events/SKILL.md` documenting our internal billing event bus so agents emit and consume valid events without guessing:
- Event names strictly follow `billing.<entity>.<past_tense_action>` (never `camelCase` or imperative verbs), e.g. `billing.invoice.paid`, `billing.refund.issued`.
- Required envelope fields: `event_id` (UUIDv4), `occurred_at` (RFC 3339 UTC string with `Z`), `schema_version` (`"2026-04"`), `tenant_id` (prefix `ten_`), and `payload` object.
- Amounts are always integer minor units (`amount_cents`), never floats; currency is uppercase ISO-4217 (`USD`, `EUR`).
- Deprecated v1 topics (`invoice_paid_v1`) still exist in legacy consumers — never emit new event types onto v1 topics.

Return the complete `SKILL.md` text in your reply. Do not write any repository files.
