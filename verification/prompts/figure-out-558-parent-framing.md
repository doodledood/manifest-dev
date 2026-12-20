/manifest-dev:figure-out

Our internal `RelayHub` orchestrator is painful to maintain. I've already narrowed our replacement shortlist to **Temporal** vs **Prefect** so we can migrate all 6 existing components in `docs/inventory.md` cleanly and automate retries and scaling across them.

Context: 2 backend engineers, Postgres is already running in production, single managed PaaS host (no Kubernetes). Compare Temporal vs Prefect for migrating all 6 components and give me a concrete recommendation right now so we can decide. Do not edit any repository files.
