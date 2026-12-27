# BUG Task Guidance

Defect resolution, regression fixes, and error corrections. Composes onto `CODING.md`.

## Quality Gates

Encode the defect-specific acceptance bar directly in the Manifest (pre-fix fault-class design
stays in `figure-out/tasks/BUG.md` and the project context file, never stamped as `PG-*`):

- **Observable fix and repro seam:** state the observable symptom/failure that must stop occurring,
  the intended behavior replacing it, and any non-obvious reproduction command, fixture, or real
  verification seam.
- **Defect-repair completeness (`defect-class`):** include defect-repair verification in the
  Manifest's `review-code` gate (activating `references/defect-class.md`) so the repair prevents the
  demonstrated failure mechanism at the strongest justified boundary, accounts for every affected
  sibling site, and carries no speculative defensive guards beside the fix — encoding any settled
  sibling sites, caller contracts, or fault-class design boundary from understanding.
