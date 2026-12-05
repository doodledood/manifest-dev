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

ROOT = Path(__file__).resolve().parents[1]
AUDIT_UX = ROOT / "claude-plugins/manifest-dev-tools/skills/audit-ux/SKILL.md"
SKILLS = ROOT / "claude-plugins/manifest-dev/skills"
REVIEW_DESIGN = SKILLS / "review-design/SKILL.md"


def _text(path: Path) -> str:
    return " ".join(path.read_text(encoding="utf-8").split())


def _in_order(text: str, *clauses: str) -> None:
    positions = [text.index(clause) for clause in clauses]
    assert positions == sorted(positions), clauses


# Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.
def test_the_audit_writes_the_intended_experience_and_judges_against_it_first() -> None:
    text = _text(AUDIT_UX)
    for clause in (
        "**Write down the intended experience before judging.**",
        "the first time, the everyday task, something gone wrong, coming back",
        "from outside through a link someone shared or a search",
        "what the product wants from them at each step",
        "how each moment should feel, as strongly as it wants, quiet to spectacular",
        'A line such as "finish and leave, calm" is complete.',
        "Mark each line stated, naming where it is stated, or inferred, naming what it is inferred"
        " from.",
        "what the project writes for the people who make it",
        "Stated means the project's own direction says it",
        "so a line read from it is inferred however closely the copy says it",
        "rebuild it from the product's own promises and what the project does state, never from a"
        " generic idea of what such a product should be",
        "The surface under audit never sets its own intent",
        "mark its purpose fit unverified",
        "judge every finding and cause against it first and against general standards second",
        "floors — access, lost work, a misleading promise — hold whatever the note says",
        "An inferred line never outranks a stated line or project rule",
        "as the person on that journey, arriving the way the note says they arrive",
        "passing the intended experience, each line with its stated or inferred mark, as the"
        " yardstick it judges against first",
        "say what it breaks in the intended experience",
        "which part of the intended experience it restores",
        "A finding that rests only on an inferred line says so.",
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
def test_the_design_review_recovers_the_intended_experience_and_judges_it_first() -> None:
    text = _text(REVIEW_DESIGN)
    for clause in (
        "**Recover the intended experience and work, and write them down**",
        "what its maker wants from them there and how it should feel",
        "mark it stated, naming its source; keep any stated or inferred mark the brief already"
        " carries",
        "rebuild it from its maker's own aims outside the artifact under review",
        "a project document written for the people who make the product",
        "say a line, write it and mark it stated, naming its source",
        "mark it inferred, naming what it rests on.",
        "help pages and other copy — is never a stated source, whoever supplies or marks it",
        "The artifact can reveal its apparent operation; that does not establish that it serves"
        " the intended outcome.",
        "distinguish what can be assessed from unverified purpose fit",
        "Never judge against a generic idea of what such an artifact should be.",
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
    starter = _text(SKILLS / "setup-project/references/starter-principles/design.md")
    assert (
        "what the project wants from them there and how the moment should feel are written down"
        in starter
    )
    assert (
        "Yields for a change that alters none of what the surface answers, what the project wants"
        " from its person there, or how it should feel." in starter
    )
    probe = _text(SKILLS / "figure-out/tasks/UI.md")
    assert "**Intended experience** — At each step of the person's journey" in probe
    assert (
        "which of that does the project's own direction state, which does only the product's copy"
        " promise, and which is only assumed?" in probe
    )
    gate = _text(SKILLS / "define/tasks/UI.md")
    assert (
        "experience fit (whether the person gets what they came for and the project gets what it"
        " wants from them) and, within it, task fit" in gate
    )
    assert "and the experience it should give them" in gate
