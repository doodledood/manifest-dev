"""A decision a person holds is never reopened by a run with no person present.

Holds docs/adr/20261206-unattended-runs-never-reopen-a-decision-a-person-holds.md: a record is held
by a person when its `Decided by` names a person as the one who decided, it records a rejection, it
is a `Strategy` record, or its `Decided by` does not plainly say an agent decided with no person's
review; an unattended run follows it and raises it to that person only on a strong case that
something material changed, unless its assignment explicitly delegates that decision. A copy that
drifts back to the older grant — an unattended run reopening any record outside the `Strategy` area
— breaks that silently, so these checks hold every surface that states the rule, and every
instruction file that could restate it.

Also holds docs/adr/20261206-spending-more-money-is-a-persons-decision.md and
docs/adr/20261206-a-persons-rejection-is-recorded-and-checked-before-proposing.md: the spend and
rejection rules that travel with it are pinned in the same surfaces.

Each pin is a clause group that must sit inside one unit — a paragraph, a list item at any depth, a
table row or a heading — so a clause surviving elsewhere in the file cannot stand in for the rule
it belongs to.
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from tests.prose import flat

REPO = Path(__file__).resolve().parent.parent
SKILLS = "claude-plugins/manifest-dev/skills"
AUTHORITY = f"{SKILLS}/ticket-up/references/AUTHORITY.md"
CONVENTIONS = (
    "docs/adr/CONVENTIONS.md",
    f"{SKILLS}/figure-out/references/ADR_FORMAT.md",
)
SEAM = "AUTHORITY.md` → *A decision a person holds*"

# Another guard or exception added to keep a held decision working is evidence the record could
# not weigh, so it makes the strong case: on every surface that states the case's parts in full
# (docs/adr/20261211-guards-stacked-on-a-held-decision-make-the-case-to-raise-it.md).
STACKED_GUARDS = (
    "or evidence it could not weigh, such as a change that adds another guard or exception to keep"
    " its decision working"
)
# Who holds a record and the bar for raising one, as the full statements give it.
HELD = (
    "names a person as the one who decided",
    "rejection",
    "`Strategy`",
    "is missing or does not plainly say",
    "strong case that something material changed",
    STACKED_GUARDS,
    "explicitly delegates that decision",
)
# A `Strategy` record is held, wherever a North Star conventions file says so.
STRATEGY_HELD = (
    "`Strategy` decision record",
    "held by a person",
    "strong case that something material changed",
    "explicitly delegates that decision",
)
# The short form a context-file bullet or glossary entry carries.
SHORT = (
    "a record a person holds",
    "`Strategy`",
    "strong case that something material changed",
    "unless its assignment explicitly delegates that decision",
)
# A held record binds its reason, not a specific it names only as a means: the full statement,
# word for word where the rule is read in full, and one same clause wherever it is stated in short
# (docs/adr/20261211-a-held-record-binds-its-reason-not-the-specifics-it-names-as-means.md).
MEANS_FULL = (
    "A held record binds its reason and the trade-off it settled. A concrete specific it names only as one way of meeting that reason (a placement, an order, a color, a word) binds nothing: an agent may change it while the reason still holds, and names the record and the reason it kept in its report. Where a person plainly chose the specific itself — their words name it as the point, or the record weighs it against alternatives — it is the decision and stays held. A rejection keeps its full force, what a person rejected staying rejected, and a `Strategy` record binds whole.",
)
MEANS_SHORT = (
    "A held record binds its reason and the trade-off it settled, not a specific it names only as one way to meet them: a run may change that specific while the reason holds, naming the record and the reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole.",
)
# Both the shipped starter line and this repository's working-practice skill keep the ruling's limit:
# only billing beyond a run's own model use waits
# (docs/adr/20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41.md).
STARTER_SPEND_LINE = (
    "adds to what the project or its owner is billed beyond the run's own model use waits for a named person",
    "one that spends less is not held for that reason alone",
)

# Each surface, and the clause groups each must hold, every group inside one unit.
GROUPS: dict[str, tuple[tuple[str, ...], ...]] = {
    AUTHORITY: (
        (*HELD, "parts a person ruled are held", "a reopening which spends more waits"),
        MEANS_FULL,
        (
            "A rejection stays rejected",
            "check the project's decision records",
            "`Rejected:`",
        ),
        # The holder's answer to a raise becomes a record, so the same case does not come back.
        (
            "a decision when the person who holds it gives or accepts it",
            "Record it as a decision record naming them",
            "every record amending it",
            "keeps its kind",
            "names the evidence weighed",
            '"not yet" amends it the same way',
            "carries that record's exact text as a proposed project-doc update",
            "cite it rather than raise the same case again",
            "on the raise's open Ticket",
            "retained by the person who holds the decision",
            "with the condition they gave as its `Revisit when`",
            "A session that records the answer, or names its record in its report instead",
        ),
        # A rejection given in the assignment is written, not only reported.
        ("is their yes given in advance: write its record naming them",),
        # Who set the no-write bound decides whether a yes may write the record.
        (
            "keeps its own pass free of project documents",
            "`--no-docs` they passed themselves",
            "a team session",
            "no writable branch",
        ),
        (
            "Spending more is a person's decision",
            "beyond your own model usage",
            "waits for the charge it adds",
            "counts as spending more",
            "Spending less is not a person's decision",
        ),
    ),
    **dict.fromkeys(
        CONVENTIONS,
        (
            HELD,
            MEANS_FULL,
            # A surface's concrete layout, order or copy is not worth a record
            # (docs/adr/20261211-a-surfaces-concrete-layout-order-or-copy-is-not-worth-a-record.md).
            (
                "**A surface's concrete layout, order or copy**",
                "the principle it serves goes in the project's design document or its interface checks",
                "stays recordable as a trade-off resolution",
                "a rejection, are still recorded",
            ),
            (
                "the part of a record an agent decided",
                "unless the reopening spends more money",
            ),
            ("**Rejected proposals**", "`Rejected:`"),
            ("checks the records before it proposes work", "names the record"),
            (
                "Spending more money",
                "is a person's decision",
                "waits for the charge it adds",
                "Spending less is not a person's decision",
            ),
            ("Where a decision splits, name each part's decider",),
            (
                "The answer of the person who holds the record, given or accepted by them",
                "every record amending it",
                "keeps its kind",
                "cites it rather than raising it again",
            ),
            ("Adding a missing `Decided by`",),
            (
                '"not yet" amends it the same way, with their condition as its `Revisit when`',
            ),
            # The *Decided by* reading: no decider, or an unclear one, is a person's.
            ("a record with no `Decided by`", "counts as a person's"),
        ),
    ),
    f"{SKILLS}/figure-out/references/autonomous.md": (
        (
            "A record a person holds",
            "`Strategy`",
            "strong case that something material changed",
            STACKED_GUARDS,
            SEAM,
            *MEANS_SHORT,
        ),
        ("unless adopting it spends more money",),
    ),
    f"{SKILLS}/figure-out/references/DIRECTION.md": (
        ("held record whose premise failed", SEAM),
    ),
    f"{SKILLS}/do/references/DIRECTION.md": (
        ("held record whose premise failed", SEAM),
    ),
    # Only the holder settles a raise's answer through the store.
    f"{SKILLS}/ticket-up/references/AUTOMATED_EXECUTION.md": (
        (
            "**Accept an answer**",
            "where the Ticket names a person who retains acceptance of its answer, only that person",
        ),
    ),
    # The user-facing glossary keeps the delegation exception.
    f"{SKILLS}/manifest-dev-help/references/GLOSSARY.md": (
        (
            "does not reopen a record that belongs to a person",
            "gives the run that decision by name",
        ),
        (
            "binds its reason and the trade-off that it settled",
            "That detail does not bind a run",
            "names the record and the reason that it kept in its report",
            "when the person chose the detail itself, the detail stays with the person",
            "A rejection and a Strategy record bind completely",
        ),
    ),
    f"{SKILLS}/figure-out/references/WITH_DOCS.md": (
        (
            "A rejection is offered the moment it lands",
            "whatever the loaded bar says",
        ),
    ),
    f"{SKILLS}/ticket-up/SKILL.md": (
        (
            "A rejected proposal stays out",
            "check the project's decision records",
            "Leave out work a rejection record covers",
        ),
        (
            "`references/FROM_FINDINGS.md`",
            "a Ticket would put a decision to a person",
            "a decision record covers the proposed work",
        ),
    ),
    f"{SKILLS}/ticket-up/references/FROM_FINDINGS.md": (
        (
            "check the project's decision records",
            "never Shaped and with no Auto",
            "Every Question Ticket that puts a decision to a person",
            "cites an open raise of the same case instead of repeating it",
            "names that person as retaining acceptance of its answer",
            "as a proposed project-doc update, the exact decision record of that person's answer",
            "naming the record it reopens and the person whose ruling reopens it",
        ),
    ),
    f"{SKILLS}/setup-project/references/NORTH_STAR_FORMAT.md": (
        (
            *SHORT,
            *MEANS_SHORT,
            "check the records for a rejection",
            "Spending more money is a person's decision",
        ),
        STRATEGY_HELD,
    ),
    "docs/NORTH_STAR_CONVENTIONS.md": (STRATEGY_HELD,),
    "CLAUDE.md": (
        (
            *SHORT,
            *MEANS_SHORT,
            "check the records for a rejection",
            "Spending more money is a person's decision",
        ),
    ),
    "CONTEXT.md": ((*SHORT, *MEANS_SHORT, "checked before proposing"),),
    f"{SKILLS}/setup-project/references/starter-principles/working-practice.md": (
        STARTER_SPEND_LINE,
    ),
    ".claude/skills/working-practice-principles/SKILL.md": (STARTER_SPEND_LINE,),
    # Each audit offers the rejection record after its read-only pass (customer audits disclose
    # post-read handoffs into references/POST_READ.md; audit-state-machines keeps it inline).
    **dict.fromkeys(
        (
            f"{SKILLS}/audit-state-machines/SKILL.md",
            "claude-plugins/manifest-dev-tools/skills/audit-ux/references/POST_READ.md",
            "claude-plugins/manifest-dev-tools/skills/audit-customer-friction/references/POST_READ.md",
            "claude-plugins/manifest-dev-tools/skills/audit-customer-anxiety/references/POST_READ.md",
        ),
        (
            (
                "record it in the audited project under its decision-record conventions",
                "its title opening `Rejected:`",
                "show them that exact record and write it on their yes",
                "is that yes given in advance",
            ),
        ),
    ),
}

UNIT_START = re.compile(r"^\s*(?:[-*+] |\d+\. |#|\|)")


def units(text: str) -> list[str]:
    """Paragraphs, list items at any depth, table rows and headings, each flattened to one line."""
    found: list[str] = []
    current: list[str] = []
    for line in text.splitlines():
        if not line.strip() or UNIT_START.match(line):
            if current:
                found.append(flat(" ".join(current)))
            current = [line] if line.strip() else []
        else:
            current.append(line)
    if current:
        found.append(flat(" ".join(current)))
    return found


def missing_groups(
    text: str, groups: tuple[tuple[str, ...], ...]
) -> list[tuple[str, ...]]:
    """Each group no single unit of the text holds whole."""
    all_units = units(text)
    return [g for g in groups if not any(all(c in u for c in g) for u in all_units)]


@pytest.mark.parametrize(("path", "groups"), GROUPS.items(), ids=lambda v: str(v)[-48:])
def test_each_surface_states_its_rules_in_one_place_each(
    path: str, groups: tuple[tuple[str, ...], ...]
) -> None:
    missing = missing_groups((REPO / path).read_text(encoding="utf-8"), groups)
    assert not missing, f"{path}: no single paragraph or item holds each of {missing}"


@pytest.mark.parametrize(("path", "groups"), GROUPS.items(), ids=lambda v: str(v)[-48:])
def test_each_pin_fails_when_its_clause_is_cut(
    path: str, groups: tuple[tuple[str, ...], ...]
) -> None:
    """Deleting any one pinned clause from the file fails its group, so no pin is decorative."""
    text = (REPO / path).read_text(encoding="utf-8")
    flat_text = "\n\n".join(units(text))
    for group in groups:
        for clause in group:
            cut = flat_text.replace(clause, "")
            assert missing_groups(
                cut, (group,)
            ), f"{path}: cutting {clause!r} leaves {group} held"


# The region a restatement of the rule could live in: shipped prompts, this repository's own
# skills, and its project surfaces. Past versions' changes entries, their list and the upgrade
# guides describe what a project held before, so they are left out.
REGION_ROOTS = ("claude-plugins", ".claude/skills")
REGION_FILES = (
    "CLAUDE.md",
    "CONTEXT.md",
    "docs/adr/CONVENTIONS.md",
    "docs/NORTH_STAR_CONVENTIONS.md",
)
HISTORY = re.compile(r"/changes/v\d+\.md$|/CHANGES\.md$|/upgrades/")

# A sentence that lets a run with no person present reopen a decision record.
UNATTENDED = re.compile(
    r"\bno (?:person|one|human)(?: is)? (?:present|here)\b|\bnobody(?: is)? (?:present|here)\b"
    r"|\bunattended\b|\bunsupervised\b|\bAFK\b",
    re.I,
)
REOPEN = re.compile(r"\breopen", re.I)
RECORD = re.compile(
    r"\brecords?\b|\bADRs?\b|\bchoices?\b|\bdecisions?\b|\brulings?\b", re.I
)
# Reopening a Ticket, a review thread, an issue or anything closed is another lifecycle, whose
# answer and decline records are not decision records; such a sentence counts only when it names one.
DECISION_RECORD = re.compile(
    r"\b(?<!answer )(?<!decline )(?<!completion )records?\b|\bADRs?\b", re.I
)
OTHER_LIFECYCLE = re.compile(r"\bTickets?\b|\bthreads?\b|\bissues?\b|\bclosed?\b", re.I)
# "never reopens", "does not reopen": a prohibition needs no qualifier.
NEGATED = re.compile(r"\b(?:never|not|cannot|n't)\b(?:\W+\w+){0,3}?\W+reopen", re.I)
# A unit is qualified when it names the held set, or the agent-decided records a run may reopen.
QUALIFIERS = (
    "a person holds",
    "held by a person",
    "belongs to a person",
    "agent decided with no person's review",
    "agent decided with no review",
)
SENTENCE = re.compile(r"(?<=[.;:!?])\s+(?=[A-Z`*(])")


def _region() -> list[Path]:
    paths = {REPO / name for name in REGION_FILES}
    for root in REGION_ROOTS:
        paths.update((REPO / root).rglob("*.md"))
    return sorted(
        p for p in paths if not HISTORY.search("/" + p.relative_to(REPO).as_posix())
    )


def unqualified_grants(text: str) -> list[str]:
    """Sentences granting unattended reopening of a record, in a unit that lacks the qualifier."""
    found: list[str] = []
    for unit in units(text):
        if any(q in unit for q in QUALIFIERS):
            continue
        for sentence in SENTENCE.split(unit):
            if not (UNATTENDED.search(sentence) and REOPEN.search(sentence)):
                continue
            if not RECORD.search(sentence) or NEGATED.search(sentence):
                continue
            if OTHER_LIFECYCLE.search(sentence) and not DECISION_RECORD.search(
                sentence
            ):
                continue
            found.append(sentence)
    return found


def test_no_instruction_grants_unattended_reopening_without_the_held_clause() -> None:
    problems = [
        f"{path.relative_to(REPO)}: {sentence}"
        for path in _region()
        for sentence in unqualified_grants(path.read_text(encoding="utf-8"))
    ]
    assert not problems, (
        "These grant a run with no person present reopening of a decision record without saying a"
        " record a person holds is never reopened (ticket-up/references/AUTHORITY.md → *A decision"
        " a person holds*):\n" + "\n".join(problems)
    )


# The rule as each surface stated it before the held-record change, word for word.
BASE_GRANTS = {
    "conventions": (
        "- A person can reopen a choice at any time. Outside the `Strategy` area, a run with no"
        " person present decides for itself: where a premise no longer holds or such a need makes"
        " sense, it reopens the choice and writes the new record, naming itself as decider (see"
        " **Decided by** below). Its report, and any pull request it opens, then lists each reopened"
        " record first among its decisions."
    ),
    "context file": (
        "A record gives grounds, not a veto: follow it where its reasons still hold, and reopen it"
        " where a premise no longer holds or a need it did not weigh makes sense. Outside the"
        " `Strategy` area, a run with no person present decides for itself and lists each record it"
        " reopened first in its report and pull request."
    ),
    "autonomous mode": (
        "- A decision record outside the `Strategy` area gives grounds, not a veto, and no person is"
        " here to reopen it, so you decide. Where its reasons still hold, follow it and name the"
        " reason that holds."
    ),
    "glossary": (
        "grounds that make it think twice, not a veto: a person may reopen a choice at any time, and"
        " a run with no person present reopens one outside the `Strategy` area whose premise no"
        " longer holds or that did not weigh a need that makes sense, listing it first in its report."
    ),
}


@pytest.mark.parametrize("name", BASE_GRANTS)
def test_the_detector_catches_each_older_grant(name: str) -> None:
    assert unqualified_grants(BASE_GRANTS[name])


def test_the_detector_passes_prohibitions_qualified_grants_and_other_lifecycles() -> (
    None
):
    for text in (
        "A run with no person present never reopens a record.",
        "With no person present, a run does not reopen the decision.",
        "A run with no person present reopens a record an agent decided with no person's review.",
        BASE_GRANTS["context file"] + " A record a person holds is never reopened.",
        "An unattended run reopens a closed Ticket when its fix regresses.",
        "An unattended run reopens a closed Ticket that lacks a trusted answer record.",
    ):
        assert not unqualified_grants(text), text


def test_the_detector_catches_a_record_grant_beside_a_ticket_and_other_words_for_unattended() -> (
    None
):
    assert unqualified_grants(
        "An unattended run reopens any record whose premise no longer holds and files a Ticket for it."
    )
    assert unqualified_grants(
        "An unsupervised run reopens a record whose premise failed."
    )
