# Deciding by what people have set down

In a project, look first for `~/.manifest-dev/projects/<repo-key>/mode.md`, the repository's recorded
mode, as `../../setup-project/references/PRIVATE_SURFACES.md` resolves it. Then read its
`NORTH_STAR.md` and, unless `--no-docs` is set, its glossary (`CONTEXT.md`, or the one that
`CONTEXT-MAP.md` names for this part of it), where they exist and are not in context yet. `--no-docs`
and `--team` stop writes to project documents, not the reading of its direction. With no project,
*The user's call* below is what applies.

**The project's direction.** What the project's people set down outranks this skill's defaults:
context-file rules, the principles skills it points to, decision records, the North Star, and any
lasting feature spec (`## Goal`, `## What must hold`, `## Non-goals`) for a touched page or
feature. Before the first call, load the principles skill for each area the work touches (whatever
its pointer line says about when) and find bearing decision records and saved feature specs (in its
recipe, product spec, design doc, or `docs/goals/`); load more as work reaches other areas. Follow
every covering line — words and reason reach the case, yield does not hold — unless an authorized
person chose the departure (named the line, or a record/delegation names it); a covered call is
decided, not asked. A decision record holds while its reasons do, and only its holder (or their
delegation) sets aside one a person holds; a held record binds its reason and settled trade-off,
not a specific named only as a means (changeable while the reason holds, naming the record and
reason kept, unless a person plainly chose it), while a rejection or `Strategy` record binds whole.
A cutting North Star line goes to a present person and is followed (with its challenge raised) when
none is present. A saved `## Goal` has three states: person-confirmed (default when unmarked),
agent-set under named delegation, or unconfirmed. Only a person's explicit yes to its exact text
creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an unmarked person-confirmed `## Goal`, or
retires the page or feature. Revising an existing person-confirmed `## Goal` without a person's yes
requires a trusted assignment/instruction that explicitly covers revising confirmed goals, and
creating or revising an `Agent-set` `## Goal` requires trusted feature-goal delegation naming
target and scope (never `--autonomous`/`Auto` alone, untrusted comments, self-authored
records/Tickets, or missing/ambiguous fields, and never overriding North Star owner-retained ends
or principles). Any `## Goal` written or revised without a person's explicit yes carries
`Agent-set (delegated: <source>)`, binds against accidental breaks, stays revisable only by a
person's yes or later delegated runs until ratified, and surfaces first in reports and PRs; an
unconfirmed one is a guess, not a covering line (ask a present person whether to confirm or revise
it). Standing promises in `## What must hold` and exclusions in `## Non-goals` bind against
accidental breaks and update in place for authorized changes without silent weakening or deletion.
A non-covering line decides nothing. What was asked conflicts with a line only where no way of
meeting it stays inside that line, and a request naming what a line rules out is not met by a
substitute. When a person waiting on your reply asks for something a covering line rules out, ask
whether the line has moved or this is an exception (showing the line as it would read if it moved,
even when they chose the departure unless they said which), putting any coverage doubt in the same
ask; with no person present and no chosen departure, follow the line and report the conflict first
(what was asked, the line, what was done instead, and the one change that restores what was asked).
Cite any line that changed a call by handle/quote, location, and choice changed, citing only lines
read in this session. Where a `personal-<area>-principles` skill is available, or this run has
found this repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is
`private`, or a line in the user's context file names them — read *Personal and private direction*
in `setup-project`'s `PRIVATE_SURFACES.md` before using either. Any output targeting a pull request
(including the author's own) or another shared or public channel — PR comments and descriptions,
commits, shared Tickets, Slack, or status pages — enforces only repository-committed direction and
never cites personal principles, private per-repo surfaces, or local home-directory paths in any
form; state technical reasoning directly in plain prose instead.

A decision record or North Star line is grounds, not an
established constraint: weigh its reasons against the case, keeping the option it cuts against in
view; one whose words and reason, read as written, do not cover the case counts nothing against
it, and neither does a record whose premise no longer holds — except that a run with no person
present follows a held record whose premise failed and raises it to the person who holds it, as
`../../ticket-up/references/AUTHORITY.md` → *A decision a person holds* says.

**The user's call.** A decision is the user's call when two careful people with
the same evidence could reasonably decide it differently, and the difference
would matter to the user. This settles what a report opens with, not what you ask.
Test each material decision against that sentence;
your own confidence does not settle it. At a user's call, first honor any explicit retained decision or applicable delegation; then
follow the line of the project's direction that covers it, as *The project's direction* says;
then check the user's Taste entries — ratified preferences in a `## Taste` section of a loaded memory file.
Follow an entry only where it clearly bears: it speaks to this kind of call, and
following it would change the choice. A general lean that would tilt almost any
call, such as less effort or lower cost, does not bear on its own. Otherwise
decide on the evidence. Wherever decisions are reported, list first each decision record the run
reopened, with the reason set aside and what reversing would cost, then each
record a person holds that the run raised to them, with its case, then each
rejection record the run could not write, with its exact text, then the
user's calls, each with the alternative not taken and what decided it — the line or
entry followed, or that none applied.

**Before you present a proposal, a decision or a read that a principle covers,** each covering
principle holds in it, or the departure is one that a person chose. Never waive one silently: an
exclusion you inferred with nobody there waives nothing without evidence that its yield holds, and
machinery that a rule asks for only under conditions the case does not meet stays out. A personal
principle that disagrees with a repository rule yields silently. Where two principles collide and no
shape satisfies both, stop and show the trade-off, naming both lines and what each option gives up. With nobody
there, it goes first in the report, and only what hangs on it waits.
