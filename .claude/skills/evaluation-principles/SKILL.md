---
name: evaluation-principles
description: 'Evaluation principles for manifest-dev: how its maintainer wants measurements — behavior drives, eval suites, design-instrument experiments and hill-climbs — designed, run and read, and why. Use before deciding on, planning, running, reading or reviewing an evaluation, or a choice between versions on a measured result, in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- **Settle prompt changes on one pair and accept noise.** Settle a prompt change on one run per arm and accept the noise: each touched case once on the skills before the change and once after, adding runs only where that pair does not settle it — a must-catch case passes or fails on both arms, or a verdict is borderline — every run spends paid model use and more runs get expensive, while one pair is good enough once its noise is accepted. Yields when the decision would be costly to reverse and rests on one borderline pair, or when the maintainer asks for a fuller measurement.
- **Pre-register the decision rule.** What would change the decision is written down before the first run whose result could change it, where its date shows it came first — the measure, the pass rule, how many runs, and when to stop or add more — a bar fixed after seeing the numbers approves whatever came out, and adding runs until a result looks right finds what was hoped for. Yields for runs that only calibrate the measure — its spread, or whether it can fail — which decide nothing.
- **Verify the check catches a known bad case.** A measure is first shown to flag an example already known to be worse, or made worse on purpose (failing for the predicted defect itself rather than a setup error), and that run is shown with the result — a measure no one has seen fail may be incapable of failing. Yields when no worse example exists or can be made; then the result is reported as a proxy, and no keep-or-discard decision rests on it alone.
- **Isolate one change per comparison.** A claim about what one change did rests on arms that differ in that change alone — when two things change at once, nobody can tell which one moved the number. Yields when only the combination will ship; then the combination is judged and nothing is claimed for its parts.
- **Measure against a real baseline.** Judge any new model, prompt, or mechanism by its difference from the current system or simplest viable baseline (such as the bare model or a simple rule) rather than a standalone score or weaker strawman — raw scores measure task easiness, not what the added complexity bought. Yields when checking an absolute safety or contract floor.
- **Match evaluation conditions to real use.** Run comparisons on inputs, load, and settings resembling real use — mismatched conditions measure the fixture rather than the change. Yields when nothing comparable exists yet; then label the result a proxy.
- **Report run count, spread, and power.** Report run count and spread alongside every number, reading differences against baseline noise and sample power and calling results inside noise or underpowered flat reads inconclusive — noisy or underpowered reads prove neither gain nor safety. Yields for a low-stakes call that a revert fully undoes, where a small sample was accepted in writing before the run; then report the sample and claim no proven gain.
- **Verify the candidate actually ran.** A score counts only what the candidate itself produced: the run's actual behavior, rather than its label or configuration, shows that the new path executed without cached, skipped, or fallback work standing in, and failures of the harness are tallied separately from failures of the candidate, with both reported — a score a stand-in helped produce says nothing about the candidate, and a harness crash charged to it blames it for nothing it did. Yields for parts that match on every arm and are too few to sway the decision.
- **Keep graders outside candidate write access.** Keep scoring code, tests, and grading cases out of the candidate run's write access whenever an agent or automated run builds or optimizes what is scored — an optimizer that can edit its scorer can raise numbers without improving the work. Yields when the task itself edits the evaluation, verified by independent review or a frozen baseline.
- **Score the result, not the route.** Judge a run by the state it leaves and what the person got, scoring a step only where the step itself is owed, such as a safety check or a required approval — a scorer tied to one route fails better ways of working. Yields when diagnosing why a run failed.
- **Read the moving items before acting.** Before anyone acts on a number that moved, the items behind the movement in every arm that finished, not only the winner, are read and sorted by cause, and that sorting is shown with the decision — an improvement may be incidental, a drop may be exactly what a deliberate change intended, and only every arm's items show what caused what. Yields when no reading of the items could change the decision.
- **Pair target gains with opposite-failure checks.** Pair every target metric with a check on the opposite failure (false positives, stay-quiet cases, regressions elsewhere, or added end-to-end task cost and time) and on the outcome it stands for — one-sided metrics reward over-triggering or breaking neighbors, and a proxy can rise while its outcome falls. Yields for purely mechanical changes that cannot affect other cases.
- **Match evaluation machinery to stakes.** Heavy judge stacks are skipped for low-stakes internal work, and an AI judge calibrated against human judgment is built where the stakes or the autonomy are high and human review is the bottleneck — over-building slows iteration, while under-building stalls autonomy. Yields when a fast deterministic check already holds the bar.
- **Score on held-out data.** Nothing is tuned on the data that scores it: a set held back from tuning, named in the result, judges it — a score on data that shaped the change measures recall, not improvement. Yields when no data can be held back yet; then the score is reported as in-sample.
- **Pin subject, judge, and setting versions.** Record exact versions and settings of both the measured subject and the evaluator, model, or harness scoring it, marking results stale when either moves — stale numbers and unrecorded settings mislead later decisions. Holds without a yield.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling evaluation work done — check it against these
principles from a fresh start (a new session, or a reviewer who did not do the work; skip small,
local or reversible calls and disposable reaction drafts). Fix what departs unless the person chose
the departure, and check only each fix and what it touches rather than re-sweeping the whole
change; only a structural reshape that introduces a shape no fresh check has seen gets one fresh
check, and if structural departures remain afterward — or two principles genuinely collide — stop
and surface the competing shapes or trade-off, naming the lines involved. Name each departure kept,
with the principle and why. Whenever you cite a principle from this skill, name the specific choice
it changed, and cite only skills you read in this session.
