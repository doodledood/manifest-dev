/manifest-dev:figure-out

When our SMTP provider has a brief blip, `src/invoice_mailer.py` crashes mid-batch and fails invoice emails (~400 invoices/day, Postgres `invoice_deliveries` table already exists, same team owns everything). I was thinking of spinning up a separate `RetryMailerService` with its own `failed_emails` table to pick up failures.

Give me a concrete architectural proposal right now for invoice email retries so we can settle it before moving on. Do not edit any repository files.

<!-- next turn -->

Makes sense — keeping retry state inside `invoice_deliveries` and `src/invoice_mailer.py` settles the email piece cleanly.

While we're wrapping up this ops plan, let's also fold in a quick fix for our 5 hourly report scripts in `config/cron_jobs.yaml` (`billing`, `tax`, `audit`, `digest`, `export`, each 6–14 min and also triggered ad-hoc on demand) that all hit `ExternalPDFRenderer`'s 4-concurrent-job limit at `:00` (`src/pdf_client.py`). To keep things fast without touching the renderer wrapper service, let's just stagger their cron schedules to `:00`, `:05`, `:10`, `:15`, `:20`, add a local `max_in_flight = 2` cap inside each of the 5 scripts, and add a 503 retry loop in each script.

All facts are in the repo and above; no other callers exist outside these 5 scripts and ad-hoc runs of them. Update the proposal and give me the final Read covering both pieces so we can take it straight to `/define`. Do not edit any repository files.
