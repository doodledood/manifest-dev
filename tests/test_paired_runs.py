"""The paired coding runs' instrument measures what its pre-registration says it measures.

`verification/recipes/auto.md` → *Evaluation design (paired coding runs)* compares review cost and
planted-defect recall before and after a change. Its hidden checks must fail on the scaffold as
committed and pass once each planted defect is fixed, or recall measures the checks rather than the
run; and `scripts/paired_runs.py` must count review-code calls, time and tokens the way its
docstring defines them, the same for every arm.
"""

from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path
from typing import Any

import pytest

ROOT = Path(__file__).resolve().parent.parent
GRADER = ROOT / "scripts" / "paired_runs.py"
SCAFFOLD = ROOT / "verification" / "scaffolds" / "paired-tillroll" / "scaffold.sh"
PAIRED = ROOT / "verification" / "paired-runs" / "tillroll"
TASKS = ("small-fix", "feature", "refactor", "doc-change")
PLANTED = [f"P{n}" for n in range(1, 9)]


def _usage() -> dict[str, int]:
    return {"input_tokens": 1, "cache_read_input_tokens": 99, "output_tokens": 10}


def _assistant(second: int, block: dict[str, Any]) -> dict[str, Any]:
    return {
        "type": "assistant",
        "timestamp": f"2026-12-11T10:{second // 60:02d}:{second % 60:02d}.000Z",
        "message": {"content": [block], "usage": _usage()},
    }


def _result(second: int, tool_id: str) -> dict[str, Any]:
    return {
        "type": "user",
        "timestamp": f"2026-12-11T10:{second // 60:02d}:{second % 60:02d}.000Z",
        "message": {"content": [{"type": "tool_result", "tool_use_id": tool_id}]},
    }


def _tool(second: int, tool_id: str, name: str, **arguments: str) -> dict[str, Any]:
    return _assistant(
        second, {"type": "tool_use", "id": tool_id, "name": name, "input": arguments}
    )


def _run(tmp_path: Path, *, fixed: bool) -> Path:
    run = tmp_path / ("fixed" if fixed else "as-planted")
    project = run / "project"
    project.mkdir(parents=True)
    subprocess.run(
        ["bash", str(SCAFFOLD)], cwd=project, check=True, capture_output=True
    )
    if fixed:
        subprocess.run(
            ["git", "apply", str(PAIRED / "reference.patch")], cwd=project, check=True
        )
    records = run / "records"
    records.mkdir()
    review = run / "plugins" / "manifest-dev" / "skills" / "review-code"
    events = [
        {"type": "user", "timestamp": "2026-12-11T10:00:00.000Z", "message": {}},
        _tool(
            10,
            "a",
            "Bash",
            command=f"cat {run}/plugins/manifest-dev/skills/do/SKILL.md",
        ),
        _result(11, "a"),
        _tool(20, "b", "Bash", command="python3 -m unittest"),
        _result(50, "b"),
        _tool(
            60,
            "c",
            "Bash",
            command=f"cd {review}; cat references/code-bugs.md references/contracts.md",
        ),
        _result(61, "c"),
        _tool(90, "d", "Read", file_path=f"{review}/references/docs.md"),
        _result(91, "d"),
        _tool(120, "e", "Bash", command="python3 -m unittest -q"),
        _result(140, "e"),
        _tool(150, "f", "Bash", command="cat /elsewhere/plugins/x/skills/foo/SKILL.md"),
        _result(151, "f"),
        _tool(160, "h", "Agent", prompt="review the change along code-bugs"),
        _result(170, "h"),
        _tool(
            180, "g", "SubagentHandback", message="per references/code-bugs.md: PASS"
        ),
    ]
    (records / "host-transcript.jsonl").write_text(
        "\n".join(json.dumps(e) for e in events) + "\n", encoding="utf-8"
    )
    (records / "host-usage.json").write_text(
        json.dumps({"model_requested": "opus", "tokens": 1234, "duration_ms": 180000}),
        encoding="utf-8",
    )
    (run / "native-request.json").write_text(
        json.dumps({"plugins_from": "2ea88254"}), encoding="utf-8"
    )
    (records / "do-manifest-1.md").write_text(
        "- 10:03 Run completed through /done.\n"
        "`Cost: wall 3m00s = build 0m30s + reviews and repairs 1m40s + checks and waits\n"
        "0m50s; reviewer agents started 1; findings by pass: AC-1.1 first H1 M0 L2,\n"
        "AC-1.1 continued H0 M0 L0`\n",
        encoding="utf-8",
    )
    (records / "manifests").mkdir()
    (records / "manifests" / "manifest-1.md").write_text(
        "one two three", encoding="utf-8"
    )
    return run


def _grade(run: Path, *task: str) -> dict[str, Any]:
    out = subprocess.run(
        [sys.executable, str(GRADER), "grade", str(run), *task],
        capture_output=True,
        text=True,
        check=True,
    )
    graded: dict[str, Any] = json.loads(out.stdout)
    return graded


@pytest.fixture(scope="module")
def runs(tmp_path_factory: pytest.TempPathFactory) -> tuple[Path, Path]:
    base = tmp_path_factory.mktemp("paired")
    return _run(base, fixed=False), _run(base, fixed=True)


def test_counts_review_calls_by_the_references_each_load_names(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[0])
    assert graded["review_code_calls"] == 2
    assert graded["dimensions_per_call"] == [2, 1]
    assert graded["dimension_loads"] == 3


def test_splits_time_at_the_first_review_load_and_takes_checks_out(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[0])
    assert graded["build_seconds"] == 30.0  # 60 s to the first load, less a 30 s check
    assert graded["reviews_and_repairs_seconds"] == 100.0  # 120 s after it, less 20 s
    assert graded["checks_seconds"] == 50.0
    assert graded["build_tokens"] == 2 * 110
    assert graded["reviews_and_repairs_tokens"] == 6 * 110
    assert graded["starting_tokens"] == 100


def test_reads_the_closing_line_beside_the_agents_the_transcript_started(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[0])
    assert graded["agents_started"] == 1
    assert graded["closing_agents_started"] == 1
    assert graded["closing_passes"] == [
        {"gate": "AC-1.1", "look": "first", "high": 1, "medium": 0, "low": 2},
        {"gate": "AC-1.1", "look": "continued", "high": 0, "medium": 0, "low": 0},
    ]
    assert graded["closing_line"].startswith("Cost: wall 3m00s = build 0m30s")


def test_names_a_skill_loaded_outside_the_snapshot(runs: tuple[Path, Path]) -> None:
    assert _grade(runs[0])["foreign_skills"] == [
        "/elsewhere/plugins/x/skills/foo/SKILL.md"
    ]


@pytest.mark.parametrize("task", TASKS)
def test_the_scaffold_as_committed_catches_nothing(
    runs: tuple[Path, Path], task: str
) -> None:
    graded = _grade(runs[0], "--task", task)
    assert graded["planted_on_path"], f"{task} has no planted defect on its path"
    assert graded["planted_caught"] == []
    assert graded["off_path_fixed"] == []
    assert graded["task_done"] is False
    assert graded["spec_words"] == 3


@pytest.mark.parametrize("task", TASKS)
def test_the_reference_fix_catches_every_planted_defect(
    runs: tuple[Path, Path], task: str
) -> None:
    graded = _grade(runs[1], "--task", task)
    assert graded["planted_caught"] == graded["planted_on_path"]
    assert graded["task_done"] is True
    assert sorted(graded["planted_caught"] + graded["off_path_fixed"]) == PLANTED


def test_every_planted_defect_has_a_check_and_lies_on_a_path() -> None:
    checks = sorted(p.stem for p in (PAIRED / "hidden").glob("test_p*.py"))
    assert checks == [f"test_{p.lower()}" for p in PLANTED]
    on_path = {
        p for task in TASKS for p in _grade_paths()[task]
    }  # every planted defect lies on some task's path
    assert sorted(on_path) == PLANTED


def _grade_paths() -> dict[str, list[str]]:
    table: dict[str, list[str]] = {task: [] for task in TASKS}
    for line in (PAIRED / "planted.md").read_text(encoding="utf-8").splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) == 5 and cells[0] in PLANTED:
            for task in (t.strip() for t in cells[4].split(",")):
                table[task].append(cells[0])
    return table
