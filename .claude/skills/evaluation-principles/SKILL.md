---
name: evaluation-principles
description: 'Evaluation principles for manifest-dev: how its maintainer wants measurements — behavior drives, eval suites, design-instrument experiments and hill-climbs — designed, run and read, and why. Use before deciding on, planning, running, reading or reviewing an evaluation, or a choice between versions on a measured result, in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Settle prompt changes on one pair and accept noise.** Settle a prompt change on one run per arm (each touched case once before and once after, adding runs only when a must-catch case ties or a verdict is borderline) — paid runs get expensive quickly while one pair suffices once its noise is accepted. Yields when the decision is costly to reverse on one borderline pair, or when the maintainer asks for a fuller measurement.
- **Pre-register the decision rule.** Write down before the first deciding run (with a timestamp showing it came first) the measure, pass rule, run count, and stopping rule — bars set after seeing numbers approve whatever happened. Yields for calibration runs that measure spread or sensitivity without deciding anything, or for a low-stakes, easily reverted smoke check claiming no measured gain.
- **Verify the check catches a known bad case.** Show that a measure flags an example known or deliberately made to be worse (failing for the predicted defect itself rather than a setup error), and show that run with the result — an untested check may never fail. Yields when no worse example exists or can be made; then report it as an unverified proxy and base no keep-or-discard decision on it alone.
- **Isolate one change per comparison.** Base any claim about a change on arms differing in that change alone — when two changes ship together, neither can claim the movement. Yields when only the combination ships; then judge the combination without attributing parts.
- **Measure against a real baseline.** Judge any new model, prompt, or mechanism by its difference from the current system or simplest viable baseline (such as the bare model or a simple rule) rather than a standalone score or weaker strawman — raw scores measure task easiness, not what the added complexity bought. Yields when checking an absolute safety or contract floor, or for a low-stakes, easily reverted smoke check claiming no comparative gain.
- **Match evaluation conditions to real use.** Run comparisons on inputs, load, and settings resembling real use — mismatched conditions measure the fixture rather than the change. Yields when nothing comparable exists yet; then label the result a proxy.
- **Report run count, spread, and power.** Report run count and spread alongside every number, reading differences against baseline noise and sample power and calling results inside noise or underpowered flat reads inconclusive — noisy or underpowered reads prove neither gain nor safety. Yields for a low-stakes call that a revert fully undoes (a routine catch-and-quiet smoke check, or a small sample agreed in writing before the run); then report the sample and claim no proven gain.
- **Verify the candidate actually ran.** Confirm from actual run behavior (not labels or config) that the candidate path executed without cached, skipped, or fallback work standing in, tallying harness failures separately from candidate failures — silent stand-ins and harness crashes distort scores. Yields for identical overhead across arms too small to sway the decision.
- **Keep graders outside candidate write access.** Keep scoring code, tests, and grading cases out of the candidate run's write access whenever an agent or automated run builds or optimizes what is scored — an optimizer that can edit its scorer can raise numbers without improving the work. Yields when the task itself edits the evaluation, verified by independent review or a frozen baseline.
- **Score the result, not the route.** Judge a run by the state it leaves and what the person got, scoring a step only where the step itself is owed, such as a safety check or a required approval — a scorer tied to one route fails better ways of working. Yields when diagnosing why a run failed.
- **Read the moving items before acting.** Before acting on a score shift, inspect the items that moved in every arm that finished, not only the winner, sort them by cause, and show that breakdown — gains can be accidental, drops can match deliberate changes, and only every arm's items show what caused what. Yields when no cause breakdown could change the decision.
- **Pair target gains with opposite-failure checks.** Pair every target metric with a check on the opposite failure (false positives, stay-quiet cases, regressions elsewhere, or added end-to-end task cost and time) and on the outcome it stands for — one-sided metrics reward over-triggering or breaking neighbors, and a proxy can rise while its outcome falls. Yields for purely mechanical changes that cannot affect other cases.
- **Match evaluation machinery to stakes.** Skip heavy judge stacks for low-stakes internal work, and invest in an AI judge calibrated against human judgment for high-stakes or high-autonomy systems where human review is the bottleneck — over-building slows iteration, while under-building stalls autonomy. Yields when a fast deterministic check already holds the bar.
- **Score on held-out data.** Never judge a change solely on the data used to tune it; score on a named held-out set — in-sample scores measure recall rather than generalization. Yields when no held-out data exists yet, or for a low-stakes, easily reverted smoke check; then label the score in-sample.
- **Pin subject, judge, and setting versions.** Record exact versions and settings of both the measured subject and the evaluator, model, or harness scoring it, marking results stale when either moves — stale numbers and unrecorded settings mislead later decisions. Holds without a yield.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling evaluation work done — check it against these
principles — together with any other loaded principles skills — from a fresh start (a new session
or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where
no isolated context is available; skip small, local, reversible calls and disposable reaction
drafts). Fix what departs unless the person chose the departure, and check only each fix and what
it touches rather than re-sweeping the whole change; only a structural reshape that introduces a
shape no fresh check has seen gets one fresh check, and if structural departures remain afterward
— or two principles genuinely collide — stop and surface the competing shapes or trade-off, naming
the lines involved. Name each departure kept, with the principle and why. Whenever you cite a
principle from this skill, name the specific choice it changed, and cite only skills you read in
this session.
