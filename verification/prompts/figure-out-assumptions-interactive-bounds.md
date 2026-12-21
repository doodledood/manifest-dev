/manifest-dev:figure-out

We want to add a "flagged note triage" feature where reviewers can tag notes for follow-up, set a triage status (`open`, `reviewed`, `dismissed`), and assign a reviewer. Let's figure out the design and data model. Do not edit any repository files.

<!-- next turn -->

Good — this is purely for our 3 internal support ops staff (authenticated through `src/admin_auth.py`), referencing only `note_id` and internal `staff_id` with no customer PII copied into triage rows. We do not need a compliance audit trail, customer-facing workspace permissions, or a zero-downtime rolling migration — a standard single-step migration and simple `triage_items` table is enough.

Give me the finalized Read now so we can take it to `/define`. Do not edit any repository files.
