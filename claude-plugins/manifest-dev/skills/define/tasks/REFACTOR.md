# REFACTOR Task Guidance

Restructuring without behavior change. Composes onto `CODING.md`.

## Contract specifics

`/do`'s built-in standing ledger runs `review-code` and whole-tree checks automatically. Do **not**
stamp boilerplate review gates or generic refactoring `Defaults` into the Manifest.

Encode in the Manifest what makes this refactor safe and verifiable:
- the exact preserved behavior contract (what must remain unchanged for callers, consumers, and
  external contracts);
- any non-obvious characterization or comparison seam required before restructuring (cut as a
  preparatory Deliverable when existing test coverage is missing);
- any non-code rename/reference sweep boundaries (strings, prose, config, or cross-repo consumers)
  and expand–contract staging constraints if the change cannot land in one slice.
