# BUG Task Guidance

Defect resolution, regression fixes, and error corrections. Composes onto `CODING.md`.

## Contract specifics

`/do`'s built-in standing ledger automatically adds `review-code` dimension `defect-class`
whenever a change fixes a defect, alongside the rest of `review-code` and whole-tree checks. Do
**not** stamp a boilerplate `defect-class` gate or generic debugging `Defaults` into the Manifest
(pre-fix fault-class design belongs to `figure-out/tasks/BUG.md` and the project context file, not
to stamped Manifest advice or `/do`).

Encode in the Manifest only what is specific to this defect:
- the observable symptom/failure that must stop occurring and the intended behavior that replaces
  it;
- any non-obvious deterministic reproduction command, fixture, or real-seam verification boundary
  (when not obvious from the claim);
- any affected sibling sites, caller contracts, or fault-class design boundary settled during
  understanding.
