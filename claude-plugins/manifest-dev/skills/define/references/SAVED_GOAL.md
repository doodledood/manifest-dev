# Saved page or feature goals

**What a page or feature is for outlives the work.** For a user-facing page or feature — screen or
screenless, such as a command or email — its lasting plain-language feature spec lives in one
plain-file home that helps readers with or without manifest-dev and survives after this work's own
files are gone:
- **`## Goal`** — what the people it serves and the project want from it, what would make the person
  turn it down, and what gives way when two of these pull apart, in any words that pass all the tests
  in `OUTCOME.md` → *Hold every goal you write to these tests*. Never a way, such as current layout,
  placement or internal wiring, unless they keep it as theirs.
- **`## What must hold`** *(optional, concise)* — concrete standing user-observable promises
  tracing to authorized outcomes (never internal wiring, layout coordinates, unit-test mirrors, or
  agent-invented working bars).
- **`## Non-goals`** *(optional, concise)* — explicit standing exclusions that keep later changes
  from drifting into out-of-bounds behavior.
In a verification recipe, these sit above `## How a user reaches it` (entry points only) and
`## Scenarios`.

Keep that spec in one lasting home, in order:
1. the project's existing goal, product spec or design doc for that page or feature — update it
   there and never start a second home or copy it;
2. else, where the project keeps recipes, that page or feature's own recipe under `## Goal` (and
   optional `## What must hold` / `## Non-goals`; one spec per page or feature where a recipe
   covers several; link to the one home where several recipes share one; never in a whole-tree
   suite recipe; omit nonexistent paths from `covers:` until the page or feature exists);
3. else a plain file under `docs/goals/` naming the paths or surfaces it covers.
Never save it as a North Star entry, a decision record or a project principle.

**Split governance and 3-state `## Goal` authority (deny unless positively verified).**
- **`## Goal`** has three states:
  1. **person-confirmed** (default when unmarked): created, revised, or ratified (including
     dropping an `Unconfirmed` or `Agent-set (delegated: ...)` mark) only on the person's explicit
     yes to the exact text and path (or their yes to retiring the whole page or feature);
  2. **agent-set under named delegation** (marked `Agent-set (delegated: <source>)`): written or
     revised without a person present only when a trusted assignment or repository/user scoped
     instruction explicitly delegates feature-goal setting for the named target and scope — never
     from `--autonomous` or `Auto` alone, unverified external comments, self-authored records or
     Tickets, or missing or ambiguous fields, and never overriding North Star owner-retained ends
     or principles. Narrow feature-goal delegation covers creating a new `## Goal`, replacing an
     `Unconfirmed` guess, or revising an agent-set `## Goal` on evidence; it denies editing an
     existing person-confirmed `## Goal` unless that trusted delegation explicitly covers revising
     confirmed goals. Every `## Goal` created or revised without a person's explicit yes —
     including a delegated revision of a person-confirmed `## Goal` or replacing an `Unconfirmed`
     guess — must carry `Agent-set (delegated: <source>)` (never written unmarked to look
     person-confirmed), binds against accidental breaks until a person ratifies or revises it, and
     is surfaced first in reports and pull requests;
  3. **Unconfirmed** (marked `Unconfirmed`): a non-covering guess. Without a person's yes or
     trusted feature-goal delegation, write no saved `## Goal` file at all — carry the proposed
     goal as unconfirmed in the report and leave any existing unconfirmed file untouched.
- **`## What must hold` and `## Non-goals`** update in place with any authorized feature change
  (visible in the PR diff), never silently weakening or deleting a standing promise unless the
  authorized Outcome explicitly replaces or removes it.

Apply it by kind of work:
- **New page or feature, or a rework with no saved goal:** work out what it is for and agree its goal
  with the person before designing, as part of the skill's outcome conversation — never a second
  interview — and persist `## Goal`
  (plus any authorized `## What must hold` / `## Non-goals`) to its one home (or, in a plan or
  Manifest, encode saving it as a hard requirement) only on the person's yes to the exact text and
  path (or, for `## Goal`, under trusted feature-goal delegation as above, marked with its named
  delegation), following this skill's project-write rules (with zero repository writes under
  `--no-docs`, `--team`, interview-only mode, `no-repo-writes`, `private` mode, or no writable
  branch — offering and writing no saved goal in interview-only mode, routing accepted goals to the
  private store in `private` mode when no committed repository spec covers the surface and never
  editing committed repository files in `private` mode even with a person's yes or delegation, and
  carrying the exact text and path in the report otherwise; with nobody there and no trusted
  feature-goal delegation, write no saved goal file at all — carry the proposed goal as unconfirmed
  in the report and leave any existing unconfirmed file marked unconfirmed).
- **Rework with a saved goal, a hill-climb included:** start from the saved spec (`## Goal`,
  `## What must hold`, `## Non-goals`) and ask only what `## Goal` leaves open, whether it still holds,
  or about a conflict with it; update `## What must hold` /
  `## Non-goals` in place for authorized changes without silently weakening surviving promises;
  name each thing people have today that the rework removes, hides or moves out of the way and what
  they lose.
- **Addition:** where a spec is saved, state which part of it the addition serves, update
  `## What must hold` / `## Non-goals` in place for authorized additions, and ask nothing about
  `## Goal` unless the request conflicts with it; where none is saved, state that no saved goal
  exists and go on without waiting for one.
- **Removal:** state what the saved spec (`## Goal` and `## What must hold`) loses.

Stay quiet — ask, write and add nothing about saved feature specs — on a bug fix, a wording or
spacing tweak, a refactor, a disposable draft or throwaway work, a session with no project, or a
project with nothing people use; never backfill untouched pages or features.

## Encoding in a Manifest

- **New or ungoaled rework (confirmed or delegated):** once the person confirms what the page or
  feature is for (or under a trusted assignment or repository/user scoped instruction that
  explicitly delegates feature-goal setting for the named target and scope — never `--autonomous`
  or `Auto` alone, unverified comments, self-authored records/Tickets, or missing/ambiguous fields)
  and it is not already saved verbatim in its one home, encode saving that exact `## Goal` text
  (marking agent-set goals `Agent-set (delegated: <source>)`) plus any authorized `## What must
  hold` standing promises and `## Non-goals` exclusions to its one lasting home as a `hard`
  requirement citing the person's confirmation or named delegation — attaching `covers:` and
  scenarios to any existing stub recipe rather than creating a second file, and never routing a
  page or feature spec into `NORTH_STAR.md`, `docs/adr/`, or a project principle. Show that exact
  spec text and destination path in the digest's opening confirm-or-veto block (surfacing any
  agent-set `## Goal` first). Where the person is there and has not yet said yes to the text, the requirement is `hard` too: it says that the text is written
  only on that yes, and the digest asks for it.
- **Out-of-repo modes and unattended runs:** in `no-repo-writes` or `private` mode per
  `../../setup-project/references/PRIVATE_SURFACES.md`, skip repository feature-spec writes —
  targeting `~/.manifest-dev/projects/<repo-key>/docs/goals/` in `private` mode only on local,
  non-shared work when no committed repository spec covers the surface (never on shared or
  pull-request gates, yielding silently to repository-committed specs and rules, and never editing
  committed repository files in `private` mode) and carrying the proposed spec in the digest in
  `no-repo-writes` mode. With no person present to confirm and no trusted feature-goal delegation,
  keep the goal as a `working` interpretation reported as unconfirmed rather than encoding a
  confirmed goal write.
- **Binding an existing saved feature spec:** whenever the work touches a page or feature with a
  saved feature spec (`## Goal`, `## What must hold`, `## Non-goals`), bind every touched line of a
  person-confirmed or delegated `## Goal` and surviving `## What must hold` / `## Non-goals` as a
  `hard` obligation citing its file (binding private `docs/goals/` only on local, non-shared work,
  never in shared or pull-request gates, where repository-committed direction governs). Never
  encode editing or removing a person-confirmed `## Goal` unless the person explicitly confirmed
  the exact revised text (or retiring the whole page or feature) or a trusted delegation explicitly
  covers revising confirmed goals (marking any delegated creation or revision
  `Agent-set (delegated: <source>)` rather than leaving it unmarked); never encode dropping an
  `Unconfirmed` or `Agent-set (delegated: ...)` mark into unmarked person-confirmed without the
  person's explicit yes to the exact text; never encode editing or deleting an `Agent-set`
  `## Goal` without a person's yes or trusted feature-goal delegation for that target. Encode
  in-place updates to
  `## What must hold` and `## Non-goals` for authorized feature changes without silently weakening
  or deleting standing promises unless the authorized Outcome explicitly replaces or removes them.
  On a rework or removal, surface what people or the spec lose in the digest's opening
  confirm-or-veto block; on an addition, note in Intent which part of the saved spec it serves (or
  that no saved goal exists). When an existing `## Goal` is marked unconfirmed, treat it as a guess
  (`working`, non-covering) and ask an attended person whether to confirm or revise it.
