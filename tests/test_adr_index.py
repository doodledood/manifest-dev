"""The ADR index is a rebuild of the records, byte for byte.

`docs/adr/CONVENTIONS.md` → *The index* says every column is derived from the records and a
rebuild produces the same bytes. Nothing checked it, so rows drifted whenever a record was
restatused without its row. This test is the rebuild: it fails with the rows that differ.
"""

from __future__ import annotations

import os
import re
import subprocess
from pathlib import Path

ADR = Path(__file__).resolve().parent.parent / "docs" / "adr"
INDEX = ADR / "README.md"
HEADER = "# Architecture Decision Records\n\n| Date | ADR | Status | Area |\n|------|-----|--------|------|\n"
RECORD_NAME = re.compile(r"`?\[?(\d{8}-[a-z0-9-]+)\]?(?:\(\1\.md\))?`?")


def _field(text: str, heading: str, record: Path) -> str:
    match = re.search(rf"^## {heading}\n(.+)$", text, re.MULTILINE)
    assert match, f"{record.name} has no `## {heading}` line"
    return match.group(1).strip()


def rebuild(adr: Path = ADR) -> str:
    """The index the records in `adr` rebuild to, by CONVENTIONS.md → *The index*."""
    rows = []
    for record in (
        p for p in adr.glob("*.md") if p.name not in ("README.md", "CONVENTIONS.md")
    ):
        text = record.read_text(encoding="utf-8")
        title = re.search(r"^# ADR: (.+)$", text, re.MULTILINE)
        assert title, f"{record.name} has no `# ADR: ` heading"
        status = RECORD_NAME.sub(
            lambda m: f"[{m.group(1)}]({m.group(1)}.md)", _field(text, "Status", record)
        )
        date = f"{record.name[:4]}-{record.name[4:6]}-{record.name[6:8]}"
        row = (
            f"| {date} | [{title.group(1).strip()}]({record.name}) | {status} | "
            f"{_field(text, 'Area', record)} |"
        )
        # Ordered by title, lowercased, with the filename breaking a tie: new rows land
        # spread through the table, so two changes that each add a record merge cleanly
        # (docs/adr/20261211-the-adr-index-is-ordered-by-title.md).
        rows.append((title.group(1).strip().lower(), record.name, row))
    return HEADER + "".join(f"{row}\n" for _, _, row in sorted(rows))


# Holds the decision in docs/adr/20260809-adr-index-is-derived-from-the-records.md.
def test_adr_index_equals_a_rebuild_from_the_records() -> None:
    expected = rebuild()
    actual = INDEX.read_text(encoding="utf-8")
    if actual == expected:
        return
    rows = [
        f"- {a}\n+ {e}"
        for a, e in zip(actual.splitlines(), expected.splitlines(), strict=False)
        if a != e
    ]
    raise AssertionError(
        "docs/adr/README.md differs from a rebuild of the records (CONVENTIONS.md → "
        "The index); rewrite it from the records:\n"
        + ("\n".join(rows[:10]) or "rows match; line endings or row count differ")
    )


STANDING_CHANGED_BY = re.compile(
    r"(?i)\b(?:superseded|narrowed|amended|replaced|retired|lifted)(?: in part)? by "
    r"\[?`?(\d{8}-[a-z0-9-]+)"
)


# Holds CONVENTIONS.md → *Immutability*: deleting a draft, or changing which records it
# supersedes, narrows or amends, gives back the Status each record had before it. A record's
# Status naming a record that is gone, or one that no longer names it back, is that restatus left
# behind — the old decision drops out of effect, from the index and the strategy list, with
# nothing in force replacing it.
def test_every_status_names_a_record_that_names_it_back() -> None:
    records = {
        p.stem: p.read_text(encoding="utf-8")
        for p in ADR.glob("*.md")
        if p.name not in ("README.md", "CONVENTIONS.md")
    }
    stale = []
    for name, text in sorted(records.items()):
        for later in STANDING_CHANGED_BY.findall(
            _field(text, "Status", ADR / f"{name}.md")
        ):
            if later not in records:
                stale.append(f"{name}: its Status names {later}, which does not exist")
            elif name not in records[later]:
                stale.append(
                    f"{name}: its Status names {later}, which never names it back"
                )
    assert not stale, (
        "a record's Status says a record changed its standing, but that record is gone or "
        "no longer names it; give the record back its earlier Status, or name it in the "
        "later record's Source:\n" + "\n".join(stale)
    )


ADR_FORMAT = (
    ADR.parent.parent
    / "claude-plugins/manifest-dev/skills/figure-out/references/ADR_FORMAT.md"
)


# Holds the same rule's third half. Step 2 retargets or retires the check an old record's
# `Enforced by` names; giving back only the Status and that line left the check holding the
# draft's decision, so the restored record named a check that no longer enforced it. Both copies
# of the convention say the check holds the record's decision again.
def test_a_taken_back_restatus_gives_back_its_check() -> None:
    clause = "the check step 2 retargeted or retired holds that record's decision again"
    for path in (ADR / "CONVENTIONS.md", ADR_FORMAT):
        assert clause in path.read_text(encoding="utf-8"), path


def _write_record(adr: Path, name: str, title: str) -> None:
    (adr / f"{name}.md").write_text(
        f"# ADR: {title}\n\n## Status\nAccepted\n\n## Area\nStorage\n", encoding="utf-8"
    )


def _git(repo: Path, *args: str) -> str:
    """Run git in `repo` with no user or system configuration, so a contributor's merge
    drivers, attributes or commit signing cannot change what the merge shows; fail with
    git's own output."""
    result = subprocess.run(
        [
            "git",
            "-c",
            "user.name=fixture",
            "-c",
            "user.email=fixture@example.invalid",
            *args,
        ],
        cwd=repo,
        capture_output=True,
        text=True,
        check=False,
        env={**os.environ, "GIT_CONFIG_GLOBAL": os.devnull, "GIT_CONFIG_NOSYSTEM": "1"},
    )
    assert result.returncode == 0, (
        f"git {' '.join(args)}: {result.stdout}{result.stderr}"
    )
    return result.stdout


# Holds docs/adr/20261211-the-adr-index-is-ordered-by-title.md: two branches that each add a
# record and rebuild the index merge with git's default text merge, the one hosting services use
# to decide whether a pull request conflicts, and the merged index is still a rebuild.
def test_two_record_adding_branches_merge_without_an_index_conflict(
    tmp_path: Path,
) -> None:
    repo = tmp_path / "repo"
    adr = repo / "docs" / "adr"
    adr.mkdir(parents=True)
    _git(repo, "init", "-q", "-b", "main")
    for name, title in (
        ("20260101-loans-in-one-file", "Loans live in one file"),
        ("20260201-releases-go-out-monthly", "Releases go out monthly"),
        ("20260301-members-are-named-not-numbered", "Members are named, not numbered"),
        ("20260401-dates-are-stored-in-utc", "Dates are stored in UTC"),
    ):
        _write_record(adr, name, title)
    (adr / "README.md").write_text(rebuild(adr), encoding="utf-8")
    _git(repo, "add", "-A")
    _git(repo, "commit", "-q", "-m", "base")

    # Both records are newer than every existing one, so date order would append both rows
    # at the end of the table and the second merge would conflict.
    for branch, name, title in (
        ("one", "20261210-books-carry-an-isbn", "Books carry an ISBN"),
        ("two", "20261211-overdue-notices-wait-a-week", "Overdue notices wait a week"),
    ):
        _git(repo, "checkout", "-q", "-b", branch, "main")
        _write_record(adr, name, title)
        (adr / "README.md").write_text(rebuild(adr), encoding="utf-8")
        _git(repo, "add", "-A")
        _git(repo, "commit", "-q", "-m", name)

    _git(repo, "checkout", "-q", "one")
    _git(repo, "merge", "--no-edit", "two")
    index = (adr / "README.md").read_text(encoding="utf-8")
    assert "Books carry an ISBN" in index and "Overdue notices wait a week" in index
    assert index == rebuild(adr)


def test_a_rebuild_orders_rows_by_title_and_is_a_no_op_the_second_time(
    tmp_path: Path,
) -> None:
    adr = tmp_path / "adr"
    adr.mkdir()
    _write_record(adr, "20260101-zebra-crossings", "Zebra crossings stay painted")
    _write_record(adr, "20260201-apples-first", "apples come first")
    _write_record(adr, "20260301-banana-split", "Banana splits are served cold")
    _write_record(adr, "20260401-apples-again", "Apples come first")
    first = rebuild(adr)
    titles = [line.split("[", 1)[1].split("]", 1)[0] for line in first.splitlines()[4:]]
    # Lowercased by Unicode rules, so case does not split "Apples" from "apples"; equal
    # titles fall back to filename order.
    assert titles == [
        "apples come first",
        "Apples come first",
        "Banana splits are served cold",
        "Zebra crossings stay painted",
    ]
    (adr / "README.md").write_text(first, encoding="utf-8")
    assert rebuild(adr) == first
