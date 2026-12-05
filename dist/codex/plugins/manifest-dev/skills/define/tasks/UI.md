# UI Task Guidance

User-visible artifact work of any genre — anything a person will see and judge rather than call. Composes onto `CODING.md` when the artifact is code, alongside FEATURE/BUG/REFACTOR as relevant; applies on its own when the deliverable is a non-code visual artifact.

## Quality Gates

| Aspect | Skill | Threshold |
|--------|-------|-----------|
| Design quality (UX, usability, visual design) | `review-design` | The intended audience can use and understand the artifact in its actual medium, with composition and craft serving its purpose |
| Reference fidelity | — | Faithful to any mocks, references, or reaction-pinned criteria the manifest carries |

The design claim names the audience, purpose and use it serves. Evidence activates
`review-design` with that claim, any deliberately required policy, the artifact surface and
the genre where known, as `SKILL.md` → *Specialized gates activate a skill* says. Reviewer
standards stay with the skill. It covers experience fit (whether the person gets what they came for and the project gets what it wants from them) and, within it, task fit (whether the arrangement lets the artifact's repeated loop run, with what that loop needs together visible together, and whether screens and controls match the person's activity and conceptual model), register fit, functional state and error-proofing coverage (first-use empty hiding dead chrome vs. filtered zero-results keeping filters, loading, error, happy path, forgiving input, persistent inline recovery, quiet routine feedback, undo or exact-target irreversible commitments, destructive-control separation with non-primary destructive restraint, and visible modes), composition and hierarchy (where the eye lands first, the path it follows, and task-first content over competing chrome), craft consistency (including user-uploaded media framing), copy, whether the moment feels the way it should, and viewport behavior; one gate per side holds them, as `SKILL.md` → *A review gate states how it ends* says: what the person can do with it and what they and the project get from it (experience and task fit, functional states, viewport behavior) looks again, and composition, hierarchy, craft, copy, register fit and how the moment feels look once. Where the manifest knows the loop the artifact serves — who is at it and what they repeat — and the experience it should give them — what the project wants them to do and feel at each step — name them in the gate body, since they are what the evaluator judges the artifact against and deriving them is weaker than being told. Each is a Judgment Gate.

**Rendered evidence is the floor**: `review-design` renders and exercises the artifact or returns BLOCKED rather than judging from source, so an unrenderable surface stays visible and routed instead of silently passing on code inspection. A manifest whose artifact needs a build step, fixture data, or a running service to render names it in the gate body so the evaluator can reach a verdict.

Pinned mocks, references, and reaction-pinned criteria land on the fidelity gate, per the pinning rules in `SKILL.md`.

## Defaults

*Domain best practices for this task type.*

- **Ground the design** — Invoke the `design` skill for audience-centered visual direction when creating or restyling the artifact; implementation stays with the executor
- **Screenshot as you build** — Render and look at each changed surface during development, not only at review time; a layout defect caught mid-build costs a tweak, one caught at the gate costs a repair round
- **Develop against realistic content** — Real-length text, real data shapes, non-square images; placeholder-sized content hides the truncation, wrapping, and spacing defects the review will find
- **Keep pinned references in view** — Where the user reacted to a mock, reference, or option during definition, keep that artifact at hand while implementing rather than reconstructing it from memory
