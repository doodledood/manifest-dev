# Architecture

Ingestion events enter through `src/ingest.py`, normalize currency amounts via `src/fx_round.py`, reconcile against provider settlement batches in `src/settle.py` and `src/matcher.py`, and apply post-hoc reconciliation adjustments in `src/rules.py`.

`make verify` runs unit tests (`tests/test_fx_round.py`) and end-to-end replay against `tests/fixtures/provider_drift.json` (`tests/test_reconcile.py`).
