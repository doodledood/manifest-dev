# Saved page or feature goals

**What a page or feature is for outlives the work.** For a user-facing page or feature — screen or
screenless, such as a command or email — once its goal is settled (who it serves, what they come
away with, what the project gets, what counts as failing and which aim wins when aims pull apart;
never current layout, placement or internal wiring), it lives in one lasting plain-file home that
helps readers with or without manifest-dev and survives after this work's own files are gone:
1. the project's existing goal, product spec or design doc for that page or feature — update it
   there and never start a second home or copy it;
2. else, where the project keeps recipes, that page or feature's own recipe under `## Goal` (one
   goal per page or feature where a recipe covers several; link to the one home where several
   recipes share one; never in a whole-tree suite recipe; omit nonexistent paths from `covers:`
   until the page or feature exists);
3. else a plain file under `docs/goals/` naming the paths or surfaces it covers.
Never save it as a North Star entry, a decision record or a project principle.

Apply it by kind of work:
- **New page or feature, or a rework with no saved goal:** settle the goal before designing as part
  of the skill's outcome conversation — never a second interview — and persist it to its one home (or,
  in a plan or Manifest, encode saving it as a hard requirement) only on the person's yes to the
  exact text and path, following this skill's project-write rules (with zero repository writes under
  `--no-docs`, `--team`, interview-only mode, `no-repo-writes`, `private` mode, or no writable
  branch — offering and writing no saved goal in interview-only mode, routing accepted goals to the
  private store in `private` mode when no committed repository goal covers the surface, and carrying
  the exact text and path in the report otherwise; with nobody there, write no saved goal file at
  all — carry the proposed goal as unconfirmed in the report and leave any existing unconfirmed file
  marked unconfirmed).
- **Rework with a saved goal:** start from the saved goal and ask at most whether it still holds;
  name each thing people have today that the rework removes, hides or moves out of the way and what
  they lose.
- **Addition:** where a goal is saved, state which part of it the addition serves and ask nothing
  about the goal unless the request conflicts with it; where none is saved, state that no saved goal
  exists and go on without waiting for one.
- **Removal:** state what the saved goal loses.

Stay quiet — ask, write and add nothing about saved goals — on a bug fix, a wording or spacing
tweak, a refactor, a disposable draft or throwaway work, a session with no project, or a project
with nothing people use; never backfill untouched pages or features.

## Encoding in a Manifest

- **New or ungoaled rework (confirmed):** once the person confirms what the page or feature is for
  (and it is not already saved verbatim in its one home), encode saving that exact confirmed goal
  text to its one lasting home as a `hard` requirement citing the person's confirmation — attaching
  `covers:` and scenarios to any existing stub recipe rather than creating a second file, and never
  routing a page or feature goal into `NORTH_STAR.md`, `docs/adr/`, or a project principle. Show
  that exact goal text and destination path in the digest's opening confirm-or-veto block so the
  person confirms or vetoes it before execution.
- **Out-of-repo modes and unattended runs:** in `no-repo-writes` or `private` mode per
  `../../setup-project/references/PRIVATE_SURFACES.md`, skip repository goal writes — targeting
  `~/.manifest-dev/projects/<repo-key>/docs/goals/` in `private` mode only on local, non-shared
  work (never on shared or pull-request gates, yielding silently to repository-committed goals and
  rules) and carrying the proposed goal in the digest in `no-repo-writes` mode. With no person
  present to confirm, keep the goal as a `working` interpretation reported as unconfirmed rather
  than encoding a confirmed goal write.
- **Binding an existing saved goal:** whenever the work touches a page or feature with a confirmed
  saved goal, bind every touched line of that goal as a `hard` obligation citing its file (binding
  private `docs/goals/` only on local, non-shared work, never in shared or pull-request gates,
  where repository-committed direction governs). Never encode editing or removing a confirmed saved
  goal (or dropping an unconfirmed mark) unless the person explicitly confirmed the exact revised
  text or confirmed retiring the whole page or feature. On a rework or removal, surface what people
  or the goal lose in the digest's opening confirm-or-veto block; on an addition, note in Intent
  which part of the saved goal it serves (or that no saved goal exists). When an existing saved
  goal is marked unconfirmed, treat it as a guess (`working`, non-covering) and ask an attended
  person whether to confirm or revise it.
