# MEASURE Task Guidance

Work that keeps or claims a result because it measured better: a number, a suite's pass rate, or
a verdict between two versions. `PERF.md` and `HILLCLIMB.md` compose onto it.

## Defaults

*Domain best practices for this task type.*

- **Prove the measure, then freeze it** — Before trusting a measure, show it catches a case made worse on purpose, such as a run with a delay added or a version with a fault put in; then freeze it, with its inputs and setup, before the attempts start, and when an agent or automated run builds or optimizes the candidate, keep the scoring code, tests, and inputs outside that run's write access
- **Respect the noise floor** — A gap smaller than the run-to-run variation is no measurable difference; measure the variation before claiming one, and check whether the sample can detect a change large enough to matter — treat an underpowered flat read as inconclusive rather than proof of no effect
- **Compare like with like** — Give both sides the same advantages — setup, warm-up, configuration — run them alternately on the same inputs, record failures alongside the result, and compare a number only with the same scenario measured the same way
- **Set a floor on attempts** — Fix how many runs a comparison takes before reading its result, so an early lucky win cannot end it
