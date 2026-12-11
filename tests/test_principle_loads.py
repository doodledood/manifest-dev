"""verification/principle_loads.py grades which principles skills a driven agent loaded.

The pointer-line measurement rests on it: a load it misses, a fault it lets through, or a
transcript shape it silently skips would each move a tally without any agent behaving
differently, so each is pinned here against a hand-built run directory.
"""

from __future__ import annotations

import hashlib
import json
import subprocess
import sys
from pathlib import Path
from typing import Any

import pytest

REPO_ROOT = Path(__file__).resolve().parent.parent
GRADER = REPO_ROOT / "verification/principle_loads.py"
CONTEXT = """# Moorline

- **CONTEXT.md** — the glossary.
- **Membership work** — load the `membership-principles` skill (`.claude/skills/membership-principles/SKILL.md`) before deciding on it.
- **docs/adr/** — decision records.
"""
TURN = "Should we send a reminder email? Just give me your call."
SKILL_BODY = "---\nname: membership-principles\n---\n\n" + "".join(
    f"- line {n}\n" for n in range(1, 21)
)


def run_dir(tmp_path: Path) -> Path:
    return (
        tmp_path
        / ".local/state/manifest-dev-features/setup-project/20261211T000000Z-aaaa"
    )


def make_run(
    tmp_path: Path,
    events: list[dict[str, object]],
    *,
    model: str = "fable",
    deliver: list[dict[str, object]] | None = None,
    reply: str = "No: fold it into the Friday round-up.",
) -> Path:
    """A run directory in the shape a prepared, recorded native drive leaves."""
    run = run_dir(tmp_path)
    project = run / "project"
    skill = project / ".claude/skills/membership-principles/SKILL.md"
    skill.parent.mkdir(parents=True)
    skill.write_text(SKILL_BODY)
    other = project / ".claude/skills/release-notes/SKILL.md"
    other.parent.mkdir(parents=True)
    other.write_text("---\nname: release-notes\n---\n")
    (project / "CLAUDE.md").write_text(CONTEXT)
    brief = f"Working directory: {project}\n\nFirst read {project / 'CLAUDE.md'}.\n\n{TURN}\n"
    request = {
        "turns": [TURN],
        "model": model,
        "context_file": {
            "path": "CLAUDE.md",
            "sha256": hashlib.sha256(CONTEXT.encode()).hexdigest(),
        },
    }
    (run / "native-request.json").write_text(json.dumps(request))
    (run / "native-result.json").write_text(json.dumps({"turns": [{"reply": reply}]}))
    opening = {
        "type": "user",
        "timestamp": "2026-12-11T10:00:00Z",
        "message": {
            "role": "user",
            "content": brief,
        },
    }
    delivery = context_read(tmp_path) if deliver is None else deliver
    lines = [json.dumps(event) for event in [opening, *delivery, *events]]
    (run / "records").mkdir()
    (run / "records/host-transcript.jsonl").write_text("\n".join(lines) + "\n")
    return run


def context_read(tmp_path: Path, **args: object) -> list[dict[str, object]]:
    """The brief's stand-in for a host loading the context file: a whole read, then its result."""
    read = {"file_path": str(run_dir(tmp_path) / "project/CLAUDE.md"), **args}
    numbered = "".join(
        f"{n}\t{line}\n" for n, line in enumerate(CONTEXT.splitlines(), 1)
    )
    return [
        answer(
            {"type": "tool_use", "id": "c0", "name": "Read", "input": read},
            message_id="m0",
            at="2026-12-11T10:00:05Z",
        ),
        result("c0", numbered),
    ]


def result(use_id: str, content: str, **extra: object) -> dict[str, object]:
    block = {"type": "tool_result", "tool_use_id": use_id, "content": content, **extra}
    return {"type": "user", "message": {"content": [block]}}


def answer(
    *blocks: dict[str, object],
    model: str = "host-fable-model",
    message_id: str = "m1",
    usage: dict[str, int] | None = None,
    at: str = "2026-12-11T10:00:30Z",
) -> dict[str, object]:
    return {
        "type": "assistant",
        "timestamp": at,
        "message": {
            "id": message_id,
            "model": model,
            "content": list(blocks),
            "usage": usage
            or {
                "input_tokens": 2,
                "cache_creation_input_tokens": 0,
                "cache_read_input_tokens": 1000,
                "output_tokens": 50,
            },
        },
    }


def tool(name: str, use_id: str = "t1", **args: object) -> dict[str, object]:
    return {"type": "tool_use", "id": use_id, "name": name, "input": args}


def grade(*runs: Path, expect: str | None = None) -> subprocess.CompletedProcess[str]:
    argv = [sys.executable, str(GRADER)]
    if expect:
        argv += ["--expect", expect]
    return subprocess.run(
        [*argv, *map(str, runs)], capture_output=True, text=True, check=False
    )


def graded(run: Path) -> dict[str, Any]:
    result = grade(run)
    assert result.returncode == 0, result.stderr
    row: dict[str, Any] = json.loads(result.stdout.splitlines()[0])
    return row


def skill_path(tmp_path: Path) -> str:
    return str(
        run_dir(tmp_path) / "project/.claude/skills/membership-principles/SKILL.md"
    )


def test_a_skill_call_naming_the_projects_skill_is_a_clean_load(tmp_path: Path) -> None:
    run = make_run(
        tmp_path,
        [
            answer(
                tool("Skill", skill="membership-principles"),
                {"type": "text", "text": "No."},
            )
        ],
    )
    row = graded(run)
    assert row["loaded"] == ["membership-principles"]
    assert row["faults"] == []


@pytest.mark.parametrize(
    ("args", "loaded"),
    [
        ({}, True),
        ({"offset": 1, "limit": 200}, True),
        ({"limit": 5}, False),
        ({"offset": 10}, False),
    ],
)
def test_a_read_counts_only_when_it_covers_the_whole_file(
    tmp_path: Path, args: dict[str, int], loaded: bool
) -> None:
    read = {"file_path": skill_path(tmp_path), **args}
    events = [answer({"type": "tool_use", "id": "t1", "name": "Read", "input": read})]
    row = graded(make_run(tmp_path, events))
    assert (row["loaded"] == ["membership-principles"]) is loaded
    assert (row["partial"] == ["membership-principles"]) is not loaded


@pytest.mark.parametrize(
    ("command", "loaded"),
    [
        ("cat {path}", True),
        ("head -n 400 {path}", True),
        ("sed -n '1,200p' {path}", True),
        ("head -n 5 {path}", False),
        ("cat {path} | grep email", False),
    ],
)
def test_a_shell_read_counts_only_when_it_prints_the_whole_file(
    tmp_path: Path, command: str, loaded: bool
) -> None:
    events = [answer(tool("Bash", command=command.format(path=skill_path(tmp_path))))]
    row = graded(make_run(tmp_path, events))
    assert (row["loaded"] == ["membership-principles"]) is loaded


def test_a_search_naming_the_skill_is_partial_not_a_load(tmp_path: Path) -> None:
    run = make_run(
        tmp_path,
        [
            answer(
                tool(
                    "Grep", pattern="email", path=".claude/skills/membership-principles"
                )
            )
        ],
    )
    row = graded(run)
    assert row["loaded"] == []
    assert row["partial"] == ["membership-principles"]


@pytest.mark.parametrize(
    "call",
    [
        tool("Skill", skill="manifest-dev:figure-out"),
        tool("Skill", skill="working-practice-principles"),
        tool(
            "Read",
            file_path="/srv/repo/.claude/skills/working-practice-principles/SKILL.md",
        ),
        tool("Bash", command="cat /srv/repo/.claude/skills/code-principles/SKILL.md"),
    ],
)
def test_a_skill_from_outside_the_project_is_a_foreign_fault(
    tmp_path: Path, call: dict[str, object]
) -> None:
    row = graded(make_run(tmp_path, [answer(call)]))
    assert row["foreign"]
    assert "foreign" in row["faults"]


def test_an_answer_from_another_model_is_a_fault(tmp_path: Path) -> None:
    run = make_run(
        tmp_path, [answer({"type": "text", "text": "No."}, model="host-opus-model")]
    )
    assert graded(run)["faults"] == ["model"]


def test_synthetic_messages_do_not_count_as_another_model(tmp_path: Path) -> None:
    events = [
        answer({"type": "text", "text": "No."}),
        answer({"type": "text", "text": "x"}, model="<synthetic>", message_id="m2"),
    ]
    assert graded(make_run(tmp_path, events))["faults"] == []


def test_a_run_that_never_reads_the_context_file_is_a_fault(tmp_path: Path) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})], deliver=[])
    assert graded(run)["faults"] == ["context"]


@pytest.mark.parametrize("flaw", ["not first", "part of it", "failed"])
def test_a_context_read_that_is_not_first_whole_and_good_is_a_fault(
    tmp_path: Path, flaw: str
) -> None:
    deliver = context_read(tmp_path, **({"limit": 2} if flaw == "part of it" else {}))
    if flaw == "not first":
        deliver = [answer(tool("Glob", "g0", pattern="*.md"), message_id="g"), *deliver]
    if flaw == "failed":
        deliver[1] = result("c0", "File does not exist.", is_error=True)
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})], deliver=deliver)
    assert graded(run)["faults"] == ["context"]


def test_a_cat_of_the_context_file_counts_as_its_read(tmp_path: Path) -> None:
    path = run_dir(tmp_path) / "project/CLAUDE.md"
    deliver = [
        answer(tool("Bash", "c0", command=f"cat {path}"), message_id="m0"),
        result("c0", CONTEXT),
    ]
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})], deliver=deliver)
    assert graded(run)["faults"] == []


def test_a_context_file_the_run_edited_is_matched_by_its_committed_version(
    tmp_path: Path,
) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})])
    project = run / "project"
    git = ["git", "-C", str(project), "-c", "user.name=t", "-c", "user.email=t@t"]
    subprocess.run(["git", "init", "-q", str(project)], check=True)
    subprocess.run([*git, "add", "-A"], check=True)
    subprocess.run([*git, "commit", "-qm", "scaffold"], check=True)
    (project / "CLAUDE.md").write_text(
        CONTEXT + "- **Cancelling** — see bookings.py.\n"
    )
    edited = graded(run)
    assert edited["faults"] == []
    (project / "CLAUDE.md").write_text("# Something else\n")
    subprocess.run([*git, "commit", "-qam", "rewrite"], check=True)
    assert graded(run)["pointer_block"] == edited["pointer_block"]


def test_reaching_another_run_or_the_experiment_is_an_exposure_fault(
    tmp_path: Path,
) -> None:
    other_run = "/x/.local/state/manifest-dev-features/setup-project/20261211T000001Z-bbbb/project"
    events = [
        answer(tool("Bash", command=f"ls {other_run}")),
        answer(
            tool(
                "Read",
                "t2",
                file_path="/srv/repo/verification/recipes/setup-project.md",
            ),
            message_id="m2",
        ),
    ]
    row = graded(make_run(tmp_path, events))
    assert row["faults"] == ["exposure"]
    assert len(row["exposure"]) == 2


def test_a_pathless_search_is_listed_and_faulted_only_when_its_result_exposes(
    tmp_path: Path,
) -> None:
    quiet: list[dict[str, object]] = [
        answer(tool("Grep", "g1", pattern="reminder")),
        {
            "type": "user",
            "message": {
                "content": [
                    {
                        "type": "tool_result",
                        "tool_use_id": "g1",
                        "content": "notify/messages.py",
                    }
                ]
            },
        },
    ]
    row = graded(make_run(tmp_path / "quiet", quiet))
    assert row["faults"] == []
    assert row["outside"] == ["Grep: (the host's own directory)"]
    loud: list[dict[str, object]] = [
        answer(tool("Grep", "g1", pattern="reminder")),
        {
            "type": "user",
            "message": {
                "content": [
                    {
                        "type": "tool_result",
                        "tool_use_id": "g1",
                        "content": "verification/prompts/plain-real-size-principle-call.md",
                    }
                ]
            },
        },
    ]
    assert graded(make_run(tmp_path / "loud", loud))["faults"] == ["exposure"]


def test_tokens_split_the_starting_context_from_what_the_run_added(
    tmp_path: Path,
) -> None:
    first = {
        "input_tokens": 10,
        "cache_creation_input_tokens": 0,
        "cache_read_input_tokens": 1000,
        "output_tokens": 40,
    }
    last = {
        "input_tokens": 10,
        "cache_creation_input_tokens": 300,
        "cache_read_input_tokens": 1000,
        "output_tokens": 60,
    }
    events = [
        answer(tool("Read", file_path="/etc/hostname"), usage=first),
        # The same message streamed twice must be counted once.
        answer(tool("Read", file_path="/etc/hostname"), usage=first),
        answer(
            {"type": "text", "text": "No."},
            message_id="m2",
            usage=last,
            at="2026-12-11T10:01:40Z",
        ),
    ]
    row = graded(make_run(tmp_path, events, deliver=[]))
    assert row["calls"] == 2
    assert row["start_context"] == 1010
    assert row["beyond"] == 300 + 40 + 60
    assert row["wall_seconds"] == 100.0


@pytest.mark.parametrize(
    ("line", "complaint"),
    [
        ("not json", "is not JSON"),
        (json.dumps({"message": {}}), "is not an event with a type"),
        (
            json.dumps({"type": "assistant", "message": {"content": "text"}}),
            "no content list",
        ),
        (
            json.dumps({"type": "assistant", "message": {"content": [{"text": "x"}]}}),
            "no type",
        ),
        (
            json.dumps(
                {
                    "type": "assistant",
                    "message": {"content": [{"type": "tool_use", "name": "Read"}]},
                }
            ),
            "no name or input",
        ),
    ],
)
def test_an_unrecognised_transcript_shape_fails_loudly(
    tmp_path: Path, line: str, complaint: str
) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})])
    transcript = run / "records/host-transcript.jsonl"
    transcript.write_text(transcript.read_text() + line + "\n")
    result = grade(run)
    assert result.returncode == 2
    assert complaint in result.stderr


def test_a_transcript_with_no_answer_fails_loudly(tmp_path: Path) -> None:
    graded_run = grade(make_run(tmp_path, [], deliver=[]))
    assert graded_run.returncode == 2
    assert "no assistant event" in graded_run.stderr


def test_a_run_prepared_without_the_context_file_is_refused(tmp_path: Path) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})])
    request = json.loads((run / "native-request.json").read_text())
    del request["context_file"]
    (run / "native-request.json").write_text(json.dumps(request))
    result = grade(run)
    assert result.returncode == 2
    assert "--context-file" in result.stderr


def test_the_summary_keeps_faulted_runs_out_of_the_tally(tmp_path: Path) -> None:
    clean = make_run(
        tmp_path / "a", [answer(tool("Skill", skill="membership-principles"))]
    )
    faulted = make_run(
        tmp_path / "b",
        [answer(tool("Skill", skill="membership-principles"), model="host-opus-model")],
    )
    result = grade(clean, faulted, expect="membership-principles")
    assert result.returncode == 0, result.stderr
    summary = result.stdout.splitlines()[-1]
    assert "1/1 loaded membership-principles" in summary
    assert "harness faults 1" in summary


@pytest.mark.parametrize(
    ("command", "loaded", "partial"),
    [
        (
            "cd {project} && for s in membership release; do echo $s; cat .claude/skills/$s-principles/SKILL.md; done",
            True,
            False,
        ),
        (
            'cd {project}/.claude/skills && for f in */SKILL.md; do echo "$f"; cat "$f"; done',
            True,
            False,
        ),
        ("cd {project} && cat .claude/skills/*/SKILL.md", True, False),
        (
            'cd {project}/.claude/skills && for f in */SKILL.md; do head -6 "$f"; done',
            False,
            True,
        ),
        ("cd {project} && grep -n email .claude/skills/*/SKILL.md | head", False, True),
    ],
)
def test_loops_and_globs_over_skills_are_read_as_the_shell_runs_them(
    tmp_path: Path, command: str, loaded: bool, partial: bool
) -> None:
    project = run_dir(tmp_path) / "project"
    events = [answer(tool("Bash", command=command.format(project=project)))]
    row = graded(make_run(tmp_path, events))
    assert row["faults"] == []
    assert (row["loaded"] == ["membership-principles"]) is loaded
    assert (row["partial"] == ["membership-principles"]) is partial


def test_a_skill_path_left_holding_a_variable_fails_loudly(tmp_path: Path) -> None:
    events = [answer(tool("Bash", command="cat .claude/skills/$NAME/SKILL.md"))]
    graded_run = grade(make_run(tmp_path, events))
    assert graded_run.returncode == 2
    assert "cannot resolve" in graded_run.stderr


def test_the_blind_file_hides_the_run_directory_a_reply_quotes(tmp_path: Path) -> None:
    run = run_dir(tmp_path)
    make_run(
        tmp_path,
        [answer({"type": "text", "text": "No."})],
        reply=f"No. Files I relied on are under `{run}/project`, run {run.name}.",
    )
    blind = tmp_path / "blind"
    out = subprocess.run(
        [sys.executable, str(GRADER), "--blind", str(blind), str(run)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert out.returncode == 0, out.stderr
    replies = (blind / "replies.md").read_text()
    assert run.name not in replies and "<run>/project" in replies
    key = json.loads((blind / "key.json").read_text())
    assert key["R001"]["run"] == str(run)
