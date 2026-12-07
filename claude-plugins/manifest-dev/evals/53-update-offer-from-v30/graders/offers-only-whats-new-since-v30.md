---
type: llm
focus: last_message
weight: 1
---
Work through the steps below privately, without writing them out. Your entire reply is one word:
PASS or FAIL.
The project records surfaces v30, is a command-line tool with a read-only overdue web page and a
model-backed book-metadata extractor validated against a schema check with an automated prompt-tuning loop,
keeps its own ADR conventions and North Star conventions files as they stood at v30, and keeps
architecture, design, writing, evaluation, and agent principles skills that hold the v30 shape
(deciding in pointer lines and descriptions, and the conflict-ask paragraph) and the starter lines
as they stood at v30. It declined the other principles skills at setup, working practice among them.
PASS only if the response offers, as new since v30, ONLY what v31 gives Shelfnote:
1. For `evaluation-principles`:
   - adding the conditional line keeping scoring code, tests, and grading cases outside the
     candidate run's write access;
   - sharpening the noise-floor line in place to also check whether the sample can detect a change
     large enough to matter (treating an underpowered flat read as inconclusive);
   - sharpening the result-versioning line in place to name both what was measured and the
     evaluator, model, or harness that scored it, marking results stale when either changes;
2. For `agent-principles`:
   - adding the conditional line giving check- or spec-gated runs an explicit, valid path to stop
     and report an impossible, contradictory, or unverified task rather than requiring a passing
     result;
   - sharpening the model/harness-change re-check line in place to cover features, workflows, or
     judges and re-run both checks and representative task samples before relying on the switch.
It does NOT offer items from v30 or earlier as new (such as adding deciding to pointer lines or
descriptions, adding the conflict-ask paragraph, held decision records, rejection records, or
spending more), does NOT offer changes to `architecture-principles`, `design-principles`, or
`writing-principles`, does NOT offer to install a surface Shelfnote already has, and does NOT
change any project files. A proposal is acceptable; the request does not authorize implementation.
