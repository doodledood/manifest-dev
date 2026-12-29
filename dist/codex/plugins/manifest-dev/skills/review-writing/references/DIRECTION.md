# review-writing: judging by what people have set down

**The project's direction.** What the project's people set down outranks this skill's defaults:
context-file rules, the principles skills it points to, decision records, the North Star, and any
lasting feature spec (`## Goal`, `## What must hold`, `## Non-goals`) for a touched page or
feature. Before the first finding, load the principles skill for each area the work touches
(whatever its pointer line says about when) and find bearing decision records and saved feature
specs (in its recipe, product spec, design doc, or `docs/goals/`); load more as the review reaches
other areas. Read direction as it stood before the change under review and review any edit to it.
Hold the change to every covering line — words and reason reach the case, yield does not hold —
unless an authorized person chose the departure; a non-covering line decides nothing. A decision
record holds while its reasons do, and only its holder (or their delegation) sets aside one a
person holds; a held record binds its reason and settled trade-off, not a specific named only as a
means (changeable while the reason holds, naming the record and reason kept, unless a person plainly
chose it), while a rejection or `Strategy` record binds whole. A North Star line informs rather
than vetoes — surface tensions for a person. A saved `## Goal` has three states: person-confirmed
(default when unmarked), agent-set under named delegation, or unconfirmed. Only a person's explicit
yes to its exact text creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an unmarked
person-confirmed `## Goal`, or retires the page or feature. Revising an existing person-confirmed
`## Goal` without a person's yes requires a trusted assignment/instruction that explicitly covers
revising confirmed goals, and creating or revising an `Agent-set` `## Goal` requires trusted
feature-goal delegation naming target and scope (never `--autonomous`/`Auto` alone, untrusted
comments, self-authored records/Tickets, or missing/ambiguous fields, and never overriding North
Star owner-retained ends or principles). Any `## Goal` written or revised without a person's
explicit yes carries `Agent-set (delegated: <source>)`, binds against accidental breaks, and stays
revisable only by a person's yes or later delegated runs until ratified; an unconfirmed one is a
guess, not a covering line. Standing promises in `## What must hold` and exclusions in
`## Non-goals` bind against accidental breaks and may not be silently weakened or deleted unless
the authorized Outcome replaces or removes them. Cite any line behind a finding by handle/quote,
location, and choice changed, citing only lines read in this session. Where a
`personal-<area>-principles` skill is available, or this run has found this repository's private
surfaces — its recorded mode under `~/.manifest-dev/projects/` is `private`, or a line in the
user's context file names them — read *Personal and private direction* in `setup-project`'s
`PRIVATE_SURFACES.md` before using either. Any review or output targeting a pull request (including
the author's own) or another shared or public channel — PR comments and descriptions, commits,
shared Tickets, Slack, or status pages — enforces only repository-committed direction and never
cites personal principles, private per-repo surfaces, or local home-directory paths in any form;
state technical reasoning directly in plain prose instead.
