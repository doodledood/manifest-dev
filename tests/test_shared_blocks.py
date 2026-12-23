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
from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat as _normalize

REPO_ROOT = Path(__file__).resolve().parent.parent
PLUGINS = REPO_ROOT / "claude-plugins"
SKILLS = "claude-plugins/manifest-dev/skills"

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

# A goal, a Manifest and an interview's play-back all stand in for the person, so all three ask for
# the same outcome.
# See docs/adr/20261222-write-goal-and-define-interview-until-the-outcome-is-precise.md and
# docs/adr/20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds.md and
# docs/adr/20261223-people-steer-with-their-aims-and-the-agent-owns-how-it-looks-and-flows.md and
# docs/adr/20261223-the-interview-alone-is-reached-through-figure-out.md.
OUTCOME_INTERVIEW = """
**Interview until the outcome is precise.** The outcome is what you must get exactly right, and the
person steers it: what should come of the work, which aim wins, their limits, what they would
reject, what needs their yes, and the facts only they hold. How to reach it, how it looks and flows,
which good example to learn from and how to test it belong to the agent that does the work: it may
find better ways than anyone here has thought of, and a method written down as a requirement locks
it into today's ideas. Spend the questions on the outcome, and words on it before method or testing.
Bring up a method or a test of your own only where the outcome depends on that very one, or a wrong
choice could not be undone.

People bring a rough picture of a result and a few ways to reach it, and hold the rest without
saying so. The outcome is precise when two agents who read only what you write would finish work the
person finds equally right. That takes an answer, from the sources or the person, to each of these
that could change the work:
- who it is for, and in what situation;
- what that person should do, feel or come away with when it works, at each moment that matters, and
  their own part in it;
- how good it must be: what people would do, feel or notice, and what it must pass for where they
  named a likeness;
- where that has to hold beyond the cases they named: other places, people, conditions and ways of
  using it;
- whether the person already has something real to hold it beside, such as a recording, a photo or an
  example they know;
- the order in which the aims win when they pull apart, and what may be given up for them;
- what would make the requester reject work that meets every stated line, including anything it must
  never show or do;
- what the work must not use up, disturb or risk while it runs.

A word such as *amazing*, *cinematic* or *easy* answers none of these until the person has said what
people would do, feel or come away with. A likeness, such as *like the real thing*, says what it
must pass for and can still leave open which real example they would hold it beside; where that
could change the work, ask whether they have one. With none, the example is yours or the agent's to
pick, never theirs to find.

Never have the person choose or describe a look, a layout, a flow, a style, an example to copy, or
the means by which the result reaches an aim, such as which feature gets people there or what a step
asks of them, even as a choice between finished results, and however much people would differ over
it. Settle it from their aims or leave it to the agent, and say whose choice it is, so that one word
from them changes it. A means that costs money, changes what people pay, takes away something they
have or cannot be undone is still the person's to decide. Where they would reject the finished work
over such a choice, ask about the aim beneath it, as a real situation: which of two good things
gives way, or, picturing somebody who gave up on it, what went wrong. Where only their taste can
settle it, offer a rough draft and ask what feels off in it: people judge what they see more surely
than a question about it. The choice is a person's when they ask to make it or a project rule gives
it to them; that person then gets drafts or concrete options. A look the person named stays until
they release it, and is no reason to ask how the rest should look.

Faults someone found in finished work, also when worded as changes to make, reopen its outcome
unless the text it was built from already rules them out. Look for the quality they have in common
and ask about it, and keep each named fault as well: a list of fixes alone leaves the quality
unsaid, and the next version fails it somewhere the person has not looked. A fault whose right
behavior is plain, and that shares nothing still unsaid with the others, is work to do and needs no
question.

Start the interview yourself wherever one of the points that could change the work is open. Nobody
has to ask for it, and neither a long conversation nor an earlier goal or plan shows that they are
closed. List what you
would otherwise assume, try to break each assumption against the sources, and ask about the ones
whose failure would change the work. People seldom volunteer most of the points, so once the outcome
itself needs a question, also ask outright about each other one that could change the work and that
the sources leave open, with your likeliest example. Ask nothing the sources already answer, and
leave to the agent any detail it could settle either way without the requester objecting.

Go in rounds. After each reply, take the points again with what it added: an answer can open a new
gap or pull against an earlier one. Once the outcome itself has needed a question and no point seems
open, ask one last thing outright, with your likeliest answer, unless the person has already told
you: with all of this met, what would still make them say it is not right? Only they know, so
working it out for yourself does not close it. When the answer to it opens nothing new, the
interview is over. Leaving one question to you settles that question alone. Leaving all the rest to
you, or telling you to go ahead, also ends it: take your recommendations, say so, and stop asking.
That releases nothing the person asked for. A go-ahead given before your first question does not end
the interview, unless it says to ask nothing.

A requested feature, design, method or testing routine is itself a gap when much of the work rests
on it or goes into it, it could be done as asked and still miss the result, and nothing shows
whether the person wants that thing or what it gives; having asked for it, or having it in an
earlier goal, does not answer that. Ask which; one question can cover several, each answered
separately. Kept, it is required and needs no reason; write that it is wanted for itself, so that no
later run asks again. A choice a source records as weighed and decided, and every limit, exclusion,
approval, safeguard, condition of being done and stopping point, is never offered for release; ask
about one only when it is unclear or conflicts with another. """

USERS_CALL = """
**The user's call.** A decision is the user's call when two careful people with
the same evidence could reasonably decide it differently, and the difference
would matter to the user. Test each material decision against that sentence;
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

DIRECTION = """
**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records and its North Star. Before the first call or finding, load the principles skill for
each area the work touches, whatever its pointer line says about when, and find the decision records
that bear on the work; load more as the work reaches other areas. At each call or finding, find the
line that covers it — its words and reason reach the case, and its yield does not hold — and follow
it, or hold the work under review to it, unless a person with authority over it chose the departure:
named the line or set it aside, or a record or delegation names it. A call a covering line settles
is decided, not asked. A decision record holds while its reasons do, and only its holder, or a
delegation from them, sets aside one a person holds.
A held record binds its reason and the trade-off it settled, not a specific it names only as one way
to meet them: a run may change that specific while the reason holds, naming the record and the
reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A
North Star line that would cut an option goes
to a person where one is present and is followed, its challenge raised, where none is. A line that
does not cover the case decides nothing. Outside a review, when a person waiting on your reply asks
for what a covering line rules out, or for something where no way of meeting it stays inside one,
ask them first whether the line has moved or this is an exception, showing the line as it would read
if it moved, unless they already said which; put any doubt about whether the line reaches the case
into that same question. With no such person and no departure chosen, follow the line and report the
conflict first: what was asked, the line, what was done instead, and the one change that restores
what was asked. A review reads the direction as it stood before the change under review, and reviews
any edit the change makes to it. Wherever calls or findings are reported, one that rests on a line
names its handle or quote, where it lives, and the specific choice it changed, citing only lines
read in this session. Where a `personal-<area>-principles` skill is available, or this run has
found this repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is
`private`, or a line in the user's context file names them — read *Personal and private direction*
in `setup-project`'s `PRIVATE_SURFACES.md` before using either. Any review or output
targeting a pull request (including the author's own) or another shared or public channel — PR
comments and descriptions, commits, shared Tickets, Slack, or status pages — enforces only
repository-committed direction and never cites personal principles, private per-repo surfaces, or
local home-directory paths in any form; state technical reasoning directly in plain prose instead.
"""

TOOLS = "claude-plugins/manifest-dev-tools/skills"
DIRECTION_MARKER = "**The project's direction.**"

# Every skill a marketplace plugin ships, as `claude-plugins/<plugin>/skills/<name>`; the plugin
# template is a scaffold for new plugins, not a shipped plugin.
SHIPPED_SKILLS = frozenset(
    path.parent.relative_to(REPO_ROOT).as_posix()
    for path in PLUGINS.glob("*/skills/*/SKILL.md")
    if path.parts[-4] != "PLUGIN_TEMPLATE"
)

# Every shipped skill that makes a call on the work or reports findings about it carries the
# direction block. Each other skill is listed here with why it needs none, so a new skill cannot
# ship without carrying it or being listed here with a reason.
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
    f"{TOOLS}/write-goal": "it restates a source as a goal and judges nothing",
}

# Each block: its text, a phrase that identifies it, and the files that state it.
BLOCKS: dict[str, tuple[str, str, frozenset[str]]] = {
    "decision-ask": (
        DECISION_ASK,
        "Make each decision understandable",
        frozenset({f"{SKILLS}/figure-out/SKILL.md", f"{SKILLS}/define/SKILL.md"}),
    ),
    "outcome-interview": (
        OUTCOME_INTERVIEW,
        "**Interview until the outcome is precise.**",
        frozenset(
            {
                f"{SKILLS}/define/SKILL.md",
                f"{SKILLS}/figure-out/references/INTERVIEW.md",
                f"{TOOLS}/write-goal/SKILL.md",
            }
        ),
    ),
    "users-call": (
        USERS_CALL,
        "**The user's call.**",
        frozenset(
            {
                f"{SKILLS}/figure-out/SKILL.md",
                f"{SKILLS}/define/SKILL.md",
                f"{SKILLS}/do/SKILL.md",
                f"{SKILLS}/done/SKILL.md",
                f"{SKILLS}/escalate/SKILL.md",
                f"{SKILLS}/run-ticket/SKILL.md",
            }
        ),
    ),
    "direction": (
        DIRECTION,
        DIRECTION_MARKER,
        frozenset(
            f"{skill}/SKILL.md" for skill in SHIPPED_SKILLS - NO_DIRECTION_BLOCK.keys()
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
@pytest.mark.parametrize("name", sorted(BLOCKS))
def test_block_is_verbatim_in_each_file(name: str) -> None:
    text, _, files = BLOCKS[name]
    shipped = _shipped()
    missing = sorted(f for f in files if _normalize(text) not in shipped[f])
    assert not missing, f"{name} differs or is missing in: {missing}"


# Holds the decision in docs/adr/20261012-taste-is-checked-per-call-and-captured-from-explained-reversals.md.
# Holds the decision in docs/adr/20261012-unattended-runs-flag-the-users-calls-by-disagreement-not-confidence.md.
# Holds the decision in docs/adr/20261206-every-call-and-finding-brings-the-projects-direction-to-bear.md.
# Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
@pytest.mark.parametrize("name", sorted(BLOCKS))
def test_block_lives_only_in_declared_files(name: str) -> None:
    _, marker, files = BLOCKS[name]
    stating = {path for path, body in _shipped().items() if marker in body}
    assert stating == files


# Holds the decision in docs/adr/20261206-every-call-and-finding-brings-the-projects-direction-to-bear.md.
# Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
def test_every_skill_carries_the_direction_or_says_why_not() -> None:
    gone = sorted(NO_DIRECTION_BLOCK.keys() - SHIPPED_SKILLS)
    assert not gone, f"NO_DIRECTION_BLOCK lists skills that no longer ship: {gone}"
    shipped = _shipped()
    carrying = {
        skill
        for skill in SHIPPED_SKILLS
        if _normalize(DIRECTION) in shipped[f"{skill}/SKILL.md"]
    }
    unaccounted = sorted(SHIPPED_SKILLS - carrying - NO_DIRECTION_BLOCK.keys())
    assert not unaccounted, (
        "these skills neither carry *The project's direction* word for word nor are listed in "
        f"NO_DIRECTION_BLOCK with why they need none: {unaccounted}"
    )
    both = sorted(carrying & NO_DIRECTION_BLOCK.keys())
    assert (
        not both
    ), f"these skills carry the block yet NO_DIRECTION_BLOCK exempts them: {both}"


# The user's-call block defers to *The project's direction*, so every file carrying it carries
# the direction block too.
def test_the_users_call_rides_with_the_direction() -> None:
    assert BLOCKS["users-call"][2] <= BLOCKS["direction"][2]
