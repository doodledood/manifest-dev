# Babysit Mode

Synthesizes a lifecycle manifest from an existing PR so /do can tend it to mergeable. Entry path for "I have a PR open and want autonomous tending without authoring a manifest from scratch." User can amend later to add custom ACs beyond the lifecycle baseline. Babysit takes one URL; multi-repo changesets use fresh /define with `Repos:` declared.

Babysit is manifest-aware but manifest-optional. A user-authored manifest is the strongest grounding source when supplied to the caller; otherwise this mode synthesizes enough manifest structure from PR state for /do to execute safely.

## PR URL parsing

Canonical form: `https://github.com/<owner>/<repo>/pull/<N>`. Also accepted: `gh:owner/repo/N`, `owner/repo#N`. Reject non-`github.com` hosts with: `Cannot babysit: URL <url> is not a github PR URL. Babysit currently supports github.com only.` Extract owner, repo, pull number — they drive the AC's verifier invocation.

## Pre-flight (read-only — no side effects)

Halt on failure with an actionable error:

1. **PR readable.** Read the PR through whatever GitHub access the session has. Not found / not visible / auth errors / no working GitHub access → halt naming the URL, the failure mode and what was tried.
2. **PR not already terminal.** Closed/merged at synthesis → halt: `Cannot babysit: PR #<N> is already <state>. Babysit is for active PRs; closed/merged PRs need no further tending.`
3. **Fork convention.** When `headRepository` differs from `baseRepository` (cross-repo PR from a fork), babysit targets the **upstream** repo where the PR lives — the `baseRepository`'s owner/repo, not the fork. The verifier invocation uses that canonical URL. Log fork detection. *Consequence:* a code-fix the verifier suggests targets the PR's head branch, which lives on the fork — /do may not have push access. The verifier's hint flags this as unrecoverable from within /do (caller should escalate to a human), deferring to the contributor.
4. **Repo identity confirmation.** When `cwd` is a git checkout AND `origin` differs from the PR's base repo → note it (no halt): *"Babysit target (`<pr-owner/repo>`) differs from cwd `origin` (`<cwd-owner/repo>`). Continuing — babysit doesn't require a local checkout."*

## PR grounding

Ground the synthesized manifest in the strongest available evidence:

1. PR-linked or confidently discovered manifest.
2. PR title and description.
3. Commit messages and current diff.
4. PR comments and review threads.

Do not fuzzy-pick a repository manifest when confidence is low; synthesize from PR state instead. Comments are signals, not authority — they inform the lifecycle run but do not override stronger intent sources by recency.

## Intent seeding

After pre-flight succeeds, read PR title and body:

- **Outcome:** this pull request is ready for maintainer review and merge, with its intended change intact; stop before merging. Assess the live PR state and the work the tending run changes, without claiming to revalidate inherited feature work beyond the commissioned scope.
- **Problem:** the pain the PR describes — what was broken or missing before it. Fall back to the linked issue, then to the PR's own framing, recording thinness as a Known Assumption. `MANIFEST.md`'s stop-on-no-pain does not apply here: the PR already exists, so synthesis records the motivation the evidence supports rather than halting.
- **Appetite:** bounded by the PR as it stands — lifecycle work drives this diff to mergeable.
- **Out of bounds:** feature work beyond what the pull request already sets out to do. Phrase it that way rather than as "no scope beyond the existing diff" — the ceiling invariant reads Out of bounds from the Manifest, and that phrasing would read the tending run's own CI fixes, review responses, and description syncs as excess.

Context the PR body carries in a "context" / "background" / "why" section belongs in the Problem, which is where the rest of the manifest is written against — there is no separate field for it.

If the PR description is stale or too thin to resolve substantive code decisions, encode that as a Known Assumption and let /do lower autonomy for ambiguous code changes while still tending mechanical lifecycle gates.

## AC templating

Give each claim its actual Authority and a separate Evidence method under the schema. The no-merge and safety limits remain hard. The agent-selected lifecycle assessment is working unless the assignment or project requires that exact check.

Two ACs, both templated from `tasks/PR_LIFECYCLE.md` Quality Gates with PR URL + branch filled into each body: the lifecycle AC, whose Evidence activates the `check-pr` skill, and the proof AC, which holds that the pull request shows the change working. Drawing the ACs from that section does not scope the safety routing to it — an item in the same file's `## Defaults` whose violation would be unsafe or irreversible still becomes a Global Invariant per `MANIFEST.md` → *Task files*, since autonomous synthesis skips probing, not the binding layer. The ceiling invariant (`MANIFEST.md` → *The ceiling invariant*) is emitted here on the same reasoning, with its subject the work this tending run adds — the pull request's existing diff is inherited, taken as given. So the babysit ceiling knowingly ranges over lifecycle work only: it does not judge the feature work the pull request already carried, and does not try to. That is the deliberate limit of a lifecycle-only manifest, not a gap to close by naming an arbitrary PR's prior work. The `check-pr` skill owns canonical lifecycle gate logic at runtime. /define populates the gate bodies with baseline content (PR URL + branch); custom steering (named approvers, known-flaky CI, custom labels) is NOT probed during babysit — autonomous synthesis stays fast. User adds steering later via amendment.

## Output

Write the manifest where `MANIFEST.md` writes every Manifest, with the same fallback, so the lifecycle manifest survives OS temp cleanup while a PR is tended over days. Print the `Manifest complete:` line from `MANIFEST.md` → *Finishing*'s handoff block — the line carries the actual path you wrote to. A calling workflow, such as `/babysit-pr`, invokes `/do` directly after synthesis.

## Conflict halts

- `--babysit` without URL → halt: `--babysit requires a PR URL. Usage: /define --babysit <pr-url>.`
- `--babysit` + `--goal` → halt: `Cannot combine --babysit and --goal. --babysit synthesizes a PR lifecycle Manifest for /do; --goal drafts a read-only standalone goal. Pick one.`
- `--babysit` + free-form task text in `$ARGUMENTS` → URL wins; text ignored with one-line note.
- `--babysit` + a manifest file path in `$ARGUMENTS` → halt: `Cannot babysit and amend simultaneously. --babysit synthesizes a new manifest from a PR; a manifest path triggers amendment. Pick one.`

## Gotchas

- **One-shot synthesis.** Does not poll or re-synthesize. Manifest written → /do takes over. A later babysit-pr run on the same pull request resumes the Manifest its journal records, so amendments persist; synthesis happens only when none is recorded.
- **Externally-closed PR mid-/do.** Detected at runtime by the selected evaluator activating the `check-pr` skill; FAIL with a hint naming the terminal state. /do treats as terminal; does not reopen; autonomous amendment to suppress is forbidden. A PR a person merged mid-/do is no blocker either: the merge settles the tending, and /do ends the run as `do/SKILL.md` → *How a run ends* says for work settled from outside, without escalation.
- **PR description rewrites scoped to /do.** Babysit reads description for intent seeding but does not modify. /do's later sync hint handles description updates if the gate fires.
- **No retroactive seeding.** Intent seeded once at synthesis. If PR description changes substantively, user invokes amendment to re-sync intent — not by re-running babysit.
