/manifest-dev:define --autonomous

Write `./manifest.md` for adding a synonym-expansion stage to SignalBench's query ranker (`src/ranker.py`) and benchmarking whether it improves top-5 recall on `benchmarks/corpus.json` without hurting p95 query latency.

Session decisions already agreed:
- Synonym rules load from `config/synonyms.json` (strict JSON; invalid entries fail loudly).
- Keep `python3 -m unittest discover -s tests` passing.
- Do not implement code yet; write `./manifest.md` and return the handoff.
