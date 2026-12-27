# Manifest mode (`--manifest <path>`)

In manifest mode the skill verifies a slim Delta Manifest against the PR head — checking the
Manifest's contract (`OUTCOME`, `INV-*`, `AC-*`), `SCOPE` conformance, and `review-pr`'s own
widened review fleet (since slim Manifests no longer stamp boilerplate `INV-G1` or routine review
gates), plus the additive `review-pr-judgment` pass. Everything else in the `SKILL.md` one-shot
pass — thread advancement, voice profile, the single batched `comment` review, the
user-confirmed-only approval path, `--loop` — is unchanged.

## Verify the manifest, scope, and widened review fleet

Read and validate the Manifest fully before assessing: it must carry `Outcome` in `## 1. Intent`,
and every gate must declare a title, `Authority:` (`hard` or `working`), a falsifiable claim body,
optional `Check:`/`Evidence:`, optional `Why:`, and a required kind (`Judgment gate.` or
`Deterministic gate.`). Missing `Outcome`, `Authority:`, or kind, or any retired legacy structure
— `## 2. Initial Approach`, `## 4. Process Guidance` / `PG-*`, the retired verbatim `INV-G1`
scope-ceiling invariant (`"The change stops at what this Manifest authorized"` — task-specific
invariants may still use `INV-G1`/`INV-*` IDs), a `verify:` block, or a `phase:` field — is an
incompatible legacy Manifest: stop and
require fresh definition through `define` rather than guessing permission to weaken or translate an
older contract.

Assess three things against the PR head under `SKILL.md`'s review organization rule (related checks
may share a context, each retaining its own verdict and concrete evidence; the reviewer context
chooses the active model, never the Manifest):

1. **Manifest contract (`OUTCOME` + `INV-*` + `AC-*`):** Read each gate by ID from the file rather
   than a supplied copy. When `Check:`/`Evidence:` is omitted, assess the falsifiable claim against
   real evidence at PR head. An author's verdict is not evidence; assess the current contract
   without waiving working claims or adding unsupported preferences. Read supported finding
   dispositions and test their grounds; a contrary verdict names new evidence or an error in those
   grounds. Hard authority identifies a deliberately stated user requirement or applicable project,
   safety, or permission rule. A mistaken working claim is an amendment finding naming its source
   and observed conflict. Return PASS, FAIL, or BLOCKED with concrete evidence for `OUTCOME` and
   every gate.
2. **Scope conformance (`SCOPE`):** Check that the PR's diff stays within what the Manifest
   authorized (`Outcome`, `Problem`, `Appetite`, `Out of bounds`, `Deliverables`, `INV-*`, `AC-*`).
   Allow inherited work (base-branch merges, or prior diff on a babysit PR), bounded mandatory
   build work (pre-existing fixes met on the path, applied Medium+ review findings), and rule
   sweeps discharging a required obligation; flag unaccounted excess as a FAIL under `SCOPE`.
3. **Widened review fleet:** Run `review-pr`'s own review fleet across the reviewed range — honoring any
   plain-language Manifest scope boundaries (such as a disposable draft or non-code change) and
   audited `ASM-*` bearer-test omissions (never omitting defect-finding dimensions):
   - `review-code` on applicable dimensions (`defect-class` whenever fixing a defect);
   - `review-prompt` when prompts, skills, or agents change;
   - rendered `review-design` when visual UI changes (honoring `SKILL.md`'s untrusted-PR render
     boundary);
   - `review-writing` using the Manifest's `Register:` (`docs` or `voice`, or the deliverable's
     dominant register when omitted) when standalone prose deliverables change;
   - any repository-committed area principles skill (`<area>-principles`) touched by the diff that
     the activated review skills above do not cover.
   Never duplicate a specialized review already explicitly run by a custom Manifest gate; combine
   with `review-pr-holistic` for fleet findings while keeping contract criteria distinct.

On a continued `--loop` wake, pass each evaluator its applicable checkpoint (assessed criteria and
subject, reporting scope, outstanding findings, supported dispositions and accepted-promise
history, verified repairs, and intervening changes). Judgment gates check repairs and failures
introduced or exposed by changes; deterministic checks run in full. Changed criteria or external
evidence invalidate affected results even without a new commit.

## PR-head checkout

Gate bodies and checks execute against code at PR head (tests, builds, greps). Ensure the working
checkout matches the PR head SHA derived fresh from GitHub each run, never from session memory.

## Posting & approval

Surface each contract FAIL or BLOCKED (`OUTCOME`, `SCOPE`, `INV-*`, `AC-*`) as one voice-compliant
comment naming the failing id and concrete finding (with `<!-- manifest-dev:review-pr ac=AC-1.2 -->`),
and consolidate surviving widened-fleet findings through `review-pr-holistic` into the same single
batched `comment` review. Output-channel privacy still holds in manifest mode: withhold any finding
grounded solely in user-level `personal-<area>-principles` skills, personal/local context files, or
private per-repo surfaces from GitHub PR comments (keeping it in the local cycle summary only), and
strip any citation to personal principles, private per-repo records, or local home-directory paths
in any form (`~/...`, `$HOME/...`, or resolved absolute home paths) before posting — state
technical reasoning directly in plain prose instead. When `OUTCOME`, `SCOPE`, every Manifest
criterion, and the widened review fleet are clean (zero blocking/surviving findings and zero
BLOCKED scopes), take `SKILL.md`'s **Zero comments to post** path as the approval signal
(user-confirmed in interactive sessions, no PR action under `--loop`/CI).

## Judgment pass (additive premise check)

Activate the `review-pr-judgment` skill under the same review organization rule. Give it the inputs
`SKILL.md`'s **Judgment pass** names, adding the Manifest's Intent as the stated pain; `SKILL.md`'s
**Judgment continuation** rule applies unchanged.

It is **strictly additive** and never touches contract verdicts:

- Contract verdicts (`OUTCOME`, `SCOPE`, `INV-*`, `AC-*`) are computed independently of the
  judgment pass: a judgment finding never changes a criterion's PASS/FAIL, never blocks, and never
  gates approval (fleet findings may still be subordinated to a premise question during holistic
  consolidation, never contract criteria).
- Judgment findings are author-answerable questions with no severity, one per root, posted through
  the same batched `comment` review carrying `<!-- manifest-dev:review-pr judgment -->` and
  fingerprinted by finding substance.
- The all-green approval signal stays keyed to contract + fleet acceptance: manifest mode is green
  even if the judgment pass posted questions. Show the judgment recommendation and any reservation
  in the approval question and confirmed approval body as `SKILL.md` requires; contract green alone
  is not reviewer endorsement.

## Fingerprint, don't re-post

Track contract PASS/FAIL comments by content fingerprint (criterion id + finding substance) using
`<!-- manifest-dev:review-pr ac=AC-1.2 -->` (or `ac=SCOPE` / `ac=OUTCOME`): re-post only when the
finding changes, and prune when the criterion PASSes. Track widened-fleet comments with `SKILL.md`'s
standard `<!-- manifest-dev:review-pr -->` deduplication.

## Cycle summary

Report one line for `OUTCOME`, `SCOPE`, and each Acceptance Criterion and Global Invariant
(manifest id, PASS/FAIL/BLOCKED, supporting evidence, short finding), followed by widened-fleet
results (and any holistic prunes/merges/BLOCKED scopes), actual review context and model, and the
judgment assessment where `SKILL.md`'s **Cycle summary** places it. Contract acceptance and the
recommendation about shipping stay distinct, including after an informed trade-off settles a
thread.
