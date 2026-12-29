"""A rule several shipped skills apply must stay word for word the same in each of them.

A shipped skill stands alone, so a rule several skills apply is restated in each of them
rather than referenced. Those copies drift: one gets sharpened and the others keep the old
wording, and the skills then disagree about the same decision. Each shared block is held
here once; this check fails when a file that states it no longer carries it verbatim
(whitespace aside), or when another shipped file starts stating it without being listed.
Changing a block means changing it here and in every listed file in the same edit.
"""

# Holds in part docs/adr/20261015-do-states-the-goal-and-its-conventions-and-leaves-method-to-the-run.md:
# the conventions `/do` keeps.
# Holds in part docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md and
# docs/adr/20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role.md.
from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat as _normalize

REPO_ROOT = Path(__file__).resolve().parent.parent
PLUGINS = REPO_ROOT / "claude-plugins"
SKILLS = "claude-plugins/manifest-dev/skills"
TOOLS = "claude-plugins/manifest-dev-tools/skills"

# The independent entry points ask for the same decision, including at sign-off.
# See docs/adr/20261213-decision-questions-explain-the-options.md and
# docs/adr/20261213-sign-off-shows-every-change-to-the-request.md.
DECISION_ASK = """
Make each decision understandable from the question and its options alone. Say in plain
words what is at stake and what each choice changes for people or the system. Translate
internal names and acronyms into their effects. For trade-offs, compare two concrete outcomes
at a time.
When asking someone to approve a changed request or spec, show in that ask every cut,
move, deferral and reversal against what they requested, with its practical effect.
"""

# What is the person's to say and what is the agent's to settle, stated once for every skill that
# asks, drafts goals, or builds. See
# docs/adr/20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way.md, and for what
# tells one from the other
# docs/adr/20261229-the-agent-works-out-what-a-thing-is-for-and-digs-for-what-would-turn-it-down.md.
OUTCOME_AND_WAY = """
**What they want is theirs, and so is what would make them turn the result down. The rest is yours to
work out and to show,** with the debatable choices named, so a word changes any. Those two together
are the goal, or outcome, of the work. Theirs to say, and kept in whatever you write:
- what they want for its own sake, and for whom;
- what would make them turn finished work down although it does what they asked: what it must never do,
  use up, disturb or risk, who must not end up worse off, how good it must be, and what it must pass
  for where they named a likeness;
- which gives way when two things they are known to want cannot both be had;
- facts that only they hold: where it must hold beyond the cases named (other places, people,
  conditions, ways of using it), what is about to change, what was promised, something real of their
  own that shows it, such as a recording or a photo;
- what needs whose approval, when it counts as done and where it stops, and a yes to spending, to
  taking something away from people and to what cannot be undone;
- what they have weighed and decided, and each choice that they or a rule keep for a person, who
  makes it from drafts or concrete options.

**What lies beneath is yours, what the thing itself is for included.** First know what it serves:
where nothing on record says so, ask what they want from it, and no further once the answer is
something wanted for its own sake, as a North Star line is. From there, work out from the evidence
what the people it serves do today instead and why they would change, what it has to do for them and
at which moments, and what the project gets from it. Say so in three sentences at most, the purpose,
the strongest reason and where it is weakest, while a word from them still changes the work. Their
correction settles it; where the evidence speaks against that, show it once. What else you found
stands in the question it bears on, or waits. Once you know what they want from it, never have them
choose among purposes, in words or as rival drafts.

**Ask what only they can say and what would change their yes.** A question is *too low* when answering
it takes knowing what works, which they do not claim to, or when they would be fine with either
answer, however much it reads like a feeling: a layout, what is on a page, a structure, a model to
copy, whether to show prototypes. Settle those, and ask which way to take only where a person keeps
that choice. It is *too high* when the answer is plain or on record, so read the record first, what
they turned down before included. A fact only they hold is neither. Of a museum's audio guide, *should
it move people or teach them?* is too low, *is it bad if nobody likes it?* too high, and *people love
it and stand in everybody's way; would you still have it?* is one to ask. Before you send a question,
answer it from their seat. Where they would leave it to you, or could not say even with the thing in
front of them, settle it and show it with the rest.

A want needs no defence. A belief beneath it, such as *our customers won't use chat* or *the last deploy
broke it*, is a claim to check, whoever holds it: where the evidence disagrees, show it and what the
line would become. The line stands until they change it, and your guess at one stays a guess until they
confirm it. Faults they found, also worded as changes, are rejections already made: each stays owed and
is fixed at its cause, wherever else that cause sits. Ask what quality several share where nothing
states it, since the next version fails it where nobody has looked.

**Hold every goal you write to these tests.**
- It shows how it serves something wanted for its own sake, a North Star line where the project has one.
- Finished work could be seen to fail it: *a second payment provider is added without touching
  checkout*, not *maintainable*.
- Everything they would love passes, very different work included. A line that turns such work away is a
  way, also when it reads like a feeling or a result: *it should feel like a conversation* turns away a
  plain page where everybody finds the answer at once, and *nobody leaves without the answer* does not.
  A way stays in only where they asked for it or keep it, marked as theirs, and in a saved goal only
  where they keep it.
- Everything they would turn down fails, said as what goes wrong for somebody and not as the slip that
  leads there: *they act on it and it turns out wrong*, not *a source went unread*. A limit they set keeps
  its own words. Where such work still passes, sharpen the goal, and never close the gap with a way.
- One that is saved to outlast the work also stays true when a figure moves, a setting is tuned or a
  guess proves wrong. Those go where they are meant to change, such as the Ticket or a decision record
  that says when to look again. A goal for one piece of work keeps its finish line, figures included.

**A way binds only where they keep it.** The thing they want made, a wish of their own, a limit, an
approval and a choice they keep are no ways; a feature or a method named inside that thing can be one.
One that only you brought in, such as an option in a question, a guess or a detail of a draft, binds
nobody, and picking it from your options makes it theirs only once they know it for a way. One they
plainly asked for gets done until they let it go. Where doing what they ask, as they ask it, already
gives them what should come of it and costs little more than that needs, as with most small requests,
do it and raise nothing. Elsewhere, however clear the goal is, name the ways that much rests on,
together and once, before they bind:
- a feature or a method with no reason given, or one that works against what they want;
- a line that could be a wish or a way;
- one from an earlier goal, plan or spec that this work would bind again, with nothing to show that
  they keep it.

Say what each seems to be for, what it costs, what they would get without it, that fixing it takes
freedom from whoever does the work, and that you would leave it open. Then listen. What they keep is
done, marked as theirs, and never raised again, by this run or a later one. What they let go stops
binding, in the saved text too where this run may change it, and what it was for joins the goal once
they confirm it. Until they answer, and with nobody there, what was required stays required, and your
report names these first. All this holds for whatever you write or hand on, a record or a preference
too.

**Dig for what would make them turn it down.** People leave most of it unsaid, and little of it is on
record. In order:
1. **What they know and have not said.** Picture the finished work, ticking every box and turned down
   all the same, and show why as guesses to correct. Ask about real situations: two things they want
   that pull apart, somebody who gave up and why, where in real use it must hold, and what would make
   it a great success and not merely pass.
2. **What they will know when they see it.** Before much rests on it, offer something rough to react
   to: a draft, a prototype, a sample, a day of using it. Build it on what you worked out the thing is
   for, and name the guesses in it, first those about what they would turn down. One they cannot
   judge in words gets shown: what it warns of, drawn roughly or told as a moment somebody lives
   through, before they say yes to a goal. Start here once what they can say is out, or once, asked,
   they cannot say it. Until then it comes second even when it is all they asked for, since a draft
   of an unsaid goal gets better at the wrong thing. Unless it is a prototype to pick from for a new
   design, show it with one question ahead of any other: what is wrong with it for the people it
   serves. Say back what each reaction, *make it bigger* too, would have them reject from then on;
   where it goes against something they said, settle that first.
3. **What nobody can know yet,** such as whether more people will buy. Call it a bet, and say what in
   real use would show it.

*I don't know* means that you asked for a way, or for something they would know on sight. Settle the
first and say so, show something rough for the second, make a rule of neither, and drop nothing they
asked for.

**What they say yes to fits in one reading:** what they want, what would make them turn it down, which
of that, and of the facts and limits it rests on, is your guess, and why the choices that shape it were
made. Nothing that would change their yes stands only in a longer text, and no choice of yours reads as
theirs until they have corrected it or said yes to that line in its exact words. A guess at what they
would turn down that they still could not judge stands beside what they say yes to, as yours and open,
and goes along with the work: left out, it lets such work pass. A saved goal takes it only once they
confirm it.
"""

# Prototypes built directly for the person to pick from (figure-out, define Manifest mode, design —
# not define --goal, which delegates prototype building to the executing agent).
# Holds docs/adr/20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48.md
# and docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md.
PROTOTYPE_PICK = """
**They pick a new design from prototypes.** Many designs reach one outcome equally well, and which
of those to have is their taste to say. So once the outcome is settled, how something new or
reworked looks and flows, such as a page, an app or a deck, comes to them by default as two or three
prototypes. Take each as far as it can go toward that whole outcome, for the people it serves and
for the project behind it, by a different idea, and show none that another beats on every aim.
Recommend one, say what each gains and gives up, and ask which they want, with no reason owed, and
what in it is still wrong; then go on with that one. What sits inside a prototype, such as where a
button goes, stays yours to settle, never a question. Show none for a part added to or changed
within a design that stands, for a one-off page made to explain something to them, or where they
leave the look to you or have settled it. With nobody there to pick, show none: go on with
the one you would recommend and say so first, unless they or a rule keep the pick.

With nothing open and nothing working against what they want, raise nothing and go on.
"""

# A goal, a Manifest and a figure-out outcome interview all stand in for the person, so figure-out
# and define share one interview rule verbatim (INTERVIEW.md defers to figure-out's OUTCOME.md).
# See docs/adr/20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way.md,
# docs/adr/20261223-the-interview-alone-is-reached-through-figure-out.md, and
# docs/adr/20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out.md.
OUTCOME_INTERVIEW = """
**Interview until the outcome is precise.** It is precise when two agents who read only what you
write would finish work the person finds equally right, however differently each got there. Start the
interview yourself only where something that only they can say is open and could change the work; a long
conversation, an earlier goal or a plan closes only the points it answers. Ask nothing when the
request already says what should come of it, its limits and how done is told, and doing it as asked
gets there at little more cost than that needs, whatever small things it names and whatever routine
edge cases it leaves to the work. Once one point needs a question, ask about every other open one
too, each with your likeliest answer: what they would turn down, which gives way when two things they
want pull apart, what would make it a great success, where in real use it could fail, limits and approvals, a
recording, photo or example of their own to hold the work beside, and the ways to name once. Go in
rounds, since an answer can open a new gap. Once the goal has needed a question and nothing seems open
any more, ask last, with your likeliest answer: with all of this
met, what would still make you say it is not right? Only their answer closes it. When that opens
nothing new, the interview is over. It is over too when they leave the rest to you, or say to go
ahead after your first question: take your recommendations, say so, and drop nothing they asked for.
Leaving one question to you settles only that one.
"""

# An audit that knows a page only by general standards can make it easier to use and worse at its job.
# See docs/adr/20261223-an-audit-settles-the-aim-first-and-holds-its-fixes-to-it.md.
# Narrowed by docs/adr/20261229-audits-infer-purpose-and-ask-about-rejection.md.
AUDIT_AIM = """
Every finding and fix rests on what the scope is for. Read what the project says and take a first
look. Where the purpose is unstated, work it out for the people there and the project. Show your
inference before the audit, with your reason and its weakest point. Never ask the person to
supply or confirm it.

Where you inferred the purpose or a judgment turns on a choice only the person can make, ask
once before starting, only about what they alone can say and the record leaves open. What would
make them turn a change down even if it helped? When two things they want pull apart, which
gives way? Give concrete options in one message, your recommendation first, with what each
changes and room for their own answer. With nothing open or nobody there, go on without asking.
In the brief mark their answers as stated. Keep your purpose, grounds and weakest point marked
as inferred wherever you worked them out.
"""
AUDIT_FIX = """
> - **Hold every fix to what the scope is for.** Something that slows or puzzles people may be doing a
job, such as a fee that makes them turn up. Before you propose to take away, move, shorten or add
anything, find what the thing there does for the aim, in the project's own numbers where it has
them. Where it does a job, say what the fix could cost that aim, and propose what serves both; one
that makes a step easier and costs its aim is no improvement. No aim excuses lost work, a critical
failure or a misleading promise. That a fix will bring more of what the business wants is a bet: say
so, with the number that would show it.
"""

USERS_CALL = """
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
"""

# Three role-scoped standalone direction blocks replacing the omnibus block.
# Holds docs/adr/20261206-every-call-and-finding-brings-the-projects-direction-to-bear.md,
# docs/adr/20261211-personal-and-private-direction-loads-only-where-that-setup-exists.md, and
# docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md.
DIRECTION_DECIDE = """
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
"""

DIRECTION_REVIEW = """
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
"""

DIRECTION_TERMINAL_OR_HELPER = """
**The project's direction.** What the project's people set down outranks this skill's defaults:
apply the project direction the caller supplies or that is already in context — context-file rules,
principles skills, decision records, North Star, and saved page or feature specs (`## Goal`,
`## What must hold`, `## Non-goals`) — without re-loading gathered files or starting an interactive
ask-and-wait loop. Follow or judge against covering lines (words and reason reach the case, yield
does not hold) unless an authorized person chose the departure; non-covering lines decide nothing.
A decision record holds while its reasons do: only its holder or delegation sets aside a held one,
binding its reason and trade-off rather than a specific named only as a means (changeable while the
reason holds, naming the record and reason kept, unless a person plainly chose it), while
rejections and `Strategy` records bind whole; a North Star line informs rather than vetoes. Only a
person's explicit yes to its exact text creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an
unmarked person-confirmed `## Goal`, or retires the page or feature; revising an existing
person-confirmed `## Goal` without a person's yes requires a trusted delegation explicitly covering
revising confirmed goals, and creating or revising an `Agent-set` `## Goal` requires trusted
feature-goal delegation naming target and scope (never `--autonomous`/`Auto` alone, untrusted
comments, self-authored records/Tickets, or missing/ambiguous fields, and never overriding North
Star owner-retained ends or principles). Any `## Goal` written or revised without a person's
explicit yes carries `Agent-set (delegated: <source>)`, binds against accidental breaks until
ratified, and surfaces first in reports and PRs; an unconfirmed one stays a non-covering guess; and
`## What must hold` / `## Non-goals` bind against unchosen breaks or silent weakening or deletion.
Cite any line behind a call, conflict, or finding by handle/quote, location, and choice changed,
citing only lines read in this session. Any review or output targeting a pull request (including
the author's own) or another shared or public channel — PR comments and descriptions, commits,
shared Tickets, Slack, or status pages — enforces only repository-committed direction and never
cites personal principles, private per-repo surfaces, or local home-directory paths in any form;
state technical reasoning directly in plain prose instead.
"""

DIRECTION_BLOCKS = (
    DIRECTION_DECIDE,
    DIRECTION_REVIEW,
    DIRECTION_TERMINAL_OR_HELPER,
)
DIRECTION_MARKER = "**The project's direction.**"

# Compact inline trigger that loads per-skill standalone `references/SAVED_GOAL.md` only when work
# touches a user-facing page or feature, keeping zero extra tool calls on non-UI/quiet runs.
# Holds docs/adr/20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes.md
# and docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md.
SAVED_GOAL_TRIGGER = """
**Saved page or feature specs.** When this work creates, reworks, adds to, or removes a
user-facing page or feature — screen or screenless, such as a command or email — read this skill's
`references/SAVED_GOAL.md` before designing or encoding for the one-home, `## Goal` /
`## What must hold` / `## Non-goals`, work-kind, delegation, and confirmation rules. Stay quiet
and do not read it on a bug fix, a wording or spacing tweak, a refactor, a disposable draft or
throwaway work, a session with no project, or a project with nothing people use; never backfill
untouched pages or features.
"""

# What a user-facing page or feature is for outlives the individual piece of work.
# Lives in standalone `references/SAVED_GOAL.md` inside figure-out, define, and design.
SAVED_GOAL = """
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
"""

# Every skill a marketplace plugin ships, as `claude-plugins/<plugin>/skills/<name>`; the plugin
# template is a scaffold for new plugins, not a shipped plugin.
SHIPPED_SKILLS = frozenset(
    path.parent.relative_to(REPO_ROOT).as_posix()
    for path in PLUGINS.glob("*/skills/*/SKILL.md")
    if path.parts[-4] != "PLUGIN_TEMPLATE"
)

# Role-scoped direction block assignments. Every non-exempt shipped skill belongs to exactly one.
DIRECTION_DECIDE_SKILLS = frozenset(
    {
        f"{SKILLS}/figure-out",
        f"{SKILLS}/define",
        f"{SKILLS}/design",
        f"{SKILLS}/do",
        f"{SKILLS}/next-ticket",
        f"{SKILLS}/orchestrate",
        f"{SKILLS}/run-ticket",
        f"{SKILLS}/ticket-up",
        f"{TOOLS}/prompt-engineering",
    }
)
DIRECTION_REVIEW_SKILLS = frozenset(
    {
        f"{SKILLS}/review-code",
        f"{SKILLS}/review-design",
        f"{SKILLS}/review-writing",
        f"{TOOLS}/review-prompt",
        f"{TOOLS}/review-pr",
        f"{TOOLS}/walk-pr",
    }
)
DIRECTION_TERMINAL_OR_HELPER_SKILLS = frozenset(
    {
        f"{SKILLS}/done",
        f"{SKILLS}/escalate",
        f"{TOOLS}/babysit-pr",
        f"{TOOLS}/review-pr-holistic",
        f"{TOOLS}/review-pr-judgment",
        f"{TOOLS}/review-pr-thread-verify",
    }
)
DIRECTION_ROLES: dict[str, tuple[str, frozenset[str]]] = {
    "direction-decide": (DIRECTION_DECIDE, DIRECTION_DECIDE_SKILLS),
    "direction-review": (DIRECTION_REVIEW, DIRECTION_REVIEW_SKILLS),
    "direction-terminal-or-helper": (
        DIRECTION_TERMINAL_OR_HELPER,
        DIRECTION_TERMINAL_OR_HELPER_SKILLS,
    ),
}
# A skill keeps its block in SKILL.md, or in a reference of its own that SKILL.md loads unless the
# block is in context already. The words are the same in every skill, so a session that runs several
# of them, as `auto` does, reads the block once, and each skill still works installed alone.
# Holds docs/adr/20261228-do-done-and-escalate-are-outcome-contracts-and-direction-is-read-once.md.
DIRECTION_IN_REFERENCE = frozenset(
    f"{SKILLS}/{name}"
    for name in (
        "figure-out",
        "define",
        "design",
        "do",
        "done",
        "escalate",
        "next-ticket",
        "orchestrate",
        "review-design",
        "review-writing",
        "run-ticket",
        "ticket-up",
    )
) | frozenset(
    f"{TOOLS}/{name}"
    for name in (
        "babysit-pr",
        "prompt-engineering",
        "review-pr-holistic",
        "review-pr-thread-verify",
        "review-prompt",
    )
)


def _direction_file(skill: str) -> str:
    in_reference = skill in DIRECTION_IN_REFERENCE
    return f"{skill}/references/DIRECTION.md" if in_reference else f"{skill}/SKILL.md"


ALL_DIRECTION_FILES = frozenset(
    _direction_file(skill) for _, skills in DIRECTION_ROLES.values() for skill in skills
)

# Every shipped skill that makes a call on the work or reports findings about it carries one of the
# role-scoped direction blocks above. Each other skill is listed here with why it needs none, so a
# new skill cannot ship without carrying one or being listed here with a reason.
NO_DIRECTION_BLOCK: dict[str, str] = {
    f"{SKILLS}/auto": "a wrapper: every call is made by figure-out, define or do, which carry it",
    f"{SKILLS}/create-principles-skill": "a wrapper: figure-out makes every call",
    f"{SKILLS}/figure-out-team": "a wrapper: figure-out makes every call",
    f"{SKILLS}/audit-state-machines": "its findings are figure-out's read",
    f"{TOOLS}/audit-ux": "its findings are figure-out's read",
    f"{TOOLS}/audit-customer-anxiety": "its findings are figure-out's read",
    f"{TOOLS}/audit-customer-friction": "its findings are figure-out's read",
    f"{TOOLS}/hillclimb": "a wrapper: figure-out, define and do make every call",
    f"{SKILLS}/setup-project": "it installs and audits the surfaces the block reads",
    f"{SKILLS}/check-pr": "it reports lifecycle state — CI, threads, whether the description "
    "matches the diff, mergeability — and holds the work to no standard a project sets; "
    "babysit-pr and review-pr, which carry the block, do",
    f"{SKILLS}/manifest-dev-help": "it explains manifest-dev and judges no work",
    f"{SKILLS}/poll-slack": "it relays new messages and judges nothing",
    f"{TOOLS}/eli5": "it explains a topic and judges no work",
    f"{TOOLS}/teach-me": "it teaches a topic and judges no work",
    f"{TOOLS}/handoff": "it carries context across a boundary and judges nothing",
}

# The audits of what customers meet. `audit-state-machines` looks for states a program reaches by
# mistake, so no aim of a page decides its findings.
CUSTOMER_AUDITS = frozenset(
    f"{TOOLS}/{name}/SKILL.md"
    for name in ("audit-ux", "audit-customer-friction", "audit-customer-anxiety")
)

# Each block: its text, a phrase that identifies it, and the files that state it.
BLOCKS: dict[str, tuple[str, str, frozenset[str]]] = {
    "decision-ask": (
        DECISION_ASK,
        "Make each decision understandable",
        frozenset({f"{SKILLS}/figure-out/SKILL.md", f"{SKILLS}/define/SKILL.md"}),
    ),
    "outcome-and-way": (
        OUTCOME_AND_WAY,
        "**What they want is theirs, and so is what would make them turn the result down.",
        frozenset(
            {
                f"{SKILLS}/figure-out/references/OUTCOME.md",
                f"{SKILLS}/define/references/OUTCOME.md",
                f"{SKILLS}/design/references/OUTCOME.md",
            }
        ),
    ),
    "prototype-pick": (
        PROTOTYPE_PICK,
        "**They pick a new design from prototypes.**",
        frozenset(
            {
                f"{SKILLS}/figure-out/references/OUTCOME.md",
                f"{SKILLS}/define/references/PROTOTYPES.md",
                f"{SKILLS}/design/references/PROTOTYPES.md",
            }
        ),
    ),
    "saved-goal-trigger": (
        SAVED_GOAL_TRIGGER,
        "**Saved page or feature specs.**",
        frozenset(
            {
                f"{SKILLS}/figure-out/references/OUTCOME.md",
                f"{SKILLS}/define/references/MANIFEST.md",
            }
        ),
    ),
    "saved-goal": (
        SAVED_GOAL,
        "**What a page or feature is for outlives the work.**",
        frozenset(
            {
                f"{SKILLS}/figure-out/references/SAVED_GOAL.md",
                f"{SKILLS}/define/references/SAVED_GOAL.md",
                f"{SKILLS}/design/references/SAVED_GOAL.md",
            }
        ),
    ),
    "audit-aim": (AUDIT_AIM, "rests on what the scope is for", CUSTOMER_AUDITS),
    "audit-fix": (
        AUDIT_FIX,
        "**Hold every fix to what the scope is for.**",
        CUSTOMER_AUDITS,
    ),
    "outcome-interview": (
        OUTCOME_INTERVIEW,
        "**Interview until the outcome is precise.**",
        frozenset(
            {
                f"{SKILLS}/define/references/OUTCOME.md",
                f"{SKILLS}/figure-out/references/OUTCOME.md",
            }
        ),
    ),
    "users-call": (
        USERS_CALL,
        "**The user's call.**",
        frozenset(
            {
                f"{SKILLS}/figure-out/references/DIRECTION.md",
                f"{SKILLS}/do/references/DIRECTION.md",
                f"{SKILLS}/done/references/DIRECTION.md",
                f"{SKILLS}/escalate/references/DIRECTION.md",
                f"{SKILLS}/define/references/DIRECTION.md",
                f"{SKILLS}/run-ticket/references/DIRECTION.md",
            }
        ),
    ),
    "direction-decide": (
        DIRECTION_DECIDE,
        "Before the first call, load the principles skill",
        frozenset(_direction_file(skill) for skill in DIRECTION_DECIDE_SKILLS),
    ),
    "direction-review": (
        DIRECTION_REVIEW,
        "Before the first finding, load the principles skill",
        frozenset(_direction_file(skill) for skill in DIRECTION_REVIEW_SKILLS),
    ),
    "direction-terminal-or-helper": (
        DIRECTION_TERMINAL_OR_HELPER,
        "apply the project direction the caller supplies",
        frozenset(
            _direction_file(skill) for skill in DIRECTION_TERMINAL_OR_HELPER_SKILLS
        ),
    ),
}


def _shipped() -> dict[str, str]:
    return {
        path.relative_to(REPO_ROOT).as_posix(): _normalize(path.read_text("utf-8"))
        for path in sorted(PLUGINS.rglob("*.md"))
    }


# Holds the decision in docs/adr/20261012-taste-is-checked-per-call-and-captured-from-explained-reversals.md.
# Holds the decision in docs/adr/20261012-unattended-runs-flag-the-users-calls-by-disagreement-not-confidence.md.
# Holds the decision in docs/adr/20261206-every-call-and-finding-brings-the-projects-direction-to-bear.md.
# Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
# Holds in part docs/adr/20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos.md.
# Holds in part docs/adr/20261211-personal-and-private-direction-loads-only-where-that-setup-exists.md.
# Holds docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md.
@pytest.mark.parametrize("name", sorted(BLOCKS))
def test_block_is_verbatim_in_each_file(name: str) -> None:
    text, _, files = BLOCKS[name]
    shipped = _shipped()
    missing = sorted(f for f in files if _normalize(text) not in shipped[f])
    assert not missing, f"{name} differs or is missing in: {missing}"


@pytest.mark.parametrize("name", sorted(BLOCKS))
def test_block_lives_only_in_declared_files(name: str) -> None:
    _, marker, files = BLOCKS[name]
    stating = {path for path, body in _shipped().items() if marker in body}
    assert stating == files


def test_direction_marker_lives_only_in_role_scoped_carriers() -> None:
    stating = {path for path, body in _shipped().items() if DIRECTION_MARKER in body}
    assert stating == ALL_DIRECTION_FILES


# Holds the decision in docs/adr/20261206-every-call-and-finding-brings-the-projects-direction-to-bear.md
# and docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md.
def test_every_skill_carries_the_direction_or_says_why_not() -> None:
    gone = sorted(NO_DIRECTION_BLOCK.keys() - SHIPPED_SKILLS)
    assert not gone, f"NO_DIRECTION_BLOCK lists skills that no longer ship: {gone}"

    # Role sets must be pairwise disjoint and contain only real shipped skills.
    seen: set[str] = set()
    for role, (_, skills) in DIRECTION_ROLES.items():
        unknown = sorted(skills - SHIPPED_SKILLS)
        assert not unknown, f"{role} lists skills that no longer ship: {unknown}"
        overlap = sorted(seen & skills)
        assert not overlap, f"{role} overlaps another direction role: {overlap}"
        seen |= skills

    shipped = _shipped()
    carrying: set[str] = set()
    for skill in SHIPPED_SKILLS:
        body = shipped[_direction_file(skill)]
        matched = [
            role
            for role, (block, _) in DIRECTION_ROLES.items()
            if _normalize(block) in body
        ]
        assert (
            len(matched) <= 1
        ), f"{skill} carries multiple direction blocks: {matched}"
        if matched:
            carrying.add(skill)

    unaccounted = sorted(SHIPPED_SKILLS - carrying - NO_DIRECTION_BLOCK.keys())
    assert not unaccounted, (
        "these skills neither carry their role-scoped *The project's direction* block word for word "
        f"nor are listed in NO_DIRECTION_BLOCK with why they need none: {unaccounted}"
    )
    unnamed = [
        skill
        for skill in sorted(DIRECTION_IN_REFERENCE)
        if "`references/DIRECTION.md`" not in shipped[f"{skill}/SKILL.md"]
    ]
    assert (
        not unnamed
    ), f"SKILL.md never says when its direction reference loads: {unnamed}"
    both = sorted(carrying & NO_DIRECTION_BLOCK.keys())
    assert (
        not both
    ), f"these skills carry a direction block yet NO_DIRECTION_BLOCK exempts them: {both}"


# The user's-call block defers to *The project's direction*, so every file carrying it carries
# one of the role-scoped direction blocks too.
def test_the_users_call_rides_with_the_direction() -> None:
    assert BLOCKS["users-call"][2] <= ALL_DIRECTION_FILES
