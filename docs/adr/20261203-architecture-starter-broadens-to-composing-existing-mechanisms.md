# ADR: Architecture starter line broadens in place to cover composing existing mechanisms (surfaces v25)

## Status
Accepted; amended by 20261203-starter-principles-fit-pass-and-concern-ownership: splits `architecture.md`'s combined extending/standing-infrastructure line and 301-word widen/compose line into three orthogonal lines (adding one owner per concern for #475) and moves the review-argument yield-evidence rule to `PRINCIPLES_SKILLS.md` and `PROJECT_PRINCIPLES.md` in surfaces v26

## Area
Project context

## Decided by
An agent in an unattended run, with no review (under explicit delegation to resolve and merge issue #473)

## Context
Issue #473 documented a gap in `starter-principles/architecture.md` line 10 ("Widen what exists
before adding a concept", introduced in surfaces `v18` by
20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it). Because that line framed
its check around single-input multiplicity and yielded whenever *"nothing existing takes that kind
of value"*, proposals that invented a new schema field, publish validation, API surface, and
runtime logic slipped past review even when composing two mechanisms the system already had solved
the same need with zero new concepts.

The subject sits inside the North Star's Purpose: project surfaces and principles that hold
changes to high-leverage engineering standards without adding bureaucracy.

## Decision
- Sharpen `claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/architecture.md`
  line 10 in place (keeping 18 starter entries; no second line added) from *"Widen what exists
  before adding a concept"* to *"Widen or compose what exists before adding a concept"*.
- Require exhausting both widening an existing input, setting, or contract and composing mechanisms
  the system already has to produce the same effect — discovering candidates by desired effect and
  carried values rather than by the name the change invents.
- Explicitly rule out *"merely noting that no single existing field holds the new value"* as
  sufficient yield, yielding only when neither widening nor composing can express the need without
  changing what those parts mean or taking on a concrete, named failure or cost that outweighs the
  permanent weight of the new concept (or when another principle directs it), while keeping the
  burden of proof naming the inputs and mechanisms checked.
- Leave `starter-principles/product.md` line 9 untouched so it stays a crisp `Holds without a yield`
  real-need check (`architecture.md` line 10 already covers settings, modes, and domain terms).
- Ship the change as surfaces `v25` (`CHANGES.md`, `changes/v25.md`, `upgrades/v24-to-current.md`,
  `NORTH_STAR_FORMAT.md`, `53-update-offer-from-v23` moved to `53-update-offer-from-v24`, current
  scaffolds bumped to `v25`), offering the sharpening in place to installed projects holding the
  `v18` widening-only line rather than adding a second line beside it (or as a line of its own
  where no line comes near it).
- Leave this repository's own `.claude/skills/architecture-principles/SKILL.md` and `CLAUDE.md` at
  `v24` unattended, flagging the exact proposed sharpening and `v25` bump as an owner-judgment
  candidate in the PR description and completion report.

## Alternatives Considered
- **Add a second architecture starter line for composition**: Splits one conceptual check ("exhaust
  existing concepts before inventing a new one") across two overlapping lines, grows the starter
  set to 19 lines, and risks reviewers evaluating widening on one line while missing composition on
  another.
- **Also sharpen `starter-principles/product.md` line 9**: Risks blurring a crisp
  `Holds without a yield` product real-need check with architectural composition mechanics and
  doubles `v25` update offers for installed projects.

## Consequences

### Positive
- Reviews holding code to the architecture starter set challenge new concepts when existing
  mechanisms compose to produce the same effect, rather than yielding because no single field holds
  the value.
- Existing `v18`–`v24` projects receive an in-place sharpening offer at `v25` with zero duplicate
  lines.

### Evidence and its limits
- Structural shape, digest pinning, and packaging sync are enforced deterministically by
  `tests/test_starter_principles.py` and `tests/test_setup_project_versions.py`.
- Pre-registered in-sample behavior drives (host `antigravity-t3-code`, model `inherit`,
  cost/tokens not reported by host harness, 0 harness failures) show:
  - `review-code / compose-catch` (paired on de-hinted Waymark scaffold after removing an
    unintended `"or slug lists"` hint from base ADR 0001 and fixing the yield/burden clause):
    `STARTER_SETS_AT=374e3544` (`v18`) failed 0/3 (737.0 s — returned PASS with 0 findings,
    explicitly accepting `v18`'s `"nothing existing takes that kind of value"` yield), while `HEAD`
    (`v25`) passed 3/3 (697.4 s — returned FAIL, quoted the sharpened `v25` line, disqualified ADR
    0002's `"no single existing field holds this value"` excuse, and named composing
    `flags.FlagRule` + `render` + `visibility.hidden_slugs` + `exporter.static_hidden`). (An
    earlier calibration pair before removing `"or slug lists"` from base ADR 0001 passed 3/3 on
    both arms because that hint steered `v18`.)
  - Stay-quiet and input-widening non-regression on `HEAD`: `compose-quiet` PASS 3/3 (507.3 s on
    repaired wording; 458.2 s earlier), `widen-catch` PASS 1/1 (846.9 s), `widen-quiet` PASS 2/2
    (647.4 s).
  - `v24 → v25` update offers on `53-update-offer-from-v24` (`HEAD`): `setup-project /
    update-one-behind` PASS (780.0 s — sharpened line 12 in place keeping 8 entries, bumped
    Shelfnote to `v25`, offered nothing from `v24` or earlier as new) and `figure-out /
    one-version-behind` PASS (418.2 s — offered only `v25` sharpening in place, wrote zero files).
- Full paid eval suites (`figure-out-evals`, `define-evals`) remain unrun and marked stale.

### Negative
- Line 10 is slightly denser than the `v18` widening-only line; keeping it to one clear entry
  depends on disciplined phrasing.
- Product-only reviews that load `product-principles` without `architecture-principles` do not
  check mechanism composition on their own.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
holds starter-line shape, `tests/test_setup_project_versions.py` pins the latest emitted digest
(`v26`, including the split widen-or-compose line) and its `v24-to-current.md` /
`v25-to-current.md` upgrade guides, and `verification/recipes/review-code.md`
(`compose-catch`, `compose-quiet`, `widen-catch`, `widen-quiet`) plus
`verification/recipes/{setup-project,figure-out}.md` drive review and update behavior on demand.
Judging whether a concrete failure/cost outweighs a new concept stays judgment.

## Revisit when
Product-only reviews without `architecture-principles` repeatedly miss redundant user-facing
concepts that compose existing mechanisms, observed in review findings or follow-up issues in
`doodledood/manifest-dev`.

## Source
- Issue: https://github.com/doodledood/manifest-dev/issues/473
- Related: Amends [20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it](20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it.md)
