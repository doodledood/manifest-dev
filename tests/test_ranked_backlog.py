"""Exercise the shipped renderer with independent membership and comparison inputs."""

from __future__ import annotations

import json
import subprocess
import sys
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


def run(data: dict[str, Any] | str, *, invalid: bool = False) -> str:
    result = subprocess.run(
        [sys.executable, str(SCRIPT)],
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


def test_bad_dates_do_not_echo_private_input() -> None:
    for data in (
        dict(example(), as_of="private-value"),
        dict(example(), pending={"#8": ["private-value", "intake"]}),
    ):
        assert "private-value" not in run(data, invalid=True)
