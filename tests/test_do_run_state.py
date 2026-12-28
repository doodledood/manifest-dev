"""`/do`'s run state survives the events the environment can produce.

A run's state is instructions, not code: which evidence a verdict still stands on, which
log a relaunch opens, which path a run ends on. Each test here holds one rule whose absence
let a verdict outlive what it assessed, or let a run's record go somewhere a later launch
cannot find it. They pin the rule's wording in every shipped copy, since a copy that loses
the clause ships the hole again under the same skill name.
"""

from __future__ import annotations

from pathlib import Path

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "claude-plugins/manifest-dev/skills"
CODEX = ROOT / "dist/codex/plugins/manifest-dev/skills"


def flat(relative: str) -> list[tuple[Path, str]]:
    """Every shipped copy of one skill file, whitespace-normalized."""
    copies = []
    for base in (SOURCE, CODEX):
        path = base / relative
        copies.append((path, flat_file(path)))
    return copies


# A gate broadened in place by an amendment kept its ID and its PASS: the next evaluation
# was a continued look, reporting only what the intervening code changes introduced, so
# unchanged code the broadened claim now covers was never judged, and a finding dismissed
# as outside the old claim stayed dismissed. A change to a gate's criteria — its text and
# the Manifest sections its claim reads — takes a new full look and reopens dispositions,
# and the ceiling, which reads the whole Manifest, re-verifies after every amendment.
def test_changed_criteria_take_a_new_full_look() -> None:
    for path, text in flat("do/SKILL.md"):
        assert (
            "When a judgment gate's criteria change, its next evaluation is a new full look"
            in text
        ), path
        # Work judged under criteria since changed is work no look covered, so it gets its own.
        assert "Work no look covered" in text, path
        assert "the ceiling when Appetite changes" not in text, path
        assert (
            "new code, changed criteria, argument or evidence can reopen them" in text
        ), path
    for path, text in flat("do/references/AMENDMENTS.md"):
        assert (
            "A gate's criteria are its text and every Manifest section its claim reads"
            in (text)
        ), path
        assert "re-verifies after every amendment" in text, path
    for path, text in flat("review-code/SKILL.md"):
        assert (
            "Criteria that changed since that evaluation make this a fresh review"
            in (text)
        ), (path)
        assert "changed code, criteria, argument or evidence can" in text, path
    for path, text in flat("do/references/LOG.md"):
        assert (
            "the look at the finished change it rests on, under which criteria and on which head"
            in text
        ), path


# `define` rewrites the Manifest in place and the Manifest carries no version. A run that
# stopped between that write and its next log entry resumed holding verdicts recorded by
# gate ID alone, so it kept PASS on text that had changed. Each verdict records the hash
# of the Manifest it read, an amendment is marked pending before `define` runs and closed
# after the re-read, and a resumed run trusts a verdict only where the hashes say its
# criteria did not move.
def test_a_resumed_run_detects_a_changed_manifest() -> None:
    for path, text in flat("do/references/LOG.md"):
        assert "## A changed Manifest" in text, path
        assert (
            "Record with each verdict the SHA-256 of the Manifest file it was assessed"
            " against" in text
        ), path
        assert (
            "append an `Amendment pending` entry carrying the current hash" in text
        ), path
        assert "and is otherwise unverified" in text, path
        # A copy of the earlier Manifest can show a gate unchanged; the evidence-resume
        # recipe retains the receipt judgment that way after an owner's direct edit.
        assert "or a copy of the Manifest it read shows them unchanged" in text, path
        assert "A pending entry left open means its amendment may not have landed" in (
            text
        ), path
        # A resumed run told to make a lost amendment again needs the amendment itself, and an
        # unchanged hash is the one sign that it never landed.
        assert (
            "the change asked of `define` with its evidence, as passed to it" in text
        ), path
        assert (
            "When the Manifest still hashes to the entry's hash, it did not" in text
        ), path
    for path, text in flat("do/references/AMENDMENTS.md"):
        assert (
            "mark the amendment pending there before invoking `define` and close it after"
            " the re-read" in text
        ), path


# A caller-supplied journal (babysit-pr's) was the log, with nothing at the path `/do`
# keys to the Manifest. A launch without the caller — after compaction, in a new session,
# or resuming an escalation whose report named no log — opened that path, found it empty,
# and lost the dispositions, dead ends and full-look state. The Manifest-keyed path now
# points to the journal, and the escalation report names the log the resumed run reads.
def test_every_launch_on_a_manifest_finds_its_log() -> None:
    for path, text in flat("do/references/LOG.md"):
        assert "caller-supplied journal" in text, path
        assert (
            "Append one line to the path `SKILL.md` names pointing to that journal"
            in (text)
        ), (path)
        # The launch that followed the pointer must also write there, or its record splits
        # between the pointer file and the journal.
        assert (
            "follows its newest pointer, and keeps that journal as its log: it reads it and"
            " appends there" in text
        ), path
        assert "no second file" not in text, path
        # Resuming an escalation passes the log the report named, often the default path
        # itself; read as a caller journal it pointed to itself.
        assert (
            "When a caller supplies a journal path other than the one `SKILL.md` names"
            in text
        ), path
        assert "is that log itself: keep it, and write no pointer" in text, path
    for path, text in flat("do/SKILL.md"):
        assert (
            "where a caller supplied a journal, by the pointer `references/LOG.md` → *Path*"
            in text
        ), path
        assert "and the execution log's path when one is kept" in text, path
    for path, text in flat("escalate/SKILL.md"):
        assert "Name the execution log's path when `/do` kept one" in text, path
        assert "with the log path this report named" in text, path
    # Completion carries the log path too, so a later session finds the run's record.
    for path, text in flat("done/SKILL.md"):
        assert "Name the execution log's path when `/do` kept one" in text, path


# Nothing claims a Manifest, so two `/do` runs on one file both amend it through `define`
# and the last write wins: run A reported done against a contract that was no longer in
# the file, and an amendment could vanish. Before amending and before reporting
# completion, the run compares the file's hash with the one it last read or wrote, and a
# difference makes the changed gates unverified and restores an amendment lost in passing.
def test_a_manifest_changed_by_another_writer_is_noticed() -> None:
    for path, text in flat("do/SKILL.md"):
        assert "Hash the Manifest each time you read it" in text, path
        assert "again before amending and before reporting completion" in text, path
        assert "its hash is not the one you last read or wrote" in text, path
    for path, text in flat("do/references/AMENDMENTS.md"):
        assert (
            "Before amending and before reporting completion, hash it again" in text
        ), path
        assert (
            "treat as unverified each gate whose criteria changed or can no longer be shown"
            " unchanged" in text
        ), path
        # A dropped amendment is never made again: a person's revert and a write from an
        # older copy look the same, so the current file stands and the drop is reported.
        assert "The file as it now reads is the contract" in text, path
        assert (
            "amend that gate again only on evidence the dropped amendment did not rest on"
            in text
        ), path
        assert "Make again an amendment" not in text, path
        # A gate that cannot hold without the dropped amendment is a blocker for the
        # person, never a gate the run repairs forever.
        assert (
            "Where a gate it changed cannot hold as it now reads, that is a blocker"
            in text
        ), path


# A run ends on completion, escalation or a pending external wait, but the paths were
# named in three places and only `/done` and `/escalate` were handed the debt, so a run
# that ended pending under a no-wait policy reported no debt. The paths now live in one
# paragraph, every one of them carries the debt, and HARVEST.md hands the list to
# whichever path the run ends on.
def test_every_terminal_path_carries_the_debt() -> None:
    for path, text in flat("do/SKILL.md"):
        assert "## How a run ends A run ends on one of" in text, path
        assert "the debt `references/HARVEST.md` lists" in text, path
        for lead in (
            "**Completion**",
            "**Escalation**",
            "**Pending**",
            "**Settled from outside**",
        ):
            assert lead in text, (path, lead)
    for path, text in flat("do/references/HARVEST.md"):
        assert (
            "Carry the list into the run's report on whichever path it ends" in text
        ), path
        # Pending and settled-from-outside reports are both written by /do itself.
        assert "any report `/do` writes itself names it the same way" in text, path


# A person merging the pull request a babysit Manifest tends failed check-pr's "exactly
# one open PR" gate, and the closed-PR rule sent it to escalation, reporting an
# intervention needed for work a person had already settled. A merge is its own terminal
# state in check-pr and its own path in `/do`, carried into the goal's stop conditions so
# a host backstop does not hold the run open on a contract that can no longer be met.
def test_a_merged_pull_request_ends_the_run_without_escalation() -> None:
    for path, text in flat("do/SKILL.md"):
        assert "**Settled from outside**" in text, path
        assert "Nothing waits on a person, so it is no escalation" in text, path
        assert (
            "or a person settling from outside everything the work still owes" in text
        ), path
        # A merge settles the run only when the Manifest owes nothing beyond that pull
        # request; otherwise the run records it and continues the gates still open.
        assert "the merge is an event of the run, not its end" in text, path
        # check-pr FAILs a merged PR, so the merge itself must settle that PR's lifecycle
        # gates, or the continuing run can never reach fresh PASS on them.
        assert (
            "The merge is the evidence for the pull-request lifecycle gates the merged pull"
            " request carried" in text
        ), path
    for path, text in flat("check-pr/SKILL.md"):
        assert (
            "A merged PR is a terminal state of its own: report who merged it" in text
        ), path
        # The state carries its own output example, as the closed-PR state does.
        assert "Example merged-PR FAIL" in text, path
        assert "not one to hand off" not in text, path
    for path, text in flat("define/references/BABYSIT_MODE.md"):
        assert "A PR a person merged mid-/do is no blocker either" in text, path


# Holds in part docs/adr/20261227-clean-up-do-define-design-audit-holdovers-and-upgrade-15-recipes.md.
def test_do_retired_cost_closing_line_and_repo_specific_drive_prose() -> None:
    for path, text in flat("do/references/LOG.md"):
        assert "## The closing line" not in text, path
        assert "Cost: wall" not in text, path
    for path, text in flat("do/SKILL.md"):
        assert "*The closing line*" not in text, path
        assert "broken Manifest premise" in text, path
    for path, text in flat("do/references/VERIFICATION.md"):
        assert "native plugin registration" not in text, path
        assert "copied resources and scratch project" not in text, path
        assert "Agent-driven recipes:" in text, path
        assert "warn and ask the user before falling back" in text, path
