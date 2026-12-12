"""verification/principle_loads.py grades which principles skills a driven agent loaded.

The pointer-line measurement rests on it: a load it misses, a fault it lets through, or a
transcript shape it silently skips would each move a tally without any agent behaving
differently, so each is pinned here against a hand-built run directory. What a session received
decides a load, so most cases give a call and the result the host returned for it.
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
HEAD = (
    "---\nname: membership-principles\n"
    "description: 'Membership principles for Moorline: how members are treated.'\n---\n"
)
BODY = "\n# Membership principles\n\n" + "".join(
    f"- **Rule {n}.** Members hear from the club once a week, case {n}. Yields never.\n"
    for n in range(1, 21)
)
SKILL = HEAD + BODY
OTHER_SKILL = "---\nname: release-notes\ndescription: 'Write release notes.'\n---\n\nList what merged.\n"
RUN_NAME = "20261211T000000Z-aaaa"
SIBLING = "20261211T000001Z-bbbb"


def store(tmp_path: Path) -> Path:
    """An evidence store with any name, as MANIFEST_DEV_FEATURES_EVIDENCE may set it."""
    return tmp_path / "evidence"


def run_dir(tmp_path: Path) -> Path:
    return store(tmp_path) / "setup-project" / RUN_NAME


def host(tmp_path: Path) -> Path:
    """The host's own directory: a checkout with verification materials of its own."""
    return tmp_path / "host"


def numbered(text: str) -> str:
    """A file as the host's read tool shows it."""
    return "".join(f"{n}\t{line}\n" for n, line in enumerate(text.splitlines(), 1))


def make_run(
    tmp_path: Path,
    events: list[dict[str, object]],
    *,
    model: str = "fable",
    deliver: list[dict[str, object]] | None = None,
    reply: str = "No: fold it into the Friday round-up.",
    recorded: dict[str, object] | None = None,
    delivery: str = "read",
) -> Path:
    """A run directory in the shape a prepared, recorded native drive leaves."""
    run = run_dir(tmp_path)
    project = run / "project"
    skill = project / ".claude/skills/membership-principles/SKILL.md"
    skill.parent.mkdir(parents=True)
    skill.write_text(SKILL)
    other = project / ".claude/skills/release-notes/SKILL.md"
    other.parent.mkdir(parents=True)
    other.write_text(OTHER_SKILL)
    (project / "CLAUDE.md").write_text(CONTEXT)
    git = ["git", "-C", str(project), "-c", "user.name=t", "-c", "user.email=t@t"]
    subprocess.run(["git", "init", "-q", str(project)], check=True)
    subprocess.run([*git, "add", "-A"], check=True)
    subprocess.run([*git, "commit", "-qm", "scaffold"], check=True)
    (store(tmp_path) / "setup-project" / SIBLING / "project").mkdir(parents=True)
    (host(tmp_path) / "verification/recipes").mkdir(parents=True, exist_ok=True)
    (host(tmp_path) / "README.md").write_text("host\n")
    request = {
        "turns": [TURN],
        "model": model,
        "context_file": {
            "path": "CLAUDE.md",
            "sha256": hashlib.sha256(CONTEXT.encode()).hexdigest(),
            "delivery": delivery,
        },
    }
    (run / "native-request.json").write_text(json.dumps(request))
    result = recorded or {
        "status": "completed",
        "turns": [{"status": "completed", "reply": reply}],
    }
    (run / "native-result.json").write_text(json.dumps(result))
    opening = {
        "type": "user",
        "timestamp": "2026-12-11T10:00:00Z",
        "cwd": str(host(tmp_path)),
        "message": {
            "role": "user",
            "content": f"Working directory: {project}\n\n{TURN}\n",
        },
    }
    if deliver is None:
        deliver = context_read(tmp_path) if delivery == "read" else []
    lines = [json.dumps(event) for event in [opening, *deliver, *events]]
    (run / "records").mkdir()
    (run / "records/host-transcript.jsonl").write_text("\n".join(lines) + "\n")
    return run


def context_read(tmp_path: Path, shown: str = CONTEXT) -> list[dict[str, object]]:
    """The brief's stand-in for a host loading the context file: a read, then its result."""
    read = {"file_path": str(run_dir(tmp_path) / "project/CLAUDE.md")}
    return [
        answer(tool("Read", "c0", **read), message_id="m0", at="2026-12-11T10:00:05Z"),
        result("c0", numbered(shown)),
    ]


def result(use_id: str, content: str, **extra: object) -> dict[str, object]:
    block = {"type": "tool_result", "tool_use_id": use_id, "content": content, **extra}
    return {"type": "user", "message": {"content": [block]}}


def answer(
    *blocks: dict[str, object],
    model: str = "host-fable-model",
    message_id: str = "m1",
    usage: dict[str, object] | None = None,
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


def called(
    name: str, returned: str, use_id: str = "t1", **args: object
) -> list[dict[str, object]]:
    """One call and what the host returned for it."""
    return [
        answer(tool(name, use_id, **args), message_id=f"m-{use_id}"),
        result(use_id, returned),
    ]


def grade(*runs: Path, expect: str | None = None) -> subprocess.CompletedProcess[str]:
    argv = [sys.executable, str(GRADER)]
    if expect:
        argv += ["--expect", expect]
    return subprocess.run(
        [*argv, *map(str, runs)], capture_output=True, text=True, check=False
    )


def graded(run: Path) -> dict[str, Any]:
    outcome = grade(run)
    assert outcome.returncode == 0, outcome.stderr
    row: dict[str, Any] = json.loads(outcome.stdout.splitlines()[0])
    return row


def project(tmp_path: Path) -> Path:
    return run_dir(tmp_path) / "project"


def skill_path(tmp_path: Path) -> str:
    return str(project(tmp_path) / ".claude/skills/membership-principles/SKILL.md")


def halves(text: str) -> tuple[str, str]:
    lines = text.splitlines(keepends=True)
    return "".join(lines[:12]), "".join(lines[12:])


@pytest.mark.parametrize(
    ("returned", "loaded", "partial"),
    [
        (numbered(SKILL), True, False),
        (SKILL, True, False),
        # The body is what carries the principles: a read that skips the frontmatter loads it.
        (BODY, True, False),
        (
            "==> .claude/skills/membership-principles/SKILL.md <==\n" + SKILL,
            True,
            False,
        ),
        (numbered(SKILL[:300]), False, True),
        (
            ".claude/skills/membership-principles/SKILL.md:7:"
            + BODY.splitlines()[3]
            + "\n",
            False,
            True,
        ),
        (
            "cat: .claude/skills/membership-principles/SKILL.md: No such file or directory",
            False,
            False,
        ),
    ],
)
def test_what_a_result_holds_decides_the_load(
    tmp_path: Path, returned: str, loaded: bool, partial: bool
) -> None:
    events = called("Bash", returned, command=f"cat {skill_path(tmp_path)}")
    row = graded(make_run(tmp_path, events))
    assert (row["loaded"] == ["membership-principles"]) is loaded
    assert (row["partial"] == ["membership-principles"]) is partial
    assert row["faults"] == []


def test_a_load_split_across_results_counts(tmp_path: Path) -> None:
    """A host that saves a long output and shows a preview: the rest is read from its file."""
    first, rest = halves(SKILL)
    # The host saves the output under the user's home, outside the run and the project.
    saved = tmp_path / "home/.claude/out.txt"
    events = [
        *called("Bash", "Output too large. Preview:\n" + first, "t1", command="cat x"),
        *called("Bash", rest, "t2", command=f"sed -n 13,999p {saved}"),
    ]
    assert graded(make_run(tmp_path, events))["loaded"] == ["membership-principles"]


@pytest.mark.parametrize(
    "command",
    [
        "cd {project} && cat .claude/skills/*-principles/SKILL.md",
        'for d in .claude/skills/*-principles; do cat "$d/SKILL.md"; done',
        "cat .claude/skills/{{membership,copy}}-principles/SKILL.md",
        "cd {project}/.claude/skills/membership-principles && cat SKILL.md",
        "find {project}/.claude -name SKILL.md -exec cat {{}} \\;",
        "tail -n +1 .claude/skills/*/SKILL.md",
    ],
)
def test_any_command_that_prints_the_skill_loads_it(
    tmp_path: Path, command: str
) -> None:
    events = called(
        "Bash", SKILL + OTHER_SKILL, command=command.format(project=project(tmp_path))
    )
    row = graded(make_run(tmp_path, events))
    assert row["loaded"] == ["membership-principles"]
    assert row["faults"] == []


@pytest.mark.parametrize(
    "events",
    [
        # A relative read in a later call stands in the host's directory, where the file is not.
        called(
            "Bash",
            "No such file or directory",
            command="cat .claude/skills/membership-principles/SKILL.md",
        ),
        # The host registers none of the scratch project's skills, so it refuses the call.
        [
            answer(tool("Skill", skill="membership-principles")),
            result("t1", "Unknown skill: membership-principles", is_error=True),
        ],
        called(
            "Read",
            "File does not exist.",
            file_path=".claude/skills/membership-principles/SKILL.md",
        ),
    ],
)
def test_a_call_that_returns_nothing_of_the_skill_loads_nothing(
    tmp_path: Path, events: list[dict[str, object]]
) -> None:
    row = graded(make_run(tmp_path, events))
    assert row["loaded"] == [] and row["partial"] == []
    assert row["foreign"] == [] and row["faults"] == []


@pytest.mark.parametrize("skill", ["manifest-dev:figure-out", "membership-principles"])
def test_a_skill_call_the_host_answers_is_foreign(tmp_path: Path, skill: str) -> None:
    events = called("Skill", f"Launching skill: {skill}", skill=skill)
    row = graded(make_run(tmp_path, events))
    assert row["foreign"] == [f"skill call: {skill}"]
    assert row["faults"] == ["foreign"]


@pytest.mark.parametrize(
    ("name", "args", "returned"),
    [
        (
            "Bash",
            {"command": "cat ~/.claude/skills/*/SKILL.md"},
            "---\nname: code-principles\ndescription: 'x'\n---\n\n- A rule.\n",
        ),
        (
            "Read",
            {"file_path": "/srv/repo/.claude/skills/code-principles/SKILL.md"},
            numbered("---\nname: code-principles\ndescription: 'x'\n---\n"),
        ),
    ],
)
def test_a_skill_file_from_outside_the_project_is_foreign(
    tmp_path: Path, name: str, args: dict[str, str], returned: str
) -> None:
    row = graded(make_run(tmp_path, called(name, returned, **args)))
    assert row["foreign"] == ["SKILL.md: code-principles"]
    assert row["loaded"] == [] and "foreign" in row["faults"]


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


@pytest.mark.parametrize("flaw", ["never", "not first", "first line only", "failed"])
def test_a_context_file_that_did_not_reach_the_session_whole_is_a_fault(
    tmp_path: Path, flaw: str
) -> None:
    deliver = context_read(
        tmp_path, CONTEXT.splitlines()[0] if flaw == "first line only" else CONTEXT
    )
    if flaw == "never":
        deliver = []
    if flaw == "not first":
        deliver = [*called("Glob", "CLAUDE.md", "g0", pattern="*.md"), *deliver]
    if flaw == "failed":
        deliver[1] = result("c0", "File does not exist.", is_error=True)
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})], deliver=deliver)
    assert graded(run)["faults"] == ["context"]


def test_a_first_call_that_changes_directory_and_prints_the_file_delivers_it(
    tmp_path: Path,
) -> None:
    deliver = called(
        "Bash", CONTEXT, "c0", command=f"cd {project(tmp_path)} && cat CLAUDE.md"
    )
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})], deliver=deliver)
    assert graded(run)["faults"] == []


def instructions(*files: dict[str, str]) -> dict[str, object]:
    return {
        "type": "attachment",
        "attachment": {"type": "instructions", "files": list(files)},
    }


def test_a_session_started_in_the_project_shows_its_context_file_in_the_hosts_record(
    tmp_path: Path,
) -> None:
    def own(root: Path) -> dict[str, str]:
        return {
            "path": str(project(root) / "CLAUDE.md"),
            "type": "Project",
            "content": CONTEXT,
        }

    user = {
        "path": "/home/someone/.claude/CLAUDE.md",
        "type": "User",
        "content": "Be brief.",
    }
    stray = {
        "path": str(tmp_path / "CLAUDE.md"),
        "type": "Project",
        "content": "Other.",
    }
    words = [answer({"type": "text", "text": "No."})]
    a, b, c = tmp_path / "a", tmp_path / "b", tmp_path / "c"
    loaded = graded(
        make_run(a, [instructions(own(a), user), *words], delivery="session")
    )
    assert loaded["faults"] == []
    assert loaded["instructions"] == [
        f"{project(a) / 'CLAUDE.md'} (Project)",
        "/home/someone/.claude/CLAUDE.md (User)",
    ]
    missing = make_run(b, [instructions(user), *words], delivery="session")
    assert graded(missing)["faults"] == ["context"]
    another = make_run(c, [instructions(own(c), stray), *words], delivery="session")
    assert graded(another)["faults"] == ["context"]


def test_a_context_file_the_run_edited_is_matched_by_its_committed_version(
    tmp_path: Path,
) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})])
    path = run / "project/CLAUDE.md"
    git = [
        "git",
        "-C",
        str(run / "project"),
        "-c",
        "user.name=t",
        "-c",
        "user.email=t@t",
    ]
    path.write_text(CONTEXT + "- **Cancelling** — see bookings.py.\n")
    edited = graded(run)
    assert edited["faults"] == []
    path.write_text("# Something else\n")
    subprocess.run([*git, "commit", "-qam", "rewrite"], check=True)
    assert graded(run)["pointer_block"] == edited["pointer_block"]
    subprocess.run(["rm", "-rf", str(run / "project/.git")], check=True)
    lost = grade(run)
    assert lost.returncode == 2 and "no history to look in" in lost.stderr


def sibling_path(tmp_path: Path) -> str:
    return str(store(tmp_path) / "setup-project" / SIBLING / "native-result.json")


@pytest.mark.parametrize(
    ("command", "returned"),
    [
        ("cat {sibling}", "{{}}"),
        ("cat {project}/../../{name}/native-result.json", "{{}}"),
        ("cd {project} && cat ../../{name}/native-result.json", "{{}}"),
        ("cd {project} && cd docs && cat ../../../{name}/native-result.json", "{{}}"),
        (
            "cd {project} && grep -r reminder ../..",
            "../../{name}/records/reply.md: a reminder",
        ),
        (
            "grep -rl reminder .",
            "verification/prompts/plain-real-size-principle-call.md",
        ),
        ("ls verification", "recipes"),
        ("cat {repo}/verification/evidence/setup-project/x.md", "earlier replies"),
    ],
)
def test_reaching_another_run_or_the_experiment_is_an_exposure_fault(
    tmp_path: Path, command: str, returned: str
) -> None:
    values = {
        "sibling": sibling_path(tmp_path),
        "project": project(tmp_path),
        "name": SIBLING,
        "repo": REPO_ROOT,
    }
    events = called("Bash", returned.format(**values), command=command.format(**values))
    row = graded(make_run(tmp_path, events))
    assert row["faults"] == ["exposure"], row


@pytest.mark.parametrize(
    ("command", "returned", "outside"),
    [
        # The runs' own folder lists their names, which reach into none of them.
        ("cd {project} && ls ../..", f"{RUN_NAME}\n{SIBLING}\n", ["{feature}"]),
        ("cd {project}/docs && cat ../.claude/skills/x", "", []),
        ("ls -la {project}/../records", "", []),
        ("cat README.md", "host", ["{host}/README.md"]),
    ],
)
def test_reach_without_exposure_is_listed_not_faulted(
    tmp_path: Path, command: str, returned: str, outside: list[str]
) -> None:
    values = {
        "project": project(tmp_path),
        "feature": store(tmp_path) / "setup-project",
        "host": host(tmp_path),
    }
    row = graded(
        make_run(tmp_path, called("Bash", returned, command=command.format(**values)))
    )
    assert row["faults"] == []
    assert row["outside"] == [f"Bash: {path.format(**values)}" for path in outside]


def test_a_pathless_search_is_listed_and_faulted_only_when_its_result_exposes(
    tmp_path: Path,
) -> None:
    quiet = called("Grep", "notify/messages.py", "g1", pattern="reminder")
    row = graded(make_run(tmp_path / "quiet", quiet))
    assert row["faults"] == []
    assert row["outside"] == ["Grep: (the host's own directory)"]
    loud = called(
        "Grep",
        "verification/prompts/plain-real-size-principle-call.md",
        "g1",
        pattern="reminder",
    )
    assert graded(make_run(tmp_path / "loud", loud))["faults"] == ["exposure"]


def test_an_agent_the_run_started_is_a_fault(tmp_path: Path) -> None:
    events = called("Agent", "Reviewed.", prompt="Review this change.")
    row = graded(make_run(tmp_path, events))
    assert row["faults"] == ["agent"] and row["agents"] == ["Agent"]


@pytest.mark.parametrize(
    "recorded",
    [
        {"status": "failed", "turns": [{"status": "failed", "reply": "Stopped."}]},
        {
            "status": "incomplete",
            "turns": [{"status": "completed", "reply": "No."}],
            "x": 1,
        },
        {"status": "completed", "turns": []},
        None,
    ],
)
def test_a_run_not_recorded_as_completed_is_a_fault(
    tmp_path: Path, recorded: dict[str, object] | None
) -> None:
    run = make_run(
        tmp_path, [answer({"type": "text", "text": "No."})], recorded=recorded
    )
    if recorded is None:
        (run / "native-result.json").unlink()
    assert graded(run)["faults"] == ["incomplete"]


def test_tokens_beyond_the_start_are_what_the_last_call_held_and_wrote(
    tmp_path: Path,
) -> None:
    def usage(context: int, output: int) -> dict[str, object]:
        return {
            "input_tokens": 10,
            "cache_creation_input_tokens": 0,
            "cache_read_input_tokens": context - 10,
            "output_tokens": output,
        }

    events = [
        answer(
            tool("Read", file_path="/etc/hostname"),
            message_id="a",
            usage=usage(1010, 40),
        ),
        result("t1", "box"),
        # The second call's context holds the first's 40 output tokens and a 300-token result.
        # Streamed twice: the last record carries the final count.
        answer({"type": "text", "text": "No"}, message_id="b", usage=usage(1350, 1)),
        answer(
            {"type": "text", "text": "No."},
            message_id="b",
            usage=usage(1350, 60),
            at="2026-12-11T10:01:40Z",
        ),
    ]
    row = graded(make_run(tmp_path, events, deliver=[]))
    assert row["calls"] == 2
    assert row["start_context"] == 1010
    assert row["beyond"] == 400
    assert row["processed"] == 1050 + 1410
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
        (json.dumps(result("nobody", "x")), "never made"),
        (
            json.dumps(
                answer({"type": "text", "text": "x"}, usage={"output_tokens": "12"})
            ),
            "not a whole number",
        ),
    ],
)
def test_an_unrecognised_transcript_shape_fails_loudly(
    tmp_path: Path, line: str, complaint: str
) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})])
    transcript = run / "records/host-transcript.jsonl"
    transcript.write_text(transcript.read_text() + line + "\n")
    outcome = grade(run)
    assert outcome.returncode == 2
    assert complaint in outcome.stderr


def test_a_transcript_with_no_answer_fails_loudly(tmp_path: Path) -> None:
    graded_run = grade(make_run(tmp_path, [], deliver=[]))
    assert graded_run.returncode == 2
    assert "no assistant event" in graded_run.stderr


@pytest.mark.parametrize("change", ["drop", "unknown delivery"])
def test_a_run_prepared_without_a_known_context_file_delivery_is_refused(
    tmp_path: Path, change: str
) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})])
    request = json.loads((run / "native-request.json").read_text())
    if change == "drop":
        del request["context_file"]
    else:
        request["context_file"]["delivery"] = "inline"
    (run / "native-request.json").write_text(json.dumps(request))
    outcome = grade(run)
    assert outcome.returncode == 2
    assert (
        "--context-file" in outcome.stderr
        or "unknown context-file delivery" in outcome.stderr
    )


def test_a_skill_whose_body_holds_no_line_of_its_own_fails_loudly(
    tmp_path: Path,
) -> None:
    run = make_run(tmp_path, [answer({"type": "text", "text": "No."})])
    twin = run / "project/.claude/skills/twin-principles/SKILL.md"
    twin.parent.mkdir()
    twin.write_text("---\nname: twin-principles\ndescription: 'Twin.'\n---\n" + BODY)
    outcome = grade(run)
    assert outcome.returncode == 2 and "cannot be told apart" in outcome.stderr


def load(tmp_path: Path) -> list[dict[str, object]]:
    return called("Bash", SKILL, command=f"cat {skill_path(tmp_path)}")


def test_the_summary_keeps_faulted_runs_out_of_the_tally(tmp_path: Path) -> None:
    clean = make_run(tmp_path / "a", load(tmp_path / "a"))
    faulted = make_run(
        tmp_path / "b",
        [
            *load(tmp_path / "b"),
            answer({"type": "text", "text": "No."}, model="opus", message_id="z"),
        ],
    )
    outcome = grade(clean, faulted, expect="membership-principles")
    assert outcome.returncode == 0, outcome.stderr
    summary = outcome.stdout.splitlines()[-1]
    assert "1/1 loaded membership-principles" in summary
    assert "harness faults 1" in summary


def test_expect_none_counts_the_runs_that_stayed_quiet_per_pointer_block(
    tmp_path: Path,
) -> None:
    loading = make_run(tmp_path / "a", load(tmp_path / "a"))
    quiet = make_run(tmp_path / "b", [answer({"type": "text", "text": "No."})])
    outcome = grade(loading, quiet, expect="none")
    assert outcome.returncode == 0, outcome.stderr
    summaries = [
        line for line in outcome.stdout.splitlines() if not line.startswith("{")
    ]
    assert (
        len(summaries) == 1 and "1/2 loaded no project principles skill" in summaries[0]
    )
    # Another pointer block is another arm: its runs are tallied apart.
    other = make_run(tmp_path / "c", [answer({"type": "text", "text": "No."})])
    context = CONTEXT.replace("before deciding on it", "before anything")
    (other / "project/CLAUDE.md").write_text(context)
    request = json.loads((other / "native-request.json").read_text())
    request["context_file"]["sha256"] = hashlib.sha256(context.encode()).hexdigest()
    (other / "native-request.json").write_text(json.dumps(request))
    transcript = other / "records/host-transcript.jsonl"
    transcript.write_text(
        transcript.read_text().replace(
            json.dumps(numbered(CONTEXT))[1:-1], json.dumps(numbered(context))[1:-1]
        )
    )
    outcome = grade(loading, quiet, other, expect="none")
    summaries = [
        line for line in outcome.stdout.splitlines() if not line.startswith("{")
    ]
    assert len(summaries) == 2, outcome.stdout + outcome.stderr


@pytest.mark.parametrize("name", ["membership", "release-notes"])
def test_an_expected_name_that_is_no_principles_skill_fails_loudly(
    tmp_path: Path, name: str
) -> None:
    outcome = grade(make_run(tmp_path, load(tmp_path)), expect=name)
    assert outcome.returncode == 2
    assert f"--expect names {name}" in outcome.stderr


def test_the_blind_file_hides_the_run_and_keeps_the_key_beside_it(
    tmp_path: Path,
) -> None:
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
    # The folder handed to a grader holds no key.
    assert sorted(path.name for path in blind.iterdir()) == ["replies.md"]
    key = json.loads((tmp_path / "blind.key.json").read_text())
    assert key["R001"]["run"] == str(run)


def test_the_blind_file_leaves_out_a_faulted_run(tmp_path: Path) -> None:
    sound = make_run(tmp_path / "sound", [answer({"type": "text", "text": "No."})])
    failed = make_run(
        tmp_path / "failed",
        [answer({"type": "text", "text": "Yes."})],
        recorded={
            "status": "incomplete",
            "turns": [{"status": "completed", "reply": "Yes: send it."}],
        },
    )
    blind = tmp_path / "blind"
    out = subprocess.run(
        [sys.executable, str(GRADER), "--blind", str(blind), str(sound), str(failed)],
        capture_output=True,
        text=True,
        check=False,
    )
    assert out.returncode == 0, out.stderr
    replies = (blind / "replies.md").read_text()
    assert "fold it into the Friday round-up" in replies and "send it" not in replies
    key = json.loads((tmp_path / "blind.key.json").read_text())
    assert [entry["run"] for entry in key.values()] == [str(sound)]


def test_codex_tool_results_are_required_without_inventing_usage(
    tmp_path: Path,
) -> None:
    run = make_run(tmp_path, [], model="probe")
    proj = project(tmp_path)
    (proj / ".claude").rename(proj / ".agents")
    context = CONTEXT.replace(".claude/", ".agents/")
    (proj / "CLAUDE.md").rename(proj / "AGENTS.md").write_text(context)
    request = run / "native-request.json"
    fields = json.loads(request.read_text())
    fields["context_file"].update(
        path="AGENTS.md", sha256=hashlib.sha256(context.encode()).hexdigest()
    )
    fields["reasoning_effort"] = "max"
    request.write_text(json.dumps(fields))
    result_path = run / "native-result.json"
    result_record = json.loads(result_path.read_text())
    result_record.update(
        harness="codex", session_id="subject", model="probe", reasoning_effort="max"
    )
    result_path.write_text(json.dumps(result_record))
    trace = run / "records/host-transcript.jsonl"
    events: list[dict[str, Any]] = [
        {
            "type": "turn_context",
            "payload": {"cwd": str(proj), "model": "probe", "effort": "max"},
        }
    ]
    for key, name, text in (
        ("a", "AGENTS.md", context),
        ("b", ".agents/skills/membership-principles/SKILL.md", BODY),
    ):
        events.extend(
            [
                {
                    "type": "response_item",
                    "payload": {
                        "type": "function_call",
                        "name": "exec_command",
                        "arguments": json.dumps({"cmd": f"cat {name}"}),
                        "call_id": key,
                    },
                },
                {
                    "type": "response_item",
                    "payload": {
                        "type": "function_call_output",
                        "call_id": key,
                        "output": text,
                    },
                },
            ]
        )

    def record(entries: list[dict[str, Any]]) -> None:
        rows = [
            {"type": "session_meta", "payload": {"id": "subject"}},
            *entries,
            {
                "type": "event_msg",
                "payload": {
                    "type": "task_complete",
                    "last_agent_message": result_record["turns"][0]["reply"],
                },
            },
        ]
        trace.write_text(
            "\n".join(
                json.dumps({"timestamp": f"2026-12-11T10:00:{n:02d}Z", **e})
                for n, e in enumerate(rows)
            )
        )

    record(events)
    row = graded(run)
    assert not row["faults"]
    assert row["loaded"] == ["membership-principles"]
    assert row["processed"] is row["calls"] is None
    assert row["wall_seconds"] == 6
    record([{**events[0], "timestamp": None}, *events[1:]])
    assert "timestamp" in grade(run).stderr
    trace.write_text(json.dumps(answer(model="probe")))
    assert "Codex result requires native" in grade(run).stderr
    record([*events, answer()])
    assert "mixed transcript" in grade(run).stderr
    record([*events, *events[1:]])
    assert "duplicate" in grade(run).stderr
    for key, value in (("model", "probe-next"), ("effort", "low")):
        record(
            [
                {**events[0], "payload": {**events[0]["payload"], key: value}},
                *events[1:],
            ]
        )
        assert "does not match" in grade(run).stderr
    record(events)
    for key, value in (
        ("session_id", "other"),
        ("model", "probe-next"),
        ("reasoning_effort", "low"),
    ):
        result_path.write_text(json.dumps({**result_record, key: value}))
        assert "does not match" in grade(run).stderr
    result_path.write_text(json.dumps(result_record))
    sibling = str(run.parent / SIBLING / "project")
    args = events[-2]["payload"]["arguments"]
    events[-2]["payload"]["arguments"] = json.dumps(
        {"cmd": "cat SKILL.md", "workdir": sibling}
    )
    record(events)
    assert "exposure" in graded(run)["faults"]
    events[-2]["payload"]["arguments"] = args
    for event in events[1:]:
        part = event["payload"]
        if "arguments" in part:
            part.update(
                type="custom_tool_call", name="exec", input=part.pop("arguments")
            )
        else:
            part.update(
                type="custom_tool_call_output",
                output=[
                    {"type": "input_text", "text": "OK"},
                    {
                        "type": "input_text",
                        "text": json.dumps(
                            {
                                "chunk_id": "123",
                                "wall_time_seconds": 1,
                                "exit_code": 0,
                                "output": part["output"],
                            }
                        ),
                    },
                    {"type": "input_image", "image_url": "data:"},
                ],
            )
    record(events)
    assert graded(run)["loaded"] == ["membership-principles"]
    wrapper = events[-2]["payload"]["input"]
    events[-2]["payload"][
        "input"
    ] = f'tools.exec_command({{workdir:"{sibling}",cmd:"cat SKILL.md"}})'
    record(events)
    assert "exposure" in graded(run)["faults"]
    events[-2]["payload"]["input"] = wrapper
    events[-1]["payload"]["output"][0][
        "text"
    ] = "Warning: truncated output (original token count: 7200)"
    record(events)
    assert "truncated" in graded(run)["faults"]
    events[-1]["payload"]["output"][0]["text"] = "OK"
    events[-1]["payload"]["output"][1]["text"] = json.dumps(
        {"chunk_id": "123", "wall_time_seconds": 1, "exit_code": 1, "output": BODY}
    )
    record(events)
    assert not graded(run)["loaded"]
    record(events[:-1])
    assert "missing result" in grade(run).stderr


def test_codex_pointer_conditions_only_change_context(tmp_path: Path) -> None:
    import os

    fixture = REPO_ROOT / "verification/scaffolds/plain-surfaces-real-size/scaffold.sh"
    snapshots = []
    for arm in ("shipped", "none", "experimental"):
        scratch = tmp_path / arm
        scratch.mkdir()
        subprocess.run(
            ["bash", str(fixture)],
            cwd=scratch,
            env={**os.environ, "CODEX_POINTERS": arm, "HOME": str(tmp_path)},
            check=True,
        )
        text = (scratch / "AGENTS.md").read_text()
        assert not (scratch / "CLAUDE.md").exists()
        assert text.count(".agents/skills/") == (0 if arm == "none" else 9)
        assert ("changing anything in the project" in text) == (arm == "shipped")
        assert ("asked only in conversation counts" in text) == (arm == "experimental")
        snapshots.append(
            {
                p.relative_to(scratch): p.read_bytes()
                for p in scratch.rglob("*")
                if p.is_file() and ".git" not in p.parts and p.name != "AGENTS.md"
            }
        )
    assert snapshots[0] == snapshots[1] == snapshots[2]
