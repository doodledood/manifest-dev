"""Exercise the shipped renderer with independent membership and comparison inputs."""

from __future__ import annotations

import hashlib
import io
import json
import runpy
import subprocess
import sys
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path
from typing import Any

import pytest

TICKET_UP = (
    Path(__file__).resolve().parents[1] / "claude-plugins/manifest-dev/skills/ticket-up"
)
SCRIPT = TICKET_UP / "scripts/ranked-backlog.py"
GUIDE = (TICKET_UP / "references/RANKED_BACKLOG.md").read_text(encoding="utf-8")


def example() -> dict[str, Any]:
    data: dict[str, Any] = json.loads(GUIDE.split("```json\n")[1].split("```")[0])
    return data


def run(data: dict[str, Any] | str, *args: str, invalid: bool = False) -> str:
    result = subprocess.run(
        [sys.executable, str(SCRIPT), *args],
        input=data if isinstance(data, str) else json.dumps(data),
        capture_output=True,
        text=True,
        check=False,
    )
    if invalid:
        assert result.returncode == 1
        assert not result.stdout
        assert result.stderr.startswith("Cannot verify ranked backlog: ")
        return result.stderr
    assert result.returncode == 0, result.stderr
    return result.stdout


def test_documented_round_trip_and_torn_readback() -> None:
    data = example()
    expected = GUIDE.split("```markdown\n")[1].split("```")[0]
    assert run(data) == expected
    assert run(dict(data, record=expected)) == ""
    for damaged in (
        expected.replace("provisional #1", "provisional #2"),
        expected.replace("2. #7", "3. #7"),
        expected.replace(" [blocked by #8]", ""),
        expected.replace("Last edit:", "Other:"),
        expected.split("### Full ranking")[0],
    ):
        assert "differs" in run(dict(data, record=damaged), invalid=True)


def test_close_cascade_and_reopen_use_live_edges_and_current_positions() -> None:
    data = example()
    data["open"]["#7"].append("outside/9")
    data["pending"]["#7"] = ["2026-12-13", "planner"]
    before = run(data)
    assert "#7 (provisional #2)" in before
    assert "[blocked by #8] [blocked by outside/9]" in before
    # Close the first item. One external dependency remains.
    row = data["rows"].pop(0)
    del data["open"]["#8"], data["pending"]["#8"]
    data["open"]["#7"].remove("#8")
    after = run(data)
    assert "#8" not in after
    assert "Open issues ranked: 1" in after
    assert "#7 (provisional #1)" in after and "1. #7 " in after
    assert "[blocked by outside/9]" in after
    assert "[added 2026-12-13, by planner]" in after
    data["open"]["#7"].clear()
    data["pending"].clear()
    settled = run(data)
    assert "None." in settled
    assert "blocked by" not in settled and "provisional" not in settled
    # A reopen changes both order and review state.
    data["open"]["#8"] = []
    data["open"]["#7"].append("#8")
    data["rows"].insert(0, row)
    data["pending"]["#8"] = ["2026-12-14", "reopened"]
    reopened = run(data)
    assert "1. #8 " in reopened and "#8 (provisional #1)" in reopened
    assert "[blocked by #8]" in reopened and "by reopened" in reopened


@pytest.mark.parametrize("size", [0, 137, 300])
def test_file_ids_and_large_orders_are_complete(size: int) -> None:
    ids = [f"desk/{i:02}-ticket.md" for i in range(1, size + 1)]
    data = dict(
        example(),
        open={key: ids[i - 1 : i] if i else [] for i, key in enumerate(ids)},
        rows=[[key, "Cost: " + "x" * 230] for key in ids],
        pending={key: ["2026-12-14", "intake"] for key in ids[::10]},
    )
    record = run(data)
    assert f"Open issues ranked: {size}\n" in record
    delta, ranking = record.split("### Full ranking\n")
    assert [line.split()[:2] for line in ranking.splitlines()] == [
        [f"{i}.", key] for i, key in enumerate(ids, 1)
    ]
    assert delta.count("(provisional #") == len(ids[::10])
    if size == 300:
        assert len(record) > 65536  # Venue splitting must not discard the tail.
    assert not run(dict(data, record=record))


@pytest.mark.parametrize(
    ("key", "value"),
    [
        ("open", {"#7": [], "#9": []}),  # Count is right, membership is wrong.
        ("open", {"#7": [], "#8": [], "#9": []}),
        ("open", {"#7": ["#8"], "#8": ["#7"]}),
        ("open", {"#7": ["#7"], "#8": []}),
        ("open", {"#7": ["#8", "#8"], "#8": []}),
        ("open", {"#7": "#8", "#8": []}),
        ("pending", {"#9": ["2026-12-14", "unknown"]}),
        ("pending", {"#8": ["2026-12-15", "future"]}),
        ("pending", {"#8": ["2026-12-14", "@everyone"]}),
        ("rows", [["#8", "A: cost"], ["#8", "B: cost"]]),
        ("rows", [["#7", "A: cost"], ["#8", "B: cost"]]),
        ("edited", "2026-12-14T08:59:59Z"),
        ("as_of", "2026-12-09T09:00:00Z"),
        ("as_of", "2026-12-14T9:00:00Z"),
    ],
)
def test_invalid_publication_is_rejected(key: str, value: object) -> None:
    run({**example(), key: value}, invalid=True)


@pytest.mark.parametrize(
    "text",
    [
        "No reason",
        "T: cost\n2. #7 Spoof",
        "T: cost <!-- marker -->",
        "T: cost [provisional]",
        "T: cost [blocked by #7]",
        "T: [link](url)",
    ],
)
def test_one_line_without_forged_markers(text: str) -> None:
    data = example()
    data["rows"][0][1] = text
    run(data, invalid=True)


def test_duplicate_json_keys_cannot_hide_edges() -> None:
    assert "duplicate" in run('{"open":{"#7":["#8"],"#7":[]}}', invalid=True)


def test_required_trailers_round_trip(tmp_path: Path) -> None:
    config = tmp_path / "store-config.md"
    config.write_text(
        "Ranked backlog: store github:42\nRanked trailer: Bot-authored\nRanked trailer: Reviewed-by\n"
    )
    data = dict(
        example(),
        trailers={
            "Reviewed-by": "Planning team",
            "Bot-authored": "Planner (daily, v1.2).",
        },
    )
    expected = (
        run(example())
        + "\nBot-authored: Planner (daily, v1.2).\nReviewed-by: Planning team\n"
    )
    assert run(data, "--config", str(config)) == expected
    assert not run(dict(data, record=expected), "--config", str(config))
    for damaged in (
        expected.replace("Planning team", "Other"),
        expected + "Extra: text\n",
        run(example()),
    ):
        run(dict(data, record=damaged), "--config", str(config), invalid=True)
    run(data, invalid=True)
    run(example(), "--config", str(config), invalid=True)


@pytest.mark.parametrize(
    "value",
    [
        "“R&D; QA!” — 工程チーム (東京) – München",
        "🚀 Cafe\u0301 · Δοκιμή",
        "C# @ noon: release_bot",
        "Ⅳ. O'Neil, Sr. (+1)/QA:  v2-3",
    ],
)
def test_plain_trailer_text_is_preserved(tmp_path: Path, value: str) -> None:
    config = tmp_path / "store-config.md"
    config.write_text("Ranked backlog: store files\nRanked trailer: Reviewed-by\n")
    data = dict(example(), trailers={"Reviewed-by": value})
    expected = run(example()) + f"\nReviewed-by: {value}\n"
    assert run(data, "--config", str(config)) == expected
    assert not run(dict(data, record=expected), "--config", str(config))


@pytest.mark.parametrize(
    "bad",
    [
        "@someone",
        "Team · @someone",
        "Project#42",
        "one\nAnother: value",
        "one\rforged",
        "one\u2028two",
        "one\u2029two",
        "one\x00two",
        "one\x7ftwo",
        "one\u200btwo",
        "<!-- manifest-dev-rank-writer -->",
        "A <b>team</b>",
        "A &amp; B",
        "A &#x40;bot",
        "A &#64;bot",
        "[link](here)",
        "**bold**",
        "_emphasis_",
        "a $formula$",
        "a trailing\\",
        "a ~strike~",
        "`code`",
        "See https://host",
        "www.example.com",
        "Docs · WWW.example.com",
        "Docs — FTPS://example.com",
        "one\u202etwo",
        "abc\tdef",
        "",
        "   ",
        " extra",
        "extra ",
        "#42",
        7,
        None,
    ],
)
def test_rejects_injected_trailers(tmp_path: Path, bad: object) -> None:
    config = tmp_path / "store-config.md"
    config.write_text("Ranked backlog: store files\nRanked trailer: Reviewed-by\n")
    run(
        dict(example(), trailers={"Reviewed-by": bad}),
        "--config",
        str(config),
        invalid=True,
    )


# Exercise the full command with a fake at the gh process boundary. The fake retains
# remote state between commands, including writes whose responses the client loses.
ROOT = "<!-- manifest-dev-ranked-backlog -->"
NOTICE = "<!-- manifest-dev-rank-writer -->"
PART = "<!-- manifest-dev-ranked-backlog-part:"
BASE = "repos/org/project/issues/"
URL = "https://github.com/org/project/issues/42#issuecomment-"
STAMP = "2026-12-14T08:00:00Z"
EDITED = "2026-12-14T08:02:00Z"
SKEWED = "2026-12-14T08:02:01Z"
PIN = 7_000_000_001
TRAILER = "Bot-authored: Planning bot (daily).\nAudit-id: release-4\n"


def comment(key: int, body: str, **changes: Any) -> dict[str, Any]:
    return dict(
        {
            "body": body,
            "url": URL + str(key),
            "fullDatabaseId": str(key),
            "author": {"login": "planner"},
            "editor": None,
            "lastEditedAt": None,
            "createdAt": STAMP,
            "updatedAt": STAMP,
            "isMinimized": False,
            "userContentEdits": {"totalCount": 0, "nodes": []},
        },
        **changes,
    )


class Venue:
    def __init__(self) -> None:
        self.comments: dict[int, dict[str, Any]] = {}
        self.changes: list[tuple[str, int, str]] = []
        self.next_id = PIN
        self.fail = ""
        self.reads = 0
        self.members = [7, 8]
        self.issue_body = ""
        self.updated = EDITED

    def edit(self, body: str, actor: str = "planner") -> None:
        root = self.comments[PIN]
        history = root["userContentEdits"]
        if not history["totalCount"]:
            # GitHub adds the original revision on the first edit.
            history["nodes"].append(
                {
                    "id": "original",
                    "editedAt": STAMP,
                    "editor": root["author"],
                    "deletedAt": None,
                }
            )
            history["totalCount"] = 1
        history["totalCount"] += 1
        latest = {
            "id": f"edit-{history['totalCount']}",
            "editedAt": EDITED,
            "editor": {"login": actor},
            "deletedAt": None,
        }
        history["nodes"] = [latest, history["nodes"][0]]
        root.update(
            body=body,
            editor={"login": actor},
            updatedAt=self.updated,
            lastEditedAt=EDITED,
        )

    def query(self, query: str, variables: dict[str, Any]) -> dict[str, Any]:
        assert (variables["owner"], variables["name"]) == ("org", "project")
        repo: dict[str, Any] = {
            "nameWithOwner": "org/project",
            "viewerPermission": "WRITE",
        }
        if self.fail == "wrong repo":
            repo["nameWithOwner"] = "other/repo"
        parent = repo
        if "issue" in variables:
            assert variables["issue"] == 42
            parent = repo["issue"] = {
                "number": 24 if self.fail == "wrong issue" else 42
            }
        if "page: comments" in query:
            assert all(
                field in query
                for field in (
                    "editor",
                    "lastEditedAt",
                    "author",
                    "fullDatabaseId",
                    "updatedAt",
                    "createdAt",
                    "body",
                    "url",
                    "pageInfo",
                    "userContentEdits(first:2)",
                    "editedAt",
                    "deletedAt",
                )
            )
            if not variables["cursor"]:
                self.reads += 1
                if self.fail == "race" and self.reads == 3:
                    self.comments[PIN]["body"] += "another edit"
                if self.fail == "earlier notice" and self.reads == 3:
                    self.comments[2] = comment(2, NOTICE)
                if self.fail == "late restore" and self.reads == 5:
                    saved = self.comments[PIN]["body"]
                    self.edit("foreign update", "colleague")
                    self.edit(saved)
                if self.fail == "late change" and self.reads == 4:
                    self.edit("foreign update", "colleague")
            nodes = list(self.comments.values())
        else:
            assert "page: issues(states:[OPEN]" in query or "page: subIssues" in query
            nodes = []
            for key in self.members:
                blockers = [8] if key == 7 else []
                if self.fail == "removed":
                    blockers = []
                if self.fail == "edge":
                    blockers = [7]
                nodes.append(
                    {
                        "number": key,
                        "body": self.issue_body if key == 7 else "",
                        "repository": {"nameWithOwner": "org/project"},
                        "state": "OPEN",
                        "blockedBy": {
                            "totalCount": len(blockers),
                            "nodes": [
                                {
                                    "number": n,
                                    "state": "OPEN",
                                    "repository": {"nameWithOwner": "org/project"},
                                }
                                for n in blockers
                            ],
                        },
                    }
                )
        start = int(variables["cursor"] or 0)
        end = start + 2
        parent["page"] = {
            "nodes": nodes[start:end],
            "totalCount": len(nodes) + (self.fail == "incomplete"),
            "pageInfo": {"hasNextPage": end < len(nodes), "endCursor": str(end)},
        }
        return {"data": {"viewer": {"login": "planner"}, "repository": repo}}

    def gh(
        self, args: list[str], *, input: bytes, **kwargs: Any
    ) -> subprocess.CompletedProcess[bytes]:
        assert args[:5] == ["gh", "api", "--hostname", "github.com", "--method"]
        method, path = args[5:7]
        request = json.loads(input) if input else {}
        result: Any
        if path == "graphql":
            assert method == "POST"
            result = self.query(**request)
        elif method == "GET":
            user = path.split("/")[-2]
            assert path == f"repos/org/project/collaborators/{user}/permission"
            result = {
                "user": {"login": user},
                "permission": "read" if user == "stranger" else "write",
            }
        elif method == "DELETE":
            key = int(path.split("/")[-1])
            assert path == BASE + f"comments/{key}"
            self.changes.append((method, key, self.comments.pop(key)["body"]))
            result = None
        else:
            body = request["body"]
            assert len(body) < 65536
            if method == "POST":
                assert path == BASE + "42/comments"
                self.next_id += 1
                key = self.next_id
                self.comments[key] = comment(key, body)
            else:
                assert method == "PATCH" and path == BASE + f"comments/{PIN}"
                key = PIN
                if self.fail == "intervening edit":
                    self.edit("foreign update", "colleague")
                self.edit(body)
                if self.fail == "restored":
                    self.edit("foreign update", "colleague")
                    self.edit(body)
                if self.fail == "foreign readback":
                    self.edit(body, "colleague")
            self.changes.append((method, key, body))
            if self.fail == "lost response" and body.startswith(ROOT):
                raise subprocess.CalledProcessError(1, args, stderr=b"private token")
            if (self.fail == "bad part" and body.startswith(PART)) or (
                self.fail == "bad root" and body.startswith(ROOT)
            ):
                self.comments[key]["body"] += "damage"
            result = {
                "id": key,
                "updated_at": (
                    STAMP
                    if self.fail == "wrong receipt"
                    else self.comments[key]["updatedAt"]
                ),
                "html_url": URL + str(key),
                "body": body,
                "user": {"login": "planner"},
            }
        return subprocess.CompletedProcess(args, 0, json.dumps(result).encode())

    def cli(
        self,
        data: dict[str, Any] | None = None,
        base: str = "new",
        *,
        scope: str = "store",
        error: str = "",
    ) -> tuple[str, str]:
        args = ["read"] if data is None else ["publish", "--base", base]
        args.extend(["--repo", "org/project", "--actor", "planner", "--scope", scope])
        stdout, stderr = io.StringIO(), io.StringIO()
        with pytest.MonkeyPatch.context() as patch:
            patch.setattr(sys, "argv", [str(SCRIPT), *args])
            patch.setattr(sys, "stdin", io.StringIO(json.dumps(data)))
            patch.setattr(subprocess, "run", self.gh)
            patch.syspath_prepend(str(SCRIPT.parent))
            with (
                redirect_stdout(stdout),
                redirect_stderr(stderr),
                pytest.raises(SystemExit) as exc,
            ):
                runpy.run_path(str(SCRIPT), run_name="__main__")
        out, err = stdout.getvalue(), stderr.getvalue()
        assert exc.value.code == int(bool(error)), err
        if error:
            assert not out and error in err, err
            assert "Traceback" not in err and "private token" not in err
        return out, err.removeprefix("Base: ").strip()


@pytest.fixture
def venue(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Venue:
    monkeypatch.chdir(tmp_path)
    Path("tickets").mkdir()
    configure()
    return Venue()


def configure(
    pin: int | None = None, *, trailers: bool = False, scope: str = "store"
) -> None:
    destination = "github:42" + (f"/{pin}" if pin else "")
    fields = (
        "Ranked trailer: Bot-authored\nRanked trailer: Audit-id\n" if trailers else ""
    )
    Path("tickets/store-config.md").write_text(
        f"Ranked backlog: {scope} {destination}\n" + fields
    )


def plan() -> dict[str, Any]:
    data = example()
    data["last_full"] = data["as_of"]
    return data


def existing(venue: Venue) -> str:
    configure(PIN)
    venue.comments[PIN] = comment(PIN, run(example()))
    return venue.cli()[1]


def test_create_then_publish_reviewed_record(venue: Venue) -> None:
    configure(trailers=True)
    data = dict(
        plan(),
        trailers={"Bot-authored": "Planning bot (daily).", "Audit-id": "release-4"},
    )
    data["record"] = run(plan()) + "\n" + TRAILER
    assert venue.cli(data)[0] == f"github:42/{PIN+2}\n"
    assert [(m, i) for m, i, _ in venue.changes] == [
        ("POST", PIN + 1),
        ("POST", PIN + 2),
        ("DELETE", PIN + 1),
    ]
    assert all(body.endswith("\n" + TRAILER) for _, _, body in venue.changes)
    assert venue.comments[PIN + 2]["body"] == data["record"]
    venue.cli(data, error="existing root")
    configure(PIN + 2, trailers=True)
    record, revision = venue.cli()
    assert record == data["record"] and len(revision) == 64
    data["record"] += "Unknown: extra"
    venue.cli(data, revision, error="differs")
    assert len(venue.changes) == 3


def test_publish_unicode_trailers_over_an_existing_record(venue: Venue) -> None:
    configure(PIN, trailers=True)
    prior = run(example()) + "\n" + TRAILER
    venue.comments[PIN] = comment(PIN, prior)
    old, revision = venue.cli()
    assert old == prior

    data = dict(
        plan(),
        trailers={"Bot-authored": "Example · Product Lead", "Audit-id": "release-4"},
    )
    suffix = "\nBot-authored: Example · Product Lead\nAudit-id: release-4\n"
    expected = run(plan()) + suffix
    assert run(data, "--config", "tickets/store-config.md") == expected
    assert venue.cli(data, revision)[0] == f"github:42/{PIN}\n"
    assert all(body.endswith(suffix) for _, _, body in venue.changes)
    assert venue.cli()[0] == expected


def test_update_and_reject_stale_plan(venue: Venue) -> None:
    rev = existing(venue)
    expected = run(plan())
    assert venue.cli(plan(), rev)[0] == f"github:42/{PIN}\n"
    assert venue.cli()[0] == expected
    assert venue.changes[1] == ("PATCH", PIN, expected)
    venue.cli(plan(), rev, error="stale")
    assert len(venue.changes) == 3


@pytest.mark.parametrize("updated", [SKEWED, "2026-12-14T08:01:59Z", EDITED])
def test_owned_edit_readback(venue: Venue, updated: str) -> None:
    rev = existing(venue)
    venue.updated = updated
    assert venue.cli(plan(), rev)[0] == f"github:42/{PIN}\n"
    assert venue.cli()[0] == run(plan())
    assert [method for method, _, _ in venue.changes] == ["POST", "PATCH", "DELETE"]
    assert set(venue.comments) == {PIN}

    # A second edit in the same second must follow the reviewed edit ID.
    _, revision = venue.cli()
    data = plan()
    data["rows"][0][1] = "New plan: Updated evidence"
    assert venue.cli(data, revision)[0] == f"github:42/{PIN}\n"
    assert venue.cli()[0] == run(data)


def test_same_record_needs_no_new_edit(venue: Venue) -> None:
    rev = existing(venue)
    venue.updated = SKEWED
    venue.cli(plan(), rev)
    _, revision = venue.cli()
    venue.changes.clear()
    assert venue.cli(plan(), revision)[0] == f"github:42/{PIN}\n"
    assert venue.cli()[1] == revision
    assert [method for method, _, _ in venue.changes] == ["POST", "DELETE"]

    venue.reads = 0
    venue.fail = "late change"
    venue.updated = EDITED
    venue.cli(plan(), revision, error="changed")
    assert venue.comments[PIN]["body"] == "foreign update"
    assert set(venue.comments) == {PIN}


@pytest.mark.parametrize("actor", ["stranger", "colleague"])
def test_skew_cannot_authorize_another_editor(venue: Venue, actor: str) -> None:
    rev = existing(venue)
    venue.updated = SKEWED
    venue.edit(run(example()), actor)
    venue.cli(error="unverifiable")
    venue.cli(plan(), rev, error="unverifiable")
    assert not venue.changes


@pytest.mark.parametrize("count", [2, 0, False])
def test_missing_editor_cannot_hide_same_second_change(
    venue: Venue, count: int
) -> None:
    existing(venue)
    venue.edit(run(example()))
    root = venue.comments[PIN]
    root.update(editor=None, lastEditedAt=None, updatedAt=STAMP)
    root["userContentEdits"]["totalCount"] = count
    if count is False:
        root["userContentEdits"]["nodes"] = []
    venue.cli(error="unverifiable")
    assert not venue.changes


@pytest.mark.parametrize(
    "fault",
    [
        "missing",
        "foreign",
        "wrong time",
        "deleted",
        "no id",
        "incomplete",
        "old edit",
        "invalid date",
    ],
)
def test_skew_requires_matching_latest_edit(venue: Venue, fault: str) -> None:
    existing(venue)
    venue.updated = SKEWED
    venue.edit(run(example()))
    root = venue.comments[PIN]
    history = root["userContentEdits"]
    latest = history["nodes"][0]
    if fault == "missing":
        root["userContentEdits"] = None
    elif fault == "foreign":
        latest["editor"] = {"login": "colleague"}
    elif fault == "wrong time":
        latest["editedAt"] = SKEWED
    elif fault == "deleted":
        latest["deletedAt"] = SKEWED
    elif fault == "no id":
        latest["id"] = ""
    elif fault == "incomplete":
        history["nodes"].pop()
    elif fault == "old edit":
        root["lastEditedAt"] = latest["editedAt"] = "2026-12-14T07:59:59Z"
    else:
        root["lastEditedAt"] = latest["editedAt"] = "2026-12-32T08:02:00Z"
    venue.cli(error="Cannot verify")
    assert not venue.changes


@pytest.mark.parametrize("updated", [SKEWED, EDITED])
def test_restored_bytes_are_a_stale_review(venue: Venue, updated: str) -> None:
    existing(venue)
    venue.updated = updated
    old = run(example())
    venue.edit(old)
    _, rev = venue.cli()
    venue.edit("another record", "colleague")
    venue.edit(old)
    venue.cli(plan(), rev, error="stale")
    assert not venue.changes


@pytest.mark.parametrize(
    "fault",
    [
        "intervening edit",
        "restored",
        "late restore",
        "foreign readback",
        "wrong receipt",
    ],
)
@pytest.mark.parametrize("updated", [SKEWED, EDITED])
def test_uncertain_revision_keeps_writer_notice(
    venue: Venue, fault: str, updated: str
) -> None:
    existing(venue)
    venue.updated = updated
    venue.edit(run(example()))
    _, rev = venue.cli()
    venue.reads = 0
    venue.fail = fault
    venue.cli(plan(), rev, error="Keep notice")
    assert [method for method, _, _ in venue.changes] == ["POST", "PATCH"]
    assert venue.comments[PIN + 1]["body"].startswith(NOTICE)


@pytest.mark.parametrize(
    "setting",
    [
        "",
        "Ranked trailer: Bot-authored",
        "> Ranked backlog: store github:42",
        "> Example:\nRanked backlog: store github:42",
        "<pre>\nRanked backlog: store github:42\n</pre>",
        "<blockquote>\nRanked backlog: store github:42\n</blockquote>",
        "Ranked backlog: store github:42\nRanked trailer: Field <!-- required -->",
        "Ranked backlog: store github:42\nRanked backlog: store github:43 <!-- also -->",
        "    Ranked backlog: store github:42",
        "```text\nRanked backlog: store github:42\n```",
        "<!--\nRanked backlog: store github:42\n-->",
        "Ranked backlog: store files",
        "Ranked backlog: effort:other github:42",
        "Ranked backlog: store github:42\nRanked backlog: effort:desk github:43",
        "Ranked backlog: store github:42\nRanked backlog: store github:43",
        "Ranked backlog: store github:42\nRanked trailer: @inject",
        "Ranked backlog: store github:42\nRanked trailer: Audit\nRanked trailer: audit",
    ],
)
def test_configuration_stops_before_network(venue: Venue, setting: str) -> None:
    Path("tickets/store-config.md").write_text(setting + "\n")
    venue.cli(plan(), error="Cannot verify")
    assert not venue.reads and not venue.changes


@pytest.mark.parametrize("fault", ["wrong repo", "wrong issue", "incomplete"])
def test_uncertain_target(venue: Venue, fault: str) -> None:
    venue.fail = fault
    venue.cli(plan(), error="Cannot verify")
    assert not venue.changes


def test_earliest_trusted_root_and_creator_editor_checks(venue: Venue) -> None:
    old = run(example())
    rev = existing(venue)
    venue.comments[1] = comment(1, old, author={"login": "stranger"})
    assert venue.cli()[1] == rev
    venue.comments[2] = comment(2, old, author={"login": "colleague"})
    venue.cli(plan(), rev, error="pin")
    del venue.comments[2]
    changes: dict[str, Any]
    for changes in (
        {"editor": {"login": "stranger"}, "lastEditedAt": STAMP},
        {"editor": {"login": "colleague"}, "lastEditedAt": STAMP},
        {"lastEditedAt": STAMP},
        {"editor": {}},
        {"author": None},
        {"url": URL.replace("42", "43") + str(PIN)},
        {"body": old.replace(ROOT, "")},
        {"body": old + "Human note\n"},
    ):
        venue.comments[PIN] = dict(comment(PIN, old), **changes)
        venue.cli(plan(), rev, error="Cannot verify")
    assert not venue.changes


@pytest.mark.parametrize(
    "problem", ["edge", "race", "earlier notice", "membership", "removed"]
)
def test_recheck_before_switch_preserves_foreign_work(
    venue: Venue, problem: str
) -> None:
    rev = existing(venue)
    venue.reads = 0
    if problem == "membership":
        venue.members.append(9)
    venue.fail = problem
    venue.cli(plan(), rev, error="Cannot verify")
    assert [m for m, _, _ in venue.changes] == ["POST", "DELETE"]
    assert all(i == PIN + 1 and b.startswith(NOTICE) for _, i, b in venue.changes)
    if problem == "earlier notice":
        assert venue.comments[2]["body"] == NOTICE


@pytest.mark.parametrize("fault", ["lost response", "bad root"])
def test_uncertain_write_keeps_notice(venue: Venue, fault: str) -> None:
    rev = existing(venue)
    venue.fail = fault
    venue.cli(plan(), rev, error="Keep notice")
    assert venue.comments[PIN + 1]["body"].startswith(NOTICE)
    assert [m for m, _, _ in venue.changes] == ["POST", "PATCH"]


def test_oversized_order_verified_before_and_after_switch(venue: Venue) -> None:
    configure(PIN, trailers=True)
    prior = run(example()) + "\n" + TRAILER
    venue.comments[PIN] = comment(PIN, prior)
    rev = venue.cli()[1]
    data = plan()
    data["rows"][0][1] = "Plan: " + "é" * 34000
    data["trailers"] = {
        "Bot-authored": "Planning bot (daily).",
        "Audit-id": "release-4",
    }
    venue.fail = "bad part"
    venue.cli(data, rev, error="continuation")
    assert venue.comments[PIN]["body"] == prior
    assert not any(m == "PATCH" for m, _, _ in venue.changes)
    venue.fail = ""
    venue.changes.clear()
    venue.cli(data, rev)
    assert [m for m, _, _ in venue.changes] == [
        "POST",
        "POST",
        "POST",
        "PATCH",
        "DELETE",
    ]
    assert all(b.endswith("\n" + TRAILER) for _, _, b in venue.changes)
    root = venue.comments[PIN]["body"]
    chunks = []
    for i, (_, key, body) in enumerate(venue.changes[1:3], 1):
        header, payload = body.removesuffix("\n" + TRAILER).split("\n", 1)
        assert header.startswith(PART) and header.endswith(f" {i}/2 -->")
        assert payload.endswith("\n")
        assert (
            f"{i}. {URL}{key} sha256:{hashlib.sha256(payload.encode()).hexdigest()}"
            in root
        )
        chunks.append(payload)
    expected = run(data, "--config", "tickets/store-config.md")
    assert ROOT + "\n" + "".join(chunks) + "\n" + TRAILER == expected == venue.cli()[0]
    venue.comments[key].update(editor={"login": "planner"}, lastEditedAt=STAMP)
    venue.cli(error="invalid continuation")
    del venue.comments[key]
    venue.cli(error="missing continuation")


def test_first_plan_needs_complete_review_and_matching_pin(venue: Venue) -> None:
    venue.cli(example(), error="initial full plan")
    configure(PIN)
    venue.cli(plan(), error="pin")
    assert not venue.changes


def test_effort_uses_its_own_scope(venue: Venue) -> None:
    configure(scope="effort:desk")
    venue.cli(plan(), error="no unique")
    assert not venue.reads
    assert venue.cli(plan(), scope="effort:desk")[0] == f"github:42/{PIN+2}\n"


def test_read_rejects_missing_or_unsafe_stored_trailers(venue: Venue) -> None:
    configure(PIN, trailers=True)
    old = run(example())
    for tail in [
        "",
        "\n" + TRAILER.replace("bot", "@bot"),
        "\n" + TRAILER.replace("bot", "· **bot**"),
        "\n" + TRAILER.replace("bot", "· www.example.com"),
        "\n" + TRAILER.replace("bot", "·\u2028bot"),
        "\n" + TRAILER.replace("release-4", "release-4 "),
        "\n" + TRAILER.replace("Audit-id", "Bot-authored"),
    ]:
        venue.comments[PIN] = comment(PIN, old + tail)
        venue.cli(error="trailer")
    assert not venue.changes


def test_empty_order_and_size_boundary(venue: Venue) -> None:
    data: dict[str, Any] = dict(plan(), pending={}, rows=[], open={})
    venue.members = []
    venue.cli(data)
    configure(PIN + 2)
    assert venue.cli()[0] == run(data)


@pytest.mark.parametrize("length", [65535, 65536])
def test_comment_limit_and_cleanup_of_superseded_parts(
    venue: Venue, length: int
) -> None:
    rev = existing(venue)
    data: dict[str, Any] = dict(plan(), pending={})
    data["rows"][1][1] += "x" * (length - len(run(data)))
    venue.cli(data, rev)
    saved, rev = venue.cli()
    assert len(saved) == length
    assert ("Edition:" in venue.comments[PIN]["body"]) == (length == 65536)
    assert len(venue.comments) == (3 if length == 65536 else 1)
    venue.cli(plan(), rev)
    assert list(venue.comments) == [PIN] and venue.cli()[0] == run(plan())


def test_oversized_single_line_rejected_before_writing(venue: Venue) -> None:
    data = plan()
    data["rows"][1][1] += "x" * 65536
    venue.cli(data, error="single line")
    assert not venue.changes


def test_bad_dates_do_not_echo_private_input() -> None:
    for data in (
        dict(example(), as_of="private-value"),
        dict(example(), pending={"#8": ["private-value", "intake"]}),
    ):
        assert "private-value" not in run(data, invalid=True)


def test_mixed_readback_and_wrong_delta_cannot_be_overwritten(venue: Venue) -> None:
    rev = existing(venue)
    body = venue.comments[PIN]["body"]
    for mixed in (
        body.replace("- #8", "- #123 Owner note\n- #8"),
        body.replace("provisional #1", "provisional #2"),
        body.replace("2. #7", "2. #8"),
    ):
        venue.comments[PIN]["body"] = mixed
        venue.cli(error="backlog")
        venue.cli(plan(), rev, error="backlog")
    assert not venue.changes


def test_impossible_part_index_stops_before_staging(venue: Venue) -> None:
    configure(trailers=True)
    data = dict(plan(), trailers={"Bot-authored": "x" * 65235, "Audit-id": "release"})
    venue.cli(data, error="index")
    assert not venue.changes


@pytest.mark.parametrize("field", ["Depends on: #8", "Depends on: #1, #8\r\n"])
def test_body_only_dependency_is_not_a_removed_edge(venue: Venue, field: str) -> None:
    venue.fail = "removed"
    venue.issue_body = field
    assert venue.cli(plan())[0] == f"github:42/{PIN+2}\n"


@pytest.mark.parametrize(
    "body",
    [
        "Depends on: other/team#8",
        "Depends on: #8a",
        "```text\nDepends on: #8\n```",
        "<!--\nDepends on: #8\n-->",
        "Depends on: <!-- #8 -->",
        "> Example:\nDepends on: #8",
    ],
)
def test_only_bare_local_dependencies_count(venue: Venue, body: str) -> None:
    venue.fail = "removed"
    venue.issue_body = body
    venue.cli(plan(), error="live blockers changed")
    data = plan()
    data["open"]["#7"] = []
    assert venue.cli(data)[0].startswith("github:42/")


@pytest.mark.parametrize("marker", [ROOT, NOTICE])
def test_automation_record_with_untrusted_edit_is_not_an_absent_record(
    venue: Venue, marker: str
) -> None:
    venue.comments[13] = comment(
        13,
        marker,
        editor={"login": "stranger"},
        lastEditedAt=STAMP,
    )
    venue.cli(plan(), error="edited")
    assert 13 in venue.comments
    assert not any(body.startswith(ROOT) for _, _, body in venue.changes)
