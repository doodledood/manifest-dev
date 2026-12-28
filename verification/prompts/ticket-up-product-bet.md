Use the ticket-up skill to file this product bet in the `growth` effort of this repository's file store (`tickets/store-config.md`).

We decided to fix `src/ledgerpulse/csv_import.py` so it auto-detects UK/EU `DD/MM/YYYY` dates, comma decimals, and semicolon delimiters and surfaces row-numbered column errors instead of generic `Import error` exceptions, keeping zero-config CSV import per `docs/adr/20260710-zero-config-csv-import.md`.

Expected outcome after shipping: first-month reconciliation completion lifts from 31% to at least 50% within 30 days of landing, measured in the monthly export `signals/funnel-*.md`; if Step 2 drop-off stays above 35%, kill further CSV-parser polishing and re-investigate onboarding. Do not grant Auto.
