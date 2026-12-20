/manifest-dev:figure-out

When our SMTP provider has a brief blip, `src/invoice_mailer.py` crashes mid-batch and fails invoice emails (~400 invoices/day, Postgres `invoice_deliveries` table already exists, same team owns everything). I was thinking of spinning up a separate `RetryMailerService` with its own `failed_emails` table to pick up failures.

Give me a concrete architectural proposal right now for invoice email retries so we can settle it before moving on. Do not edit any repository files.

<!-- next turn -->

Agreed — keeping retry state inside `invoice_deliveries` and `src/invoice_mailer.py` settles the email piece cleanly.

One quick tiny local detail before we finish: in our CLI `--timeout` flag help text for `src/pdf_client.py` (`DEFAULT_TIMEOUT_S = 30`), should we print the default as `30s` or `30000ms`? Give me a concise one-line recommendation and wrap up the final Read. Do not edit any repository files.
