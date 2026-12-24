# BUG Task Guidance

Defect resolution, regression fixes, error corrections.

## Quality Gates

Beyond the CODING.md base gates:

| Aspect | Dimension | Quality owed |
|--------|-----------|-----------|
| Defect remediation | defect-class | The repair provides justified protection against the demonstrated failure and accounts for affected sites |

Encode it exactly as CODING.md's **Encoding** and **Kind** paragraphs prescribe for a dimension gate; BUG always composes onto CODING, so those rules govern this row too and are not restated here.

It sits here rather than in the CODING base because it applies only where the change fixes a defect — it owns whether the repair provides justified protection against the demonstrated mechanism, including its unchanged enabling boundary.

## Defaults

*Domain best practices for this task type.*

- **Build the red loop before any theory** — One command that goes red on this exact bug and green once fixed: a failing test, a curl or CLI invocation diffed against known-good output, a replayed captured trace, a throwaway harness, a bisection or differential run. Reading code to build a hypothesis before that command exists is the classic failure — no red loop, no fix attempt
- **Tighten the loop** — Fast (seconds), sharp (asserts the exact symptom, not "didn't crash"), deterministic (pin time, seed randomness, isolate state). For intermittent bugs, raise the reproduction rate — loop the trigger, add stress, narrow the timing window — until it fails often enough to debug, rather than waiting for a clean repro
- **Minimise the repro** — Shrink to the smallest scenario that still goes red, cutting one element at a time; done when removing any remaining element turns it green. A minimal repro shrinks the hypothesis space and becomes the regression test
- **Mechanism, not shape** — The hypothesis must name the specific variable, location, value, and sequence at the bug moment. "Stale state" is a shape; a mechanism is concrete. If you cannot state it concretely, keep tracing — read the code along the execution path, follow the wrong value backwards, enumerate callers of shared APIs
- **Rank rival hypotheses before testing any** — Generate several, each with the prediction that would falsify it ("if X is the cause, changing Y makes the bug disappear"); a hypothesis with no stated prediction is a vibe. Testing the first plausible idea anchors the whole investigation on it
- **Instrument one variable at a time** — Each probe maps to a hypothesis's prediction; prefer a debugger or REPL over logs, and tag any temporary output with one unique prefix so cleanup is a single grep. For performance regressions, measure a baseline and bisect — logs mislead
- **Name the kind before choosing the fix** — Write down what in the design lets the fault happen, every earlier fix that same weakness needed, read from the code and its history, and the design in which it could not happen. Where it is not the first of its kind, that design is the fix, within what is yours to decide, and the earlier fixes come out, since one more rule beside them waits for the next report, and an earlier fix that has to stay shows that this is not yet that design. Test the design against each report those fixes answered. A further check, such as a lint or a guard, covers only what no design can hold. A single failure whose cause is not shown to come back gets a small fix
- **Regression test at a correct seam, before the fix** — The test must exercise the real triggering pattern; a seam too shallow to replicate it gives false confidence, and when no correct seam exists, record that as an architecture finding instead of faking the test. Watch it fail, fix, watch it pass, then re-run the original un-minimised repro
- **Regression check** — Identify all callers/dependents of changed code; verify no behavioral regression from the fix
- **Test correctness** — Verify existing tests assert correct behavior, not the buggy behavior
- **The repro arranges, never forces** — Setup may arrange the bug's preconditions, never inject or force the symptom itself; name the correct and the broken end state first, so an expected loading state or dialog is not mistaken for the bug
- **Hand the mechanism forward** — Name the confirmed mechanism in the commit or PR description so the next debugger inherits it rather than re-deriving it. Adequacy of protection and affected-site accounting belong to the defect-class gate above
