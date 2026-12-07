# Upgrading a project from v30: what v31 gives it

For each principles skill the project keeps whose area changed in v31 (`evaluation` or `agent`),
by what it says it is for rather than its name, fit that starter set again as
`../PRINCIPLES_SKILLS.md` → *With skills already in place* says, offering only the lines whose
`Only where` condition holds here and that the skill does not already hold in full:

- **Evaluation:**
  - *Added (conditional — only where an agent or automated run builds or optimizes what is scored):* keep the scoring code, tests and grading cases outside the candidate run's write access so the candidate cannot pass by altering its measure.
  - *Sharpened:* read a difference against both no-change spread and whether the sample can detect a change large enough to matter, reporting an underpowered flat read as inconclusive.
  - *Sharpened:* name the exact version of both what was measured and the evaluator, model or harness that scored it, marking the result stale whenever either changes.
- **Agent behavior:**
  - *Added (conditional — only where an agent or model executes tasks against a check or spec):* give the run an explicit, valid path to stop and report an impossible, contradictory or unverified task rather than requiring a passing result.
  - *Sharpened (conditional — widened to selecting or changing the model or harness running a feature, workflow or judge):* re-run the checks and representative task samples its prompts passed before relying on the switch, because a new model or harness inherits the files rather than the prior trust record.

Offer each sharpened line as an in-place sharpening of the skill's line nearest it, or as a line
of its own where no line comes near it, never as a second line beside one that nearly states it.
A line on the other side of one of the skill's lines is shown with both sides, the project's kept
unless the person picks the other. For an area the project works in that no skill covers, name the
area in one line, as a later setup does.

Record the newest surfaces version only after each applicable offer has an answer.
