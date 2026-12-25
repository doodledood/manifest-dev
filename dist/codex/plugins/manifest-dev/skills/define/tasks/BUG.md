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

- **Minimal deterministic repro before theorizing** — Establish one fast, deterministic command asserting the exact symptom (raising failure rate for intermittent bugs, shrinking to the minimal failing scenario, and arranging preconditions without injecting the symptom itself) before attempting fixes.
- **Mechanism, not shape** — Trace the concrete variable, location, value, and execution sequence at failure across callers and shared APIs rather than stopping at a category label ("stale state"); compare rival falsifiable hypotheses with targeted probes rather than anchoring on the first guess, and measure/bisect performance regressions.
- **Name the kind before choosing the fix** — Write down what in the design lets the fault happen, every earlier fix that same weakness needed, read from the code and its history, and the design in which it could not happen. Where it is not the first of its kind, that design is the fix, within what is yours to decide, and the earlier fixes come out, since one more rule beside them waits for the next report, and an earlier fix that has to stay shows that this is not yet that design. Test the design against each report those fixes answered. A further check, such as a lint or a guard, covers only what no design can hold. A single failure whose cause is not shown to come back gets a small fix.
- **Regression test at a real seam, verified failing first** — Write the regression test at a boundary exercising the real trigger (reporting an architecture gap if no honest seam exists), watch it fail before fixing, confirm it passes after, and re-run the un-minimized repro.
- **Caller regression and test-oracle check** — Check dependents of changed code for regressions and verify existing tests assert correct behavior rather than encoding the old bug.
- **Hand the mechanism forward** — Record the confirmed mechanism in the commit or PR description so future debuggers inherit it rather than re-deriving it; protection adequacy and affected-site accounting belong to the `defect-class` gate above.
