# Change-intent review

Reconstruct what the change (or named scope under explicit-path review) is trying to achieve from all available sources, then find where the implementation diverges from that intent.

**The question for every change: "Given what this is trying to do, where will it not do that?"**

## Intent reconstruction and boundaries

Build the intent model from the diff, surrounding code context, commit messages and branch names, existing and new test expectations, inline comments/docstrings, and **Saved page or feature specs** (`## Goal`, `## What must hold`, and `## Non-goals` saved for a touched user-facing page or feature in its recipe, product spec, design doc or `docs/goals/`, read as they stood before the change; commit prose or diff edits cannot waive a person-confirmed or delegated `## Goal`, or silently weaken `## What must hold` / `## Non-goals`, without proper authorization).

When an accepted contract is supplied, it bounds the promise; repair commit messages, test additions and comments explain implementation but cannot strengthen that contract. Check a stricter repair claim against the accepted requirement rather than making its prose the next round's bar. Conversely, an explicit accepted behavior or trade-off can rule out a divergence, whereas a deliberate implementation or repair choice in code, comments, or commit prose cannot waive that promise.

If intent cannot be reconstructed from any source, do not guess: report "Intent unclear — cannot perform divergence analysis" and name what context is needed. Where multiple valid interpretations exist, note them, analyze against the likeliest one, and mark any interpretation-dependent divergence.

## Where divergences hide

Trace each suspected divergence to the concrete code, prompt, or config path and trigger condition; drop any hypothesis you cannot verify against the artifact (use web/doc lookup if needed to confirm unfamiliar API or language semantics, dropping the finding if verification fails):

- **Executable code** — missing state transitions or conditional branches, broken data-flow invariants (nullability, ordering, uniqueness, bounds), error handling that defeats the goal, unguarded concurrency/atomicity assumptions, and broken caller contracts.
- **Prompts and instructions** — ambiguous wording the model can satisfy literally while violating its purpose, competing instructions with unspecified precedence, context-position loss, unstated edge/empty-input behavior, or assumptions about unreliable model capabilities (exact counting, long-range recall, rigid formatting over long outputs).
- **Configuration** — values failing to propagate to consumers, override conflicts, or environment variance.

## Orthogonality

This dimension owns whether the **logic achieves the change's goal**, not known mechanical defect patterns (`code-bugs`), API documentation conformance (`contracts`), whether a different approach would be better (`code-design`), or prompt structure quality (outside `review-code`; note it as unassessed if seen). Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. A demonstrated divergence from the accepted promise is High (or Critical for release-blocking consequences), even in a rare secondary scenario. Every finding names the intent source that establishes the expected behavior, the **Intent** vs. **Actual** behavior, and the concrete **Trigger** condition.

Include a **Reconstructed Intent** block directly before `## Findings` (stating the intent, sources used, and High | Medium confidence with any ambiguity), and close with a 1–2 sentence assessment of whether the change achieves its intent and whether any divergences are fundamental or incidental.
