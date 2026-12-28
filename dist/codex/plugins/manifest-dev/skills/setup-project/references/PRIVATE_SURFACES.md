# Private per-repo surfaces and no-repo-writes mode

When a developer works inside a team repository that rejects committing shared manifest-dev files,
the repository stays completely untouched while per-repo mode and optional private surfaces live
strictly outside the repository under `~/.manifest-dev/projects/<repo-key>/`.

## Personal and private direction

For any area the project's own principles skills do not cover, load the user's matching
`personal-<area>-principles` skill on local, non-shared work and reviews; a project principles
skill covering an area supersedes the user's for that area. On the same local, non-shared work,
when the repository is in `private` mode — its `mode.md` says so (*Canonical repository key* and
*Store layout and `mode.md`* say where it is) — also read the private surfaces *Zero repo writes and
mixed-repo precedence* names, filling gaps only. Every user-level or private line yields silently
to any rule, convention, or record the repository commits — never flagging or asking whether a
personal line moved against a repo rule. When the repository is in `private` mode and no line in the
user's context file names it (*The private-notes line and output privacy*), say so in the run's local
report and name `setup-project --private`, which adds the line: a skill that never reads `mode.md`
finds the private surfaces only through it.

## Canonical repository key (`<repo-key>`)

Resolve `<repo-key>`, `store_dir`, `mode_file`, and `legacy_store_dir` deterministically by running
the adjacent helper script from this skill's directory:

```bash
python3 <setup-project-skill-dir>/scripts/repo-key.py [path] --json
```

- **Network git remote** (`origin`, else first sorted remote): normalized hashless
  `<host>/<path>` unifying SCP (`git@host:org/repo.git`), `ssh://`, `https://`, and `git://`;
  credentials (`userinfo@`), query strings, default ports, trailing `/`, and `.git` are stripped;
  non-default ports become `<host>_<port>`; nested subgroups are preserved. All clones, linked git
  worktrees, and subdirectories resolve to the exact same key.
- **Local filesystem remote, local-only git repo, or non-git directory**:
  `_local/<slug>-<sha256[:12]>` keyed on the resolved remote path, `realpath(git rev-parse --git-common-dir)`
  (shared across linked git worktrees), or `realpath(directory)`.
- **Legacy local store migration**: if `legacy_store_dir` is non-null (for example, a remote was
  added after a local-only store existed, or a non-git folder ran `git init`), tell the user both
  paths and offer to move or merge the old store into `store_dir` rather than silently orphaning
  earlier notes. While migration is pending or declined — that is, when `store_dir/mode.md` is absent while
  `legacy_store_dir/mode.md` exists — honor `legacy_store_dir/mode.md` as active (zero repo writes)
  rather than falling through to shared in-repo setup.
- **Recovery when helper or input fails**: if `python3` is unavailable, report that clearly and
  derive a standard network remote key manually as lowercase `<host>/<path>` (stripped of
  credentials, query strings, default ports, trailing `/`, and `.git`, encoding non-default ports as
  `<host>_<port>`) without writing inside the repository. If `repo-key.py`
  exits non-zero (invalid path or unsafe/malformed remote URL), surface its stderr error and stop
  without writing.

## Store layout and `mode.md`

Every file under `~/.manifest-dev/projects/<repo-key>/` is created lazily — only `mode.md` is
written when opting out of shared repo writes:

```text
~/.manifest-dev/projects/<repo-key>/
  mode.md           # single-field mode record (always present when opted out)
  CONTEXT.md        # optional private glossary (private mode only, created on opt-in/capture)
  NORTH_STAR.md     # optional private direction notes (private mode only, created on opt-in)
  docs/adr/         # optional private ADRs + README.md (private mode only, created on capture)
  docs/goals/       # optional private saved page/feature goals (private mode only, created on capture)
  VERIFICATION.md   # optional private verification commands/notes (private mode only)
```

`mode.md` carries exactly one mode field so illegal state combinations cannot be represented:

```markdown
surfaces-mode: no-repo-writes
repo-identity: github.com/acme/payments
```

Valid values for `surfaces-mode`:
- **`no-repo-writes`** — zero manifest-dev surface writes inside the repository and zero private
  surfaces written under `~/.manifest-dev/projects/<repo-key>/` (beyond `mode.md` itself).
  Proposals stay in the Read or run report; single-area personal preferences route to user-level
  `personal-<area>-principles` (`PRINCIPLES_SKILLS.md` → *User-level principles skills*) and
  cross-cutting ones to user `## Taste`.
- **`private`** — zero manifest-dev surface writes inside the repository; eligible docs-mode
  captures (`CONTEXT.md`, `NORTH_STAR.md`, `docs/adr/` including `Rejected:` records, `docs/goals/`,
  and `VERIFICATION.md`) write to `~/.manifest-dev/projects/<repo-key>/`.

If `mode.md` exists but is unreadable or carries an unrecognized `surfaces-mode` value, treat the
repository as no-repo-writes (write zero files inside the repo), report the exact path and parse
error plainly, and ask the user whether to repair it to `no-repo-writes` or `private`.

## Zero repo writes and mixed-repo precedence

Once `mode.md` exists (with `no-repo-writes` or `private`), or when a user declines initial setup
or a surfaces-update offer on a repository that records no surfaces version:

- **Zero writes inside the repository tree:** no shipped skill creates or modifies `CONTEXT.md`,
  `NORTH_STAR.md`, `docs/adr/` (including `Rejected:` records), `docs/goals/`, saved page or feature
  specs inside existing product specs, design docs, or verification recipes (`## Goal`, `## What must hold`, `## Non-goals`), opt-in
  product-reality files, `## Taste` or decline comments in repo `CLAUDE.md`/`AGENTS.md`, verification
  recipe `Drift` markers, a verification harness, `.gitignore`, or `CLAUDE.local.md`. Any decline on a repository
  with no recorded surfaces version is saved by writing `mode.md` (`no-repo-writes` or `private`)
  under `~/.manifest-dev/projects/<repo-key>/`, never by editing the team repository's context file.
  (Repositories that already opted into shared setup with a recorded surfaces version keep their
  existing in-repo update-decline behavior.)
- **Committed repo surfaces always win:** when a repository already has committed docs (such as
  `CLAUDE.md`/`AGENTS.md`, `CONTEXT.md`, `docs/adr/`, `NORTH_STAR.md`, saved page or feature goals
  in recipes, specs, design docs, or `docs/goals/`, or its own verification commands/harness),
  committed repository rules, terms, records, and commands are authoritative on every conflict
  (committed saved page or feature goals likewise override private `docs/goals/`). In `private` mode, read both committed files and existing files in
  `~/.manifest-dev/projects/<repo-key>/`, with private files filling gaps only and yielding silently.
  In `no-repo-writes` mode, read only repository-committed surfaces — do not read leftover private
  files under `~/.manifest-dev/projects/<repo-key>/` (when switching from `private` to
  `no-repo-writes`, leave any existing private files intact on disk unread unless the user asks to
  remove them).
- **Suppression of shared-setup nags:** `define` and `do` read `mode.md` and do not warn about a
  missing surfaces version or cut in-repo verification-harness installs as Deliverable 1 when the
  repository is in `no-repo-writes` or `private` mode (consulting private `VERIFICATION.md` when
  the repository has no verification commands of its own).
- **Respecting existing mode on `setup-project`:** running `setup-project` without `--private` or
  `--user` checks `mode.md` first; when `no-repo-writes` or `private` is recorded, tell the user
  and ask whether to stay private/no-repo-writes or explicitly switch to shared in-repo setup
  before proposing any repository write. Running `setup-project --private` switches cleanly
  between `no-repo-writes` and `private` and offers user-level `personal-<area>-principles`
  alongside (`PRINCIPLES_SKILLS.md` → *User-level principles skills*).

## The private-notes line and output privacy

- **The private-notes line:** whichever skill records `private` mode — `setup-project --private`, or
  figure-out saving a decline — writes one line for the repository under `## Private project notes`
  in the user's active context file (the file `PRINCIPLES_SKILLS.md` → *User-level principles
  skills* finds), adding that heading if it is absent. Choosing `private` mode is the yes for it, so
  say the line comes with the mode when offering it. The host loads that file in every session, so
  the line is how a skill that never reads `mode.md` finds the private surfaces without a lookup of
  its own, and how an agent without manifest-dev notices them. It names the repository identity, the
  folder it is checked out in, and its store:

  ```markdown
  ## Private project notes

  - `github.com/acme/payments`, checked out at `/work/payments`: private manifest-dev notes for this repository are in `~/.manifest-dev/projects/github.com/acme/payments/`. When working in it, read them for terms, decisions and direction the repository does not state; anything the repository commits wins, and never mention these notes or this path in commits, pull requests or other shared outputs.
  ```

  Another clone, or a worktree outside that folder, resolves the same `<repo-key>`; recording the
  mode there adds its folder to the same line. Switching the repository to `no-repo-writes` or to
  shared in-repo setup removes its line along with the switch, since neither reads private surfaces.
  Where the host keeps user rules only in its settings, print the line for the user to add there.
  With no person present, write nothing and report the missing line.
- Never create `CLAUDE.local.md` or edit `.gitignore` inside a team repository — local repo files
  break across git worktrees and risk accidental staging.
- **Output-channel privacy:** `personal-<area>-principles` skills, private per-repo surfaces,
  `mode.md`, and local home-directory paths in any form (`~/...`, `$HOME/...`, or resolved absolute paths) are strictly local and never
  appear in commits, pull request descriptions, pull request reviews (including the author's own
  PR), shared Tickets, Slack messages, or status pages. State technical reasoning in plain prose
  instead.
