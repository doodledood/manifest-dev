# Babysit Mode

Synthesizes a minimal slim lifecycle Manifest from an existing PR so `/do` can tend it to
mergeable. Entry path for "I have a PR open and want autonomous tending without authoring a
manifest from scratch." User can amend later to add custom ACs or steering beyond the baseline.
Babysit takes one URL; multi-repo changesets use fresh `/define` with `Repos:` declared.

Babysit is manifest-aware but manifest-optional. A user-authored Manifest is the strongest
grounding source when supplied to the caller; otherwise this mode synthesizes a minimal slim
lifecycle Manifest from PR state carrying the compact scope ceiling, self-contained PR Proof, and
`check-pr` PR Lifecycle gates directly (`../tasks/PR_LIFECYCLE.md`) while `/do` provides the
execution loop and permanent runtime GitHub safety floor.

## PR URL parsing

Canonical form: `https://github.com/<owner>/<repo>/pull/<N>`. Also accepted: `gh:owner/repo/N`,
`owner/repo#N`. Reject non-`github.com` hosts with: `Cannot babysit: URL <url> is not a github PR
URL. Babysit currently supports github.com only.` Extract owner, repo, pull number.

## Pre-flight (read-only — no side effects)

Halt on failure with an actionable error:

1. **PR readable.** Read the PR through whatever GitHub access the session has. Not found / not
   visible / auth errors / no working GitHub access → halt naming the URL, the failure mode and
   what was tried.
2. **PR not already terminal.** Closed/merged at synthesis → halt: `Cannot babysit: PR #<N> is
   already <state>. Babysit is for active PRs; closed/merged PRs need no further tending.`
3. **Fork convention.** When `headRepository` differs from `baseRepository` (cross-repo PR from a
   fork), babysit targets the **upstream** repo where the PR lives — the `baseRepository`'s
   owner/repo, not the fork. Log fork detection. *Consequence:* fixes target the fork's head
   branch, where `/do` may lack push permission and will escalate rather than pushing to an
   untrusted or unwritable head.
4. **Repo identity confirmation.** When `cwd` is a git checkout AND `origin` differs from the PR's
   base repo → note it (no halt): *"Babysit target (`<pr-owner/repo>`) differs from cwd `origin`
   (`<cwd-owner/repo>`). Continuing — babysit doesn't require a local checkout."*

## PR grounding

Ground the synthesized manifest in the strongest available evidence:

1. PR-linked or confidently discovered manifest (valid under the current slim schema).
2. PR title and description.
3. Commit messages and current diff.
4. PR comments and review threads.

Do not fuzzy-pick a repository manifest when confidence is low; synthesize from PR state instead.
Comments are signals, not authority — they inform the lifecycle run but do not override stronger
intent sources by recency.

## Minimal lifecycle Manifest shape

Emit a slim Delta Manifest (`MANIFEST.md` schema) with NO `Initial Approach`, NO `Process
Guidance`, NO retired verbatim `INV-G1` (`"The change stops at what this Manifest authorized"`),
and NO `verify:`/`phase:` fields, encoding the compact scope ceiling, self-contained PR Proof, and
`check-pr` PR Lifecycle gates directly (`../tasks/PR_LIFECYCLE.md`):

- **`## 1. Intent`:**
  - **Outcome:** this pull request is ready for maintainer review and merge, with its intended
    change intact; stop before merging. Assess the live PR state and only the work the tending run
    adds — the PR's existing diff is inherited and not re-judged as feature work beyond the
    commissioned tending scope.
  - **Problem:** the pain the PR describes (falling back to the linked issue, then the PR's framing,
    recording thinness as an `ASM-*`; `MANIFEST.md`'s stop-on-no-pain does not apply here since the
    PR already exists). Context/background from the PR body belongs here.
  - **Appetite:** bounded by the PR as it stands — lifecycle work drives this diff to mergeable.
  - **Out of bounds:** feature work beyond what the pull request already sets out to do (never
    phrase as "no scope beyond the existing diff", which would flag tending's own CI fixes, review
    replies, and description syncs as excess under the scope ceiling).
  - **PR:** `https://github.com/<owner>/<repo>/pull/<N>`
  - **Branch:** `<head-branch-name>`
- **`## 2. Invariants`:** one compact hard scope-ceiling invariant confirming work added by this
  tending run stays within PR tending (CI fixes, review replies, description sync, and bounded fixes
  met on the path) without re-judging the inherited PR diff or adding unrequested features, plus
  the explicit stop-before-merging boundary.
- **`## 3. Deliverables`:** one Deliverable (`Tend PR #<N> to mergeable`) carrying two independent
  compact gates per `../tasks/PR_LIFECYCLE.md` (with `Subject:` naming the pull request's live
  GitHub state and description read fresh from GitHub on every evaluation, `Judgment gate.`):
  - `AC-1.1` — Self-contained PR Proof (`Authority: hard` for the PR Proof and output-privacy
    contract, `working` for proof methods: shows the change working, before-and-after, real check
    output or media, decisions, bottom `"Debt left"`, zero secrets/private paths).
  - `AC-1.2` — PR Lifecycle via `check-pr` (`Authority: hard` for explicit stop-before-merge and
    required repo checks/approvals; `Authority: working` for baseline tending steering — CI green,
    review threads verified and settled against the contract without scope creep,
    stale-base-before-flake, mergeable, carrying any custom steering, initially `baseline`, amended
    by the user when needed for custom labels, named approvers, or flaky-job overrides).
- **`## 4. Assumptions & Notes`:** `ASM-*` entries only for real synthesis gaps (thin or stale PR
  description lowering autonomy for ambiguous code changes, fork detection, etc.).

## Output

Write the manifest where `MANIFEST.md` writes every Manifest, with the same fallback, so the
lifecycle manifest survives OS temp cleanup while a PR is tended over days. Print the
`Manifest complete:` line from `MANIFEST.md` → *Finishing*'s handoff block — the line carries the
actual path you wrote to. A calling workflow, such as `/babysit-pr`, invokes `/do` directly after
synthesis.

## Conflict halts

- `--babysit` without URL → halt: `--babysit requires a PR URL. Usage: /define --babysit <pr-url>.`
- `--babysit` + `--goal` → halt: `Cannot combine --babysit and --goal. --babysit synthesizes a PR lifecycle Manifest for /do; --goal drafts a read-only standalone goal. Pick one.`
- `--babysit` + free-form task text in `$ARGUMENTS` → URL wins; text ignored with one-line note.
- `--babysit` + a manifest file path in `$ARGUMENTS` → halt: `Cannot babysit and amend simultaneously. --babysit synthesizes a new manifest from a PR; a manifest path triggers amendment. Pick one.`

## Gotchas

- **One-shot synthesis.** Does not poll or re-synthesize. Manifest written → `/do` takes over. A
  later `babysit-pr` run on the same pull request resumes the Manifest its journal records (if that
  recorded Manifest uses a retired legacy schema, `babysit-pr` halts and requires fresh generation
  rather than silently dropping custom gates; it synthesizes a fresh slim Manifest only when no
  recorded Manifest file still exists), so amendments persist.
- **Externally-closed PR mid-/do.** Detected at runtime by `check-pr`; FAIL with a hint naming the
  terminal state. `/do` treats it as terminal, does not reopen, and autonomous amendment to
  suppress is forbidden. A PR a person merged mid-/do is no blocker either: the merge settles the
  tending, and `/do` ends the run as `do/SKILL.md` → *How a run ends* says for work settled from
  outside, without escalation.
- **PR description rewrites scoped to `/do`.** Babysit reads the description for intent seeding but
  does not modify it. `/do`'s PR Proof and description-sync checks handle updates during execution.
- **No retroactive seeding.** Intent is seeded once at synthesis. If the PR description changes
  substantively, amend the Manifest rather than re-running babysit.
