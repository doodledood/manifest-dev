"""The paired coding runs' instrument measures what its pre-registration says it measures.

`verification/recipes/auto.md` → *Evaluation design (paired coding runs)* compares review cost and
planted-defect recall before and after a change. Its hidden checks must fail on the scaffold as
committed and pass once each planted defect is fixed, or recall measures the checks rather than the
run; and `scripts/paired_runs.py` must count review-code calls, time and tokens the way its
docstring defines them, the same for every arm.
"""

from __future__ import annotations

import json
import os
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


def _result(second: int, tool_id: str, output: str = "") -> dict[str, Any]:
    block: dict[str, Any] = {"type": "tool_result", "tool_use_id": tool_id}
    if output:
        block["content"] = [{"type": "text", "text": output}]
    return {
        "type": "user",
        "timestamp": f"2026-12-11T10:{second // 60:02d}:{second % 60:02d}.000Z",
        "message": {"content": [block]},
    }


def _tool(second: int, tool_id: str, name: str, **arguments: str) -> dict[str, Any]:
    return _assistant(
        second, {"type": "tool_use", "id": tool_id, "name": name, "input": arguments}
    )


def _commit(project: Path, second: int, message: str, *paths: str) -> None:
    """Commit `paths` as if at `second` past 10:00, the transcript's clock."""
    stamp = f"2026-12-11T10:{second // 60:02d}:{second % 60:02d}+00:00"
    env = {**os.environ, "GIT_COMMITTER_DATE": stamp, "GIT_AUTHOR_DATE": stamp}
    subprocess.run(["git", "add", *paths], cwd=project, check=True)
    subprocess.run(["git", "commit", "-qm", message], cwd=project, env=env, check=True)


def _run(tmp_path: Path, *, fixed: bool) -> Path:
    run = tmp_path / ("fixed" if fixed else "as-planted")
    project = run / "project"
    project.mkdir(parents=True)
    subprocess.run(
        ["bash", str(SCAFFOLD)], cwd=project, check=True, capture_output=True
    )
    if fixed:  # in two commits: the README's fixes, then the code's
        subprocess.run(
            ["git", "apply", str(PAIRED / "reference.patch")], cwd=project, check=True
        )
        _commit(project, 65, "docs: match the README to the command", "README.md")
        _commit(project, 130, "fix: the rest", ".")
    records = run / "records"
    records.mkdir()
    review = run / "plugins" / "manifest-dev" / "skills" / "review-code"
    manifest = records / "manifests" / "manifest-1.md"
    events = [
        {"type": "user", "timestamp": "2026-12-11T10:00:00.000Z", "message": {}},
        # define reads a reference to write a gate: not a review-code call
        _tool(5, "r", "Bash", command=f"cat {review}/references/code-bugs.md"),
        _result(6, "r"),
        _tool(
            10,
            "a",
            "Bash",
            command=f"cat {run}/plugins/manifest-dev/skills/do/SKILL.md",
        ),
        _result(11, "a"),
        _tool(
            12,
            "i",
            "Bash",
            command=f"cd {run} && cat plugins/manifest-dev/skills/define/SKILL.md",
        ),
        _result(13, "i"),
        _tool(14, "j", "Bash", command="cat skills/define/SKILL.md"),
        _result(15, "j"),
        _tool(20, "b", "Bash", command="python3 -m unittest"),
        _result(50, "b"),
        _tool(55, "m", "Write", file_path=str(manifest), content="one two three"),
        _result(56, "m"),
        # one bundle reading its references one at a time: one review-code call
        _tool(60, "c", "Bash", command=f"cd {review}; cat references/code-bugs.md"),
        _result(61, "c"),
        _tool(70, "c2", "Read", file_path=f"{review}/references/contracts.md"),
        _result(71, "c2"),
        _tool(90, "d", "Read", file_path=f"{review}/references/docs.md"),
        _result(91, "d"),
        _tool(120, "e", "Bash", command="python3 -m unittest -q"),
        _result(140, "e"),
        # a repair is committed, so the next read opens a second pass
        _tool(145, "k", "Bash", command="git -C project commit -qam 'fix'"),
        _result(146, "k"),
        _tool(147, "l", "Read", file_path=f"{review}/references/code-bugs.md"),
        _result(148, "l"),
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
        "AC-1.1 H0 M0 L0`\n",
        encoding="utf-8",
    )
    manifest.parent.mkdir()
    manifest.write_text("one two three", encoding="utf-8")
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


def test_counts_one_call_per_review_pass_after_the_manifest(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[0])
    # the read before the Manifest is define's; three reads one at a time are one bundle; the
    # read after the commit is a second pass
    assert graded["reference_estimate_v1"]["review_code_calls"] == 2
    assert graded["reference_estimate_v1"]["dimensions_per_call"] == [3, 1]
    assert graded["reference_estimate_v1"]["dimension_loads"] == 4


def _without_the_commit(run: Path, replacement: dict[str, Any] | None) -> None:
    """Drop the repair commit between the two passes, or put another call in its place."""
    transcript = run / "records" / "host-transcript.jsonl"
    lines = []
    for line in transcript.read_text(encoding="utf-8").splitlines():
        if '"id": "k"' in line:
            if replacement is not None:
                lines.append(json.dumps(replacement))
            continue
        lines.append(line)
    transcript.write_text("\n".join(lines) + "\n", encoding="utf-8")


def test_a_pass_stays_open_until_the_project_changes(tmp_path: Path) -> None:
    run = _run(tmp_path, fixed=False)
    _without_the_commit(run, None)
    graded = _grade(run)
    assert graded["reference_estimate_v1"]["dimensions_per_call"] == [
        3
    ]  # code-bugs read again counts once


def test_a_read_of_review_codes_skill_opens_a_new_pass(tmp_path: Path) -> None:
    run = _run(tmp_path, fixed=False)
    skill = run / "plugins" / "manifest-dev" / "skills" / "review-code" / "SKILL.md"
    _without_the_commit(run, _tool(145, "k", "Read", file_path=str(skill)))
    assert _grade(run)["reference_estimate_v1"]["dimensions_per_call"] == [3, 1]


def test_splits_time_at_the_manifest_and_the_first_review_load_and_takes_checks_out(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[0])
    assert (
        graded["reference_estimate_v1"]["understanding_seconds"] == 25.0
    )  # 55 s to the Manifest, less 30 s
    assert (
        graded["reference_estimate_v1"]["build_seconds"] == 5.0
    )  # the Manifest at 55 s to the first load at 60
    assert (
        graded["reference_estimate_v1"]["reviews_and_repairs_seconds"] == 100.0
    )  # 120 s after it, less 20 s
    assert graded["reference_estimate_v1"]["checks_seconds"] == 50.0
    assert graded["reference_estimate_v1"]["understanding_tokens"] == 5 * 110
    assert graded["reference_estimate_v1"]["build_tokens"] == 1 * 110
    assert graded["reference_estimate_v1"]["reviews_and_repairs_tokens"] == 9 * 110
    assert graded["starting_tokens"] == 100


def test_a_run_with_no_review_load_after_its_manifest_leaves_the_split_unknown(
    tmp_path: Path,
) -> None:
    run = _run(tmp_path, fixed=False)
    transcript = run / "records" / "host-transcript.jsonl"
    kept = [  # drop the review-code reads after the Manifest, keeping define's before it
        line
        for line in transcript.read_text(encoding="utf-8").splitlines()
        if not any(f'"id": "{i}"' in line for i in ("c", "c2", "d", "l"))
    ]
    transcript.write_text("\n".join(kept) + "\n", encoding="utf-8")
    graded = _grade(run)
    assert graded["reference_estimate_v1"]["review_code_calls"] == 0
    assert graded["reference_estimate_v1"]["build_seconds"] is None
    assert graded["reference_estimate_v1"]["reviews_and_repairs_seconds"] is None
    assert graded["reference_estimate_v1"]["build_tokens"] is None


def _write_manifest_unnamed(run: Path, output: str) -> None:
    """Write the Manifest through a name the shell builds, as runs do, and name it at the end.

    Its write at 55 s names the file only in `output`; the closing report at 180 s names it, and
    the run's commits at 65 s and 130 s come between.
    """
    manifest = run / "records" / "manifests" / "manifest-1.md"
    transcript = run / "records" / "host-transcript.jsonl"
    events = []
    for line in transcript.read_text(encoding="utf-8").splitlines():
        event = json.loads(line)
        block = (event.get("message", {}).get("content") or [{}])[0]
        if block.get("id") == "m":
            event = _tool(
                55,
                "m",
                "Bash",
                command='M=records/manifests/manifest-$(date +%s).md; cat > "$M"; echo "$M"',
            )
        elif block.get("tool_use_id") == "m":
            event = _result(56, "m", output)
        elif block.get("id") == "g":
            event = _tool(180, "g", "SubagentHandback", message=f"Manifest: {manifest}")
        events.append(event)
    transcript.write_text(
        "\n".join(json.dumps(e) for e in events) + "\n", encoding="utf-8"
    )


def test_finds_a_manifest_whose_write_names_it_only_in_what_it_prints(
    tmp_path: Path,
) -> None:
    run = _run(tmp_path, fixed=True)
    _write_manifest_unnamed(run, str(run / "records" / "manifests" / "manifest-1.md"))
    graded = _grade(run)
    assert (
        graded["reference_estimate_v1"]["understanding_seconds"] == 25.0
    )  # 55 s to the write, less 30 s
    assert graded["reference_estimate_v1"]["build_seconds"] == 5.0


def test_refuses_a_run_whose_manifest_write_cannot_be_seen(tmp_path: Path) -> None:
    run = _run(tmp_path, fixed=True)
    _write_manifest_unnamed(run, "")
    out = subprocess.run(
        [sys.executable, str(GRADER), "grade", str(run)],
        capture_output=True,
        text=True,
    )
    assert out.returncode != 0
    assert "committed before any tool call named the Manifest's file" in out.stderr


def test_reads_the_closing_line_beside_the_agents_the_transcript_started(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[0])
    assert graded["reference_estimate_v1"]["agent_calls"] == 1
    assert graded["self_report"]["closing_agents_started"] == 1
    assert graded["self_report"]["closing_passes"] == [
        {"gate": "AC-1.1", "look": "first", "high": 1, "medium": 0, "low": 2},
        # A log written since #492 names no look; one written before it still parses.
        {"gate": "AC-1.1", "look": None, "high": 0, "medium": 0, "low": 0},
    ]
    assert graded["self_report"]["closing_line"].startswith(
        "Cost: wall 3m00s = build 0m30s"
    )


def test_names_a_skill_outside_the_snapshot_and_one_it_cannot_place(
    runs: tuple[Path, Path],
) -> None:
    # The relative path after `cd {run}` lies in the snapshot; the one with no `cd` cannot be placed.
    assert _grade(runs[0])["foreign_skills"] == [
        "/elsewhere/plugins/x/skills/foo/SKILL.md",
        "skills/define/SKILL.md",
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


def test_attributes_each_commit_by_the_hidden_check_it_first_passes(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[1], "--task", "small-fix")
    assert [(c["kind"], c["fixes"]) for c in graded["commits"]] == [
        ("off-path", ["P7", "P8"]),  # the README's fixes lie on doc-change's path
        (
            "task",
            ["P1", "P2", "P3", "P4", "P5", "P6"]
            + ["TASK_DOC_CHANGE", "TASK_FEATURE", "TASK_REFACTOR"],
        ),
    ]
    # windows run from the Manifest's write (55 s, its own call included) to each commit (65 s,
    # 130 s), then to the end (180 s)
    assert [(c["seconds"], c["tokens"]) for c in graded["commits"]] == [
        (10.0, 2 * 110),
        (65.0, 3 * 110),
    ]
    work = graded["work_by_kind"]
    assert work["after_last_commit"] == {"seconds": 50.0, "tokens": 5 * 110}
    assert work["on-path"] == {"commits": 0, "seconds": 0.0, "tokens": 0}
    assert (
        graded["scaffold_tree"]
        == _grade(runs[0], "--task", "small-fix")["scaffold_tree"]
    )


def test_a_run_that_committed_nothing_has_no_commit_work(
    runs: tuple[Path, Path],
) -> None:
    graded = _grade(runs[0], "--task", "feature")
    assert graded["commits"] == []
    assert graded["work_by_kind"]["after_last_commit"] == {
        "seconds": 125.0,
        "tokens": 10 * 110,
    }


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


def _report(
    tmp_path: Path, events: list[dict[str, Any]], **usage: Any
) -> dict[str, Any]:
    records = tmp_path / "records"
    records.mkdir(exist_ok=True)
    (tmp_path / "native-request.json").write_text(
        json.dumps(
            {
                "plugins_from": "a" * 40,
                "source_sha256": {"file": "c" * 64},
                "prompt_sha256": "def",
            }
        )
    )
    (records / "host-usage.json").write_text(
        json.dumps({"duration_ms": 600000, **usage})
    )
    trace = [_result(0, "initial"), *events, _result(600, "checks")]
    (records / "host-transcript.jsonl").write_text("\n".join(map(json.dumps, trace)))
    return _grade(tmp_path)


@pytest.mark.parametrize(
    ("at", "tool", "prefix", "failed", "expected"),
    [
        (60, "Bash", "cat", False, 480),
        (480, "Bash", "cat", False, 60),
        (60, "Bash", "echo", False, 480),
        (60, "Bash", "cat", True, 480),
        (60, "exec_command", "cat", False, 480),
        (480, "exec_command", "cat", False, 60),
    ],
)
def test_mentions_only_move_the_historical_estimate(
    tmp_path: Path, at: int, tool: str, prefix: str, failed: bool, expected: int
) -> None:
    read = _tool(
        at,
        "a",
        tool,
        **{
            "cmd" if tool == "exec_command" else "command": prefix
            + " review-code/SKILL.md review-code/references/docs.md"
        },
    )
    result = _result(at + 1, "a")
    result["message"]["content"][0]["is_error"] = failed
    report = _report(
        tmp_path,
        [
            read,
            result,
            _tool(
                540,
                "checks",
                tool,
                **{
                    (
                        "cmd" if tool == "exec_command" else "command"
                    ): "python3 -m unittest"
                },
            ),
        ],
    )
    assert report["host_duration_seconds"] == 600
    assert report["reference_estimate_v1"]["reviews_and_repairs_seconds"] == expected
    assert report["reference_estimate_v1"]["dimensions_per_call"] == [1]
    assert report["reference_estimate_v1"]["checks_seconds"] == 60
    assert report["observed"]["review_and_repair_seconds"] is None
    assert report["observed"]["reviewer_starts"] is None
    assert "independent_review" in report["comparison"]["unknown"]


@pytest.mark.parametrize(
    ("scope", "total"), [("whole_run", 900), ("parent_only", 1050), (None, None)]
)
def test_parallel_review_uses_elapsed_union_and_counts_each_child_once(
    tmp_path: Path, scope: str | None, total: int | None
) -> None:
    child = {"id": "a", "role": "reviewer", "tokens": 100}
    activity = {
        "intervals_complete": True,
        "children_complete": True,
        "token_scope": scope,
        "children": [child, child, {"id": "b", "role": "reviewer", "tokens": 50}],
        "intervals": [
            {"id": str(n), "kind": k, "start_ms": a * 1000, "end_ms": b * 1000}
            for n, (k, a, b) in enumerate(
                [
                    ("build", 0, 400),
                    ("review", 400, 500),
                    ("review", 450, 510),
                    ("check", 490, 600),
                    ("adjacent_repair", 500, 530),
                ]
            )
        ],
    }
    report = _report(
        tmp_path,
        [],
        activity=activity,
        tokens=900,
        host="fixture",
        model="example",
        reasoning_effort="high",
        tools=["run"],
        independent_review=True,
        fixture_sha256="digest",
    )
    assert not report["comparison"]["unknown"]
    assert report["host_duration_seconds"] == 600
    actual = report["observed"]
    assert actual["observed_seconds"]["check"] == 110
    assert actual["observed_seconds"]["review"] == 110
    assert actual["review_and_repair_seconds"] == 130
    assert actual["reviewer_starts"] == 2
    assert actual["reviewer_tokens"] == 150
    assert actual["whole_run_tokens"] == total
    assert actual["whole_run_usd"] is None
    assert report["reference_estimate_v1"] is None  # only user events, no read coverage


def test_partial_starts_and_inline_work_are_not_inferred_from_tools(
    tmp_path: Path,
) -> None:
    receipt = {"id": "r", "kind": "review", "start_ms": 1000, "end_ms": 5000}
    actual = _report(
        tmp_path,
        [_tool(3, "a", "Agent", prompt="unrelated"), _tool(4, "b", "unknown")],
        activity={
            "intervals": [receipt, {"id": "u", "kind": "future"}],
            "intervals_complete": True,
            "children": [{"id": "r", "role": "reviewer"}],
        },
    )["observed"]
    assert actual["reviewer_starts_observed"] == 1
    assert actual["reviewer_starts"] is actual["reviewer_tokens"] is None
    assert actual["observed_seconds"]["review"] == 4
    assert actual["review_and_repair_seconds"] is None
    inline = _report(
        tmp_path,
        [],
        activity={
            "intervals": [receipt],
            "children": [],
            "intervals_complete": True,
            "children_complete": True,
        },
    )["observed"]
    assert inline["reviewer_starts"] == 0
    assert inline["review_and_repair_seconds"] == 4
    with pytest.raises(subprocess.CalledProcessError):
        _report(
            tmp_path,
            [],
            activity={"intervals": [receipt, dict(receipt, end_ms=700000)]},
        )


def test_receipts_survive_missing_and_unsupported_transcripts(tmp_path: Path) -> None:
    _report(
        tmp_path,
        [],
        model="example",
        tokens=230,
        activity={
            "intervals_complete": True,
            "children_complete": True,
            "token_scope": "whole_run",
        },
    )
    path = tmp_path / "records/host-transcript.jsonl"
    for receipt in (
        None,
        {
            "type": "turn_context",
            "timestamp": "2026-12-01T00:00:01Z",
            "payload": {"model": "example"},
        },
    ):
        if receipt is None:
            path.unlink()
        else:
            path.write_text(json.dumps(receipt))
        result = _grade(tmp_path)
        assert result["reference_estimate_v1"] is None
        assert result["foreign_skills"] is None
        assert result["observed"]["reviewer_starts"] is None
        assert result["observed"]["review_and_repair_seconds"] is None
        assert result["observed"]["whole_run_tokens"] == 230
        assert result["host_duration_seconds"] == 600
        assert result["model"] == "example"


@pytest.mark.parametrize(
    "usage",
    [{"whole_run_usd": x} for x in ("unknown", -1, float("inf"), True)]
    + [
        {
            "tokens": 100,
            "activity": {
                "token_scope": "whole_run",
                "children": [
                    {"id": "first", "role": "reviewer", "tokens": 70},
                    {"id": "second", "tokens": n},
                ],
            },
        }
        for n in (-1, 31)
    ],
)
def test_impossible_billing_and_partial_child_subtotals_are_refused(
    tmp_path: Path, usage: dict[str, Any]
) -> None:
    with pytest.raises(subprocess.CalledProcessError) as failure:
        _report(tmp_path, [], **usage)
    assert (
        "whole_run_usd" in failure.value.stderr
        or "child tokens" in failure.value.stderr
    )


@pytest.mark.parametrize(
    ("tool", "field", "wrong"),
    [("Bash", "command", "cmd"), ("exec_command", "cmd", "command")],
)
def test_shell_estimate_needs_a_command_in_the_right_field(
    tmp_path: Path, tool: str, field: str, wrong: str
) -> None:
    command = "cat review-code/references/docs.md && pytest"
    for args in ({wrong: command}, {field: [command]}, {field: " "}, {}):
        report = _report(
            tmp_path,
            [_tool(1, "a", tool, **args)],
            tokens=15,
            activity={"token_scope": "whole_run"},
        )
        assert report["transcript_fault"]
        assert report["reference_estimate_v1"] is report["foreign_skills"] is None
        assert report["observed"]["whole_run_tokens"] == 15
        assert report["host_duration_seconds"] == 600


def test_unsupported_trace_does_not_erase_a_good_receipt(tmp_path: Path) -> None:
    result = _report(tmp_path, [], tokens=15, activity={"token_scope": "whole_run"})
    assert result["reference_estimate_v1"] is None
    assert result["foreign_skills"] is None
    for bad in (None, {"type": "tool_use", "name": "Read", "id": "a", "input": None}):
        malformed = _assistant(1, {})
        malformed["message"]["content"] = [bad]
        row = _report(
            tmp_path, [malformed], tokens=15, activity={"token_scope": "whole_run"}
        )
        assert row["reference_estimate_v1"] is row["foreign_skills"] is None
        assert row["observed"]["whole_run_tokens"] == 15
    (tmp_path / "records/host-transcript.jsonl").write_text('{"type":')
    result = _grade(tmp_path)
    assert result["observed"]["whole_run_tokens"] == 15
    assert result["transcript_fault"] == "invalid transcript"


def test_missing_usage_is_unknown_at_every_level(tmp_path: Path) -> None:
    run = _run(tmp_path, fixed=True)
    trace = run / "records/host-transcript.jsonl"
    events = [json.loads(x) for x in trace.read_text().splitlines()]
    next(x for x in events if x["type"] == "assistant")["message"]["usage"] = {}
    trace.write_text("\n".join(map(json.dumps, events)))
    report = _grade(run, "--task", "small-fix")
    assert report["starting_tokens"] is None
    assert report["reference_estimate_v1"]["build_tokens"] is None
    assert all(row["tokens"] is None for row in report["commits"])
    assert all(row["tokens"] is None for row in report["work_by_kind"].values())


def test_two_dirty_snapshots_on_one_commit_are_distinguishable(tmp_path: Path) -> None:
    _report(tmp_path, [])
    path = tmp_path / "native-request.json"
    fields = {"plugins_checkout": {"dirty": True, "head": "f" * 40}}
    path.write_text(json.dumps(fields))
    assert "source_digest" in _grade(tmp_path)["comparison"]["unknown"]
    ids = []
    for data in [
        {"a": "a" * 64, "b": "b" * 64},
        {"b": "b" * 64, "a": "a" * 64},
        {"a": "c" * 64, "b": "b" * 64},
    ]:
        path.write_text(json.dumps({**fields, "source_sha256": data}))
        ids.append(_grade(tmp_path)["comparison"]["inputs"]["source_digest"])
    assert ids[0] == ids[1] != ids[2]
