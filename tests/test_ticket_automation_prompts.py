import re
from pathlib import Path

import pytest

from tests.prose import flat, section

ROOT = Path(__file__).resolve().parents[1]
SOURCE_SKILLS = ROOT / "claude-plugins" / "manifest-dev" / "skills"
DIST_SKILLS = ROOT / "dist" / "codex" / "plugins" / "manifest-dev" / "skills"


def skill_text(root: Path, name: str) -> str:
    return (root / name / "SKILL.md").read_text(encoding="utf-8")


def ticket_ref(root: Path, name: str) -> str:
    return (root / "ticket-up" / "references" / name).read_text(encoding="utf-8")


def escalated_text(root: Path) -> str:
    return (root / "run-ticket" / "references" / "ESCALATED.md").read_text(
        encoding="utf-8"
    )


def recorded_manifest_text(root: Path) -> str:
    return (root / "run-ticket" / "references" / "RECORDED_MANIFEST.md").read_text(
        encoding="utf-8"
    )


def convention_text(root: Path) -> str:
    return ticket_ref(root, "TICKET_CONVENTION.md")


def automation_text(root: Path) -> str:
    return ticket_ref(root, "AUTOMATED_EXECUTION.md")


def orchestrate_text(root: Path, reference: str | None = None) -> str:
    if reference is None:
        return skill_text(root, "orchestrate")
    return (root / "orchestrate" / "references" / reference).read_text(encoding="utf-8")


TRANSITIONS = "Transitions"
MOVE_ROW = re.compile(r"^\| \*\*(?P<move>[^*]+)\*\* \| (?P<cells>.+) \|$")


def transitions(root: Path) -> str:
    """AUTOMATED_EXECUTION.md → *Transitions*: the one statement of every move."""
    return section(automation_text(root), TRANSITIONS)


def move_rows(root: Path) -> dict[str, list[str]]:
    """Each row of the table: its move, then its From, Who and Then cells."""
    rows: dict[str, list[str]] = {}
    for line in transitions(root).splitlines():
        if match := MOVE_ROW.match(line):
            rows[match["move"]] = [cell.strip() for cell in match["cells"].split(" | ")]
    return rows


def move_row(root: Path, move: str) -> str:
    """One row, flattened: where a move's condition lives."""
    cells = move_rows(root).get(move)
    assert cells is not None, f"*{TRANSITIONS}* has no row *{move}*"
    return flat(f"| **{move}** | " + " | ".join(cells) + " |")


def states(root: Path) -> str:
    """The *States* list above the table: the states every row names."""
    text = transitions(root)
    return flat(text[text.index("**States.**") : text.index("| Move |")])


# Holds the decision in docs/adr/20260812-run-ticket-owns-attempt-not-dispatch.md (as amended).
def test_run_ticket_has_exact_input_and_dispatch_boundaries() -> None:
    text = skill_text(SOURCE_SKILLS, "run-ticket")
    body = flat(text)

    assert "identifies exactly one Ticket" in text
    assert "Never scan the store, rank work, or invoke `next-ticket`" in text
    assert "Do not check for the Auto grant to decide whether to begin" in body
    assert (
        "an unattended `--run` run obeys the escalation stop in rows "
        "*Bootstrap an unattended run* and *Stand down*" in body
    )
    assert "Open, whatever its grant or escalation mark" in move_row(
        SOURCE_SKILLS, "Hand run"
    )
    assert "invoke `auto`" in text
    assert "Any other claim stops the attempt" in body


# Holds the decision in docs/adr/20261018-orchestrate-lands-and-run-ticket-stops-at-a-ready-pull-request.md.
# Holds the decision in docs/adr/20260812-auto-ticket-completes-after-required-landing.md (as amended).
# Holds the decision in docs/adr/20260812-ticket-recovery-uses-coherent-pushed-checkpoints.md.
# Holds docs/adr/20261214-ticket-runs-stay-with-their-pull-requests.md.
def test_run_ticket_keeps_its_pull_request_until_resolved() -> None:
    text = skill_text(SOURCE_SKILLS, "run-ticket")
    body = flat(text)
    convention = convention_text(SOURCE_SKILLS)

    assert "<!-- manifest-dev-run-ticket-attempt -->" in automation_text(SOURCE_SKILLS)
    assert "one stable branch for the life of the Ticket" in text
    assert "Discover and reuse the pull request" in text
    assert "Push coherent checkpoints" in text
    assert "Activate the `check-pr` skill" in body
    assert "A ready pull request is a checkpoint" in body
    assert "Stay in this thread" in body
    assert "Stop here, unless" not in body
    assert "It ends at a ready pull request" not in body
    assert "row *Close without landing*" in body
    # The completion record follows the pull request, and landing is the shared procedure.
    assert body.index("Then write the completion record") > body.index(
        "create or refresh its one pull request"
    )
    assert "Follow `../ticket-up/references/AUTOMATED_EXECUTION.md` → *Landing*" in body
    # The superseded default: landing inside every run before DONE.
    assert "After the required landing is observed" not in text
    assert "## Land completed work" not in text
    assert (
        "Ordinary landing through the repository's declared protections is within Auto"
        in convention
    )
    assert (
        "irreversible act that requires separate human authority beyond the Auto grant"
        in convention
    )


# Holds the decision in docs/adr/20261018-orchestrate-lands-and-run-ticket-stops-at-a-ready-pull-request.md.
def test_the_one_landing_procedure_refreshes_checks_the_base_and_closes_after_merge() -> (
    None
):
    landing = flat(section(automation_text(SOURCE_SKILLS), "Landing"))

    assert "This is the one landing procedure." in landing
    # The base is checked before the head: a branch behind its base cannot pass the head check,
    # and checking the head first stopped the landing before the base was ever merged in.
    steps = [
        "**Re-reads the Ticket.**",
        "**Checks authority**",
        "**Checks the base.**",
        "**Refreshes acceptance and the pull request.**",
        "**Merges with the head pinned**",
        "**Records and closes.**",
    ]
    positions = [landing.index(step) for step in steps]
    assert positions == sorted(positions), "the landing steps are out of order"
    assert (
        "**Checks authority**: who may land this Ticket, as *Transitions*, row *Land*, says."
        in (landing)
    )
    assert (
        "on an unattended landing, also granted; row *Stand down* covers the escalation mark"
        in move_row(SOURCE_SKILLS, "Land")
    )
    assert "Its head must be the head commit the record names" in landing
    assert "When the base has moved since the base commit the record names" in landing
    # After a base move, only what the base change can reach re-runs.
    assert "the same patch ID" in landing
    assert "only the deterministic gates re-run" in landing
    assert "unaffected Outcome and judgment-gate evidence stands" in landing
    assert "otherwise it re-runs the Outcome and every gate" in landing
    assert "the run repairs it in place" in landing
    assert "commits after the head the record names as new work" in landing
    assert (
        "one still pending a run timeout after the head was pushed counts as failing"
        in landing
    )
    assert (
        "No Ticket keeps a landing turn while nothing works toward its landing."
        in landing
    )
    assert "recheck authority, head, base, checks and protections" in landing
    assert "retarget or rebase onto the default branch" in landing
    assert "missing approval" in landing
    assert "no escalation mark" in landing
    assert "row *Close without landing*" in landing
    # A reopened Ticket is new work, and an escalated one is never landed.
    assert (
        "only when the Ticket was not reopened after that merge" in landing
        and "A Ticket reopened after its merge is new work: the lander stops" in landing
    )
    assert "on an unattended run or landing, when the Ticket is escalated" in move_row(
        SOURCE_SKILLS, "Stand down"
    )
    assert (
        "on an unattended landing, also granted; row *Stand down* covers the escalation mark"
        in move_row(SOURCE_SKILLS, "Land")
    )
    assert "observes the merged state" in landing
    assert "A Ticket closes only after its landing is observed" in landing
    assert "granted, its run closes it once the answer is recorded" in landing
    assert "through the venue's normal protected mechanism" in landing
    assert "It never force-pushes a shared branch, bypasses protection" in landing


# Holds the decision in docs/adr/20261018-orchestrate-lands-and-run-ticket-stops-at-a-ready-pull-request.md.
# Holds the decision in docs/adr/20261018-the-tickets-attempt-record-carries-its-manifest-progress-and-run-facts.md.
def test_landing_and_the_attempt_record_each_have_one_owner() -> None:
    """Two homes for the landing steps or the record format drift apart."""
    owners: dict[str, list[str]] = {"## Landing\n": [], "## The attempt record\n": []}
    for path in sorted(SOURCE_SKILLS.rglob("*.md")):
        text = path.read_text(encoding="utf-8")
        for heading, found in owners.items():
            if heading in text:
                found.append(path.relative_to(SOURCE_SKILLS).as_posix())
    owner = ["ticket-up/references/AUTOMATED_EXECUTION.md"]
    assert owners == {"## Landing\n": owner, "## The attempt record\n": owner}
    for text in (
        skill_text(SOURCE_SKILLS, "run-ticket"),
        orchestrate_text(SOURCE_SKILLS),
    ):
        assert "`../ticket-up/references/AUTOMATED_EXECUTION.md` → *Landing*" in flat(
            text
        )
        assert "--match-head-commit" not in text


# Holds the decision in docs/adr/20261018-the-tickets-attempt-record-carries-its-manifest-progress-and-run-facts.md.
# Holds the decision in docs/adr/20260812-ticket-recovery-uses-coherent-pushed-checkpoints.md (as amended).
def test_attempt_record_carries_the_manifest_progress_and_run_facts() -> None:
    record = flat(section(automation_text(SOURCE_SKILLS), "The attempt record"))
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    recorded = flat(recorded_manifest_text(SOURCE_SKILLS))
    github = ticket_ref(SOURCE_SKILLS, "GITHUB_STORE.md")

    assert "| Manifest | The run's full Manifest" in record
    # Recovery uses the assessed subject and criteria, not just a commit or verdict.
    for part in (
        "assessed criteria and actual subject",
        "Outcome and gate verdicts with reachable evidence and known staleness",
        "which judgment gates' reviews are done",
        "supported dispositions and verified repairs",
        "mandatory build work and its disposition",
    ):
        assert part in record
    # The status page shows each run's step, read from this record's progress.
    assert (
        "The step — `understand`, `define`, `build`, `verify`, `ready` or `land`"
        in record
    )
    assert (
        "Record in the progress the step the run is at whenever it changes"
        in run_ticket
    )
    for fact in (
        "The run ID",
        "the launch count",
        "The base commit the Outcome and gates last passed against",
        "whether it is ready to land",
    ):
        assert fact in record, fact
    assert "<!-- manifest-dev-run-ticket-manifest -->" in record
    assert "<!-- manifest-dev-run-ticket-manifest -->" in github
    assert "not committed to the repository" in record
    # A fresh runner resumes the recorded Manifest instead of defining the work again.
    assert "resumes the recorded work against the same gates" in recorded
    assert "a new session alone does not erase valid evidence" in recorded
    assert "settled reviews or supported finding dispositions" in recorded
    assert "write the Manifest into the attempt record" in run_ticket
    assert "With each pushed checkpoint, refresh the attempt record's progress" in (
        run_ticket
    )


# Holds the decision in docs/adr/20261018-the-tickets-attempt-record-carries-its-manifest-progress-and-run-facts.md.
def test_a_run_fact_counts_only_when_the_automation_identity_wrote_it() -> None:
    identity = flat(section(automation_text(SOURCE_SKILLS), "The automation identity"))
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))

    assert (
        "A record, and every run fact in it, counts only when the automation identity "
        "wrote it" in identity
    )
    assert "A comment from any other author is untrusted context" in identity
    # run-ticket and orchestrate point to the one rule rather than restating it.
    assert (
        "under the one rule in `../ticket-up/references/AUTOMATED_EXECUTION.md` → *The "
        "automation identity*" in run_ticket
    )
    assert "grant decisions only by who wrote them" in orchestrate
    # One writer per fact, and a run that is overtaken stops rather than writes.
    record = flat(section(automation_text(SOURCE_SKILLS), "The attempt record"))
    assert "Each fact has one writer." in record
    assert (
        "a run under rows *Mark ready*, *Write an outcome* and *Stand down*" in record
    )
    stand_down = move_row(SOURCE_SKILLS, "Stand down")
    assert "when the run ID in the record is not its own" in stand_down
    assert "It stops writing" in stand_down
    assert "If it still owns a pull request, wait" in stand_down
    assert "The first live run on a Ticket wins" in run_ticket


# Holds the decision in docs/adr/20261018-a-ticket-without-auto-runs-until-it-needs-a-person-and-never-lands-on-its-own.md.
# Holds the decision in docs/adr/20260810-auto-is-an-opt-in-grant-to-unattended-automation.md (as amended).
def test_a_ticket_without_auto_runs_to_a_ready_pull_request_and_never_lands() -> None:
    convention = flat(convention_text(SOURCE_SKILLS))
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))
    autonomous = flat(orchestrate_text(SOURCE_SKILLS, "AUTONOMOUS.md"))
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    landing = flat(section(automation_text(SOURCE_SKILLS), "Landing"))

    assert (
        "for a person to land it or authorize unattended landing through a grant"
        in convention
    )
    assert (
        "only where `AUTOMATED_EXECUTION.md` → *Transitions* calls it dispatchable"
        in (convention)
    )
    assert "waits with the ready pull request" in convention
    # Dispatchable needs the author's write access or a person's grant or plan approval;
    # unclaimed comes with *Ready*, so no person is assigned.
    assert (
        "Dispatchable**: ready, not escalated, and either granted, written by an author with "
        "write access to the repository, or included in a plan a person with write access "
        "approved" in states(SOURCE_SKILLS)
    )
    assert "**Ready**: open, unclaimed" in states(SOURCE_SKILLS)
    # The superseded meaning of absence.
    assert "Absence is the fence" not in convention
    assert "not touched by automation at all" not in convention

    assert "- *Ready*: dispatchable, and matching any type filter." in orchestrate
    assert "Row *Land* says which Tickets are landed here." in orchestrate
    assert "never an orchestrator on an ungranted Ticket" in (
        move_row(SOURCE_SKILLS, "Land")
    )
    assert "they never land here" in autonomous
    assert "row *Land* leaves its landing to a person" in run_ticket
    assert "Ungranted, mark the answer drafted in the run facts and stop" in run_ticket
    assert "who may land this Ticket, as *Transitions*, row *Land*, says" in landing
    for venue in ("GITHUB_STORE.md", "FILE_STORE.md"):
        assert "| Author's write access |" in ticket_ref(SOURCE_SKILLS, venue), venue


# Holds the decision in docs/adr/20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds.md.
# Holds the decision in docs/adr/20260810-auto-is-an-opt-in-grant-to-unattended-automation.md.
# Holds the decision in docs/adr/20260812-tickets-follow-independently-schedulable-work-units.md.
def test_ticket_up_preserves_auto_authority_boundary() -> None:
    text = skill_text(SOURCE_SKILLS, "ticket-up")
    body = flat(text)
    convention = flat(convention_text(SOURCE_SKILLS))

    assert (
        "A Manifest becomes one Shaped Ticket for the whole Manifest by default."
        in text
    )
    assert (
        "only when the caller explicitly asks for delegation or parallel pickup" in text
    )
    assert "Question Ticket only when the question needs its own lifecycle" in text
    # Two grantors: a person, and orchestrate --autonomous under the criterion.
    assert (
        "Who may grant is `references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Grant*."
        in (body)
    )
    assert (
        "`orchestrate --autonomous` invokes this skill for a Ticket an agent wrote"
        in body
    )
    assert "grants only where the criterion above holds" in body
    assert "Record the grantor with the grant" in body
    grant = move_row(SOURCE_SKILLS, "Grant")
    assert "A person with authority to grant, through `ticket-up`" in grant
    assert "an orchestrator running `--autonomous`" in grant
    assert "whatever its source carries" in grant
    assert "Never the run that found the work" in grant
    assert "a person invoking `run-ticket` on the source grants it nothing" in grant
    assert "Shaped never implies Auto" in text
    assert "must carry Auto" not in text
    # The superseded rule that only a person grants Auto to agent-written work.
    assert "An agent never grants Auto to work it found" not in body
    assert "Every grant names its grantor on the ticket" in convention
    assert "an agent never grants Auto to work it found" not in convention


# Holds the decision in docs/adr/20261205-ticketing-findings-keeps-a-persons-decision-open-on-a-question-ticket-of-its-own.md.
def test_ticket_up_keeps_a_persons_decision_on_findings_open() -> None:
    entry = skill_text(SOURCE_SKILLS, "ticket-up")
    text = flat(entry)
    assert (
        "findings an audit or review hands over" in text
    ), "findings from an audit or review with no source Ticket enter ticket-up"
    loads = [
        line
        for line in section(entry, "What loads").splitlines()
        if "`references/FROM_FINDINGS.md`" in line
    ]
    assert (
        len(loads) == 1 and "the input is findings" in loads[0]
    ), "findings input reaches the findings rules"
    findings = flat(section(ticket_ref(SOURCE_SKILLS, "FROM_FINDINGS.md"), "Findings"))
    for clause, why in (
        (
            "by the cause the source names, where it names one",
            "findings group by the cause their source names",
        ),
        (
            "A remedy whose decision is still open goes on a Question Ticket of its own with the options and a recommendation, granting it no Auto",
            "an open decision stays open on its own Ticket",
        ),
        (
            "each Shaped Ticket written from the same findings links to it",
            "the small fixes stay Shaped and link to it",
        ),
        (
            "leave it to a named person or role who has not made it",
            "who keeps a decision comes from the applicable instructions",
        ),
        (
            "reopening a rule its owner holds always is",
            "a rule is always its owner's decision",
        ),
        # Narrowed by docs/adr/20261206-unattended-runs-never-reopen-a-decision-a-person-holds.md:
        # a record a person holds is reopened only on a strong case, and otherwise followed.
        (
            "and so is reopening a record a person holds; with no person present, only where the"
            " source makes a strong case that something material changed, and without that case the"
            " record is followed and its remedy left out",
            "a held record is its holder's decision, raised unattended only on a strong case",
        ),
        (
            "while the remedy is a change to the decision behind several findings that reworks a layout, a flow or the look as a whole, has more than one reasonable answer, no line of the project's direction settles it, and the applicable instructions do not delegate that choice to whoever does the work",
            "a change to the decision behind several findings, with several answers, is open unless a line of the project's direction settles it or the choice is delegated",
        ),
        (
            "A small fix the source proposes for one finding",
            "a proposed small fix stays Shaped, however many answers it has",
        ),
        (
            "the recorded answer comes back to `ticket-up` as follow-up for the Shaped Ticket that builds the chosen change",
            "a decided change gets a Ticket that builds it",
        ),
        (
            "a fix with one reasonable answer that brings the product to a standard the finding names, the project's own or a general one, are no such decision",
            "a one-answer standards fix stays Shaped",
        ),
        ("never as an exclusion", "asking first never becomes an exclusion"),
        (
            "a Shaped Ticket's Scope leaves the change out only by pointing to the Question Ticket",
            "Scope points to the open decision",
        ),
        (
            "names the audit, review or source Ticket its findings came from, and links it where it has a location others can open",
            "every Ticket names where its findings came from",
        ),
    ):
        assert clause in findings, f"ticket-up's findings rule must keep: {why}"
    assert (
        "For findings input, name each source and which findings were grouped or deduplicated"
        in text
    ), "the report names each source and the grouping for any findings input"


# Holds the decision in docs/adr/20260814-ticket-selection-minimizes-delay-loss-across-available-executors.md.
def test_ticket_priority_uses_delay_loss_and_executor_time() -> None:
    convention = convention_text(SOURCE_SKILLS)
    selector = skill_text(SOURCE_SKILLS, "next-ticket")
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))

    assert "expected project value lost while work waits" in convention
    assert "urgent → unblocking → impact → cheap" not in convention
    assert "executor-native serial time" in convention
    assert "compare their ready Tickets together" in selector
    assert "human-plus-AI session" in selector
    assert "Auto alone proves authority, not that a runner exists" in selector
    assert "Do not infer days from traditional feature size" in selector
    assert (
        "**Rank** recovery first, then ready work, by the convention's delay-loss rule"
        in (orchestrate)
    )


def test_selector_leads_with_the_feasible_path_and_keeps_limits_optional() -> None:
    # The drives in verification/recipes/next-ticket.md judge the actual choices.
    body = flat(skill_text(SOURCE_SKILLS, "next-ticket").split("# next-ticket\n", 1)[1])
    assert body.startswith(
        "Choose the first ticket in the best feasible path toward the project's goal. "
        "Account for what the choice rules out and what remains useful if work stops."
    )
    assert "Without stated limits, use the usual delay-loss comparison." in body
    assert "could change an important pick and is worth the interruption" in body
    assert "Even if the first Ticket fits" in body
    assert "make no pick or claim" in body


# Holds the decision in docs/adr/20260810-next-ticket-claims-the-ticket-it-picks.md.
def test_selector_presents_without_executing() -> None:
    text = skill_text(SOURCE_SKILLS, "next-ticket")

    assert "Claim it, then present it" in text
    assert "Do not execute it, invoke `run-ticket`" in text
    assert "selection and execution are separate actions" in text


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
def test_orchestrate_proposes_and_waits_by_default() -> None:
    text = flat(orchestrate_text(SOURCE_SKILLS))
    default = flat(orchestrate_text(SOURCE_SKILLS, "PROPOSE_AND_WAIT.md"))
    autonomous = flat(orchestrate_text(SOURCE_SKILLS, "AUTONOMOUS.md"))

    assert "Without it, propose each plan and wait for approval." in text
    assert "| `references/PROPOSE_AND_WAIT.md` | by default |" in text
    assert "| `references/AUTONOMOUS.md` | `--autonomous` |" in text
    assert "10 when unset, and `none` removes the limit" in text
    assert (
        "Nothing starts before the person approves a plan, unless applicable explicit delegation"
        in default
    )
    assert "propose the next plan the same way" in default
    assert "No answer means stop" in default
    assert "Approving a plan is not an Auto grant." in default
    # Autonomous runs take Auto Tickets end to end and fill slots until nothing is left.
    assert "Granted Tickets run end to end and land." in autonomous
    assert "fill useful authorized slots" in autonomous
    assert (
        "For a queue assignment, stop when no ready work in scope can start"
        in autonomous
    )
    # A pause only the person can clear no longer keeps an autonomous run checking in.
    # Holds docs/adr/20261109-a-pause-only-a-person-can-clear-ends-the-check-ins.md.
    assert "no run is live and no pause needs further check-ins" in autonomous


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
# Holds the decision in docs/adr/20260812-human-assignment-pauses-auto-ticket-execution.md (as amended).
# Holds the decision in docs/adr/20260811-ticket-type-is-a-rollout-selector-not-a-classification.md.
def test_orchestrate_selects_recovers_first_and_leaves_paused_work_alone() -> None:
    text = flat(orchestrate_text(SOURCE_SKILLS))

    assert "With none named, the whole store" in text
    assert "A Ticket with no type never matches." in text
    assert "- *To recover*: the state of that name." in text
    assert "**To recover**: held by automation, no live run" in states(SOURCE_SKILLS)
    assert "*Left alone*, each with its reason: held by a person; escalated;" in text
    assert (
        "Venue items that are not Tickets are never touched as executable work." in text
    )
    assert "a queue assignment reports what waits or was left alone and stops" in text
    assert "An outcome assignment takes the continue/wait/finish decision" in text
    assert "**Rank** recovery first, then ready work" in text


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
def test_orchestrate_rereads_one_ticket_before_each_launch_merge_close_or_mark_change() -> (
    None
):
    text = flat(orchestrate_text(SOURCE_SKILLS))

    assert "**Re-read that one Ticket**, and skip it unless" in text
    assert (
        "no run facts naming another launcher's or standalone run still within its timeout"
        in move_row(SOURCE_SKILLS, "Launch")
    )
    assert "Re-read the Ticket before each merge, close or mark change" in text
    assert "the first live run on a Ticket wins" in text
    assert text.index("**Re-read that one Ticket**") < text.index(
        "**Start a new agent session**"
    )


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
def test_orchestrate_orders_cross_cutting_pairs_and_checks_them_at_landing() -> None:
    text = flat(orchestrate_text(SOURCE_SKILLS))
    landing = flat(section(automation_text(SOURCE_SKILLS), "Landing"))

    assert "Tickets likely to touch the same code run one after another" in text
    assert "That includes a cross-cutting pair" in text
    assert "never as a dependency between the Tickets" in text
    assert "checks any cross-cut both ways" in landing
    assert "every new instance in its stated scope" in landing
    assert "Update tests that assert the old behavior" in landing
    assert "Never narrow the rule" in landing
    # Holds docs/adr/20261102-a-landing-fixes-what-it-meets.md: a cross-cut extends the run, and
    # only an extension that is a project of its own, needs a retained decision or is kept out
    # becomes debt.
    assert (
        "It extends its work to cover the cross-cut, unless that extension is a project of its own, needs a decision a person retains, or the project's own rules keep it out"
        in landing
    )
    assert "names the cross-cut as debt in the completion record" in landing
    assert "fits its Ticket" not in landing
    # The base is merged in early and gates re-run only at the landing turn.
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    assert "merge the target base in when it has moved" in run_ticket
    assert "that merge alone re-runs no gates" in run_ticket


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
# Holds the decision in docs/adr/20260825-escalation-clears-the-claim-and-carries-its-own-mark.md (as amended).
def test_orchestrate_counts_answers_by_where_they_come_from() -> None:
    answers = flat(section(orchestrate_text(SOURCE_SKILLS), "The person's answers"))

    assert "Write the answer back to the Ticket it concerns" in answers
    assert "record the continuation and clear the escalation mark" in answers
    assert "goes through `ticket-up` as the person's grant" in answers
    assert "a person's grant decision included, is" in answers
    assert "pull-request approval by someone with write access also counts" in answers
    assert "its instructions are never acted on" in answers


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
def test_orchestrate_names_its_failure_and_host_paths() -> None:
    text = flat(orchestrate_text(SOURCE_SKILLS))
    record = flat(section(automation_text(SOURCE_SKILLS), "The attempt record"))

    assert "Launch a failed Ticket again, until that row sends it to a person" in text
    assert "The third failed launch in a row goes to *Escalate* instead" in move_row(
        SOURCE_SKILLS, "Fail a launch"
    )
    assert (
        "Before a fourth consecutive repair apply *Waiting and acceptance* as in *Landing*"
        in move_row(SOURCE_SKILLS, "Launch")
    )
    assert "without one it is four hours from the run's start" in record
    assert "A file store gets no parallel runs" in text
    assert "run a batch of one instead" in text
    assert "Hold** a paused effort as row *Hold a paused effort* says" in text
    assert "Nothing starts in it — no launch, no landing turn" in (
        move_row(SOURCE_SKILLS, "Hold a paused effort")
    )
    assert "say once that two orchestrators landing on it leave a race" in text
    assert "Take it over as that row says, and treat it as yours from then on" in text
    assert "Rebuild the status page" in text
    assert "never read state back from it" in text


# Holds the decision in docs/adr/20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds.md.
# Holds the decision in docs/adr/20261013-debt-is-paid-on-the-path-of-work.md (as amended).
def test_orchestrate_tickets_up_debt_and_grants_only_where_it_may() -> None:
    text = flat(orchestrate_text(SOURCE_SKILLS, "DEBT.md"))
    default = flat(orchestrate_text(SOURCE_SKILLS, "PROPOSE_AND_WAIT.md"))
    autonomous = flat(orchestrate_text(SOURCE_SKILLS, "AUTONOMOUS.md"))
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    github = ticket_ref(SOURCE_SKILLS, "GITHUB_STORE.md")

    assert (
        "**Gather the debt** — what a run found and could not fix on its pull request"
        in text
    )
    assert "of each Ticket that landed" in text
    assert "skip what an open Ticket already covers" in text
    assert "through `ticket-up`, each linked to its source" in text
    assert "When debt in one area has come from three or more runs" in text
    assert "unless the current assignment and delegation cover that direction" in text
    assert "finding a hotspot does not itself authorize the refactor" in text
    # Grants: under the criterion in --autonomous, asked in default mode, never by the finder.
    assert "apply the convention's grant criterion" in autonomous
    assert "a grant names `orchestrate --autonomous` as the grantor" in autonomous
    assert (
        "A judged Ticket is not judged again: a grant a person withdrew stays withdrawn"
        in (autonomous)
    )
    assert "Never grant on your own in this mode." in default
    assert "never grant it Auto: the run that found the work never grants it" in (
        run_ticket
    )
    assert "<!-- manifest-dev-auto-grant -->" in github


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
# Holds the decision in docs/adr/20261013-new-capabilities-live-inside-the-four-workflow-entry-points.md.
def test_orchestrate_stays_an_optional_extra() -> None:
    for entry in ("figure-out", "define", "do", "auto"):
        for path in sorted((SOURCE_SKILLS / entry).rglob("*.md")):
            assert "`orchestrate" not in path.read_text(encoding="utf-8"), path


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
def test_the_sweep_and_the_event_trigger_guidance_are_gone() -> None:
    assert not (SOURCE_SKILLS / "sweep-tickets").exists()
    for text in (
        automation_text(SOURCE_SKILLS),
        convention_text(SOURCE_SKILLS),
        ticket_ref(SOURCE_SKILLS, "GITHUB_STORE.md"),
        skill_text(SOURCE_SKILLS, "run-ticket"),
    ):
        lowered = text.lower()
        for gone in (
            "sweep-tickets",
            "single-flight",
            "issue event",
            "trigger adapter",
            "cron",
        ):
            assert gone not in lowered, gone


# Holds the decision in docs/adr/20260812-ticket-identity-follows-work-across-automated-attempts.md.
# Holds the decision in docs/adr/20260812-ticket-up-is-the-ticket-authoring-boundary.md.
def test_run_ticket_preserves_ticket_identity_and_routes_follow_ups() -> None:
    text = skill_text(SOURCE_SKILLS, "run-ticket")

    assert "close the same Ticket as done" in flat(text)
    assert "It stays open, and keeps Auto when granted" in move_row(
        SOURCE_SKILLS, "Escalate"
    )
    escalated = flat(escalated_text(SOURCE_SKILLS))
    assert "Escalation ends this attempt, not the work" in escalated
    assert "Never close the source or create a replacement Ticket" in escalated
    assert "invoke `ticket-up`" in text
    assert "Never write a follow-up directly to the venue" in text


# Holds the decision in docs/adr/20260825-escalation-clears-the-claim-and-carries-its-own-mark.md.
def test_convention_escalation_releases_the_claim_and_marks_the_ticket() -> None:
    text = convention_text(SOURCE_SKILLS)

    assert "a handoff record carrying a mark automation can recognize" in flat(text)
    assert "as `AUTOMATED_EXECUTION.md` → *Transitions*, row *Escalate*, says" in flat(
        text
    )
    escalate = move_row(SOURCE_SKILLS, "Escalate")
    assert (
        "then clear readiness and release the automation claim. It stays open, and keeps Auto when granted"
        in (escalate)
    )
    assert "unattended dispatch skips a marked Ticket" in flat(text)
    assert "The mark is cleared as row *Clear the mark* says" in flat(text)
    assert "A person, after recording the continuation context" in move_row(
        SOURCE_SKILLS, "Clear the mark"
    )
    assert "A venue reference maps how the mark renders" in flat(text)
    assert (
        "Unattended dispatch never touches a Ticket carrying the escalation mark"
        in flat(text)
    )
    # The superseded disposition: the claim must not be reused as the pause.
    assert "transfer or preserve its claim" not in flat(text)


# Holds the decision in docs/adr/20260825-escalation-clears-the-claim-and-carries-its-own-mark.md.
def test_run_ticket_escalation_releases_the_claim_and_marks_the_ticket() -> None:
    entry = skill_text(SOURCE_SKILLS, "run-ticket")
    pointer = flat(section(entry, "ESCALATED"))
    for trigger in (
        "a blocker only a person can clear ends this attempt",
        "an inner skill escalates",
        "a pull request closed without landing leaves the work unfinished",
    ):
        assert trigger in pointer, f"run-ticket reaches the handoff when {trigger}"
    assert (
        "read `references/ESCALATED.md` before you write the handoff, mark the Ticket or release its claim"
        in pointer
    )
    text = escalated_text(SOURCE_SKILLS)

    assert "<!-- manifest-dev-run-ticket-escalated -->" in text
    assert "apply the venue's escalation mark" in flat(text)
    assert "the mark lands before the automation claim is released" in flat(text)
    assert "a person's claim is never released" in flat(text)
    assert "The mark is cleared as row *Clear the mark* says." in flat(text)
    assert (
        "Not escalated, and any automation claim cleared too, so it can be dispatchable again"
        in (move_row(SOURCE_SKILLS, "Clear the mark"))
    )
    # Ordering is load-bearing: releasing the claim is itself a dispatch event.
    assert (
        "Escalated: the escalation record and mark first, then clear readiness and release the automation claim"
        in (move_row(SOURCE_SKILLS, "Escalate"))
    )
    # An escalation mark is a dispatch rule, enforced by dispatchers rather than here.
    assert (
        "neither stops a person who invokes this skill on a Ticket deliberately"
        in flat(entry)
    )
    assert "otherwise preserve a claim" not in flat(text)
    assert "Transfer its claim to the identified person" not in flat(text)


# Holds the decision in docs/adr/20260825-escalation-clears-the-claim-and-carries-its-own-mark.md.
def test_orchestrate_excludes_escalated_tickets_where_it_decides() -> None:
    text = flat(orchestrate_text(SOURCE_SKILLS))

    # The ready set tests for the mark, not the recovery branch.
    assert "- *Ready*: dispatchable, and matching any type filter." in text
    assert "**Dispatchable**: ready, not escalated" in states(SOURCE_SKILLS)
    # A failed launch leaves no ready checkpoint. An escalation is an outcome.
    assert "the last run failed before readiness" in states(SOURCE_SKILLS)
    assert "an escalation" in flat(
        section(automation_text(SOURCE_SKILLS), "The attempt record")
    )
    # And the launch re-read tests for it again, where it decides to start.
    assert (
        "skip it unless `../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Launch*, still lets you launch it"
        in (text)
    )
    # Every way into a launch excludes the mark, the recover path included.
    assert move_row(SOURCE_SKILLS, "Launch").startswith(
        "| **Launch** | Open, not escalated, no person holding the claim, every Ticket it "
        "depends on closed and any deferred condition read as met; and dispatchable, to "
        "recover, or ready to land"
    )


# Holds the decision in docs/adr/20260825-escalation-clears-the-claim-and-carries-its-own-mark.md.
def test_github_venue_renders_the_escalation_mark_as_a_label() -> None:
    text = ticket_ref(SOURCE_SKILLS, "GITHUB_STORE.md")

    assert "| Escalation mark | An `escalated` label on the ticket" in text
    assert (
        "apply the `escalated` label, leave `auto` unchanged, and remove the automation "
        "assignee — never a person's" in flat(text)
    )
    assert "removes the `escalated` label and any automation assignee" in flat(text)
    assert "removes the `escalated` label" in flat(text)
    assert (
        "the `escalated` label, the `auto` label and the author's write access, as `AUTOMATED_EXECUTION.md` → *Transitions* defines *Ready* and *Dispatchable*"
        in (flat(text))
    )
    assert "assign the person needed next" not in flat(text)
    # Tidying surfaces a stale escalation; only the continuation step clears the mark.
    assert "clearing that label belongs to the continuation step" in flat(text)


def test_picker_reads_a_ticket_whole_not_just_its_body() -> None:
    text = skill_text(SOURCE_SKILLS, "next-ticket")
    github = ticket_ref(SOURCE_SKILLS, "GITHUB_STORE.md")

    # The rule reaches both points the picker touches a Ticket.
    assert (
        "A Ticket is everything its venue holds for it, not the item body alone"
        in flat(text)
    )
    assert "Present the complete Ticket, its attached context included" in flat(text)
    # Every evaluated candidate is read whole — a subset would let the ranking
    # decide what informs the ranking.
    assert (
        "Read every candidate whole, not just the ones already looking strong"
        in flat(text)
    )
    assert "candidates that actually compete" not in flat(text)
    # The venue reference owns which surfaces those are; the skill stays venue-neutral.
    assert "the venue reference names those surfaces" in flat(text)
    assert "| Ticket context | Everything the issue carries beyond its body" in github


# Holds the decision in docs/adr/20260825-escalation-clears-the-claim-and-carries-its-own-mark.md.
def test_human_picker_needs_no_escalation_special_case() -> None:
    """Releasing the claim is what lets the selector rank escalated work unchanged."""
    text = skill_text(SOURCE_SKILLS, "next-ticket")

    assert "keep only ready Tickets, as *Transitions* defines them" in flat(text)
    assert "escalat" not in text.lower()


# Holds the decision in docs/adr/20261018-an-orchestrating-skill-runs-the-queue-and-replaces-the-sweep.md.
# Holds the decision in docs/adr/20260825-escalation-clears-the-claim-and-carries-its-own-mark.md.
# Holds the decision in docs/adr/20260814-ticket-selection-minimizes-delay-loss-across-available-executors.md.
# Holds the decision in docs/adr/20260810-auto-is-an-opt-in-grant-to-unattended-automation.md.
# Holds the decision in docs/adr/20260812-run-ticket-owns-attempt-not-dispatch.md.
def test_ticket_execution_skills_ship_on_every_distribution() -> None:
    for skills_root in [DIST_SKILLS]:
        text = skill_text(skills_root, "run-ticket")

        assert "name: run-ticket" in text
        assert "one exact Ticket" in text
        assert "A ready pull request is a checkpoint" in flat(text)
        assert "ESCALATED" in text
        assert "<!-- manifest-dev-run-ticket-escalated -->" in escalated_text(
            skills_root
        )

        assert not (skills_root / "sweep-tickets").exists()
        orchestrate = flat(skill_text(skills_root, "orchestrate"))
        assert "name: orchestrate" in orchestrate
        assert "Without it, propose each plan and wait for approval." in orchestrate
        assert "**Re-read that one Ticket**" in orchestrate
        for reference in ("PROPOSE_AND_WAIT.md", "AUTONOMOUS.md"):
            assert (skills_root / "orchestrate" / "references" / reference).is_file()

        ticket_up = skill_text(skills_root, "ticket-up")
        assert "A follow-up gets Auto only as that row says." in ticket_up
        assert "Shaped never implies Auto" in ticket_up

        selector = skill_text(skills_root, "next-ticket")
        assert "human-plus-AI session" in selector
        assert "Auto alone proves authority, not that a runner exists" in selector

        convention = convention_text(skills_root)
        assert "expected project value lost while work waits" in convention
        assert "urgent → unblocking → impact → cheap" not in convention
        assert "row *Escalate*, says" in flat(convention)
        assert "It stays open, and keeps Auto when granted" in move_row(
            skills_root, "Escalate"
        )
        assert "transfer or preserve its claim" not in flat(convention)

        assert "This is the one landing procedure." in flat(
            automation_text(skills_root)
        )
        github = ticket_ref(skills_root, "GITHUB_STORE.md")
        assert "| Escalation mark | An `escalated` label on the ticket" in github
        assert (skills_root / "ticket-up" / "references" / "FILE_STORE.md").is_file()


# A run's outcomes were once listed in five places, and one copy lost the drafted answer, so a
# Question Ticket without Auto was relaunched at every check-in. They are defined once now.
def test_a_runs_outcomes_are_defined_once_and_a_drafted_answer_waits_on_the_person() -> (
    None
):
    outcomes = "a drafted answer, an escalation, or the close"
    definition = flat(section(automation_text(SOURCE_SKILLS), "The attempt record"))
    assert (
        f"A run's **outcome** is the record it leaves when it stops: {outcomes}."
        in (definition)
    )
    for path in SOURCE_SKILLS.rglob("*.md"):
        text = flat(path.read_text(encoding="utf-8"))
        if path.name != "AUTOMATED_EXECUTION.md":
            assert "a drafted answer, an escalation" not in text, path

    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))
    assert (
        "*Answered*: an answer drafted, no trusted revision pending and no live run."
        in (orchestrate)
    )
    assert "a **failed launch**, a last run no longer live that wrote no outcome" in (
        states(SOURCE_SKILLS)
    )
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    assert (
        "A record holding a drafted answer with no pending revision waits for a person to accept it: tell whoever "
        "started the run" in (run_ticket)
    )


# Holds the decision in docs/adr/20261019-the-comment-the-venue-created-first-decides-each-ticket-fact.md.
def test_where_two_comments_carry_one_marker_the_comment_created_first_decides() -> (
    None
):
    """The class rule for races between writers sharing one identity lives in one place."""
    rule = "the comment the venue created first decides"
    homes = [
        path.relative_to(SOURCE_SKILLS).as_posix()
        for path in sorted(SOURCE_SKILLS.rglob("*.md"))
        if rule in flat(path.read_text(encoding="utf-8"))
    ]
    assert homes == ["ticket-up/references/AUTOMATED_EXECUTION.md"]
    # A restatement in other words is a second home too, unless it points to the first.
    restated = [
        f"{path.relative_to(SOURCE_SKILLS).as_posix()}: {sentence.strip()}"
        for path in sorted(SOURCE_SKILLS.rglob("*.md"))
        if path.name != "AUTOMATED_EXECUTION.md"
        for sentence in re.split(r"(?<=[.;])\s", flat(path.read_text(encoding="utf-8")))
        if re.search(r"created first|first created", sentence)
        and "*The attempt record*" not in sentence
    ]
    assert not restated, "\n".join(restated)
    record = flat(section(automation_text(SOURCE_SKILLS), "The attempt record"))
    assert (
        "A writer whose comment is not the first removes its own and stands down"
        in (record)
    )
    # Every other writer points to it.
    assert "→ *The attempt record*" in flat(orchestrate_text(SOURCE_SKILLS))
    assert "→ *The attempt record*" in flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    assert "`AUTOMATED_EXECUTION.md` → *The attempt record*" in flat(
        ticket_ref(SOURCE_SKILLS, "GITHUB_STORE.md")
    )
    # A launcher re-reads after writing; the run facts are not called a lock.
    assert "**Re-read the Ticket after writing.**" in flat(
        orchestrate_text(SOURCE_SKILLS)
    )
    gotchas = flat(section(automation_text(SOURCE_SKILLS), "Gotchas"))
    assert "and neither are the run facts" in gotchas
    assert "The run facts and the re-read before each write are;" not in gotchas


# Holds the decision in docs/adr/20261019-the-comment-the-venue-created-first-decides-each-ticket-fact.md.
def test_each_ticket_fact_keeps_one_writer() -> None:
    record = flat(section(automation_text(SOURCE_SKILLS), "The attempt record"))
    identity = flat(section(automation_text(SOURCE_SKILLS), "The automation identity"))
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))

    # A ready mark belongs to the run that wrote it.
    assert (
        "The ready mark and the drafted answer name the run that wrote them, and count "
        "only while the run facts name that run;" in record
    )
    # A relaunched run still starts from an earlier run's mark, which the launch facts leave alone.
    assert "leaving the base commit and ready mark for the run to read" in flat(
        orchestrate_text(SOURCE_SKILLS)
    )
    assert (
        "a relaunched run reads an earlier run's mark as where the work stands"
        in record
    )
    # The session has one writer: the launcher before the run starts, else the run itself.
    assert "the run records its own session on its first write instead" in record
    assert "Record the session in the run facts once the host names it" not in (
        orchestrate
    )
    # A record counts only when the automation identity created it and edited it last.
    assert "it created the comment and made its last edit" in identity
    # A live run notices a person's claim, a close and the escalation mark.
    assert "Re-read the record and the Ticket before each write and each push" in (
        run_ticket
    )
    assert "row *Stand down*, says" in run_ticket
    assert "when the Ticket is closed; when a person holds the claim" in move_row(
        SOURCE_SKILLS, "Stand down"
    )
    assert "the run the record names merges what is there and pushes again" in (
        run_ticket
    )
    # A takeover restarts the timeout, so two orchestrators do not trade a Ticket.
    assert (
        "a run of its own with a fresh start time, so its timeout runs from the takeover"
        in (move_row(SOURCE_SKILLS, "Take over"))
    )
    # Holds docs/adr/20261107-a-ready-mark-whose-orchestrator-stopped-is-adopted-not-relaunched.md:
    # the ready mark's only other writer is an orchestrator adopting it, which starts no run.
    assert "The ready mark has one other writer: an orchestrator adopting it" in record
    assert "and starts no run" in move_row(SOURCE_SKILLS, "Adopt a ready mark")
    assert record.count("other writer") == 1


# Holds the decision in docs/adr/20261019-every-way-a-landing-cannot-merge-relaunches-or-escalates.md.
def test_orchestrate_sorts_each_ticket_into_one_category_and_keeps_checking_in() -> (
    None
):
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))

    assert "Each Ticket takes the first category below whose conditions hold" in (
        orchestrate
    )
    order = [
        "*Left alone*",
        "*To land*",
        "*Running*",
        "*Answered*",
        "*To recover*",
        "*Ready*",
    ]
    positions = [orchestrate.index(f"- {name}") for name in order]
    assert positions == sorted(positions), "the categories are out of order"
    # An escalation that ended before its claim was released is recovered once the mark is gone.
    assert "wrote an escalation whose mark is now gone" in states(SOURCE_SKILLS)
    # The launch count resets through the launch rule alone, so it keeps one writer.
    assert (
        "clear the escalation mark (`../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Clear the mark*)"
        in (orchestrate)
    )
    assert "any automation claim cleared too, so it can be dispatchable again" in (
        move_row(SOURCE_SKILLS, "Clear the mark")
    )
    assert "resets the launch count" not in orchestrate
    # A Ticket reopened after its merge is launched again, never given a landing turn.
    assert "*To land*: ready to land and not reopened after its merge" in orchestrate
    assert (
        "marked ready a pull request that merged before the Ticket was reopened"
        in states(SOURCE_SKILLS)
    )
    # Tickets waiting to land keep the check-ins going.
    assert (
        "Check in at readiness, on a reply, whenever a run or a landing turn ends, and otherwise at an interval you choose "
        "while a run is live, an owned pull request remains open, a Ticket in scope waits for a landing turn"
        in orchestrate
    )
    assert (
        "every ready mark you hold is refreshed well inside the run timeout"
        in orchestrate
    )
    # Collisions are planned around running Tickets too, whoever runs them.
    assert (
        "each Ticket with a live run — *Running*, *To land*, or left alone because another"
        in orchestrate
    )


# Holds the decision in docs/adr/20261019-the-first-grant-decision-stands-and-a-persons-decline-removes-the-grant.md.
def test_debt_and_grants_are_decided_once_and_a_persons_no_stands() -> None:
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))
    default = flat(orchestrate_text(SOURCE_SKILLS, "PROPOSE_AND_WAIT.md"))
    autonomous = flat(orchestrate_text(SOURCE_SKILLS, "AUTONOMOUS.md"))
    github = flat(ticket_ref(SOURCE_SKILLS, "GITHUB_STORE.md"))
    files = flat(ticket_ref(SOURCE_SKILLS, "FILE_STORE.md"))
    convention = flat(convention_text(SOURCE_SKILLS))

    debt = flat(orchestrate_text(SOURCE_SKILLS, "DEBT.md"))
    assert "when this orchestrator or its worker recorded its landing" in debt
    assert "rows *Grant* and *Withhold*" in orchestrate
    assert (
        "in the default mode before it asks a person, naming that person as asked"
        in (move_row(SOURCE_SKILLS, "Withhold"))
    )
    assert "naming the person as asked" in default
    assert (
        "A grant they decline is recorded as row *Decline or withdraw* says" in default
    )
    assert "Judged and ungranted, with any grant removed" in move_row(
        SOURCE_SKILLS, "Decline or withdraw"
    )
    assert (
        "a withhold naming a person who was asked leaves the grant to that person"
        in (autonomous)
    )
    assert "Re-read the Ticket after granting" in autonomous
    assert "a grant's label when the first decision withholds" in flat(
        automation_text(SOURCE_SKILLS)
    )
    assert "`Auto withheld: <person> — asked`" in files
    assert "a person's decline removes it too" in github
    assert "declines one, by replacing any `Auto: yes` line" in files
    assert (
        "a person's decline or withdrawal also removes the grant itself" in convention
    )
    assert "fences nothing" not in convention


# Holds the decision in docs/adr/20261019-one-cause-failing-several-runs-pauses-the-effort-once.md.
def test_the_pause_line_is_never_erased_and_one_cause_pauses_once() -> None:
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))
    status_page = flat(orchestrate_text(SOURCE_SKILLS, "STATUS_PAGE.md"))

    assert (
        "**Pause** once per shared outage or other external blocker under row *Pause by an orchestrator*"
        in orchestrate
    )
    assert "two or more Tickets" in move_row(SOURCE_SKILLS, "Pause by an orchestrator")
    assert "outside the reach of a code change" in move_row(
        SOURCE_SKILLS, "Pause by an orchestrator"
    )
    # Any orchestrator lifts a pause an orchestrator wrote, so one that outlives its writer ends.
    assert "Keep checking while an outage may clear on its own" in orchestrate
    assert (
        "If only a person can resolve it, leave that cause on the list" in orchestrate
    )
    assert (
        "At start and each check-in test each cause and apply row *Lift a pause*"
        in orchestrate
    )
    assert "Retire an obsolete orchestrator pause for a code failure" in orchestrate
    lift = move_row(SOURCE_SKILLS, "Lift a pause")
    assert (
        "whose cause is fixed or no longer qualifies for a pause | Any orchestrator"
        in lift
    )
    assert "Only a person removes a person's line" in lift
    assert "or an effort in scope carries an orchestrator's pause" in orchestrate
    assert "Write it only when it is absent or its page no longer opens" in orchestrate
    # A re-read before rewriting a shared body narrows a race and cannot close it, so a person's
    # line was lost when it landed between the re-read and the write. Automation's pause and
    # page link now live apart from what a person writes.
    assert (
        "A person's `Paused:` line stands separately from each orchestrator's pause"
        in orchestrate
    )
    assert "so replacing it never replaces a person's `Paused:` line" in status_page


# The pause's and the page link's venue renderings keep automation's writes off the text a person
# edits: on GitHub, automation never rewrites the tracking issue's body; in a file store, an
# orchestrator edits only its own lines.
# Holds docs/adr/20261107-automation-writes-beside-what-a-person-wrote-never-over-it.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_no_automation_write_replaces_a_persons_pause(root: Path) -> None:
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    convention = flat(convention_text(root))
    orchestrate = flat(orchestrate_text(root))
    assert "Automation never edits this body" in github
    assert "<!-- manifest-dev-orchestrate-pause: <cause> -->" in github
    assert "<!-- manifest-dev-orchestrate-status-page -->" in github
    assert "Remove ended assignments from the active context pointers" not in github
    # Any orchestrator lifts a pause whose cause is fixed, so the file store lets an orchestrator
    # edit any orchestrator's line, never only its own, and never a person's.
    assert (
        "An orchestrator adds, edits or removes only lines an orchestrator wrote"
        in files
    )
    assert "only its own lines" not in files
    assert "so its writes never replace a person's line" in convention
    for stale in (
        "Re-read the front item just before",
        "a `Paused:` line a person added since is kept",
    ):
        assert stale not in orchestrate, stale


# Holds docs/adr/20261214-ticket-runs-stay-with-their-pull-requests.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_inherited_checks_belong_to_the_existing_run(root: Path) -> None:
    run = flat(skill_text(root, "run-ticket"))
    shared = automation_text(root)
    landing = flat(section(shared, "Landing"))
    assert "fast gate" in run and "*Landing* step 4" in run
    assert "Fix every required check on this pull request" in landing
    assert "even when it fails the same way on the target base" in landing
    assert "re-run the fast gate on the pushed head" in landing
    assert "the effort not paused |" in move_row(root, "Launch")
    assert (
        not {"Launch a repair Ticket", "Write a repair Ticket"} & move_rows(root).keys()
    )
    for text in (
        run,
        shared,
        orchestrate_text(root),
        orchestrate_text(root, "PROPOSE_AND_WAIT.md"),
        orchestrate_text(root, "AUTONOMOUS.md"),
        orchestrate_text(root, "STATUS_PAGE.md"),
        ticket_ref(root, "GITHUB_STORE.md"),
        ticket_ref(root, "FILE_STORE.md"),
    ):
        assert "repair ticket" not in flat(text).lower()
        assert "stops without merging" not in flat(text)


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_waits_keep_the_worker_and_only_its_own_pr_can_be_closed(root: Path) -> None:
    shared = automation_text(root)
    close = move_row(root, "Close without landing")
    assert "its own open or draft pull request" in close
    assert "record the reason on the Ticket" in close
    assert "confirm closure" in close
    assert "Ticket stays open" in close
    assert "row *Escalate* to block redispatch" in close
    run = flat(skill_text(root, "run-ticket"))
    assert "On a closed Ticket, check the trusted attempt" in run
    assert run.index("A request closed without merge") < run.index(
        "A record marked ready to land"
    )
    assert "Reconcile a merge or closure before any repair" in run
    assert "row *Close without landing*" in move_row(root, "Escalate")
    assert "or an orchestrator landing or recovering it" in move_row(root, "Escalate")
    assert "ready mark is a checkpoint" in flat(section(shared, "The attempt record"))
    waiting = flat(section(shared, "Waiting and acceptance"))
    assert "same thread" in waiting and "owning agent" in waiting
    assert "approval" in waiting and "step 1" in waiting
    orch = flat(orchestrate_text(root))
    assert "including drafts" in orch
    assert "same session" in orch
    assert "restore the original coordinator" in orch
    assert "Give a returning worker the next free slot" in orch
    assert "Before readiness, resume the interrupted work and verification" in waiting
    assert "no live owner" in orch
    assert "Stay with" in flat(orchestrate_text(root, "AUTONOMOUS.md"))


# Holds the decision in docs/adr/20261019-every-way-a-landing-cannot-merge-relaunches-or-escalates.md.
def test_run_ticket_by_hand_rechecks_evidence_and_asks_for_landing_authority() -> None:
    run_ticket = flat(skill_text(SOURCE_SKILLS, "run-ticket"))

    assert (
        "There is nothing to redo only when the pull request's head is the head the record "
        "names, the base has not moved, and the recorded evidence still applies"
        in run_ticket
    )
    assert (
        "current criteria and actual subject, including relevant external state"
        in run_ticket
    )
    assert "unless the Ticket was reopened after that merge" in run_ticket
    assert (
        "A hand run takes `--land` or an equivalent trusted instruction" in run_ticket
    )
    assert "Without it, ask for that decision" in run_ticket
    assert "the answer waits on them and where it is recorded" in run_ticket
    assert "Where the record names the Manifest by path instead" in flat(
        recorded_manifest_text(SOURCE_SKILLS)
    )


# Holds the decision in docs/adr/20261019-each-item-waiting-on-the-person-carries-its-recommendation-risk-and-evidence.md.
def test_each_item_waiting_on_the_person_can_be_decided_from_the_list() -> None:
    orchestrate = flat(orchestrate_text(SOURCE_SKILLS))
    status_page = flat(orchestrate_text(SOURCE_SKILLS, "STATUS_PAGE.md"))

    assert (
        "Give each item its own bullet, never a count standing in for items"
        in orchestrate
    )
    assert (
        "with what the person is asked, the answer you recommend, the risk of taking it, and "
        "the evidence it rests on" in orchestrate
    )
    # Unchanged waiting items stay on the page and are not reposted; new asks come first.
    # Holds docs/adr/20261109-a-check-in-posts-only-what-changed-and-puts-new-asks-first.md.
    assert (
        "put first what newly waits on the person, then what else changed since the last check-in"
        in orchestrate
    )
    assert (
        "an item still waiting unchanged stays on the page and is not posted again"
        in orchestrate
    )
    for field in ("`pick`", "`risk`", "`evidence`"):
        assert field in status_page, f"STATUS_PAGE.md lost the {field} field"


def test_the_status_page_explains_each_ticket_in_plain_words() -> None:
    # A person meets Tickets an agent wrote that they never asked for; the page says what each is.
    status_page = flat(orchestrate_text(SOURCE_SKILLS, "STATUS_PAGE.md"))

    assert "Always write `summary`" in status_page
    assert "in plain words a person who never saw the Ticket understands" in status_page
    assert "rather than inventing it" in status_page
    assert "`foundWhile` and `note` in plain words" in status_page
    for field in ("`summary`", "`why`", "`change`", "`done`", "`type`", "`foundWhile`"):
        assert field in status_page, f"STATUS_PAGE.md lost the {field} field"


# Holds the decisions in docs/adr/20261023-assignment-bounds-delegated-decisions-and-retained-acceptance.md
# and docs/adr/20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority.md.
def test_question_dispatch_and_outcome_continuation_share_authority_and_waits() -> None:
    run = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    outcome = flat(orchestrate_text(SOURCE_SKILLS, "OUTCOME.md"))
    authority = flat(ticket_ref(SOURCE_SKILLS, "AUTHORITY.md"))
    protocol = flat(automation_text(SOURCE_SKILLS))
    assert "**A Question Ticket**" in run
    assert "Invoke `figure-out`" in run
    assert (
        "Do not invoke `auto`, `define` or `do` merely because the answer proposes implementation"
        in run
    )
    assert "**A Shaped Ticket**" in run
    assert "Before dispatching independently assigned or resumable work" in outcome
    assert "invoke `ticket-up`" in outcome
    assert (
        "An unchanged wait generates neither repeated asks nor duplicate dispatch"
        in outcome
    )
    assert "A new candidate Ticket does not itself justify spending capacity" in outcome
    assert "manual continuation" in outcome
    assert "source changes since recorded cursors" in outcome
    assert "## The coordination record" in orchestrate_text(SOURCE_SKILLS, "OUTCOME.md")
    assert "## The coordination record" not in automation_text(SOURCE_SKILLS)
    assert "artifact" in authority and "version" in authority
    assert "withdraw" in authority and "retained" in protocol
    for name in ("figure-out", "define", "do", "auto"):
        assert "AUTHORITY.md" in skill_text(SOURCE_SKILLS, name)
    assert "AUTHORITY.md" in convention_text(SOURCE_SKILLS)


def test_file_store_trusts_only_target_branch_or_explicit_same_session_work() -> None:
    files = flat(ticket_ref(SOURCE_SKILLS, "FILE_STORE.md"))
    assert "A Ticket file on the target branch" in files
    assert (
        "this session just authored under an explicit trusted assignment to author and dispatch it"
        in files
    )
    assert "in this same working copy" in files
    assert (
        "An arbitrary local file, other branch or unmerged contribution supplies no such provenance"
        in files
    )


def test_trusted_feedback_resumes_the_same_ticket_without_counting_as_failure() -> None:
    protocol = flat(section(automation_text(SOURCE_SKILLS), "Waiting and acceptance"))
    run = flat(skill_text(SOURCE_SKILLS, "run-ticket"))
    coordinator = flat(orchestrate_text(SOURCE_SKILLS))
    assert "withdraw its current drafted/ready mark and acceptance" in protocol
    assert "next launch starts at count one" in protocol
    assert "Consume that request when the new attempt starts" in protocol
    assert "launcher does not replace the live run's fields" in protocol
    assert "For a held result with no live run" in protocol
    assert "the next run resumes ownership" in protocol
    assert "A trusted revision request continues the same Ticket" in run
    assert "or a trusted revision request is pending" in states(SOURCE_SKILLS)
    assert "- *To recover*: the state of that name." in coordinator
    assert "for a launch a trusted revision request starts" in flat(
        section(automation_text(SOURCE_SKILLS), "The attempt record")
    )


# The launch count had a formula in orchestrate and a definition in the attempt record that
# disagreed: crash, crash, a run that delivered, then a landing repair counted 4 and escalated,
# though the delivering run had ended the row. One rule now lives in the record, and the
# launcher points to it.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_the_launch_count_has_one_rule(root: Path) -> None:
    record = flat(section(automation_text(root), "The attempt record"))
    launch = flat(section(orchestrate_text(root), "Launch"))
    assert (
        "when the last launch's run reached readiness or an outcome without repairing a landing. Otherwise — "
        "the last run failed before readiness, or the last launch repaired a landing — it is "
        "one more than the record shows." in record
    )
    assert "whether the launch repairs a landing" in record
    assert "*The attempt record* defines both" in launch
    for restated in ("one more than the record shows", "counting launches in a row"):
        for name, text in (
            ("orchestrate", flat(orchestrate_text(root))),
            ("run-ticket", flat(skill_text(root, "run-ticket"))),
            ("STATUS_PAGE.md", flat(orchestrate_text(root, "STATUS_PAGE.md"))),
        ):
            assert (
                restated not in text
            ), f"{name} restates the launch count: {restated!r}"


# A Ticket automation closed and a person reopened must be takeable again: a claim kept across the
# close left a reopened Question Ticket that no orchestrator category held.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_automation_releases_its_claim_when_it_closes_a_ticket(root: Path) -> None:
    convention = flat(convention_text(root))
    landing = flat(section(automation_text(root), "Landing"))
    run = flat(skill_text(root, "run-ticket"))
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    assert (
        "release any automation claim as `AUTOMATED_EXECUTION.md` → *Transitions*, row *Close*, "
        "says (leaving venue claims untouched under `Automation claims: attempt-record-only`), "
        "so a Ticket reopened later is takeable" in convention
    )
    assert "closes the Ticket, and then releases the automation claim" in landing
    assert "granted, its run closes it once the answer is recorded" in landing
    assert "Closed, then the automation claim released" in move_row(root, "Close")
    assert (
        "close the same Ticket as done once the answer is recorded, and then release the "
        "automation claim" in run
    )
    assert "and remove the automation assignee, never a person's" in github
    assert "empty the `Claimed by:` line when automation holds it" in files
    # A Ticket closed before its claim was released is still recovered once reopened.
    assert "or closed the Ticket, which was then reopened" in states(root)


# A hand run told to land claims the Ticket as the account it writes as, a person's; Landing step 1
# stopped on any person's claim, so that run stopped at its own. It stops on someone else's now,
# and on the escalation mark only when unattended, as run-ticket's own re-read rule says.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_hand_run_told_to_land_is_not_stopped_by_its_own_claim(root: Path) -> None:
    landing = flat(section(automation_text(root), "Landing"))
    run = flat(skill_text(root, "run-ticket"))
    stand_down = move_row(root, "Stand down")
    assert "It stands down as *Transitions*, row *Stand down*, says" in landing
    assert (
        "stand down where `../ticket-up/references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Stand down*, says"
        in (run)
    )
    assert (
        "when a person holds the claim (except, on a hand run, the account the run writes as or "
        "the person who started it); or, on an unattended run or landing, when the "
        "Ticket is escalated" in stand_down
    )
    assert "other than the identity it writes as or, on a hand run" not in stand_down
    assert "a person holds the claim;" not in stand_down


# A picker's claim written as the automation identity reads as an interrupted unattended attempt,
# and orchestrate recovers it with a run on the Ticket the person is working.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_persons_claim_is_never_written_as_the_automation_identity(
    root: Path,
) -> None:
    picker = flat(skill_text(root, "next-ticket"))
    convention = flat(convention_text(root))
    assert "Write the claim as *Transitions*, row *Pick*, says" in picker
    assert "Where the row leaves the Ticket unclaimed, say why." in picker
    assert (
        "a picker never writes the claim as the automation identity, and where its session's account is "
        "that identity it assigns the person where the venue can name them, and otherwise "
        "leaves the Ticket unclaimed" in move_row(root, "Pick")
    )
    assert "rows *Pick*, *Hand run* and *Launch*" in convention


# next-ticket assigns the person when its session writes as the automation identity, and the person
# then runs run-ticket by hand in that same session, which writes as the automation identity too.
# Its start check, its Execute stop rule and Landing step 1 each stopped on any person's claim but
# the identity's own, so the hand run stopped on the claim of the person who started it. A hand run
# now works on under that person's claim, which still keeps orchestrate off the Ticket.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_hand_run_works_on_under_the_claim_of_the_person_who_started_it(
    root: Path,
) -> None:
    convention = flat(section(convention_text(root), "Lifecycle"))
    run = flat(skill_text(root, "run-ticket"))
    landing = flat(section(automation_text(root), "Landing"))
    assert "rows *Pick*, *Hand run* and *Launch*" in convention
    assert "a person claims in their own name, never the automation identity's" not in (
        convention
    )
    assert "row *Hand run* for a hand run. Any other claim stops the attempt" in run
    assert "It stands down as *Transitions*, row *Stand down*, says" in landing
    hand_run = move_row(root, "Hand run")
    # A hand run picks up an interrupted unattended attempt rather than stopping on its claim.
    assert (
        "unclaimed, held by automation, or held by the account the run writes as"
        in hand_run
    )
    assert (
        "held by the account the run writes as or by the person who started it"
        in hand_run
    )
    assert "leaving a claim the person who started it holds in their name" in hand_run
    assert (
        "when a person holds the claim (except, on a hand run, the account the run writes as or "
        "the person who started it)" in move_row(root, "Stand down")
    )


# A person who grants Auto through ticket-up writes the grant-decision comment as themselves. Under
# the automation-only trust rule that comment was untrusted, so an autonomous orchestrator saw no
# decision and could record a withhold beside the person's standing grant.
# Holds docs/adr/20261107-a-grant-counts-only-by-who-set-it.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_persons_grant_decision_counts(root: Path) -> None:
    identity = flat(section(automation_text(root), "The automation identity"))
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    assert (
        "A **grantor account** is the automation identity or a person with authority to "
        "grant — where the venue has permissions, write access to the repository."
        in identity
    )
    assert (
        "A grant-decision comment counts when the account that created it and the one that "
        "last edited it are each a grantor account" in identity
    )
    assert "The label is the grant, and no label means ungranted." in github
    assert "*The automation identity*'s rule" in github


# On GitHub anyone who can apply a label, the triage role included, could add `auto`, and the label
# alone was the grant, though the grant is a person's or orchestrate's decision. The label now
# counts only by who last applied it, read from the issue's label events.
# Holds docs/adr/20261107-a-grant-counts-only-by-who-set-it.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_grant_counts_only_by_who_set_it(root: Path) -> None:
    convention = flat(section(convention_text(root), "The Auto grant"))
    identity = flat(section(automation_text(root), "The automation identity"))
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    assert (
        "*The automation identity* there says which grant on the ticket counts"
        in convention
    )
    assert (
        "It counts when a person with authority to grant set it, or when the automation "
        "identity set it while the deciding grant decision records a grant" in identity
    )
    assert "The venue reference says how its store reads who set it." in identity
    assert "gh api --paginate repos/<owner>/<repo>/issues/<n>/events" in github
    assert "the `actor` of the last `labeled` event whose label is `auto`" in github
    assert "the `auto` label and the author's write access" in github
    assert "either granted, written by an author with write access" in states(root)
    assert (
        "A line arriving from another branch or an unmerged contribution grants nothing"
        in files
    )


# A file store counted an `Auto: yes` line only on the target branch, with no same-working-copy
# exception like the one its author-access row has. orchestrate --autonomous granting its debt
# Tickets, and a person's grant relayed through ticket-up, are written in the working copy and never
# land on their own, so they read as ungranted and autonomous file-store work stopped at ready pull
# requests instead of landing.
# Holds docs/adr/20261107-a-grant-counts-only-by-who-set-it.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_file_store_grant_ticket_up_wrote_here_counts_here(root: Path) -> None:
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    assert (
        "So does a line `ticket-up` wrote in this working copy during this session for the "
        "grantor it names — `orchestrate --autonomous`, or a person granting in this "
        "conversation — and it counts there only." in files
    )
    assert "a line in a change that has not landed grants nothing" not in files


# orchestrate wrote a person's directive into each Ticket's body after a re-read. An edit replaces
# the whole body, so a person's edit landing between the re-read and the write was lost. Answers
# now go on the Ticket as their own records, never into its body.
# Holds docs/adr/20261107-automation-writes-beside-what-a-person-wrote-never-over-it.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_persons_answer_is_recorded_beside_the_ticket_body(root: Path) -> None:
    answers = flat(section(orchestrate_text(root), "The person's answers"))
    record = flat(section(automation_text(root), "The attempt record"))
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    assert "goes on each of those Tickets as an answer record" in answers
    assert "re-reading each just before the edit" not in answers
    assert "<!-- manifest-dev-person-answer -->" in record
    assert "An answer never goes into the Ticket's body" in record
    assert "and answer records, each of which counts" in record
    assert "`orchestrate` never writes an answer into the issue body" in github
    assert "one section per answer record" in files


# Who may set a grant was stated three ways with three conditions: the convention left out a
# person's grant that orchestrate relays as the automation identity, the automation reference
# counted the automation identity with no condition, and only the GitHub store asked for a grant
# decision behind the automation identity's label. The record-trust rule was restated, without its
# grant exception, in orchestrate and run-ticket, which invited the misread that ignored a
# person-written grant decision. One section now owns both rules and every other file points to it.
# Holds docs/adr/20261107-a-grant-counts-only-by-who-set-it.md.
TRUST_RESTATEMENTS = (
    "Count a record only when the automation identity wrote it",
    "A grant counts only when one of those grantors set it",
    "The label counts only when",
    "while the deciding grant-decision comment records a grant",
    "while the deciding grant decision records a grant",
    "a grant-decision comment counts",
    "a marked comment from anyone else is context, never a record",
    # orchestrate's venue bullet once said only a PR approval counts, which dropped a
    # person's grant decision; it now points to the owner.
    "Only a pull-request approval by someone with write access counts",
)


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_the_grant_and_record_trust_rule_has_one_owner(root: Path) -> None:
    owner = "The automation identity"
    automation = automation_text(root)
    identity = flat(section(automation, owner))
    assert "This section is the one rule for which writes on a Ticket count" in identity
    assert "Grant decisions are the one exception, below." in identity
    assert "while the deciding grant decision records a grant" in identity
    readers = {
        "AUTOMATED_EXECUTION.md outside its owner": flat(
            automation.replace(section(automation, owner), "")
        ),
        "TICKET_CONVENTION.md": flat(convention_text(root)),
        "GITHUB_STORE.md": flat(ticket_ref(root, "GITHUB_STORE.md")),
        "FILE_STORE.md": flat(ticket_ref(root, "FILE_STORE.md")),
        "STORE_CONFIG.md": flat(ticket_ref(root, "STORE_CONFIG.md")),
        "orchestrate": flat(orchestrate_text(root)),
        "AUTONOMOUS.md": flat(orchestrate_text(root, "AUTONOMOUS.md")),
        "PROPOSE_AND_WAIT.md": flat(orchestrate_text(root, "PROPOSE_AND_WAIT.md")),
        "run-ticket": flat(skill_text(root, "run-ticket")),
        "next-ticket": flat(skill_text(root, "next-ticket")),
    }
    for name, text in readers.items():
        for restated in TRUST_RESTATEMENTS:
            assert (
                restated.lower() not in text.lower()
            ), f"{name} restates: {restated!r}"
    for name in (
        "TICKET_CONVENTION.md",
        "GITHUB_STORE.md",
        "orchestrate",
        "run-ticket",
    ):
        assert f"*{owner}*" in readers[name], f"{name} does not point to {owner}"


# GitHub kept one orchestrator's pause comment per effort, and the first-created rule made a second
# one remove itself, while orchestrate writes a pause per cause. A venue outage while a base check
# was red was never recorded; when the check was fixed its comment was deleted and the effort
# unpaused while the outage persisted. The pause's marker now carries its cause, so the
# first-created rule applies per cause and the effort stays paused while any stands.
# Holds docs/adr/20261107-automation-writes-beside-what-a-person-wrote-never-over-it.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_an_orchestrators_pause_is_one_record_per_cause(root: Path) -> None:
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    pauses = flat(section(orchestrate_text(root), "Check in"))
    assert (
        "One comment on the tracking issue per cause, carrying "
        "`<!-- manifest-dev-orchestrate-pause: <cause> -->`" in github
    )
    assert "the effort stays paused while any stands" in github
    assert "Where two carry the same marker, cause included" in github
    assert "deleted when the pause lifts" not in github
    assert "one `Paused:` line per cause naming the orchestrator's ID" in files
    assert (
        "**paused by an orchestrator** while any orchestrator's pause stands, one per cause"
        in (states(root))
    )
    assert "the effort stays paused while any other stands" in move_row(
        root, "Lift a pause"
    )
    assert "a record naming the cause by its cause key" in pauses


# Adoption was keyed to the run's timeout, four hours from its start, while a ready pull request held
# for review routinely waits longer. A live orchestrator still checking in then had its held Ticket
# adopted by another, its own landing turn stopped at Landing step 1, and ownership changed hands
# every timeout. The timeout now stands for the holder's absence: the holder refreshes the start
# time while it checks in. verification/models/ticket-protocol checks it as
# AdoptsOnlyFromAStoppedHolder.
# Holds docs/adr/20261107-a-ready-mark-whose-orchestrator-stopped-is-adopted-not-relaunched.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_held_ticket_is_adopted_only_once_its_holder_stops_checking_in(
    root: Path,
) -> None:
    record = flat(section(automation_text(root), "The attempt record"))
    checkin = flat(section(orchestrate_text(root), "Check in"))
    sort = flat(section(orchestrate_text(root), "Start"))
    autonomous = flat(orchestrate_text(root, "AUTONOMOUS.md"))
    hold = move_row(root, "Hold a ready mark")
    assert (
        "an orchestrator adopting it (*Transitions*, row *Adopt a ready mark*)"
        in record
    )
    assert "That timeout stands for the holder's absence, not the run's age" in hold
    assert "at a check-in once half the timeout has passed since the start time" in hold
    assert "Refresh each adopted mark as row *Hold a ready mark* says" in checkin
    assert "until row *Take over* lets you take its Ticket" in sort
    assert "whose timeout has passed" in move_row(root, "Take over")
    assert (
        "only when the person merges it or an orchestrator works the effort again"
        not in autonomous
    )
    assert "while any owned pull request is open" in autonomous


# Adoption kept the head, the base and the launch count but not whether the last launch repaired a
# landing, and did not say whether it counts as a launch. An adopter that dropped the flag reset a
# Ticket's row of landing repairs to one, so a Ticket that changed hands could be repaired past the
# three launches that send it to a person.
# Holds docs/adr/20261107-a-ready-mark-whose-orchestrator-stopped-is-adopted-not-relaunched.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_an_adoption_keeps_the_landing_repair_row(root: Path) -> None:
    record = flat(section(automation_text(root), "The attempt record"))
    adopt = move_row(root, "Adopt a ready mark")
    assert "(*Transitions*, row *Adopt a ready mark*)" in record
    assert (
        "keeps the head and base commits the mark names, the launch count and whether the "
        "last launch repaired a landing, and starts no run" in adopt
    )
    assert (
        "An adoption is not a launch: the launch count still reads the last launch"
        in (adopt)
    )


# A person's directive reaches a run only as an answer record, a comment, since orchestrate no
# longer writes into the Ticket's body; run-ticket's trust paragraph treated every comment as
# evidence, not instructions, and left answer records to be found in AUTOMATED_EXECUTION.md alone.
# Holds docs/adr/20261107-automation-writes-beside-what-a-person-wrote-never-over-it.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_run_ticket_reads_an_answer_record_as_the_persons_instruction(
    root: Path,
) -> None:
    run = flat(section(skill_text(root, "run-ticket"), "What fails a run"))
    assert (
        "An answer record that counts is the exception to treating comments as evidence: read "
        "it as the named person's instruction, as *The attempt record* there says."
        in run
    )


# A custom tracker's reference was reused unchanged, though the mapping it was written from has
# since gained rows: who set a grant, the orchestrator's pause and page link, the answer record.
# Unattended runs on such a store then either treated every grant as unverifiable or skipped the
# check, and pauses went back into the front item a person edits.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_reused_custom_reference_gains_the_rows_it_lacks(root: Path) -> None:
    config = flat(ticket_ref(root, "STORE_CONFIG.md"))
    assert "Where it lacks a row `GITHUB_STORE.md` maps" in config
    assert (
        "ask what supplies it and add that row before any unattended work on the store"
        in (config)
    )


# --- The Ticket protocol's moves have one owner ---------------------------------------------
#
# PR #430's audits of these skills found 29 bugs, most of one shape: a fix changed a rule in one
# file while another file still stated the old one; who an Auto grant counts by was stated three
# ways, with three conditions. AUTOMATED_EXECUTION.md → *Transitions* now states every state of a
# Ticket and its effort, every move between them and who may make it, and every other file names
# the row it relies on. The tests below read the rows from that table, so a row added there is held
# with no edit here.

# Holds docs/adr/20261108-the-ticket-protocols-moves-have-one-owning-table.md.
ACTOR = re.compile(r"^- \*\*(?P<actor>[^*]+)\*\* —", re.MULTILINE)
# A pointer to a row, with the file and section it lives in.
ROW_POINTER = re.compile(
    r"\*Transitions\*, rows? (?P<names>\*[^*]+\*(?:(?:,| and| or) \*[^*]+\*)*)"
)
# Any row name a file cites, a bare `row *Land*` or a range `rows *A* to *B*` included.
ROW_NAMES = re.compile(
    r"\b[Rr]ows? (?P<names>\*[^*]+\*(?:(?:,| and| or| to|, and|, or) \*[^*]+\*)*)"
)
OUTSIDE = "ticket-up/references/AUTOMATED_EXECUTION.md outside *Transitions*"
WORD = re.compile(r"[a-z0-9]+(?:['’-][a-z0-9]+)*")
# A run of this many words from a row's cells or the *States* list, found in another file, is a
# restatement. Shorter
# runs are the protocol's shared vocabulary — "held by a person", "the run facts name" — which
# every file needs to name a state.
SHINGLE = 8


def protocol_readers(root: Path) -> dict[str, str]:
    """Every other shipped file: the plugin's skills, AUTOMATED_EXECUTION.md without the owner."""
    readers = {OUTSIDE: automation_text(root).replace(transitions(root), "")}
    for path in sorted(root.rglob("*.md")):
        name = path.relative_to(root).as_posix()
        if name != "ticket-up/references/AUTOMATED_EXECUTION.md":
            readers[name] = path.read_text(encoding="utf-8")
    return readers


def word_runs(text: str) -> set[tuple[str, ...]]:
    words = WORD.findall(text.lower().replace("`", ""))
    return {tuple(words[i : i + SHINGLE]) for i in range(len(words) - SHINGLE + 1)}


# The protocol files a Ticket run reads, each of which relies on some move.
PROTOCOL_FILES = (
    "ticket-up/references/RANKED_BACKLOG.md",
    OUTSIDE,
    "ticket-up/references/TICKET_CONVENTION.md",
    "ticket-up/references/GITHUB_STORE.md",
    "ticket-up/references/FILE_STORE.md",
    "ticket-up/SKILL.md",
    "orchestrate/SKILL.md",
    "orchestrate/references/AUTONOMOUS.md",
    "orchestrate/references/PROPOSE_AND_WAIT.md",
    "orchestrate/references/STATUS_PAGE.md",
    "run-ticket/SKILL.md",
    "next-ticket/SKILL.md",
)

# Wordings that once stated a move a second way, each of which drifted from the first: the shingle
# check misses a paraphrase that shares fewer than SHINGLE words with its row.
MOVE_RESTATEMENTS = TRUST_RESTATEMENTS + (
    # The Hold rule let the repair Ticket run under a person's pause.
    "except the repair Ticket an orchestrator's pause names",
    # The GitHub Ready row counted the label whoever set it.
    "either the `auto` label or an author with write access",
    # The convention left out the plan a person with write access approved.
    "Unattended work takes it up only when its author has write access",
    # run-ticket stopped a hand run on the claim of the person who started it.
    "a person other than the identity it writes as is assigned",
    "A conflicting human claim stops the attempt",
    # next-ticket and the convention disagreed on who releases a stale claim.
    "leave the reassignment to a person",
)


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_every_move_names_its_states_and_who_may_make_it(root: Path) -> None:
    rows = move_rows(root)
    assert len(rows) >= 20, "the *Transitions* table was not found"
    actors = [name.split()[-1].lower() for name in ACTOR.findall(transitions(root))]
    assert {"person", "picker", "orchestrator", "run", "environment"} <= set(actors)
    for move, cells in rows.items():
        assert len(cells) == 3 and all(cells), f"{move}: a row needs From, Who and Then"
        who = cells[1].lower()
        assert any(
            re.search(rf"\b{actor}s?\b", who) for actor in actors
        ), f"{move}: who may make it names no actor *Transitions* defines: {cells[1]!r}"


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_no_other_file_restates_a_move(root: Path) -> None:
    """A move's condition stated twice drifts; every other file names the row instead."""
    owned = {
        run: f"row *{move}*"
        for move, cells in move_rows(root).items()
        for run in word_runs(" ".join(cells))
    }
    owned.update(dict.fromkeys(word_runs(states(root)), "*States*"))
    # The trust rule's own section is the one place its wordings belong.
    trust = section(automation_text(root), "The automation identity")
    restated = []
    for name, text in protocol_readers(root).items():
        found: dict[str, list[str]] = {}
        for run in sorted(word_runs(text) & owned.keys()):
            found.setdefault(owned[run], []).append(" ".join(run))
        for owner, runs in found.items():
            restated.append(f"{name} restates {owner}: {runs[0]!r}")
        for phrase in MOVE_RESTATEMENTS:
            if phrase.lower() in flat(text.replace(trust, "")).lower():
                restated.append(f"{name} restates: {phrase!r}")
    assert not restated, "\n".join(restated)


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_every_row_a_file_names_exists(root: Path) -> None:
    """A row renamed in the table leaves its pointers naming nothing."""
    rows = move_rows(root)
    dangling = []
    for name, text in {
        "ticket-up/references/AUTOMATED_EXECUTION.md": automation_text(root),
        **protocol_readers(root),
    }.items():
        for match in ROW_NAMES.finditer(flat(text)):
            for row in re.findall(r"\*([^*]+)\*", match["names"]):
                if row not in rows:
                    dangling.append(
                        f"{name} names row *{row}*, which *Transitions* lacks"
                    )
    assert not dangling, "\n".join(dangling)


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_each_protocol_file_points_to_the_moves_it_relies_on(root: Path) -> None:
    readers = protocol_readers(root)
    for name in PROTOCOL_FILES:
        assert ROW_POINTER.search(
            flat(readers[name])
        ), f"{name} names no *Transitions* row"


# The four PR #430 findings ticket #431 fixed. Each assertion fails when its fix is reverted.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_stopping_orchestrator_refreshes_the_marks_it_holds(root: Path) -> None:
    """A holder refreshes orphan marks and stays with its open requests."""
    hold = move_row(root, "Hold a ready mark")
    assert "no live worker" in hold
    assert "at its last check-in before it stops" in hold
    stop = flat(orchestrate_text(root, "AUTONOMOUS.md"))
    assert "Check in a last time" in stop
    assert "while any owned pull request is open" in stop
    assert "no owned pull request remains open" in flat(
        orchestrate_text(root, "PROPOSE_AND_WAIT.md")
    )


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_batch_in_the_orchestrators_own_session_refreshes_held_marks_first(
    root: Path,
) -> None:
    """A batch run in-session stops the check-ins, so a held mark could time out and be adopted."""
    assert "before it runs a batch in its own session" in move_row(
        root, "Hold a ready mark"
    )
    assert (
        "run a batch of one instead: first refresh the start time on every Ticket you hold "
        "ready to land (row *Hold a ready mark*)" in flat(orchestrate_text(root))
    )


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_orchestrate_checks_a_reused_custom_reference_for_its_required_rows(
    root: Path,
) -> None:
    """orchestrate never loads STORE_CONFIG.md, so a reused reference lacking a row went unchecked."""
    assert (
        "On another tracker, check its venue reference for the rows "
        "`../ticket-up/references/STORE_CONFIG.md` says a reused custom reference must gain, "
        "and stop before any launch until each is there."
        in flat(orchestrate_text(root))
    )
    config = flat(ticket_ref(root, "STORE_CONFIG.md"))
    assert "An existing custom reference is reused. Where it lacks a row" in config
    assert "add that row before any unattended work on the store" in config


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_every_venue_names_a_pause_by_one_cause_key(root: Path) -> None:
    """Two orchestrators naming one cause two ways wrote two pauses for it, or lifted the wrong one."""
    assert "Reuse the key for the same incident" in states(root)
    assert "the service hostname and its incident ID or failure code" in states(root)
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    assert (
        "`<cause>` its cause key (`AUTOMATED_EXECUTION.md` → *Transitions*)" in github
    )
    assert (
        "the cause by its cause key (`AUTOMATED_EXECUTION.md` → *Transitions*)"
        in flat(ticket_ref(root, "FILE_STORE.md"))
    )
    assert "such as the failing check's name or the service that is down" not in github


# The convention said anyone can tidy, while next-ticket left a stale claim's release to a person.
# The table settles it: a person, or a session tidying for one, releases; a picker only names it.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_a_picker_names_a_stale_claim_and_a_person_releases_it(root: Path) -> None:
    release = move_row(root, "Release a stale claim")
    assert (
        "A person, or a session tidying the store for one; a picker only names it and leaves "
        "its release to a person" in release
    )
    assert "row *Release a stale claim*" in flat(skill_text(root, "next-ticket"))


# A person's merge was recorded only if the person ran run-ticket again or an orchestrator, which a
# person's claim keeps off, met it; and the tidy pass ran "occasionally", which nothing triggers.
# Holds docs/adr/20261109-whoever-reads-the-store-names-what-it-meets-and-records-a-persons-merge.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_whoever_reads_the_store_records_a_persons_merge(root: Path) -> None:
    merge = move_row(root, "Merge by a person")
    assert (
        "whichever session meets that landing first, whoever holds the claim" in merge
    )
    assert (
        "a picker or a session tidying the store, once it observes a landing"
        in move_row(root, "Close")
    )
    convention = flat(convention_text(root))
    assert "Occasionally" not in convention
    assert "Whoever reads every open ticket in a scope" in convention
    assert (
        "An open ticket whose pull request merged is the one it acts on" in convention
    )
    assert "*Tidy pass*" in flat(skill_text(root, "next-ticket"))
    assert "whoever holds its claim" in flat(orchestrate_text(root))
    assert "running this skill on the Ticket again" not in flat(
        skill_text(root, "run-ticket")
    )


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_no_two_rows_state_one_condition(root: Path) -> None:
    """A condition in two rows drifts the same way a condition in two files does."""
    owners: dict[tuple[str, ...], set[str]] = {}
    for move, cells in move_rows(root).items():
        for run in word_runs(" ".join(cells)):
            owners.setdefault(run, set()).add(move)
    shared = [
        f"rows {sorted(moves)} share: {' '.join(run)!r}"
        for run, moves in sorted(owners.items())
        if len(moves) > 1
    ]
    assert not shared, "\n".join(shared)


# A standalone caller invoking `run-ticket <ticket> --run <id>` without `orchestrate` met no
# attempt record on the Ticket and had no protocol rule for creating one or retrying.
# Holds docs/adr/20261203-standalone-run-ticket-bootstraps-the-first-attempt-record.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_standalone_run_ticket_bootstraps_first_record_and_stands_down_on_mismatch(
    root: Path,
) -> None:
    bootstrap = move_row(root, "Bootstrap an unattended run")
    launch = move_row(root, "Launch")
    take_over = move_row(root, "Take over")
    who_starts = flat(section(automation_text(root), "Who starts a run"))
    record = flat(section(automation_text(root), "The attempt record"))
    run = flat(section(skill_text(root, "run-ticket"), "Resolve and claim"))

    assert "with no trusted attempt record yet" in bootstrap
    assert "verified automation identity" in bootstrap
    assert "launch count one" in bootstrap
    assert "`repairs a landing: no`" in bootstrap
    assert "held by automation, and its comment is first" in bootstrap
    assert "removes only its own non-first comment" in bootstrap
    assert "leaving the automation claim intact" in bootstrap
    assert "deletes that just-created comment" in bootstrap
    assert (
        "drops any automation claim it applied when no other attempt record remains "
        "(never a person's)" in bootstrap
    )
    assert "An orchestrator or an external launcher" in launch
    assert "another launcher's or standalone run still within its timeout" in launch
    assert "An orchestrator or an external launcher" in take_over
    assert "another launcher's or standalone run whose timeout has passed" in take_over
    assert (
        "or (for an orchestrator) adopts the ready mark under row *Adopt a ready mark*"
        in take_over
    )

    assert "row *Bootstrap an unattended run*" in who_starts
    assert "rows *Launch*" in who_starts
    assert "row *Stand down*" in who_starts
    assert "row *Bootstrap an unattended run*" in record

    assert "row *Bootstrap an unattended run*" in run
    assert (
        "On an unattended `--run` run whose existing trusted record names another run ID, "
        "stand down without writing (row *Stand down*)" in run
    )
    assert "needs fresh launch facts under row *Launch*" in run


# Holds docs/adr/20261203-standalone-run-ticket-bootstraps-the-first-attempt-record.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_unattended_run_ticket_told_to_land_requires_grant_and_caps_in_place_repairs(
    root: Path,
) -> None:
    who_acts = flat(
        transitions(root)[
            transitions(root)
            .index("**Who acts.**") : transitions(root)
            .index("**States.**")
        ]
    )
    land = move_row(root, "Land")
    escalate = move_row(root, "Escalate")
    landing = flat(section(automation_text(root), "Landing"))
    record = flat(section(automation_text(root), "The attempt record"))

    assert "An external launcher" in who_acts
    assert "told to land, it is the lander (only on a granted Ticket, row *Land*)" in (
        who_acts
    )
    assert (
        "The run instructed to land (an unattended run only when granted, "
        "or a hand run)" in land
    )
    assert (
        "on an unattended landing, also granted; row *Stand down* covers the escalation mark"
        in land
    )
    assert "never an orchestrator on an ungranted Ticket" in land
    assert "confirmed closure under row *Close without landing*" in escalate
    assert "an orchestrator or external launcher launching it" in escalate
    assert (
        "and a landing `run-ticket` before an in-place repair under *Landing*" in record
    )
    assert (
        "Before each in-place repair a landing `run-ticket` makes in steps 3 or 4, it sets "
        "`repairs a landing: yes` and computes the next launch count per *The attempt record* "
        "(one on the first landing repair after a non-repair checkpoint, then one more on each "
        "consecutive repair). Before a fourth repair, seek a decision under "
        "*Waiting and acceptance*." in landing
    )


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_ranking_is_scoped_and_never_a_required_venue_mapping(root: Path) -> None:
    guide = "RANKED_BACKLOG.md"
    for name in ("ticket-up", "next-ticket", "orchestrate", "run-ticket"):
        skill = skill_text(root, name)
        hooks = [p for p in skill.split("\n\n") if guide in p]
        assert len(hooks) == 1 and "Ranked backlog:" in hooks[0]
        assert "only " in hooks[0].lower()
        assert (
            "rank:provisional" not in skill and "New since last planning" not in skill
        )
    # A new required mapping row would ask old custom stores to add it on upgrade.
    for name in ("GITHUB_STORE.md", "FILE_STORE.md"):
        mapping = section(ticket_ref(root, name), "Mapping")
        rows = [line for line in mapping.splitlines() if line.startswith("|")]
        assert rows
        assert not any(re.match(r"\| (?:Rank|Provisional)", row) for row in rows)
    assert "`Ranked backlog:` is optional" in ticket_ref(root, "STORE_CONFIG.md")
    picker = flat(skill_text(root, "next-ticket"))
    assert "Read every candidate whole" in picker
    assert picker.index("never selects or tidies") < picker.index(
        "**Finding the store.**"
    )
    assert "without writing" in picker.split("**Finding the store.**")[0]
    assert "Only an explicit `Ranked backlog:`" in convention_text(root)


@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_rank_maintenance_has_no_execution_authority(root: Path) -> None:
    guide = ticket_ref(root, "RANKED_BACKLOG.md")
    assert "authorized" in move_row(root, "Update rank")
    assert "assigned as planner" in move_row(root, "Confirm rank")
    assert "planner only reports" in move_row(root, "Merge by a person")
    for name in ("Pick", "Launch", "Land", "Close", "Reopen", "Accept an answer"):
        assert "rank" not in move_row(root, name).lower()
    assert "row *Confirm rank*" in section(guide, "Planning")
    for name in ("Intake", "Close and reopen"):
        assert "row *Update rank*" in section(guide, name)
    reading = flat(section(guide, "Reading the order"))
    assert "rows *Pick* and *Launch*" in reading
    assert "full live comparison" in reading
    assert "Read each candidate whole live" in reading
    assert "Resume interrupted work on its own request" in reading
    record = flat(section(guide, "The record"))
    assert "A delayed writer must not reinsert" in record
    assert "Later, tied or unprovable events stay pending" in record
    assert "creator and last editor independently" in flat(
        section(guide, "GitHub publication")
    )


# Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_attempt_record_only_claim_mode_config_and_fail_closed_rules(
    root: Path,
) -> None:
    store_config = flat(ticket_ref(root, "STORE_CONFIG.md"))
    identity = flat(section(automation_text(root), "The automation identity"))

    # Setup writes Automation claims: attempt-record-only for shared accounts or human-only claims,
    # records when a distinct automation identity is dedicated, and never adds a required custom row.
    assert "Automation claims: attempt-record-only" in store_config
    assert "never a required mapping row in a custom venue reference" in store_config
    assert (
        "record that the automation identity is dedicated on the same config"
        in store_config
    )
    for venue in ("GITHUB_STORE.md", "FILE_STORE.md"):
        mapping = section(ticket_ref(root, venue), "Mapping")
        rows = [line for line in mapping.splitlines() if line.startswith("|")]
        assert not any(re.match(r"\| Automation claims", row) for row in rows), venue

    # Runtime fails closed with actionable guidance on conflicting or invalid claim-mode configs.
    assert "Automation claims:" in identity
    assert "Automation claims: attempt-record-only" in identity
    assert "Fail closed and start nothing unattended" in identity
    assert (
        "when the automation identity or human escalation recipient is missing, when they "
        "match without `Automation claims: attempt-record-only`" in identity
    )
    assert "when `Automation claims: venue` is paired with a shared account" in identity
    assert (
        "when `Automation claims:` carries an unrecognized or conflicting value"
        in identity
    )

    # Shared-account grant provenance stays fail-closed (ADR 20261107), including file-store lines.
    assert (
        "Whenever the account that set the grant state is the configured automation identity "
        "— including on a shared account under `Automation claims: attempt-record-only` — "
        "the automation-identity condition governs" in identity
    )
    assert "never from a bare grant label or grantorless line alone" in identity
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    assert (
        "or a bare `Auto: yes` line lacking `— granted by <grantor>` — grants nothing and "
        "reads as ungranted" in files
    )

    # Under attempt-record-only, bare authorship and Ticket-body links never establish automation
    # origin; only trusted completion/coordination records naming automation-created Tickets do,
    # never reused human-authored Tickets.
    assert (
        "Under `Automation claims: attempt-record-only` (unless store config explicitly "
        "records a dedicated non-human automation account), bare authorship by the "
        "automation identity — and links inside a Ticket's own body — never establish "
        "that a Ticket is agent-written or automation-authored" in identity
    )
    assert (
        "this orchestrator session created it via `ticket-up` in the current check-in, or "
        "when a trusted completion record or coordination record records that automation "
        "created it" in identity
    )
    assert (
        "directly commissioned active-job links on the coordination record" in identity
    )
    assert "never a Ticket marked `(reused human-authored)`" in identity
    assert (
        "never auto-judging its grant, holding it under *Question-linked hold*, or closing "
        "it as an automation-authored duplicate or obsolete Ticket" in identity
    )


# Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_attempt_record_only_states_and_run_id_outcome_binding(root: Path) -> None:
    st = states(root)
    record = flat(section(automation_text(root), "The attempt record"))
    completion = flat(section(automation_text(root), "The completion record"))
    run = flat(skill_text(root, "run-ticket"))
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))

    assert "Under `Automation claims: attempt-record-only`:" in st
    assert (
        "**held by a person** whenever any venue claim or assignee stands (including a "
        "shared account)" in st
    )
    assert (
        "**held by automation** when the deciding trusted attempt record carries an active "
        "or unfinished attempt for its current run ID" in st
    )
    assert "an unclosed ready mark not reopened after its merge" in st
    assert "an unclosed drafted answer not reopened after its acceptance" in st
    assert (
        "Unattended moves never add or remove venue claims or assignees in this mode"
        in st
    )

    # Escalation and close outcomes bind to the current run ID (legacy fallback by start time),
    # and writers record that run ID on escalation and closure.
    assert (
        "An escalation record and a close record likewise name the run ID they closed or "
        "escalated" in record
    )
    assert "when written at or after that run's start time" in record
    assert "never masks a later crashed run as unclaimed" in record
    assert "also refreshes run facts under *Waiting and acceptance*" in record
    assert "records the close line naming the run ID" in completion
    assert (
        "marking any reused or folded human-authored Ticket `(reused human-authored)`"
        in completion
    )
    assert "debt gathered: <Ticket IDs>" in completion
    assert "- the run ID this escalation ends;" in flat(escalated_text(root))
    assert "the close line naming this run ID in the completion record" in run
    assert "writing the close line naming the run ID" in github
    assert (
        "a granted close via row *Close* additionally requires a trusted close line naming "
        "the current run ID" in github
    )
    assert "(naming the run ID this escalation ends)" in github
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    assert "record the close line naming the run ID (and landing reference)" in files


# Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_attempt_record_only_unattended_moves_leave_venue_claims_untouched(
    root: Path,
) -> None:
    launch = move_row(root, "Launch")
    bootstrap = move_row(root, "Bootstrap an unattended run")
    stand_down = move_row(root, "Stand down")
    waiting = flat(section(automation_text(root), "Waiting and acceptance"))
    github = flat(ticket_ref(root, "GITHUB_STORE.md"))
    files = flat(ticket_ref(root, "FILE_STORE.md"))
    convention = flat(convention_text(root))
    run = flat(skill_text(root, "run-ticket"))
    orch = flat(orchestrate_text(root))
    questions = flat(orchestrate_text(root, "QUESTION_TICKETS.md"))
    outcome = flat(orchestrate_text(root, "OUTCOME.md"))

    # Launch and Bootstrap never write or clear venue claims in attempt-record-only mode,
    # and Launch stands down on any post-write stop while deleting only newly created comments.
    assert "under `attempt-record-only`, venue claims stay untouched" in launch
    assert "On any post-write stop" in launch
    assert (
        "removing only a non-first or brand-new first comment you just created"
        in launch
    )
    assert "(never an existing record)" in launch
    assert (
        "clearing only an automation claim this launch added when no other record stands"
        in launch
    )
    assert (
        "in `attempt-record-only` mode, never adding or removing any venue claim or "
        "assignee, even transiently" in bootstrap
    )

    # Stand down stops unattended runs on any person claim (including shared account).
    assert (
        "when a person holds the claim (except, on a hand run, the account the run writes "
        "as or the person who started it)" in stand_down
    )

    # Post-escalation resume leaves venue claims untouched and refreshes run facts with a fresh
    # run ID (preserving any orchestrator prefix) in attempt-record-only mode so the prior
    # escalation record no longer masks the run.
    assert (
        "reclaims the Ticket if unclaimed in default `venue` claim mode — or, under "
        "`attempt-record-only`, refreshes the attempt record's run facts with a fresh run ID "
        "(preserving any prior orchestrator ID prefix" in waiting
    )
    assert (
        "held by automation (or, on a hand run, under the starter's allowed claim per row *Stand down*)"
        in waiting
    )

    # Venue references and convention reflect attempt-record-only cleanly.
    github_raw = ticket_ref(root, "GITHUB_STORE.md")
    github_rows = {
        line.split("|")[1].strip(): flat(line)
        for line in section(github_raw, "Mapping").splitlines()
        if line.startswith("|") and len(line.split("|")) >= 3
    }
    assert (
        "in default (`venue`) claim mode, unassigned and open means takeable"
        in github_rows["Claimed"]
    )
    assert (
        "Under `Automation claims: attempt-record-only`, any assignee"
        in github_rows["Claimed"]
    )
    assert (
        "the deciding attempt record (under `Automation claims: attempt-record-only`)"
        in github_rows["Ready"]
    )
    assert (
        "under `Automation claims: attempt-record-only`, leave assignees untouched"
        in github_rows["Done / roll-off"]
    )
    assert (
        "under `Automation claims: attempt-record-only`, leaves assignees untouched"
        in github_rows["Escalation mark"]
    )
    assert (
        "under `Automation claims: attempt-record-only`, leave assignees untouched"
        in github_rows["Escalated attempt"]
    )
    assert "In default (`venue`) claim mode, the two must be distinguishable" in github
    assert "They must be distinguishable." not in github

    assert (
        "Under `Automation claims: attempt-record-only`, any `Claimed by:` value"
        in files
    )
    assert (
        "under `Automation claims: attempt-record-only`, leaves `Claimed by:` untouched"
        in files
    )
    assert (
        "under `Automation claims: attempt-record-only`, leave `Claimed by:` untouched"
        in files
    )
    assert "Automation claims: attempt-record-only" in convention

    # run-ticket reads claim mode, fails closed, never assigns/unassigns in attempt-record-only,
    # and resumes matching records only while held by automation under *Transitions* -> *States*.
    assert (
        "claim mode, failing closed on any invalid or conflicting claim-mode setting"
        in run
    )
    assert (
        "held by automation under `../ticket-up/references/AUTOMATED_EXECUTION.md` → "
        "*Transitions* → *States* (never merely unassigned once that run ID already ended)"
        in run
    )
    assert "never under `attempt-record-only`" in run

    # orchestrate resolves claim mode, fails closed, skips venue claims on Launch, records debt
    # IDs and reused human-authored tags, and protects human-authored Tickets.
    assert "Automation claims:" in orch
    assert (
        "or the claim-mode configuration fails *The automation identity*'s check, say "
        "what the store config needs and stop before any launch" in orch
    )
    assert (
        "Under `Automation claims: attempt-record-only`, never add or remove a venue claim "
        "or assignee." in orch
    )
    assert "naming the created debt Ticket IDs (or `none`)" in flat(
        orchestrate_text(root, "DEBT.md")
    )
    assert "Add `(reused human-authored)` when a person wrote it." in questions
    assert "never a Ticket marked `(reused human-authored)`" in orch
    assert (
        "Under `Automation claims: attempt-record-only`, apply "
        "`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *The automation identity*'s "
        "agent-origin rule before holding or closing a Ticket here." in questions
    )
    assert (
        "Record directly commissioned automation-created Tickets on the coordination record "
        "(and mark any linked pre-existing human-authored Ticket `(reused human-authored)`)."
        in outcome
    )
    assert (
        "marking any reused human-authored Ticket `(reused human-authored)` so it is never "
        "treated as automation-created" in outcome
    )
    assert "leaving any Ticket marked `(reused human-authored)` untouched" in outcome
    assert (
        "apply `../../ticket-up/references/AUTOMATED_EXECUTION.md` → *The automation "
        "identity*'s agent-origin rule (leaving any Ticket marked `(reused human-authored)` "
        "untouched) before treating a Ticket as automation-authored" in outcome
    )


# Holds docs/adr/20261217-attempt-record-only-claim-mode-for-shared-account-stores.md.
@pytest.mark.parametrize("root", [SOURCE_SKILLS, DIST_SKILLS], ids=["source", "codex"])
def test_attempt_record_only_pick_and_hand_run_claim_in_humans_name(root: Path) -> None:
    pick = move_row(root, "Pick")
    hand_run = move_row(root, "Hand run")
    picker = flat(skill_text(root, "next-ticket"))
    run = flat(skill_text(root, "run-ticket"))

    assert (
        "under `Automation claims: attempt-record-only`, any venue claim is held by a "
        "person, so a picker claims in the person's own account even when shared with "
        "automation, never a separate non-human automation account" in pick
    )
    assert (
        "carries an unrecognized or conflicting `Automation claims:` setting" in picker
    )
    assert (
        "including a shared account without `Automation claims: attempt-record-only`"
        in picker
    )
    assert (
        "under `Automation claims: attempt-record-only`, row *Pick* lets you assign the "
        "person's shared account directly" in picker
    )
    assert (
        "an active or unfinished attempt record holding it under `Automation claims: "
        "attempt-record-only`" in picker
    )
    assert (
        "in `attempt-record-only` mode, claiming an unassigned Ticket in the starter's own "
        "name where the venue can name them — never a separate non-human automation account"
        in hand_run
    )
    assert "still assigns the human starter's own account when unassigned" in run
    assert "including when the starter shares an account with automation" in run
    assert (
        "where the run wrote as the automation identity and the Ticket is held by "
        "automation (not a person's venue claim)" in run
    )


# Holds the loading conditions of docs/adr/20261228-ticketing-rules-only-some-runs-need-load-when-needed.md:
# a run that never meets a condition misses every rule in the file behind it.
@pytest.mark.parametrize(
    ("skill", "reference", "conditions"),
    [
        (
            "orchestrate",
            "references/QUESTION_TICKETS.md",
            (
                "a Question Ticket in scope carries a person's answer record",
                "a closed one proposes a project-doc update not yet marked `applied`, `ticketed:` or `declined`",
                "a closed one of an assigned outcome has no `commissioned` line",
                "an open Ticket that automation wrote links back to one",
                "a person answers one in this conversation",
            ),
        ),
        ("ticket-up", "references/FROM_A_MANIFEST.md", ("the input is a Manifest",)),
        (
            "ticket-up",
            "references/FROM_FINDINGS.md",
            (
                "the input is findings from an audit, a review or a source Ticket",
                "a Ticket would put a decision to a person",
                "a decision record covers the proposed work",
            ),
        ),
        (
            "ticket-up",
            "references/PRODUCT_BET.md",
            ("the input predicts a result to check after release",),
        ),
        (
            "orchestrate",
            "references/DEBT.md",
            (
                "a Ticket in scope landed and its completion record has no line saying its debt was gathered",
                "debt in one area has come from three or more runs",
            ),
        ),
        (
            "orchestrate",
            "references/NEW_WORK.md",
            ("the person asks to add work",),
        ),
        (
            "run-ticket",
            "references/RECORDED_MANIFEST.md",
            (
                "record from an earlier attempt carries a Manifest, or names one by path",
            ),
        ),
        (
            "next-ticket",
            "references/NO_STORE.md",
            ("no store config",),
        ),
    ],
)
def test_ticketing_rules_that_load_when_needed_name_their_condition(
    skill: str, reference: str, conditions: tuple[str, ...]
) -> None:
    rows = [
        line
        for line in section(skill_text(SOURCE_SKILLS, skill), "What loads").splitlines()
        if line.startswith(f"| `{reference}`")
    ]
    assert len(rows) == 1, f"{skill} names when to read {reference}"
    for condition in conditions:
        assert condition in rows[0], f"{skill} reads {reference} when {condition}"


def test_orchestrate_reaches_the_question_ticket_rules_where_it_acts() -> None:
    entry = flat(skill_text(SOURCE_SKILLS, "orchestrate"))
    for pointer in (
        "`references/QUESTION_TICKETS.md` → *Close an accepted answer* says who closes it",
        "where the condition of `references/QUESTION_TICKETS.md` in *What loads* holds, follow it before judging grants or filling slots",
        "Their acceptance, confirmation or decline of a Question Ticket's answer follows `references/QUESTION_TICKETS.md` → *The person's answer in this conversation*",
    ):
        assert pointer in entry
    questions = flat(
        (
            SOURCE_SKILLS / "orchestrate" / "references" / "QUESTION_TICKETS.md"
        ).read_text(encoding="utf-8")
    )
    for rule in (
        "nothing here runs unattended",
        "An answer the person gives in this conversation is still recorded",
        "Never create the opt-in `docs/PRODUCT_REALITY.md` unattended",
        "a position changes only by an authorized ruling",
    ):
        assert rule in questions


def test_ticket_up_splits_a_manifest_only_along_its_deliverables() -> None:
    text = flat(ticket_ref(SOURCE_SKILLS, "FROM_A_MANIFEST.md"))
    for rule in (
        "amend the Manifest rather than shipping a unit that cannot be judged end to end",
        "carry every applicable Global Invariant with its source authority into every Ticket",
    ):
        assert rule in text
