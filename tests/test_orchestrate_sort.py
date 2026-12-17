"""orchestrate sorts every Ticket in scope into exactly one category.

`orchestrate/SKILL.md`, Start step 5, puts each Ticket into the first category whose conditions
hold, "so it is in exactly one". First-match makes "at most one" automatic; "at least one" is the
claim that can break. A state that fits no category is a Ticket no orchestrator plans, launches or
lands again, and nothing tells the person: a ready pull request whose orchestrator stopped was
stranded that way.

`CATEGORIES` transcribes each category's conditions, quoting the sentences it encodes — in the
sort and in `AUTOMATED_EXECUTION.md` → *Transitions*, which owns each state it names; the quote
check fails when one of them leaves the skill, so the transcription changes with the prose. The
totality check then enumerates every consistent abstract state of an open Ticket and fails on any
that fits no category, printing the states.

Holds docs/adr/20261107-a-ready-mark-whose-orchestrator-stopped-is-adopted-not-relaunched.md,
docs/adr/20261130-post-ship-outcome-checks-use-deferred-question-tickets.md, and
docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
"""

import itertools
from collections.abc import Callable
from pathlib import Path

from tests.prose import flat

ROOT = Path(__file__).resolve().parents[1]
SKILLS = ROOT / "claude-plugins" / "manifest-dev" / "skills"
ORCHESTRATE = SKILLS / "orchestrate" / "SKILL.md"
AUTOMATED_EXECUTION = SKILLS / "ticket-up" / "references" / "AUTOMATED_EXECUTION.md"

State = dict[str, object]

# The facts the sort reads about one open Ticket. `claim_mode` selects `venue` (default) or
# `attempt-record-only` (shared-account / human-only venue claims). `owner` is whose run the run
# facts name (none: no attempt record); `outcome` is what that current run left, a close included,
# since a closed Ticket a person reopened is open again.
DOMAIN: dict[str, list[object]] = {
    "claim_mode": ["venue", "attempt-record-only"],
    "assignee": ["none", "person", "auto"],
    "author_write": [True, False],
    "auto": [True, False],
    "mark": [True, False],
    "owner": ["none", "mine", "foreign"],
    "live": [True, False],
    "timed_out": [True, False],
    "outcome": ["none", "ready", "answer", "escalation", "close"],
    "outcome_run": ["current", "prior"],
    "merged_before_reopen": [True, False],
    "accepted_before_reopen": [True, False],
    "revision": [True, False],
    "deps": ["closed", "planned", "open"],
    "signpost": ["none", "met", "unmet", "unreadable", "unread_behind_dep"],
    "held_question_linked": [True, False],
    "type_passes": [True, False],
}


def effective_claim(s: State) -> str:
    """Unified claim state from AUTOMATED_EXECUTION.md → *Transitions* → *States*."""
    mode = s["claim_mode"]
    if mode == "venue":
        return str(s["assignee"])
    if mode != "attempt-record-only":
        raise ValueError(f"unknown claim_mode: {mode!r}")
    if s["assignee"] != "none":
        return "person"
    if s["owner"] != "none" and (
        s["live"]
        or s["outcome"] == "none"
        or (s["outcome"] in ("escalation", "close") and s["outcome_run"] == "prior")
        or (s["outcome"] == "ready" and not s["merged_before_reopen"])
        or (s["outcome"] == "answer" and not s["accepted_before_reopen"])
        or s["revision"]
    ):
        return "auto"
    return "none"


def consistent(s: State) -> bool:
    # Under attempt-record-only, any venue assignee (including a shared account) is held by a
    # person; there is no venue-level automation assignee.
    if s["claim_mode"] == "attempt-record-only" and s["assignee"] == "auto":
        return False
    if s["outcome_run"] == "prior" and (
        s["owner"] == "none"
        or s["outcome"] not in ("escalation", "close")
        or s["live"]
        or s["mark"]
    ):
        return False
    if s["signpost"] == "unread_behind_dep" and s["deps"] == "closed":
        return False
    if s["held_question_linked"] and (
        effective_claim(s) != "none"
        or s["auto"]
        or s["mark"]
        or s["owner"] != "none"
        or not s["author_write"]
    ):
        return False
    if s["owner"] == "none":
        return (
            not s["live"]
            and not s["timed_out"]
            and s["outcome"] == "none"
            and not s["merged_before_reopen"]
            and not s["accepted_before_reopen"]
            and not s["revision"]
        )
    # Readiness is a checkpoint. The host can confirm a live session even past its timeout.
    if s["live"] and s["outcome"] not in ("none", "ready"):
        return False
    if s["merged_before_reopen"] and s["outcome"] != "ready":
        return False
    return not (s["accepted_before_reopen"] and s["outcome"] != "answer")


def left_alone(s: State) -> bool:
    return bool(
        effective_claim(s) == "person"
        or (not s["author_write"] and not s["auto"] and not answered(s))
        or s["mark"]
        or (
            s["owner"] == "foreign"
            and (s["live"] or not s["timed_out"])
            and not answered(s)
        )
        or s["deps"] == "open"
        or s["signpost"] in ("unmet", "unreadable", "unread_behind_dep")
        or s["held_question_linked"]
        or not s["type_passes"]
    )


def running(s: State) -> bool:
    return bool(s["live"])


def to_land(s: State) -> bool:
    # A foreign run reaching this point has timed out: left_alone took the rest.
    return (
        s["outcome"] == "ready"
        and s["owner"] in ("mine", "foreign")
        and not s["merged_before_reopen"]
        and not s["revision"]
    )


def answered(s: State) -> bool:
    return (
        s["outcome"] == "answer"
        and not s["revision"]
        and not s["accepted_before_reopen"]
    )


def to_recover(s: State) -> bool:
    return effective_claim(s) == "auto" and bool(
        s["outcome"] == "none"
        or (s["outcome"] == "escalation" and not s["mark"])
        or (s["outcome"] == "ready" and s["merged_before_reopen"])
        or (s["outcome"] == "answer" and s["accepted_before_reopen"])
        or s["outcome"] == "close"
        or s["revision"]
    )


def ready(s: State) -> bool:
    # "A Ticket whose open dependencies are all planned joins the plan behind them."
    return effective_claim(s) == "none" and bool(s["auto"] or s["author_write"])


# Each category, in the skill's order, with the sentences its conditions encode: the sort's own,
# and the states and rows of AUTOMATED_EXECUTION.md → *Transitions* it names.
CATEGORIES: list[tuple[str, Callable[[State], bool], list[str]]] = [
    (
        "left alone",
        left_alone,
        [
            "*Left alone*, each with its reason: held by a person; escalated; its run facts "
            "name another orchestrator's run that row *Take over* does not yet let you take "
            "(except a non-live drafted answer awaiting acceptance); a dependency open and not "
            "itself planned; deferred, its condition unmet, its source unreadable, or left unread "
            "behind an open dependency; ungranted, its author without write access (unless a "
            "drafted answer is awaiting acceptance); held unsettled while its source Question "
            "Ticket reconciles (*Check in* step 4); or passed over by the type filter.",
            "Under `Automation claims: attempt-record-only`: **held by a person** whenever any "
            "venue claim or assignee stands (including a shared account); with no venue claim, "
            "**held by automation** when the deciding trusted attempt record carries an active "
            "or unfinished attempt for its current run ID — a live run, a failed launch, an "
            "unclosed ready mark not reopened after its merge, an unclosed drafted answer not "
            "reopened after its acceptance, or a pending trusted revision request; otherwise "
            "**unclaimed**",
            "A run that is not yours belongs to another orchestrator until row *Take over* lets "
            "you take its Ticket; leave it alone until then",
            "| **Take over** | Within the same delegated scope, the run facts name another launcher's or standalone run whose "
            "timeout has passed and whose session is no longer live |",
        ],
    ),
    (
        "to land",
        to_land,
        [
            "*To land*: ready to land and not reopened after its merge, under a run of yours or "
            "one you adopt before its landing turn (row *Adopt a ready mark*).",
            "| **Adopt a ready mark** | Ready to land, the timeout of the run that wrote the mark "
            "passed, and no live run |",
        ],
    ),
    ("running", running, ["*Running*: its run facts name a live run."]),
    (
        "answered",
        answered,
        [
            "*Answered*: an answer drafted, no trusted revision pending and no live run.",
            "One reopened after its accepted answer is new work (*To recover* or *Ready*), "
            "not *Answered*.",
        ],
    ),
    (
        "to recover",
        to_recover,
        [
            "*To recover*: the state of that name.",
            "**To recover**: held by automation, no live run, and either the last run failed before "
            "readiness, wrote an escalation whose mark is now gone, marked ready a pull request "
            "that merged before the Ticket was reopened, or closed the Ticket, which was then "
            "reopened, or a trusted revision request is pending.",
            "A Ticket held by automation with no live run whose accepted answer closed it before "
            "it was reopened is also **To recover**.",
        ],
    ),
    (
        "ready",
        ready,
        [
            "*Ready*: dispatchable, and matching any type filter.",
            "A Ticket whose open dependencies are all planned joins the plan behind them.",
        ],
    ),
]


def category(s: State) -> str | None:
    return next((name for name, holds, _ in CATEGORIES if holds(s)), None)


def states() -> list[State]:
    every = (
        dict(zip(DOMAIN, values, strict=True))
        for values in itertools.product(*DOMAIN.values())
    )
    return [s for s in every if consistent(s)]


def test_each_category_transcribes_sentences_that_still_stand() -> None:
    skill = flat(ORCHESTRATE.read_text(encoding="utf-8"))
    assert "Each Ticket takes the first category below whose conditions hold" in skill
    skill += " " + flat(AUTOMATED_EXECUTION.read_text(encoding="utf-8"))
    missing = [
        f"{name}: {quote}"
        for name, _, quotes in CATEGORIES
        for quote in quotes
        if flat(quote) not in skill
    ]
    assert not missing, (
        "orchestrate's sort changed under this transcription; update its category here:\n"
        + "\n".join(missing)
    )


def test_every_ticket_state_fits_a_category() -> None:
    gaps = [s for s in states() if category(s) is None]
    assert not gaps, f"{len(gaps)} states fit no category, for example:\n" + "\n".join(
        str(s) for s in gaps[:10]
    )


def _venue_state(**overrides: object) -> State:
    base: State = {
        "claim_mode": "venue",
        "assignee": "none",
        "author_write": True,
        "auto": False,
        "mark": False,
        "owner": "none",
        "live": False,
        "timed_out": False,
        "outcome": "none",
        "outcome_run": "current",
        "merged_before_reopen": False,
        "accepted_before_reopen": False,
        "revision": False,
        "deps": "closed",
        "signpost": "none",
        "held_question_linked": False,
        "type_passes": True,
    }
    return {**base, **overrides}


def _noassign_state(**overrides: object) -> State:
    return _venue_state(claim_mode="attempt-record-only", **overrides)


def test_a_ready_mark_whose_orchestrator_stopped_is_to_land() -> None:
    """The case that was stranded: another orchestrator's run marked ready, then it stopped."""
    s = _venue_state(
        assignee="auto",
        auto=True,
        owner="foreign",
        timed_out=True,
        outcome="ready",
    )
    assert category(s) == "to land"
    assert category({**s, "live": True}) == "left alone"
    assert category({**s, "live": True, "owner": "mine"}) == "to land"
    assert category({**s, "timed_out": False}) == "left alone"


def test_a_ticket_its_own_run_closed_is_recovered_once_reopened() -> None:
    """A Question Ticket its Auto run closed, which a person then reopened."""
    s = _venue_state(assignee="auto", auto=True, owner="mine", outcome="close")
    # The claim outlived the close: the run stopped between the two writes.
    assert category(s) == "to recover"
    # Released with the close, as the convention's *Closing* says, it is ready work.
    assert category({**s, "assignee": "none"}) == "ready"


# Holds the decision in docs/adr/20261130-post-ship-outcome-checks-use-deferred-question-tickets.md.
def test_a_deferred_ticket_behind_planned_dependencies_stays_left_alone() -> None:
    """A paired check-back Question Ticket behind a planned delivery Ticket stays left alone."""
    s = _venue_state(deps="planned", signpost="unread_behind_dep")
    assert category(s) == "left alone"
    assert category({**s, "deps": "closed", "signpost": "met"}) == "ready"


# Holds the decision in docs/adr/20261130-post-ship-outcome-checks-use-deferred-question-tickets.md.
def test_a_question_ticket_reopened_after_its_accepted_answer_is_new_work() -> None:
    """An ungranted Question Ticket closed via Accept an answer, then reopened, is not *Answered*."""
    s = _venue_state(
        owner="mine",
        outcome="answer",
        accepted_before_reopen=True,
    )
    assert category(s) == "ready"
    assert category({**s, "assignee": "auto"}) == "to recover"
    assert category({**s, "accepted_before_reopen": False}) == "answered"


# Holds the decision in docs/adr/20261130-post-ship-outcome-checks-use-deferred-question-tickets.md.
def test_an_unsettled_question_linked_ticket_stays_left_alone() -> None:
    """An uncommitted automation-authored Ticket linked to a Question Ticket stays left alone."""
    s = _venue_state(held_question_linked=True)
    assert category(s) == "left alone"
    assert category({**s, "held_question_linked": False}) == "ready"


# Holds the decision in docs/adr/20261130-post-ship-outcome-checks-use-deferred-question-tickets.md.
def test_an_external_author_ticket_with_a_drafted_answer_sorts_answered() -> None:
    """An external-author Question Ticket that drafted an answer sorts *Answered*, not *Left alone*."""
    s = _venue_state(
        assignee="auto",
        author_write=False,
        owner="mine",
        outcome="answer",
    )
    assert category(s) == "answered"
    assert category({**s, "revision": True}) == "left alone"
    assert category({**s, "accepted_before_reopen": True}) == "left alone"
    assert (
        category({**s, "outcome": "none", "assignee": "none", "owner": "none"})
        == "left alone"
    )


# Holds the decision in docs/adr/20261130-post-ship-outcome-checks-use-deferred-question-tickets.md.
def test_a_non_live_foreign_drafted_answer_does_not_wait_for_timeout() -> None:
    """A foreign non-live drafted answer sorts *Answered* immediately; live/ready/revision stay *Left alone*."""
    s = _venue_state(
        assignee="auto",
        owner="foreign",
        outcome="answer",
    )
    assert category(s) == "answered"
    assert category({**s, "revision": True}) == "left alone"
    assert category({**s, "accepted_before_reopen": True}) == "left alone"
    assert category({**s, "outcome": "ready"}) == "left alone"
    assert category({**s, "outcome": "none", "live": True}) == "left alone"


# Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
def test_attempt_record_only_human_pause_and_failed_launch_recovery() -> None:
    """Any venue assignee (shared account included) pauses work; unassigned attempts sort across all categories."""
    paused = _noassign_state(assignee="person", auto=True)
    assert effective_claim(paused) == "person"
    assert category(paused) == "left alone"

    crashed = _noassign_state(auto=True, owner="mine", live=False, outcome="none")
    assert effective_claim(crashed) == "auto"
    assert category(crashed) == "to recover"

    # A human assignee over a crashed or live attempt still pauses unattended work.
    assert category({**crashed, "assignee": "person"}) == "left alone"

    # Live run, unclosed ready mark (own & timed-out foreign), drafted answer, foreign failed
    # launch, and brand-new unassigned Tickets sort cleanly under attempt-record-only.
    running_own = _noassign_state(auto=True, owner="mine", live=True, outcome="none")
    assert effective_claim(running_own) == "auto"
    assert category(running_own) == "running"
    assert category({**running_own, "assignee": "person"}) == "left alone"

    ready_own = _noassign_state(auto=True, owner="mine", outcome="ready")
    assert effective_claim(ready_own) == "auto"
    assert category(ready_own) == "to land"

    ready_foreign_timed_out = _noassign_state(
        auto=True, owner="foreign", timed_out=True, outcome="ready"
    )
    assert category(ready_foreign_timed_out) == "to land"
    assert category({**ready_foreign_timed_out, "timed_out": False}) == "left alone"

    answered_own = _noassign_state(owner="mine", outcome="answer")
    assert effective_claim(answered_own) == "auto"
    assert category(answered_own) == "answered"

    foreign_crashed = _noassign_state(
        auto=True, owner="foreign", timed_out=True, live=False, outcome="none"
    )
    assert effective_claim(foreign_crashed) == "auto"
    assert category(foreign_crashed) == "to recover"
    assert category({**foreign_crashed, "timed_out": False}) == "left alone"

    brand_new = _noassign_state(owner="none", author_write=True)
    assert effective_claim(brand_new) == "none"
    assert category(brand_new) == "ready"
    assert category({**brand_new, "author_write": False, "auto": False}) == "left alone"


# Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
def test_attempt_record_only_pending_revision_and_cleared_escalation() -> None:
    """Pending revision sorts *To recover*; cleared escalation with no venue claim sorts *Ready*."""
    revision = _noassign_state(
        owner="mine", outcome="answer", revision=True, accepted_before_reopen=False
    )
    assert effective_claim(revision) == "auto"
    assert category(revision) == "to recover"

    escalated = _noassign_state(owner="mine", outcome="escalation", mark=True)
    assert category(escalated) == "left alone"

    cleared = _noassign_state(owner="mine", outcome="escalation", mark=False)
    assert effective_claim(cleared) == "none"
    assert category(cleared) == "ready"


# Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
def test_attempt_record_only_reopened_tickets_and_superseded_escalation() -> None:
    """Reopened Tickets become *Ready* (new work); a prior run's escalation or close never masks a later crashed run."""
    reopened_merge = _noassign_state(
        auto=True, owner="mine", outcome="ready", merged_before_reopen=True
    )
    assert effective_claim(reopened_merge) == "none"
    assert category(reopened_merge) == "ready"

    reopened_close = _noassign_state(auto=True, owner="mine", outcome="close")
    assert effective_claim(reopened_close) == "none"
    assert category(reopened_close) == "ready"

    reopened_answer = _noassign_state(
        owner="mine", outcome="answer", accepted_before_reopen=True
    )
    assert effective_claim(reopened_answer) == "none"
    assert category(reopened_answer) == "ready"

    # Run-ID binding: an escalation or close record naming a *prior* run ID never marks a newer
    # crashed run as unclaimed — it stays held by automation (*To recover*) rather than *Ready*.
    prior_escalation = _noassign_state(
        auto=True,
        owner="mine",
        live=False,
        outcome="escalation",
        outcome_run="prior",
        mark=False,
    )
    assert effective_claim(prior_escalation) == "auto"
    assert category(prior_escalation) == "to recover"

    prior_close = _noassign_state(
        auto=True,
        owner="mine",
        live=False,
        outcome="close",
        outcome_run="prior",
    )
    assert effective_claim(prior_close) == "auto"
    assert category(prior_close) == "to recover"
