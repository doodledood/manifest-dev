"""A disposable draft is never verified, and is shown in minutes.

Holds the decisions in
docs/adr/20261031-figure-out-drafts-are-unverified-and-shown-in-minutes.md and
docs/adr/20261031-autonomous-figure-out-shows-a-draft-to-an-owner-it-can-reach.md, and
docs/adr/20261031-do-takes-a-reaction-to-a-draft-as-direction-not-a-lock.md for /do and the
Taste paths. That the prototype a person picks is the direction is from
docs/adr/20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48.md.

A draft exists so the user can judge what they cannot put into words. The rule that kept it
cheap once lived in the design skill and was lost when that mode was retired; a draft was then
pulled into review rounds and planted-break checks that took hours. Each assertion below pins one
line that keeps a draft out of a check, or keeps a reaction to a draft from becoming a permanent
rule, so dropping it fails here before it ships.
"""

from __future__ import annotations

from pathlib import Path

from tests.prose import flat, section
from tests.prose import flat_file as _flat

SKILLS = (
    Path(__file__).resolve().parent.parent
    / "claude-plugins"
    / "manifest-dev"
    / "skills"
)
OUTCOME = SKILLS / "figure-out" / "references" / "OUTCOME.md"
READ = SKILLS / "figure-out" / "references" / "READ.md"
AUTONOMOUS = SKILLS / "figure-out" / "references" / "autonomous.md"
DRAFT = SKILLS / "figure-out" / "references" / "DRAFT.md"
DEFINE = SKILLS / "define" / "references" / "MANIFEST.md"
TASTE = SKILLS / "figure-out" / "references" / "TASTE.md"
DO = SKILLS / "do" / "SKILL.md"
DO_DRAFT = SKILLS / "do" / "references" / "DISPOSABLE_DRAFT.md"
DO_TASTE = SKILLS / "do" / "references" / "TASTE_ON_REVERSAL.md"
HARVEST = SKILLS / "do" / "references" / "HARVEST.md"


def _drafts() -> str:
    """The draft rules, which figure-out keeps with everything else about making something."""
    return flat(section(OUTCOME.read_text(encoding="utf-8"), "Drafts"))


def test_the_draft_rules_state_their_purpose_and_that_nothing_checks_it() -> None:
    draft = _drafts()
    assert "a way for the user to judge what they cannot put into words" in draft
    assert (
        "draws out criteria they cannot state and agrees a general direction" in draft
    )
    assert "rough, not sloppy — and never perfect it" in draft
    assert "A draft is never verified, tested, reviewed or gated" in draft
    assert "no harness or recipe run, no scratch break" in draft
    assert (
        "no review skill, and no design measuring or checking tool run on it" in draft
    )
    # The terms these words replace were never defined where a reader meets them.
    assert "design instrument" not in draft
    assert "design-check round" not in draft
    assert "The user's reaction is its only check." in draft


def test_the_draft_rules_bound_the_time_and_says_what_to_cut() -> None:
    draft = _drafts()
    assert "within about 15 minutes of agent working time" in draft
    assert "keep each iteration to minutes" in draft
    assert "cut it down to the question being judged rather than show it late" in draft
    assert "one standalone throwaway file with fake data" in draft
    assert "the draft is done" in draft
    assert "changes again only when the user asks" in draft
    # The draft rules send a run to the draft mechanics before the first draft.
    assert "Before making the first draft, read `references/DRAFT.md`" in draft
    # A settled variant is the direction, so no line may read as refining it after.
    mechanics = _flat(DRAFT)
    assert "the one they pick is the direction, so drop the rest" in mechanics
    assert "continue with one" not in mechanics


def test_the_design_step_runs_no_review_loop_on_a_draft() -> None:
    draft = _flat(DRAFT)
    assert (
        "that it is a draft no review loop runs on — no review skill, none of the design "
        "skill's optional measuring instruments, no second pass" in draft
    )
    assert "no review skill, no instrument, no second pass" not in draft


def test_a_check_met_by_the_work_is_repaired_and_a_draft_has_none() -> None:
    read = flat(READ.read_text(encoding="utf-8"))
    assert "repaired as part of the work" in read
    assert "draft" not in read, "a draft carries none of what the read must hold"


def test_autonomous_mode_shows_a_draft_to_an_owner_it_can_reach() -> None:
    text = _flat(AUTONOMOUS)
    assert (
        "a channel that can show the owner an artifact and return their reaction"
        in text
    )
    assert (
        "accept the offer: produce the draft under `references/OUTCOME.md` → *Drafts*"
        in text
    )
    assert "keep working independent branches while it is out" in text
    assert (
        "Only where no reaction can reach the owner does the draft offer take the second branch"
        in text
    )
    assert "The draft offer always takes the second branch" not in text


def test_define_loads_no_task_file_for_a_draft() -> None:
    text = _flat(DEFINE)
    assert (
        "A disposable draft made only to get a person's reaction loads no task file — no "
        "Quality Gate and no Default — because that reaction is its check." in text
    )
    assert "Its Deliverable owes only the handoff" in text
    assert "No gate grades its contents, behavior or finish" in text
    assert "Hard limits on making and sharing it still bind" in text
    assert "nothing reviews, tests or checks the draft's quality" in text.lower()
    assert "keep the draft's Deliverable outside their gates" in text


def test_do_keeps_the_draft_throwaway_and_makes_the_decision_durable() -> None:
    text = _flat(DO)
    assert "a disposable draft, a throwaway rendering" in text
    assert (
        "made only so a person can react to what they cannot yet put into words" in text
    )
    # The making rules load only on a run that makes a draft or works on what its choice decides,
    # and that run reads them before it starts, so a relaunched run waiting on a reaction holds the
    # dependent work too.
    assert (
        "before making one, or doing work that depends on the choice one poses" in text
    )
    assert "For a disposable draft, verify the handoff alone" in text
    assert "Keep all limits on making and sharing it" in text
    making = _flat(DO_DRAFT)
    assert "Their reaction is its only check." in making
    assert "outside the project's files and what you asked the person" in making
    assert "in minutes, without a polish pass" in making
    assert (
        "What the run makes durable is the decision and the criteria their reaction draws out, "
        "never the draft." in making
    )
    # The draft exists to pose a choice; an unattended run does not guess it.
    assert (
        "The choice it poses waits for that person's reaction, and work that depends on the "
        "choice is blocked on that reaction until it arrives." in making
    )


def test_do_reads_the_draft_rule_when_a_reaction_arrives() -> None:
    text = _flat(DO)
    assert "receives a correction or a reaction to a disposable draft" in text
    assert "A reaction to a disposable draft is not a correction" in _flat(
        DO.parent / "references/HARVEST.md"
    )
    # The Taste rule loads only when a steer reverses a call with a reason; the trigger stays in
    # SKILL.md, where a run reads it before the load it gates. It covers a call an earlier run on
    # the same Manifest made, which a relaunched run continues, and loads when the message arrives,
    # while the person's exact words are still in context to quote.
    assert (
        "a steering message reverses a call this run or an earlier run on this Manifest made and "
        "states why" in text
    )
    assert "draft a Taste entry in three parts" not in text
    taste = _flat(DO_TASTE)
    assert "draft a Taste entry in three parts" in taste
    assert '"this case only" is a no' in taste
    assert "Write nothing: only the user's explicit yes to that text writes it" in taste
    # Taste on reversal points to the rule in DISPOSABLE_DRAFT.md rather than restating it,
    # and does not refuse what the rule routes there.
    assert (
        "A reaction to a disposable draft drafts an entry exactly when "
        "`DISPOSABLE_DRAFT.md` → *A reaction to a draft* says, whether or not it reverses an "
        "earlier call." in taste
    )
    # HARVEST.md stays lean on routine runs and points to DISPOSABLE_DRAFT.md for draft reactions.
    harvest = _flat(HARVEST)
    assert "`DISPOSABLE_DRAFT.md` → *A reaction to a draft*" in harvest


def test_disposable_draft_takes_a_reaction_to_a_draft_as_direction_and_captures_it() -> (
    None
):
    rule = flat(section(DO_DRAFT.read_text(encoding="utf-8"), "A reaction to a draft"))
    assert "A reaction to it is not a correction" in rule
    # The routes out of DISPOSABLE_DRAFT.md name the references that load, not SKILL.md sections.
    assert "take it through `HARVEST.md` → *The harvest*" in rule
    assert "the way `TASTE_ON_REVERSAL.md` describes — read it then" in rule
    assert (
        "By default the reaction steers the direction the draft was made to settle, and the "
        "design behind it, and installs no lock and drafts no Taste entry." in rule
    )
    assert "Capture every reaction, whatever else it does." in rule
    assert "They never go back into the draft" in rule
    assert "Lock only what the reaction shows reaches past the draft" in rule
    assert "**A requirement or constraint on the real work**" in rule
    assert (
        "**A personal lean the person states as reaching beyond this artifact, with a reason**"
        in rule
    )
    assert "whether or not it reverses a call this run made" in rule
    # A requirement surfaced before the real work exists still reaches the run that builds it.
    assert "naming the lock it owes, so the run that builds it installs it" in rule
    assert "A lean with no stated reason is captured only." in rule
    assert (
        "When it is unclear whether a reaction reaches past the draft, capture it and do not "
        "lock it or draft a Taste entry" in rule
    )


def test_disposable_draft_gives_an_example_of_each_case() -> None:
    rule = flat(section(DO_DRAFT.read_text(encoding="utf-8"), "A reaction to a draft"))
    assert '"Go with B, but less dense." Direction only' in rule
    assert "A requirement on the real work" in rule
    assert "A personal lean with a reason, reaching past this draft" in rule


def test_figure_out_and_define_do_not_take_a_draft_reaction_as_taste() -> None:
    assert (
        "A reaction to a disposable draft is about that draft's direction, and is not taste "
        "unless the user states it as reaching beyond that artifact." in _flat(TASTE)
    )
    assert (
        "is about that draft's direction, not such a reversal, unless the user states it as "
        "reaching beyond that artifact." in _flat(DEFINE)
    )


# Holds in part docs/adr/20261225-existing-surface-prototypes-include-today-and-toggleable-subtle-change-markers.md.
def test_existing_surface_prototypes_include_today_and_subtle_change_toggle() -> None:
    design = _flat(SKILLS / "design" / "references" / "PROTOTYPES.md")
    draft = _flat(DRAFT)
    for text, label in (
        (design, "design/references/PROTOTYPES.md"),
        (draft, "DRAFT.md"),
    ):
        assert (
            "clearly labelled as `Today`" in text and "same switcher" in text
        ), f"{label} must label today's version as Today in the comparison switcher"
        assert (
            "matched content and state" in text
        ), f"{label} must compare Today and proposals on matched content and state"
        assert (
            "skip it on a brand-new surface" in text
            and "when today's version is not in reach (say so rather than inventing it)"
            in text
        ), f"{label} must skip Today on brand-new surfaces and when today's version is unavailable"
        assert (
            "subtle or local enough to miss at a glance" in text
        ), f"{label} must scope change markers to subtle or local diffs"
        assert (
            "on/off toggle" in text
            and "marks each changed spot" in text
            and "brief note of what changed" in text
        ), f"{label} must include an on/off toggle marking changed spots linked to brief change notes"
        assert (
            "skip it on a whole-layout redesign where everything moved" in text
        ), f"{label} must skip subtle-change markers on whole-layout redesigns"
    assert (
        "off at first so the clean surface can be judged before any marks" in design
    ), "design/references/PROTOTYPES.md must keep subtle-change markers off by default"
    assert (
        "off by default so the clean surface is judged first" in draft
    ), "DRAFT.md must keep subtle-change markers off by default"
