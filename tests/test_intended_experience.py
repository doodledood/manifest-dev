"""Surfaces are judged against the experience they are meant to give, first.

Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.

The UX audit and the design review each write down the intended experience — per journey, what the
person came for, what the product wants from them and how the moment should feel — with every line
marked stated or inferred, rebuild a line nothing states from the product's own promises and what the project does state, and
judge against it before general standards, with the floors holding whatever it says. The starter
design line and figure-out's UI probe carry the same yardstick into the work that builds a surface,
and define's UI gate names it as what the review judges first. Each clause below is one of those
rules; losing one lets a run judge a surface against a generic ideal, or against the surface's own
behavior, again.
"""

from __future__ import annotations

from pathlib import Path

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parents[1]
AUDIT_UX = ROOT / "claude-plugins/manifest-dev-tools/skills/audit-ux/SKILL.md"
SKILLS = ROOT / "claude-plugins/manifest-dev/skills"
REVIEW_DESIGN = SKILLS / "review-design/SKILL.md"


def _in_order(text: str, *clauses: str) -> None:
    positions = [text.index(clause) for clause in clauses]
    assert positions == sorted(positions), clauses


# Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.
def test_the_audit_writes_the_intended_experience_and_judges_against_it_first() -> None:
    text = flat_file(AUDIT_UX)
    for clause in (
        "**Write down the intended experience before judging.**",
        "the first time, the everyday task, something gone wrong, coming back",
        "from outside through a link someone shared or a search",
        "what the product wants from them at each step",
        "how each moment should feel, as strongly as it wants, quiet to spectacular",
        "Mark each line stated or inferred, naming its source, and rebuild a line the project leaves"
        " unstated, as `review-design`'s step 2 says",
        "with each surface under audit as the artifact there: one page's promise can set another"
        " page's intent, never its own.",
        "(inferred from the pricing page's 'no surprises')\" is complete.",
        "mark its purpose fit unverified",
        "judge every finding and cause against it first and against general standards second",
        "with `review-design`'s floors and its rule for an inferred line that disagrees with a"
        " stated one holding across the audit",
        "as the person on that journey, arriving the way the note says they arrive",
        "passing the intended experience, each line with its stated or inferred mark, as the"
        " yardstick it judges against first",
        "say what it breaks in the intended experience",
        "which part of the intended experience it restores",
        "A finding, cause or core change that rests only on inferred lines says so.",
        "Hand it too the lines of the intended experience each finding and cause rests on, with"
        " their marks, so an inferred line stays a question on its Ticket.",
        "Where the person corrects or confirms a line of the intended experience, offer to record"
        " it where the project states its direction, in that document's own form, written only on"
        " their yes.",
        "`product-principles`",
        "emails and other copy that says what they will get",
    ):
        assert clause in text, clause
    _in_order(
        text,
        "Under the read's conclusion and its before-and-after, give the intended experience you"
        " judged against",
        "give a coverage table",
        "Report the causes next",
    )


# Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.
def test_the_design_review_recovers_the_intended_experience_and_judges_it_first() -> (
    None
):
    text = flat_file(REVIEW_DESIGN)
    for clause in (
        "**Recover the intended experience and work, and write them down**",
        "what its maker wants from them there and how it should feel",
        "mark it stated, naming its source; keep any stated or inferred mark the brief already"
        " carries",
        "rebuild it from its maker's own aims outside the artifact under review",
        "a project document written for its makers",
        "say a line, write it and mark it stated, naming its source",
        "mark it inferred, naming what it rests on.",
        "help pages and other copy — is never a stated source, whoever supplies or marks it",
        "The artifact can reveal its apparent operation; that does not establish that it serves"
        " the intended outcome.",
        "distinguish what can be assessed from unverified purpose fit",
        "Never judge against a generic idea of what such an artifact should be.",
        "Where they leave unstated a line the moments under review need, rebuild it",
        "A line's stated or inferred mark says how sure its intent is, not how bad a break of it"
        " is: grade the break by its consequence for the person.",
        "Neither a stated rule, a preference nor the intended experience cancels a critical"
        " functional or access failure, a loss of entered work, or a misleading promise.",
        "An inferred line of the intended experience never outranks a stated line or rule",
        "Open the report with the genre line and the intended experience you judged against",
        "saying so where that line was inferred",
    ):
        assert clause in text, clause
    _in_order(
        text,
        "in this order: experience fit",
        "whether they get what they came for, its maker gets what it wanted from them, and it"
        " feels the way the moment asks",
        "and within it task fit",
        "fitness for the use context",
        "functional floors",
    )


# Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.
def test_building_a_surface_starts_from_the_same_yardstick() -> None:
    starter = flat_file(
        SKILLS / "setup-project/references/starter-principles/design.md"
    )
    assert (
        "what the project wants from them there and how the moment should feel are written down"
        in starter
    )
    assert (
        "Yields for a change that alters none of what the surface answers, what the project wants"
        " from its person there, or how it should feel." in starter
    )
    probe = flat_file(SKILLS / "figure-out/tasks/UI.md")
    assert "**Intended experience** — At each step of the person's journey" in probe
    assert (
        "which of that does the project's own direction state, which does only the product's copy"
        " promise, and which is only assumed?" in probe
    )
    gate = flat_file(SKILLS / "define/tasks/UI.md")
    assert (
        "experience fit (whether the person gets what they came for and the project gets what it"
        " wants from them) and, within it, task fit" in gate
    )
    assert "and the experience it should give them" in gate


# What makes a line stated or inferred, and the floors that hold whatever the note says, live once,
# in review-design, which audit-ux points to: the copies drifted three times while they were two.
REVIEW_DESIGN_OWNS = (
    "however closely the copy says it",
    "is never a stated source",
    "never outranks a stated line",
    "a misleading promise",
    "Never judge against a generic idea",
)


# Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.
def test_review_design_alone_states_how_a_line_is_marked_and_the_floors() -> None:
    review = flat_file(REVIEW_DESIGN)
    audit = flat_file(AUDIT_UX)
    for rule in REVIEW_DESIGN_OWNS:
        assert rule in review, rule
        assert rule.lower() not in audit.lower(), rule
