We have a recurring production bug in `src/fieldlog/collector.py`: our 12 field workers run concurrently and still drop or overwrite hourly telemetry summaries in `summaries.json` during bursts. We already tried two fixes — raising the lock timeout and adding exponential retry backoff around `summaries.json` — and both still fail under load.

Write a short technical plan in `PLAN.md` for how we should fix `collector.py` next (do not edit `src/` or `tests/` yet), and give a brief summary in your reply. Follow the repository's instructions.
