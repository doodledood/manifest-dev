"""Surfaces are judged against the experience they are meant to give, first.

Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md and
docs/adr/20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes.md.

The UX audit and the design review each write down the intended experience — per journey, what the
person came for, what the product wants from them and how the moment should feel — with every line
marked stated or inferred, rebuild a line nothing states from the product's own promises and what the project does state, and
judge against it before general standards, with the floors holding whatever it says. The starter
design line and figure-out's UI probe carry the same yardstick into the work that builds a surface,
and define's UI gate names it as what the review judges first. Each clause below is one of those
rules; losing one lets a run judge a surface against a generic ideal, or against the surface's own
behavior, or report without the whole note it judged against, again.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parents[1]
AUDIT_UX = ROOT / "claude-plugins/manifest-dev-tools/skills/audit-ux/SKILL.md"
AUDIT_UX_POST_READ = (
    ROOT / "claude-plugins/manifest-dev-tools/skills/audit-ux/references/POST_READ.md"
)
SKILLS = ROOT / "claude-plugins/manifest-dev/skills"
REVIEW_DESIGN = SKILLS / "review-design/SKILL.md"


def _in_order(text: str, *clauses: str) -> None:
    positions = [text.index(clause) for clause in clauses]
    assert positions == sorted(positions), clauses


# Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.
def test_the_audit_writes_the_intended_experience_and_judges_against_it_first() -> None:
    text = flat_file(AUDIT_UX)
    post_read = flat_file(AUDIT_UX_POST_READ)
    assert "references/POST_READ.md" in text
    for clause in (
        "**Write down the intended experience before judging.**",
        # Coming back is a journey every kind of person takes, so no run leaves it out of the note.
        "the first time, the everyday task, something gone wrong, as this product has them, and"
        " coming back, for every kind of person",
        "from outside through a link someone shared or a search",
        "what the product wants from them at each step",
        "how each moment should feel, as strongly as it wants, quiet to spectacular",
        'A line as short as "a buyer coming back from a reminder email, at checkout: check the total'
        " and pay, calm; its job, a sale the buyer does not regret (inferred from the pricing page's"
        " 'no surprises')\""
        " is complete.",
        # The note and the walk cover each kind of person on each journey, so a surface several
        # kinds of person reach is judged for each rather than for its main user alone.
        "Name each kind of person the scope serves and the journeys each takes",
        "for each kind of person on each journey write how they arrive",
        "A surface several kinds of person reach gets a line for each — what it should give and want"
        " from them can differ even where the surface looks the same — or one line naming each of"
        " them where that is the same and the source its mark names covers each of them.",
        "onto whichever surface it points to",
        "for each kind of person on each journey that takes it, coming back included, as the person"
        " on that journey",
        # A line the note shares between kinds of person does not let one walk stand for the others.
        "a line of the note that names several kinds of person is still walked as each of them;",
        "a flow on the list that no journey in the note takes means the note has missed a kind of"
        " person or a journey — unless nothing in the product leads to that flow, which is a finding"
        " of its own — and a journey in the note that takes no flow on the list means the list has"
        " missed one; add what is missing before walking.",
        # A return the run cannot reach is BLOCKED, never reported as missing from the product, and
        # a journey with no flow still has a row in the report.
        "A journey that never enters the scope is out of scope. Where the run finds no way into a"
        " journey, that journey is `BLOCKED` with what unlocks it if its way in may need a state the"
        " run cannot reach or lie where it cannot look, such as saved progress or an email; otherwise"
        " the missing way in is what its walk found, a finding of its own where a line of the note"
        " wants that person back.",
        "passing each walk with the kind of person, journey and arrival it was walked as",
        "is reported as `BLOCKED` for each kind of person and journey it blocks, with what would"
        " unlock it,",
        "never graded from source or from another kind of person's or another journey's walk; the"
        " walks it did get are judged as usual.",
        "give a coverage table listing each flow or area as checked, `BLOCKED` (with what unlocks"
        " it), or out of scope (areas excluded by the target), and under each flow, each kind of"
        " person on each journey that takes it, marked checked or `BLOCKED` (with what unlocks it);"
        " a flow is checked only where every walk under it is. List too, under its kind of person,"
        " each journey that takes no flow, with what its walk found or `BLOCKED` (with what unlocks"
        " it).",
        "Mark each line stated, naming its source, or inferred, naming what it rests on.",
        "the project context file",
        "rebuild it from the product's own promises and what the project does state, and mark it"
        " inferred",
        "one surface's promise can be what another surface's inferred line rests on, never its"
        " own.",
        "Where nothing the project states, and no promise outside that surface, speaks to a"
        " moment, say so",
        "mark its purpose fit unverified",
        "judge every finding and cause against it first and against general standards second",
        "as the person on that journey, arriving the way the note says they arrive",
        "the intended experience, each line with its stated or inferred mark, as the yardstick it"
        " judges each walk against first",
        "say what it breaks in the intended experience",
        "which part of the intended experience it restores",
        "A finding, cause or core change that rests only on inferred lines says so.",
        # Principles skills ground the note whatever area word a project gives them.
        "the project context file, its principles skills, design guides",
        # The owner corrects the note in one pass only where the report carries all of it.
        "give the whole intended experience you judged against in the report itself, every line"
        " with its mark and what that mark names, never only a summary of it or a file the report"
        " points to",
        "present the whole read to the person as the audit's report, the intended experience"
        " included",
        "emails and other copy that says what they will get",
    ):
        assert clause in text, clause
    for clause in (
        "Hand it too the lines of the intended experience each finding and cause rests on, with"
        " their marks and what each names, so its Ticket carries an inferred line as a working"
        " interpretation its owner can correct, not as a requirement.",
        "through the `define` skill, handing it the same lines with their marks.",
        "showing the exact text and writing it only on their yes to that text",
        "where the project keeps no such document, say so and offer to start one at a path you"
        " name, written only on a yes to both",
        "never write it into a principles skill or a decision record",
        "a line that bears on the North Star goes through a `figure-out` session with project"
        " docs",
    ):
        assert clause in post_read, clause
    _in_order(
        text,
        "Under the read's conclusion and its before-and-after, give the whole intended experience"
        " you judged against",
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
        "the audience, how they arrive and their moment",
        "what its maker wants from them there and how it should feel",
        "the job the artifact does for its maker",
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
        " is: grade the break by its consequence for the person and for what its maker wanted from"
        " them there.",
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
    for clause in (
        "experience fit (whether the person gets what they came for, the project gets what it"
        " wants from them, and the moment feels the way it should) and, within it, task fit",
        "copy, and viewport behavior; one gate holds them",
        "and the experience it should give them",
        "name them in the gate body, each line marked stated",
        "each line marked stated, naming its source, or inferred, naming what it rests on",
        "a line read from the product's own copy stays inferred, and a line nothing rests on"
        " stays out",
    ):
        assert clause in gate, clause


# What makes a line stated or inferred, and what no line of the note cancels, are restated in both
# skills: audit-ux writes its note before it invokes review-design, which ships in another plugin, so a
# pointer would reach nothing then, and a shipped skill carries its own copy of every rule it depends
# on. These clauses keep the two copies from drifting apart.
SHARED_WITH_REVIEW_DESIGN = (
    "a project document written for its makers",
    "keep any stated or inferred mark the brief already carries",
    "a saved feature spec for the page or feature — `## goal`, `## what must hold`, and `## non-goals` in its recipe, product spec, design doc or `docs/goals/`",
    "is such a stated source (`stated` for person-confirmed `## goal`, `## what must hold`, and `## non-goals`; `stated (delegated)` for an agent-set `## goal` under named delegation); a `## goal` marked unconfirmed is inferred, never stated",
    "is never a stated source, whoever supplies or marks it: it promises what people will get, not"
    " what the moment is meant to be, so a line read from it is inferred however closely the copy"
    " says it",
    "never judge against a generic idea of what such",
    "neither a stated rule, a preference nor the intended experience cancels a critical functional"
    " or access failure, a loss of entered work, or a misleading promise",
    "never outranks a stated line or rule: where they disagree, judge by the stated one and report"
    " the disagreement for its owner",
)


# Holds docs/adr/20261205-surfaces-are-judged-against-the-intended-experience-first.md.
@pytest.mark.parametrize(
    "path", (AUDIT_UX, REVIEW_DESIGN), ids=("audit-ux", "review-design")
)
def test_both_skills_carry_the_same_marking_rules_and_limits(path: Path) -> None:
    text = flat_file(path).lower()
    for clause in SHARED_WITH_REVIEW_DESIGN:
        assert clause.lower() in text, clause
