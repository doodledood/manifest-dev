# REFACTOR Task Guidance

Restructuring without behavior change. Composes onto `CODING.md`.

## Quality Gates

Beside `CODING.md`'s whole-tree checks and substantive `review-code` bar, encode what makes this
refactor safe and verifiable:

- **Preserved behavior contract:** state the exact behavior that must remain unchanged for callers,
  consumers, and external contracts;
- **Characterization seam:** cut a preparatory characterization or comparison Deliverable ahead of
  restructuring when existing test coverage is missing;
- **Sweep and staging boundaries:** name any non-code rename/reference sweep boundaries (strings,
  prose, config, or cross-repo consumers) and expand–contract staging constraints if the change
  cannot land in one slice.
