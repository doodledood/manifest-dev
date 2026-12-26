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

## Standalone design sessions

In a standalone project session with a person present — never when another workflow calls this
skill, and never on a bug fix, refactor, disposable draft, one-off explainer, narrow spacing or
wording tweak, session with no project, or project with nothing people use — once a new or ungoaled
reworked page or feature's goal is settled, check this
repository's out-of-repo mode under `~/.manifest-dev/projects/` per `setup-project`'s
`PRIVATE_SURFACES.md` (and whether a writable branch exists) before offering any repository write.
Offer to write that exact goal text to its one lasting home (never a North Star, decision record or
project principle) on their yes to both the text and destination, offering the private store's
`~/.manifest-dev/projects/<repo-key>/docs/goals/` path in `private` mode when no committed
repository goal covers the surface, and carrying the exact text and path in the report under
`no-repo-writes` or without a writable branch. Write nothing unattended or without their yes.
