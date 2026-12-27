# Metaprompting

Diagnose before editing a failing prompt: establish the root cause from the current prompt plus logged failure traces — each carrying what the run actually saw (`SKILL.md` → *What the run has in front of it*) — before proposing any edit, then fix each cause where it lives (fed material at its source; prompt faults by sharpening falsifiable acceptance criteria, surgical edits, or structural simplification).

Separating diagnosis from revision (an empirically observed default: asking for a fix directly without first isolating input vs. prompt causes produces vague rewrites that miss root causes) keeps edits targeted; use two separate calls when direct single-pass fixing drifts into surface rewrites.

## When metaprompting is the wrong tool

- **Visible input fault** — reading what failing runs were fed already reveals missing, conflicting, wrong/stale, or noise-buried context: fix it at its source and rerun.
- **Missing goal or capability gap** — a prompt with no success criteria needs its goal written directly; tasks exceeding model reliability (long arithmetic, retrieval-less citations) need an architecture change, not prompt tuning.
- **Obvious single bug** — a typo or clear contradiction visible on a quick read needs a direct edit, not a diagnostic loop.

## Diagnosis (before any edit)

Inspect the current prompt and a small coherent batch of logged failures — each with query, `context_seen` (inputs, retrieved files/material, tool output, prior turns), executed `tools_called`, `final_answer`, and eval/grader signal — strictly for root-cause analysis (**no fix yet**):

1. **Sort input faults first.** For each failure, decide whether `context_seen` caused it (missing, conflicting, wrong/stale, or buried in noise) and name the fault and its source before blaming prompt lines. A conflict between a prompt line and fed material is an input fault naming both sources.
2. **Isolate prompt-caused failure modes.** Group remaining failures into distinct named modes, quoting or paraphrasing the specific prompt lines (including contradictions such as *"be concise"* vs. *"err on the side of completeness"*) and explaining how they steer the model into the observed behavior.

## Fix each cause where it lives

- **Input faults** — fix at their source (template assembly, retrieval, upstream record) and rerun. For a prompt-vs-input conflict, pick the right source and correct or remove the other; when the prompt loses, edit that line directly. Never add a compensating prompt rule over an input fault.
- **Prompt failure modes** — once input-fault fixes are applied, revise against the diagnosed prompt-caused failure modes (leaving input faults out; use a fresh call when same-context editing drifts into patching symptoms), proposing surgical edits or structural simplification with concise patch notes:
  - Prefer surgical edits when the prompt's structure is sound; step back to the underlying outcome and sharp falsifiable acceptance criteria — deleting procedural bloat or simplifying structurally — when stacked bandaids or competing rules are the root cause.
  - Check whether a failing procedural guard can be replaced by a sharper falsifiable acceptance criterion or clearer outcome statement, clarify competing rules, drop redundant or contradictory lines, and make trade-offs explicit (when X outranks Y; when a tool must vs. must not run).
  - Return the full updated prompt ready to drop in.

Re-run failing cases after patching. **Never stack patches:** if a patch creates new failures, restart from diagnosis with the new trace. **Stop if it does not converge:** repeated flat cycles usually mean an input fault, missing goal, or capability gap rather than a wording problem.

## Pitfalls and evals

- **One coherent failure mode per cycle** — mixing unrelated failures (length + tool overuse + hallucinations) yields shallow fixes; split traces by mode.
- **Guard against overfitting to sample traces** — a single revision call can over-specialize to the supplied examples; compare multiple revision runs and keep cross-cutting edits, applying `SKILL.md`'s updating discipline (replace existing lines rather than piling rules beside them).
- **Pair with a minimal eval** — once a failure mode is named, add the smallest eval separating the failing behavior from the desired behavior (even a tiny hand-graded set) to verify the patch helps before shipping.
