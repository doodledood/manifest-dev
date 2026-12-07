# MEASURE — probing fuel

Angles that are easy to under-weight whenever a measured comparison decides something: a number, a suite's pass rate, or a verdict between two versions. `PERF.md` and `HILLCLIMB.md` compose onto it. Considerations, not an agenda. Press the load-bearing ones; priority stays yours.

## Blind-spot probes
- **The measure first** — Before it is trusted, has the measure caught a case known to be worse — one made worse on purpose, such as a run with a delay added or a version with a fault put in — is it frozen, with its inputs and setup, before the attempts start, and when an agent or automated run builds or optimizes the candidate, are the scoring code, tests, and inputs kept outside that run's write access?
- **Noise floor** — How large is the run-to-run variation, and is the difference bigger than it? If not, it is no measurable difference. Does the sample also have enough size to detect a difference large enough to change the decision? An underpowered flat read is inconclusive, not proof of no effect.
- **A fair comparison** — Were both sides given the same advantages — setup, warm-up, configuration — and run alternately, on the same inputs?
- **Unlike scenarios** — Does any ratio compare two different scenarios?
- **A floor on attempts** — Is the number of runs fixed before the result is read, so an early lucky win can't end the comparison?
