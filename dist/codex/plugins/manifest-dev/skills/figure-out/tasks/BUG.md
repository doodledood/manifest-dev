# BUG — probing fuel

Angles that are easy to under-weight when fixing a known defect. Considerations, not an agenda, apart from what *The class, as wide as the evidence* asks the read to say. Press the load-bearing ones; priority stays yours. Composes with `CODING.md`; diagnosis-phase angles (tracing the mechanism, multiple causes) live in `DIAGNOSIS.md`.

## Blind-spot probes
- **Already being fixed** — Does an open pull request or commit already fix this? If so, verify it instead of writing another.
- **Tried and undone** — Did a fix like this one ship before and get reverted, or did a reviewer already ask for a change like this one to be made differently? What undid it constrains this fix.
- **Confirm before deploy** — What local check (log, test, code trace) proves the diagnosed cause is actually fixed *before* shipping, rather than shipping to see if it worked?
- **Shared-caller fallout** — If the fix touches a callback, hook, or shared-state API, who else calls it and what do they assume about call order or freshness?
- **The class, as wide as the evidence** — The read says, before it plans a fix: what in the design lets this happen, which earlier fixes did that same weakness need, in this part or another, where else does the cause sit, and in what design could it not happen? Fixing it in every one of those places is the default. Where it is not the first of its kind, so is building that design and taking the earlier fixes out, since one more rule beside them waits for the next report, and an earlier fix that has to stay shows that this is not yet that design. Test the design against each report those fixes answered. A further check, such as a lint or a guard, is for what no design can hold. A single failure whose cause is not shown to come back gets a small fix or none.
- **Bad data left behind** — Does fixing the code leave corrupted state that still needs migration or cleanup?

## Forced trade-offs
- Hotfix now vs proper fix — is harm going on that a patch would stop while the class gets fixed?
