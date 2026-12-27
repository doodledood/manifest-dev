# UI Task Guidance

User-visible artifact work of any genre — anything a person will see and judge rather than call.
Composes onto `CODING.md` when the artifact is code, alongside FEATURE/BUG/REFACTOR as relevant;
applies on its own when the deliverable is a non-code visual artifact.

## Quality Gates

Encode a compact rendered `review-design` gate directly in the Manifest (covering experience fit
(whether the person gets what they came for, the project gets what it wants from them, and the
moment feels the way it should) and, within it, task fit, register fit, functional states and
error-proofing, composition and hierarchy, craft consistency, copy, and viewport behavior; one gate
holds them, using substantive acceptance rather than a default grade veto):

| Aspect | Threshold |
|--------|-----------|
| Intended Experience & render setup | Name the audience, genre (when known), repeated loop, and the experience it should give them — each line marked `stated` (naming its source), `stated (delegated)` (for an agent-set `## Goal` under named delegation), or `inferred` (naming what it rests on) — plus any build step, fixture data, or running service needed to render the artifact |
| Reference fidelity | Faithful to any mocks, references, picked prototypes, or reaction-pinned criteria the Manifest carries |

Where the Manifest knows the loop the artifact serves — who is at it and what they repeat — and the
experience it should give them — what they come for, and what the project wants them to do and feel
at each step — name them in the gate body, each line marked stated, naming its source, or inferred,
naming what it rests on, as the read, Ticket or interview gave it — a line read from the product's
own copy stays inferred, and a line nothing rests on stays out — since they are what the evaluator
judges the artifact against and deriving them is weaker than being told. A saved feature spec for
the surface (`## Goal`, `## What must hold`, `## Non-goals` in its recipe, product spec, design doc
or `docs/goals/`) counts as a stated source (`stated` for person-confirmed `## Goal`, `## What must
hold`, and `## Non-goals`; `stated (delegated)` for an agent-set `## Goal` under named delegation),
while a `## Goal` marked unconfirmed stays inferred. Preserve any deliberately required policy in
the gate claim with its source. It is a Judgment Gate.

**Rendered evidence is the floor**: `review-design` renders and exercises the artifact or returns
BLOCKED rather than judging from source. A Manifest whose artifact needs a build step, fixture
data, or a running service to render names it in the gate body or `Check:` so the evaluator can
reach a verdict. Pinned mocks, references, and reaction-pinned criteria land on a fidelity gate per
`../references/MANIFEST.md`.

**Design guidance lead (non-binding `Notes:`):** When creating or restyling user-visible surfaces,
emit one non-binding `Notes:` line in `## 4. Assumptions & Notes` (`Use the design skill when
creating or restyling user-visible surfaces`) so unattended `/do` UI builds consult `design`
guidance without reviving `PG-*` or smuggling a binding requirement into `Notes:`.
