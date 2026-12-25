# Code-design review

Judge whether the change uses the right approach given what already exists in the framework, codebase, and configuration systems.

**The question for every piece of code: "Is this the right design given what already exists?"**

## Design-fitness lenses

These lenses are non-exhaustive; any design-fitness issue in scope counts:

- **Use Existing / Don't Reinvent** — reimplementing framework APIs, shared utilities, or established codebase patterns when the existing capability genuinely fits the need. Search and cite the existing code before flagging; evaluate the author's reason against the actual need and concrete design cost (mere style consistency belongs to `code-maintainability`).
- **Code vs Configuration Boundary** — business rules, environment/deployment values, or routing decisions hardcoded in application code when an external config or owning system already exists for them.
- **Responsibility Ownership** — behavior in the wrong architectural layer (transport/UI or runtime/worker layers making domain decisions, persistence/provider mechanics leaking upward into domain callers, or presentation concerns leaking inward) where the misplacement creates concrete change amplification, coupling, test friction, or inconsistency.
- **Under-engineering** — code that works for one case but visibly omits obvious, demonstrably imminent needs (existing callers, documented multi-variant workflows, or fragile coincidence assumptions). Do not flag speculative future features.
- **Interface / Contract Foresight** — narrow or leaky public APIs and data contracts that force breaking changes or spread edits across callers when plausible changes land (grounded in existing callers, change history, or documented direction; weigh the boundary's indirection cost against the coordination burden it removes).
- **Concept Purity / Misuse** — overloading an enum, type, parameter, or field beyond its semantic meaning, adding redundant variants when an existing one fits, or falsely generalizing cases with different lifecycles, ownership, or failure semantics.
- **PR-Level Coherence** — unrelated features/refactors bundled incoherently (excluding a pre-existing fix met on the way that lands in its own commit under the project's rules), cross-cutting contract changes missing consumers, incomplete migrations on touched files, inconsistent cross-layer updates, or schema constraints omitted on sibling variants.

## Evidence bar

Every finding must name the concrete burden imposed by the current design, show the specific better existing utility, owning layer, or interface shape that fits this codebase's actual context (version, maturity, scale), and verify that the benefit outweighs refactoring cost. Evaluate the author's rationale on evidence — deliberateness alone does not settle design fitness, while explicit owner requirements bind. Report design issues introduced, worsened, or exposed by a dependency this change adds or extends (or all in scope under explicit-path review).

## Orthogonality

Repair adequacy and prevention of a demonstrated failure mechanism belong to `defect-class`; runtime failures to `code-bugs`; type-exhaustiveness gaps to `type-safety`; over-engineering, speculative generality, and unnecessary indirection to `code-simplicity`; duplication, dead code, cross-module representation drift, boundary leakage without wrong ownership, and pre-existing migration debt to `code-maintainability`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Rework, coupling, or an incomplete migration earns Medium when the finding names a concrete must-fix cost and simpler shape; demonstrated correctness, safety, or promise failures are High or Critical; design polish and structural nits are Low. Tag each finding with its **Category** (`Use Existing | Config Boundary | Responsibility Ownership | Under-engineering | Interface Foresight | Concept Purity | PR Coherence`), include the concrete **Impact**, and point the recommended fix to the specific existing alternative or better shape.
