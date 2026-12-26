# PR_LIFECYCLE Task Guidance

Shipping work through a GitHub pull request (`origin` points at `github.com`, per repo declared in
`Repos:` when multi-repo).

## Standing coverage vs. Manifest overrides

`/do`'s built-in `PR_SHIPPING.md` already owns routine GitHub pull-request work automatically —
hard safety invariants (no force-push, no push to base, trusted writable head only, no secret or
private-surface/home-path exposure, untrusted inbox, stop at mergeable unless authorized),
independent PR Proof (one-minute top, before-and-after, real non-production proof, `--attach` or
`pr-media/<N>` media, bottom "Debt left"/friction/pre-existing fixes/removed tests), and `check-pr`
lifecycle checks. Do **not** stamp boilerplate PR Proof, `check-pr`, or safety-invariant walls into
ordinary Manifests.

Encode PR details in the Manifest **only** when the task or project overrides or customizes that
standing baseline:

- **Plain-language scope or authority overrides** (in `## 1. Intent` or `## 2. Invariants`, never
  `/do`-internal flags):
  - *Skip `check-pr` lifecycle* (for example, a project Taste entry or rule in a repository with no
    CI and a single maintainer). A rule or Taste entry about the lifecycle check — CI, review
    feedback, mergeability — **does not bear on PR Proof**, which stays active unless explicitly
    overridden by name.
  - *No PR / push branch only* (explicit requester choice or hill-climb default).
  - *Authorized merge* (explicit user or caller authorization to merge onto the base branch once
    all pre-merge gates hold, overriding the default mergeable-not-merged boundary).
- **Custom steering:** named required approvers, custom labels, known-flaky CI jobs, or a custom
  approval/proof policy required by the project or assignment (with `Subject:` naming live GitHub
  PR state read fresh on every evaluation, `Judgment gate.`).
- **`--babysit <pr-url>`:** synthesizes a minimal lifecycle Manifest per
  `../references/BABYSIT_MODE.md` carrying `PR:` and `Branch:` in `## 1. Intent`.
