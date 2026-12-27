# Multi-Repo Manifest Workflow

Canonical reference for tasks whose changeset spans multiple repositories.

A shared canonical Manifest is the default: one Manifest captures shared intent, every Deliverable
tagged with its repo, and shared invariants. Splitting per repo is a legitimate user choice when
work is loosely coupled — that case is just N independent single-repo Manifests with no special
rules. The Manifest is **internal** (a working contract for user and agent); PR descriptions do not
reproduce it: each describes its own change and shows that change working under `/do`'s built-in PR
shipping rules. It lives at the durable manifests home `/define` chose at synthesis (emitted in the
`Manifest complete:` line) with no primary repo owning it; if the file is ever lost, re-run
`/define` against the same task and in-flight PRs continue under the new path. Multi-repo
amendments use the single shared Manifest — last-writer-wins on concurrent edits; recovery is the
writer noticing missing content and re-triggering. No file locking.

## Schema Additions

Multi-repo Manifests add two optional fields to `## 1. Intent` and a `**Repo:**` tag on each
Deliverable. Single-repo Manifests omit them. `/do`'s standing ledger natively reads `Repos:`,
reaches every repo by its absolute path from whichever directory the run starts in, and hands those
paths to evaluators — emit no `Process Guidance` entry for traversal.

**Intent** adds:

- **Repos:** name → absolute-path map listing every repo in scope. Names are short identifiers used
  by Deliverables; paths are absolute filesystem locations.

  ```markdown
  - **Repos:**
      - backend: /home/user/projects/api
      - frontend: /home/user/projects/web
  ```

- **Branch:** single string naming the branch every repo uses; per-repo branch names are not
  supported.

  ```markdown
  - **Branch:** feature/sso-integration
  ```

**Each Deliverable** that belongs to a specific repo carries a `**Repo:**` tag matching one of the
`Repos:` names:

```markdown
### Deliverable 1: SSO endpoint
**Repo:** `backend`
```

Worked example:

```markdown
- **Repos:**
    - backend: /home/user/projects/api
    - frontend: /home/user/projects/web
- **Branch:** feature/sso-integration

### Deliverable 1: SSO endpoint
**Repo:** `backend`

*What it is, and how it is exercised end-to-end:* the SSO entry point, exercised by posting a real
SAML assertion to a running backend and following the session it hands back.

#### AC-1.1 — POST /auth/sso accepts a SAML assertion

Authority: hard — the integration request requires SAML sign-in with a session cookie.

Valid SAML sign-in returns HTTP 200 with a valid session cookie accepted by subsequent backend
requests.

Check: Post a test SAML assertion to the backend repo's running service
(`curl -X POST http://localhost:8080/auth/sso -d @/tmp/saml-test.xml`).

Deterministic gate.
```

## Cross-repo gates and PR shipping

Cross-repo verification often depends on prerequisites the user controls ("all PRs deployed to
staging"). Such a criterion stays an AC, as `MANIFEST.md` → *Verdicts* says of every criterion that
waits on outside action, naming the prerequisite in its claim or `Check:` so an evaluation that
cannot reach it reports the wait and what is pending.

When a multi-repo Manifest ships through GitHub pull requests, `/do`'s built-in PR shipping applies
independently per shipped repo in `Repos:` (state any per-repo override — such as skipping
`check-pr` on a repo with no CI, or authorizing merge — in plain language in `Intent` or
`## 2. Invariants`). `--babysit <pr-url>` is single-PR by construction; for multi-repo lifecycle
tending, declare `Repos:` in a Manifest and state the per-repo PR targets.
