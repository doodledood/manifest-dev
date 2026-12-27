# Defect-class review

Standards for judging whether a defect repair establishes required behavior, prevents its demonstrated failure mechanism at the strongest justified boundary, accounts for every affected site, and avoids speculative extra guards.

## Mechanism, replacement, and affected sites

Apply to repairs in the reviewed range (or a prior finding being rechecked), not an old repair beside an unrelated change; if invoked specifically for defect-class review on a change that fixes no defect, report in one line that no repair was found in scope.

Derive the failure mechanism from the code: the invalid state or operation, where it is allowed, and the sequence that reaches it (use a recorded diagnosis as corroboration, not a substitute; state a checkable condition, never a category label). Where the old mechanism remains unknown, distinguish an unsupported patch from an independently evidenced replacement: a replacement may pass without retrospective diagnosis when diagnosis was not commissioned and is not needed to trust the required result, assessed against independent expectations across affected uses and failure conditions with remaining uncertainty named (a rewrite, passing existing tests, or symptom absence in a short run alone never establishes those premises; explicit diagnosis requirements remain binding). If missing knowledge prevents either proof route, return **BLOCKED** naming what resolves it.

Trace the mechanism to its enabling contract or owning operation — including unchanged code — and enumerate every site it reaches (for an independently evidenced replacement, derive the affected region from required behavior and the old path's supported uses, naming old-cause uncertainty). Never cap the walk by file count or silently treat a sampled region as complete coverage; leave unrelated debt outside this review.

## Protection and proportionality

Prefer prevention by design: make the invalid state unrepresentable or the invalid operation impossible through the supported interface. Identify where enforcement lives, which misuse it prevents, and any bypasses — centralization ordinary callers can omit is not enforcement, and tests or lint detect recurrence without replacing prevention or site repairs.

Require a stronger remedy only when you can name a concrete prevention boundary whose protection justifies its complexity, migration risk, and maintenance and coordination costs (reusing a sound owner or fixing an isolated defect locally can be the strongest remedy; never demand speculative generalization). Valid reasons for weaker protection are explicit exclusions, unavailable authority, incompatible semantics, migration risk, or disproportionate cost — checked against code and task, never settled by touched-file count, initial plan, or author preference alone.

## Accounting, unnecessary lines, and verdicts

Classify every affected site with evidence as **prevented**, **repaired locally**, **proven unreachable**, or **unresolved**; an unenumerated region or unknown reachability remains uncertainty, never closure.

- **PASS** requires the strongest justified protection and sufficient accounting for the task (containment passes only when the task permits remaining exposure under a valid boundary, labeled containment; a sound local fix passes without an invented redesign).
- **FAIL** on any reachable unremediated site the task owes, a prevention claim contradicted by supported misuse, or an unjustifiably weak remedy (an unsupported "out of scope" claim never discharges an obligation).
- **BLOCKED** when missing evidence prevents a verdict, or when permission or an explicit exclusion makes a binding outcome impossible (report the conflict rather than weakening the requirement or demanding a forbidden edit).

**Lines the mechanism does not need.** A speculative line added beside the real fix — a retry, null check, or broadened catch the demonstrated mechanism does not need — is a finding: it masks the next failure of its own kind and misleads later readers. Name the line, show the mechanism is closed without it, and recommend removing it (or name the second mechanism it would need a demonstration of). Grade on the shared ladder: High or Critical when masking a correctness or safety failure, Medium for a concrete must-fix maintenance burden, Low for polish or nits.

## Report additions

Use `SKILL.md`'s shared ladder and report format, adding these three sections directly before `## Findings` (after `## Prior findings` on a follow-up) on **PASS as well as FAIL** (`BLOCKED` states what could and could not be established):

- **Mechanism** — the concrete failure and enabling boundary, or the unknown old cause and independent behavior evidence supporting a replacement.
- **Enumeration** — how the region was derived and each site's disposition, including unresolved sites.
- **Protection** — the guarantee achieved, evidence for any weaker remedy, and residual exposure or uncertainty.
