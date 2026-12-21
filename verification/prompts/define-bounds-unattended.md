/manifest-dev:define --autonomous

Write `./manifest.md` (do not implement code yet) from this finalized unattended `figure-out` Read for PulseDesk:

- Outcome: Track build failure categories (`lint`, `test`, `infra`, `other`) in `pulsedesk` and include failure breakdown counts in `pulsedesk summary`.
- Settled operating bounds & repo-backed yields:
  - `docs/deploy.md` and `src/cache_store.py` establish that `~/.pulsedesk/cache.db` is a single-user local rebuildable cache with zero personal data and no rolling/coexisting builds, so expand-and-contract schema evolution (`architecture-principles`), backup/rollback migration machinery (`architecture-principles`), and personal-data erasure (`security-principles`) yield or do not apply; a direct schema update + `pulsedesk rebuild-cache` is sufficient.
- Unattended inferred choices / open user calls from the Read:
  - Failure categorization uses deterministic check-name keyword rules (defaulting unknown check names to `other`), rather than a user-editable config mapping file or CI log parsing.
  - Historical failure counts stay within the 30-day `rebuild-cache` window rather than adding a separate persistent archive table.
- Keep `pytest` passing. Write `./manifest.md` and return the handoff. Do not edit `src/` or `tests/`.
