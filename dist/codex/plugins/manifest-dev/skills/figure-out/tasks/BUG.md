# BUG — probing fuel

Angles easy to under-weight when fixing a known defect. Considerations, not an agenda; what the read says of the bug's kind stands in `../SKILL.md` → *What holds throughout*. Press the load-bearing ones; priority stays yours. Composes with `CODING.md`; diagnosis-phase angles live in `DIAGNOSIS.md`.

## Blind-spot probes
- **Already being fixed** — Does an open pull request or commit already fix this? If so, verify it instead of writing another.
- **Tried and undone** — Did a similar fix ship and get reverted, or did a reviewer ask for a different approach? What undid it constrains this fix.
- **Confirm before deploy** — What local check (log, test, code trace) proves the diagnosed cause is fixed before shipping?
- **Shared-caller fallout** — If the fix touches a callback, hook, or shared-state API, who else calls it and what do they assume about call order or freshness?
- **The class, as wide as the evidence** — Does the design that ends the kind answer each report that the earlier fixes answered, in this part or another? An earlier fix that has to stay shows that this is not yet that design, and one more rule beside them waits for the next report. A single failure whose cause is not shown to come back is a one-off, and living with it is an option.
- **Bad data left behind** — Does fixing the code leave corrupted state needing migration or cleanup?

## Forced trade-offs
- Hotfix now vs proper fix — is harm going on that a patch would stop while the class gets fixed?
