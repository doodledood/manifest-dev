# Manifest mode (`--manifest <path>`)

In manifest mode the skill verifies a slim Delta Manifest directly against the PR head — checking
the Manifest's own contract (`OUTCOME`, `INV-*`, `AC-*`), which already carries the change's
compact scope, checks/journeys, review, and PR bars, plus the additive `review-pr-judgment` pass.
Everything else in the `SKILL.md` one-shot pass — thread advancement, voice profile, the single
batched `comment` review, the user-confirmed-only approval path, `--loop` — is unchanged.

## Verify the manifest contract directly

Read and validate the Manifest fully before assessing: it must carry `Outcome` in `## 1. Intent`,
and every gate must declare a title, `Authority:` (`hard` or `working`), a falsifiable claim body,
optional `Check:`/`Evidence:`, optional `Why:`, and a required kind (`Judgment gate.` or
`Deterministic gate.`). Missing `Outcome`, `Authority:`, or kind, or any retired pre-slim legacy
structure — `## 2. Initial Approach`, `## 4. Process Guidance` / `PG-*`, the retired verbatim
`INV-G1` scope-ceiling wall `"The change stops at what this Manifest authorized"` (compact
plain-language scope-ceiling invariants may still use `INV-G1`/`INV-*` IDs), a `verify:` block, or
a `phase:` field — is an incompatible legacy Manifest: stop and require fresh definition through
`define` rather than guessing permission to weaken or translate an older contract.

Assess `OUTCOME` and every `INV-*` and `AC-*` against the PR head under `SKILL.md`'s review
organization rule (related checks may share a context, each retaining its own verdict and concrete
evidence; the reviewer context chooses the active model, never the Manifest):

- Read each gate by ID from the file rather than a supplied copy. When `Check:`/`Evidence:` is
  omitted, assess the falsifiable claim against real evidence at PR head. An author's verdict is
  not evidence; assess the current contract without waiving working claims or adding unsupported
  preferences. Read supported finding dispositions and test their grounds; a contrary verdict names
  new evidence or an error in those grounds. Hard authority identifies a deliberately stated user
  requirement or applicable project, safety, or permission rule. A mistaken working claim is an
  amendment finding naming its source and observed conflict. Return PASS, FAIL, or BLOCKED with
  concrete evidence for `OUTCOME` and every gate.
- **No self-referential `check-pr` loop:** When the Manifest carries a PR Lifecycle gate invoking
  `check-pr` on this same PR, do not run `check-pr` against `review-pr`'s own open threads as a
  self-referential failure — verify the PR's CI/mergeability/non-self thread readiness and note
  that `review-pr`'s own review pass is settled separately by this invocation.
- **No double-running review skills:** When the Manifest's own review gates activate `review-code`,
  `review-design`, `review-prompt`, or `review-writing`, evaluate those gates directly across the
  reviewed range (honoring `SKILL.md`'s untrusted-PR render boundary for `review-design`) without
  running a duplicate parallel fleet pass on the same skill; consolidate non-contract findings only
  where useful while keeping contract criteria verdicts distinct.

On a continued `--loop` wake, pass each evaluator its applicable checkpoint (assessed criteria and
subject, reporting scope, outstanding findings, supported dispositions and accepted-promise
history, verified repairs, and intervening changes). Judgment gates check repairs and failures
introduced or exposed by changes; deterministic checks run in full. Changed criteria or external
evidence invalidate affected results even without a new commit.

## PR-head checkout

Gate bodies and checks execute against code at PR head (tests, builds, greps). Ensure the working
checkout matches the PR head SHA derived fresh from GitHub each run, never from session memory.

## Posting & approval

Surface each contract FAIL or BLOCKED (`OUTCOME`, `INV-*`, `AC-*`) as one voice-compliant comment
naming the failing id and concrete finding (with `<!-- manifest-dev:review-pr ac=AC-1.2 -->`),
batched into the same single `comment` review alongside any judgment findings. Output-channel
privacy still holds in manifest mode: withhold any finding grounded solely in user-level
`personal-<area>-principles` skills, personal/local context files, or private per-repo surfaces
from GitHub PR comments (keeping it in the local cycle summary only), and strip any citation to
personal principles, private per-repo records, or local home-directory paths in any form (`~/...`,
`$HOME/...`, or resolved absolute home paths) before posting — state technical reasoning directly
in plain prose instead. When `OUTCOME` and every Manifest criterion are clean (zero blocking or
surviving contract failures and zero BLOCKED scopes), take `SKILL.md`'s **Zero comments to post**
path as the approval signal (user-confirmed in interactive sessions, no PR action under
`--loop`/CI).

## Judgment pass (additive premise check)

Activate the `review-pr-judgment` skill under the same review organization rule. Give it the inputs
`SKILL.md`'s **Judgment pass** names, adding the Manifest's Intent as the stated pain; `SKILL.md`'s
**Judgment continuation** rule applies unchanged.

It is **strictly additive** and never touches contract verdicts:

- Contract verdicts (`OUTCOME`, `INV-*`, `AC-*`) are computed independently of the judgment pass: a
  judgment finding never changes a criterion's PASS/FAIL, never blocks, and never gates approval.
- Judgment findings are author-answerable questions with no severity, one per root, posted through
  the same batched `comment` review carrying `<!-- manifest-dev:review-pr judgment -->` and
  fingerprinted by finding substance.
- The all-green approval signal stays keyed to contract acceptance: manifest mode is green even if
  the judgment pass posted questions. Show the judgment recommendation and any reservation in the
  approval question and confirmed approval body as `SKILL.md` requires; contract green alone is not
  reviewer endorsement.

## Fingerprint, don't re-post

Track contract PASS/FAIL comments by content fingerprint (criterion id + finding substance) using
`<!-- manifest-dev:review-pr ac=AC-1.2 -->` (or `ac=OUTCOME`): re-post only when the finding
changes, and prune when the criterion PASSes.

## Cycle summary

Report one line for `OUTCOME` and each Acceptance Criterion and Global Invariant (manifest id,
PASS/FAIL/BLOCKED, supporting evidence, short finding), actual review context and model, and the
judgment assessment where `SKILL.md`'s **Cycle summary** places it. Contract acceptance and the
recommendation about shipping stay distinct, including after an informed trade-off settles a
thread.
