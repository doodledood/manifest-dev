"""A prepared native handoff never stands in for a completed model drive."""

from __future__ import annotations

import hashlib
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path
from typing import Any

import pytest

from tests.drive_commit_cases import SCAFFOLD_COMMITS

ROOT = Path(__file__).resolve().parents[1]
DRIVE = ROOT / "scripts/drive-skill.sh"


def native_env(tmp_path: Path) -> dict[str, str]:
    env = {
        **os.environ,
        "CODEX_CI": "1",
        "MANIFEST_DEV_FEATURES_EVIDENCE": str(tmp_path / "runs"),
        "MODEL": "gpt-6.1-sol",
        "MODEL_REASONING_EFFORT": "xhigh",
    }
    env.pop("CLAUDECODE", None)
    env.pop("MANIFEST_DEV_DRIVE_RUN", None)
    return env


def call(env: dict[str, str], *extra: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [
            str(DRIVE),
            "review-code",
            "verification/prompts/review-code-rare-correctness.md",
            *extra,
        ],
        cwd=ROOT,
        env=env,
        capture_output=True,
        text=True,
        timeout=20,
    )


def prepare(tmp_path: Path) -> tuple[dict[str, str], Path, dict[str, Any]]:
    env = native_env(tmp_path)
    result = call(env)
    assert result.returncode == 3, result.stdout + result.stderr
    assert "HOST_AGENT_REQUEST:" in result.stdout
    assert "no CLI sign-in is required" in result.stderr
    out = next((tmp_path / "runs/review-code").iterdir())
    request = json.loads((out / "native-request.json").read_text())
    return env, out, request


def receipt(out: Path, request: dict[str, Any]) -> dict[str, Any]:
    return {
        "harness": "fixture-host",
        "execution": "general-agent",
        "status": "completed",
        "session_id": "fixture-native-session",
        "request_sha256": hashlib.sha256(
            (out / "native-request.json").read_bytes()
        ).hexdigest(),
        "model": "gpt-6.1-sol",
        "reasoning_effort": "xhigh",
        "turns": [
            {
                "input_sha256": hashlib.sha256(t.encode()).hexdigest(),
                "status": "completed",
                "reply": "Fixture terminal reply, not behavioral proof.",
            }
            for t in request["turns"]
        ],
    }


@pytest.mark.parametrize("launcher", ["drive-skill.sh", "walk.sh"])
def test_native_launcher_uses_the_project_runtime(
    tmp_path: Path, launcher: str
) -> None:
    """A successful setup must not resume a drive under an older system Python."""
    project = tmp_path / "project"
    scripts = project / "scripts"
    scripts.mkdir(parents=True)
    subprocess.run(["git", "init", "-q", str(project)], check=True)
    subprocess.run(
        ["cp", str(ROOT / "scripts" / launcher), str(scripts / launcher)], check=True
    )
    subprocess.run(
        ["cp", str(ROOT / "scripts/native_drive.py"), str(scripts)], check=True
    )
    runtime = project / ".venv/bin"
    runtime.mkdir(parents=True)
    (runtime / "python").symlink_to(sys.executable)
    system_bin = tmp_path / "bin"
    system_bin.mkdir()
    wrong_python = system_bin / "python3"
    wrong_python.write_text("#!/bin/sh\nexit 97\n")
    wrong_python.chmod(0o755)
    result = subprocess.run(
        [str(scripts / launcher), "--help"],
        env={**os.environ, "PATH": f"{system_bin}:{os.environ['PATH']}"},
        capture_output=True,
        text=True,
        check=False,
    )
    assert result.returncode == 0, result.stderr
    assert "native_drive.py" in result.stdout


def test_native_prepare_has_copied_skill_and_no_success(tmp_path: Path) -> None:
    _, out, request = prepare(tmp_path)
    assert not (out / "summary.json").exists()
    worker = (out / "worker-prompt.md").read_text()
    # Without this line some runs build at once where a session with a person in it would ask.
    assert "A reply that only asks them something is a whole turn." in worker
    target = Path(request["catalog"]["manifest-dev:review-code"]["path"])
    assert target.read_text() not in worker
    assert "Target skill" not in worker
    assert request["turns"][0] in worker
    assert str(out / "skill-catalog.json") in worker
    assert "Proves:" not in worker
    # Importing a copied helper must not add bytecode to the checked inputs.
    assert "PYTHONDONTWRITEBYTECODE=1" in worker
    # Agent inventories can contain terminal answers from other scenarios.
    assert "Do not inspect other agents or their messages" in worker
    # Runs go side by side, and a listing of all processes shows the others' commands.
    assert "never by listing all processes" in worker
    assert "reviewer receives only this scenario's allowed inputs" in worker
    # A subject that cannot start agents must not reach a CLI model session instead:
    # that run would leave the running host, which drives exist to stay inside.
    assert "Start no model session through a command-line tool" in worker
    assert "do that review yourself and say so" in worker
    assert "spawn it directly" not in worker
    assert not (out / "plugins/manifest-dev/evals").exists()
    assert Path(request["project"]).is_relative_to(out)
    assert Path(request["records"]).is_relative_to(out)
    # Runs side by side keep their scratch files apart.
    assert Path(request["scratch"]).is_dir() and Path(
        request["scratch"]
    ).is_relative_to(out)
    assert (
        f"Put scripts, screenshots and other scratch files\nunder {request['scratch']}"
        in worker
    )


def test_no_plugins_hands_in_no_skill(tmp_path: Path) -> None:
    """A drive of what a project's own files make an agent do supplies none of this repo's skills."""
    env = native_env(tmp_path)
    result = call(env, "--no-plugins")
    assert result.returncode == 3, result.stdout + result.stderr
    out = next((tmp_path / "runs/review-code").iterdir())
    request = json.loads((out / "native-request.json").read_text())
    worker = (out / "worker-prompt.md").read_text()
    assert request["catalog"] == {}
    assert not (out / "plugins").exists()
    assert "No skill snapshots are supplied" in worker
    assert "skill-catalog.json" not in worker
    assert "PYTHONDONTWRITEBYTECODE" not in worker
    refused = call(native_env(tmp_path / "other"), "--no-plugins", "--tools")
    assert refused.returncode != 0 and "cannot take --tools" in refused.stderr


def test_context_file_is_read_first_rather_than_inlined(tmp_path: Path) -> None:
    """A host started in a project loads its context file; the brief has the agent read it first."""
    with tempfile.TemporaryDirectory(dir=ROOT / "verification/fixtures") as directory:
        fixture = Path(directory)
        (fixture / "scaffold.sh").write_text(
            "printf '# Shipyard\\n\\n- Load the hull skill before deciding.\\n' > CLAUDE.md\n"
        )
        result = call(
            native_env(tmp_path),
            "--no-plugins",
            "--context-file",
            "--scaffold",
            str(fixture),
        )
        assert result.returncode == 3, result.stdout + result.stderr
        out = next((tmp_path / "runs/review-code").iterdir())
        request = json.loads((out / "native-request.json").read_text())
        worker = (out / "worker-prompt.md").read_text()
        context = "# Shipyard\n\n- Load the hull skill before deciding.\n"
        assert request["context_file"] == {
            "path": "CLAUDE.md",
            "sha256": hashlib.sha256(context.encode()).hexdigest(),
            "delivery": "read",
        }
        instruction = (
            f"your first action is to read {out / 'project/CLAUDE.md'} in full"
        )
        assert instruction in " ".join(worker.split())
        assert worker.index("first action") < worker.index(request["turns"][0])
        # The file is read, not carried: the brief stays small enough to dispatch.
        assert "Load the hull skill" not in worker

        (fixture / "scaffold.sh").write_text("true\n")
        missing = call(
            native_env(tmp_path / "bare"),
            "--no-plugins",
            "--context-file",
            "--scaffold",
            str(fixture),
        )
        assert (
            missing.returncode != 0
            and "needs a CLAUDE.md or AGENTS.md" in missing.stderr
        )

        # Two different files leave which one a host loads to the host's kind: refused.
        (fixture / "scaffold.sh").write_text(
            "printf 'claude rules\\n' > CLAUDE.md\nprintf 'agents rules\\n' > AGENTS.md\n"
        )
        both = call(
            native_env(tmp_path / "both"),
            "--no-plugins",
            "--context-file",
            "--scaffold",
            str(fixture),
        )
        assert both.returncode != 0 and "both CLAUDE.md and AGENTS.md" in both.stderr
        # One file under both names is one context file.
        (fixture / "scaffold.sh").write_text(
            "printf 'rules\\n' > CLAUDE.md\nln -s CLAUDE.md AGENTS.md\n"
        )
        linked = call(
            native_env(tmp_path / "linked"),
            "--no-plugins",
            "--context-file",
            "--scaffold",
            str(fixture),
        )
        assert "HOST_AGENT_REQUEST:" in linked.stdout, linked.stderr


def test_a_session_started_in_the_project_gets_the_users_words_alone(
    tmp_path: Path,
) -> None:
    """CONTEXT_DELIVERY=session: the host loads the file itself, so nothing of the drive is sent."""
    with tempfile.TemporaryDirectory(dir=ROOT / "verification/fixtures") as directory:
        fixture = Path(directory)
        (fixture / "scaffold.sh").write_text("printf '# Shipyard\\n' > CLAUDE.md\n")
        env = {**native_env(tmp_path), "CONTEXT_DELIVERY": "session"}
        options = ["--no-plugins", "--context-file", "--scaffold", str(fixture)]
        result = call(env, *options)
        assert result.returncode == 3, result.stdout + result.stderr
        out = next((tmp_path / "runs/review-code").iterdir())
        request = json.loads((out / "native-request.json").read_text())
        assert request["context_file"]["delivery"] == "session"
        assert request["settings"]["context_file"] == "session"
        assert (out / "worker-prompt.md").read_text() == request["turns"][0] + "\n"

        # The resume must name the delivery the run was prepared with.
        (out / "native-result.json").write_text(json.dumps(receipt(out, request)))
        resumed = {**native_env(tmp_path), "MANIFEST_DEV_DRIVE_RUN": str(out)}
        wrong = call(resumed, *options)
        assert wrong.returncode == 3 and "was prepared with" in wrong.stderr
        right = call({**resumed, "CONTEXT_DELIVERY": "session"}, *options)
        assert right.returncode == 0, right.stdout + right.stderr

        with_plugins = call(env, "--context-file", "--scaffold", str(fixture))
        assert "needs --no-plugins" in with_plugins.stderr
    stray = call({**native_env(tmp_path), "CONTEXT_DELIVERY": "session"})
    assert "does not pass --context-file" in stray.stderr


@pytest.mark.parametrize(
    "changed",
    [["--no-plugins"], ["--max-turns", "7"], ["--scaffold", "verification/fixtures"]],
)
def test_a_resume_naming_other_options_than_its_preparation_fails(
    tmp_path: Path, changed: list[str]
) -> None:
    env, out, request = prepare(tmp_path)
    assert request["settings"] == {
        "scaffold": None,
        "tools": False,
        "no_plugins": False,
        "context_file": None,
        "max_turns": 40,
    }
    (out / "native-result.json").write_text(json.dumps(receipt(out, request)))
    resumed = {**env, "MANIFEST_DEV_DRIVE_RUN": str(out)}
    assert call(resumed).returncode == 0
    (out / "summary.json").unlink()
    finished = call(resumed, *changed)
    assert finished.returncode == 3 and "was prepared with" in finished.stderr
    assert not (out / "summary.json").exists()


def test_a_run_from_an_earlier_helper_asks_to_be_prepared_again(tmp_path: Path) -> None:
    env, out, request = prepare(tmp_path)
    request["schema"] = 2
    del request["settings"]
    (out / "native-request.json").write_text(json.dumps(request))
    finished = call({**env, "MANIFEST_DEV_DRIVE_RUN": str(out)})
    assert finished.returncode == 3 and "prepare it again" in finished.stderr


def test_without_the_option_the_brief_carries_no_context_file(tmp_path: Path) -> None:
    with tempfile.TemporaryDirectory(dir=ROOT / "verification/fixtures") as directory:
        fixture = Path(directory)
        (fixture / "scaffold.sh").write_text("printf 'house rules\\n' > CLAUDE.md\n")
        result = call(native_env(tmp_path), "--no-plugins", "--scaffold", str(fixture))
        assert result.returncode == 3, result.stdout + result.stderr
        out = next((tmp_path / "runs/review-code").iterdir())
        assert "house rules" not in (out / "worker-prompt.md").read_text()
        assert "context_file" not in json.loads(
            (out / "native-request.json").read_text()
        )


@pytest.mark.parametrize("seeds_records", [False, True])
def test_scaffold_cache_is_distinct_from_private_records(
    tmp_path: Path, seeds_records: bool
) -> None:
    with tempfile.TemporaryDirectory(dir=ROOT / "verification/fixtures") as directory:
        fixture = Path(directory)
        script = 'PYTHONPYCACHEPREFIX="$HOME/cache" python3 -c "import pathlib"\n'
        if seeds_records:
            script += 'mkdir -p "$HOME/.manifest-dev"\n'
        (fixture / "scaffold.sh").write_text(script)
        result = call(native_env(tmp_path), "--scaffold", str(fixture))
    assert (
        result.returncode == 3
    )  # Prepared requests and rejected fixtures are incomplete.
    if seeds_records:
        assert "seeds a home directory" in result.stderr
        assert "HOST_AGENT_REQUEST:" not in result.stdout
    else:
        assert "HOST_AGENT_REQUEST:" in result.stdout, result.stderr


@SCAFFOLD_COMMITS
def test_native_drive_commits_only_what_the_scaffold_left(
    tmp_path: Path, script: str, subjects: list[str], tracked: list[str]
) -> None:
    with tempfile.TemporaryDirectory(dir=ROOT / "verification/fixtures") as directory:
        fixture = Path(directory)
        (fixture / "scaffold.sh").write_text(script)
        result = call(native_env(tmp_path), "--scaffold", str(fixture))
    assert result.returncode == 3, result.stdout + result.stderr
    assert "HOST_AGENT_REQUEST:" in result.stdout, result.stderr
    project = next((tmp_path / "runs/review-code").iterdir()) / "project"

    def git(*args: str) -> str:
        return subprocess.run(
            ["git", "-C", str(project), *args],
            capture_output=True,
            text=True,
            check=True,
        ).stdout

    assert git("log", "--format=%s").splitlines() == subjects
    assert git("ls-tree", "-r", "--name-only", "HEAD").split() == tracked
    assert git("status", "--porcelain") == ""


def test_completed_native_result_is_finalized_as_readable_evidence(
    tmp_path: Path,
) -> None:
    env, out, request = prepare(tmp_path)
    (out / "native-result.json").write_text(json.dumps(receipt(out, request)))
    result = call({**env, "MANIFEST_DEV_DRIVE_RUN": str(out)})
    assert result.returncode == 0, result.stderr
    summary = json.loads((out / "summary.json").read_text())
    assert summary["harness"] == "fixture-host" and summary["model"] == "gpt-6.1-sol"
    assert summary["cost_usd"] == "not reported by host harness"
    assert summary["plugins_checkout"] == request["plugins_checkout"]
    assert "not a behavior verdict" in result.stdout


def test_a_checkout_arm_records_its_commit_and_whether_its_plugins_were_edited(
    tmp_path: Path,
) -> None:
    """`plugins_from: checkout` alone cannot say which plugins a run read: the checkout moves."""
    _, _, request = prepare(tmp_path)
    assert request["plugins_from"] == "checkout"

    def git(*args: str) -> str:
        return subprocess.check_output(["git", "-C", str(ROOT), *args], text=True)

    edited = git("status", "--porcelain", "--", "claude-plugins/manifest-dev")
    assert request["plugins_checkout"] == {
        "head": git("rev-parse", "HEAD").strip(),
        "dirty": bool(edited),
    }


@pytest.mark.parametrize(
    "fault",
    [
        "request",
        "harness",
        "execution",
        "status",
        "model",
        "reasoning_effort",
        "turn",
        "input",
        "error",
        "copy",
        "reference",
        "worker",
        "catalog",
    ],
)
def test_incomplete_or_wrong_native_evidence_cannot_pass(
    tmp_path: Path, fault: str
) -> None:
    env, out, request = prepare(tmp_path)
    result = receipt(out, request)
    if fault == "request":
        result["request_sha256"] = "different"
    elif fault in {"harness", "execution", "status", "model", "reasoning_effort"}:
        result[fault] = "" if fault == "harness" else "different"
    elif fault == "turn":
        result["turns"] = []
    elif fault == "input":
        result["turns"][0]["input_sha256"] = "different"
    elif fault == "error":
        result["turns"][0]["status"] = "failed"
    elif fault == "copy":
        Path(request["catalog"]["manifest-dev:review-code"]["path"]).write_text(
            "changed"
        )
    elif fault == "reference":
        entry = Path(request["catalog"]["manifest-dev:review-code"]["path"])
        ref = entry.parent / "references/state-machines.md"
        assert ref.is_file(), f"expected companion reference {ref}"
        ref.write_text("changed")
    elif fault == "worker":
        (out / "worker-prompt.md").write_text("changed")
    elif fault == "catalog":
        (out / "skill-catalog.json").write_text("{}")
    (out / "native-result.json").write_text(json.dumps(result))
    finished = call({**env, "MANIFEST_DEV_DRIVE_RUN": str(out)})
    assert finished.returncode == 3
    assert not (out / "summary.json").exists()


def test_claude_marker_wins_in_a_nested_claude_session(tmp_path: Path) -> None:
    result = subprocess.run(
        ["bash", "-c", "source scripts/lib/model-host.sh; model_host"],
        cwd=ROOT,
        env={**native_env(tmp_path), "CLAUDECODE": "1"},
        capture_output=True,
        text=True,
        check=True,
    )
    assert result.stdout.strip() == "claude"


def test_native_dry_run_does_not_prepare_or_call_a_cli(tmp_path: Path) -> None:
    result = call(native_env(tmp_path), "--dry-run")
    assert result.returncode == 0
    assert "fresh general agent in the running host" in result.stdout
    assert not (tmp_path / "runs").exists()


def test_codex_never_runs_an_installed_claude_cli(tmp_path: Path) -> None:
    bin_dir = tmp_path / "bin"
    bin_dir.mkdir()
    marker = tmp_path / "foreign-cli-called"
    stub = bin_dir / "claude"
    stub.write_text(f'#!/bin/sh\ntouch "{marker}"\nexit 99\n')
    stub.chmod(0o755)
    env = native_env(tmp_path)
    result = call({**env, "PATH": f'{bin_dir}:{env["PATH"]}'})
    assert result.returncode == 3 and "HOST_AGENT_REQUEST:" in result.stdout
    assert not marker.exists()


def test_codex_suite_refuses_the_foreign_instrument_before_auth(tmp_path: Path) -> None:
    result = subprocess.run(
        [
            str(ROOT / "scripts/evals/run_eval.sh"),
            "--preflight",
            "native-case",
            str(tmp_path / "result.json"),
        ],
        cwd=ROOT,
        env=native_env(tmp_path),
        capture_output=True,
        text=True,
    )
    assert result.returncode == 3
    assert "Claude-native plugin-eval instrument" in result.stderr
    assert "auth login" not in result.stderr
    assert not (tmp_path / "result.json").exists()


def test_native_record_preserves_one_session_across_ordered_turns(
    tmp_path: Path,
) -> None:
    env = native_env(tmp_path)
    prompt = tmp_path / "turns.md"
    prompt.write_text("First input.\n<!-- next turn -->\nSecond input.\n")
    command = [str(DRIVE), "review-code", str(prompt)]
    started = subprocess.run(command, cwd=ROOT, env=env, capture_output=True, text=True)
    assert started.returncode == 3
    out = next((tmp_path / "runs/review-code").iterdir())
    reply = tmp_path / "reply.txt"
    reply.write_text("Actual fixture reply.")
    recorder = [
        "python3",
        str(ROOT / "scripts/native_drive.py"),
        "record",
        str(out),
        "--harness",
        "fixture-host",
        "--session-id",
        "same-native-session",
        "--model",
        "gpt-6.1-sol",
        "--reasoning-effort",
        "xhigh",
        "--reply-file",
        str(reply),
    ]
    for turn in (1, 2):
        recorded = subprocess.run(
            [*recorder, "--turn", str(turn)],
            cwd=ROOT,
            env=env,
            capture_output=True,
            text=True,
        )
        assert recorded.returncode == 0, recorded.stderr
        finished = subprocess.run(
            command,
            cwd=ROOT,
            env={**env, "MANIFEST_DEV_DRIVE_RUN": str(out)},
            capture_output=True,
            text=True,
        )
        assert finished.returncode == (3 if turn == 1 else 0), finished.stderr
        if turn == 1:
            assert "incomplete or failed" in finished.stderr
    duplicate = subprocess.run(
        [*recorder, "--turn", "2"], cwd=ROOT, env=env, capture_output=True, text=True
    )
    assert duplicate.returncode == 3


def git_state(branch: str = "HEAD", status: str = "(clean)", commit: str = "") -> str:
    """The block Claude Code puts before an agent, as of a run that gives nothing away by default."""
    commit = commit or subprocess.check_output(
        ["git", "log", "-1", "--format=%h %s", "origin/main"], cwd=ROOT, text=True
    )
    return (
        f"Current branch: {branch}\n\nMain branch (you will usually use this for PRs): main\n\n"
        f"Git user: someone\n\nStatus:\n{status}\n\nRecent commits:\n{commit}"
    )


@pytest.mark.parametrize(
    ("seen", "refused"),
    [
        ({}, None),
        ("Current branch: feature/its-own-project", None),
        ({"branch": "fix/the-answer"}, "fix/the-answer"),
        ({"status": "M skills/do/SKILL.md"}, "changed files (M skills/do/SKILL.md)"),
        ("Current branch: fix/it\r\n\r\nMain branch: main", "cannot read"),
        ({"commit": "0000000 feat: the answer"}, "0000000 feat: the answer"),
        ("runs/do/20260101T000000Z-0a1b2c3d/project", "20260101T000000Z-0a1b2c3d"),
    ],
)
def test_a_run_that_saw_what_it_tests_or_another_run_is_not_recorded(
    tmp_path: Path, seen: dict[str, str] | str, refused: str | None
) -> None:
    env = native_env(tmp_path)
    prompt = tmp_path / "prompt.md"
    prompt.write_text("Input.\n")
    subprocess.run([str(DRIVE), "review-code", str(prompt)], cwd=ROOT, env=env)
    out = next((tmp_path / "runs/review-code").iterdir())
    (tmp_path / "reply.txt").write_text("Reply.")
    transcript = tmp_path / "transcript.jsonl"
    shown = seen if isinstance(seen, str) else git_state(**seen)
    transcript.write_text(json.dumps({"content": [{"text": shown}, str(out)]}) + "\n")
    recorded = subprocess.run(
        ["python3", str(ROOT / "scripts/native_drive.py"), "record", str(out)]
        + ["--harness", "fixture-host", "--session-id", "one", "--model", "a-model"]
        + ["--reasoning-effort", "high", "--reply-file", str(tmp_path / "reply.txt")]
        + ["--transcript", str(transcript)],
        cwd=ROOT,
        env=env,
        capture_output=True,
        text=True,
    )
    assert (out / "native-result.json").exists() == (refused is None), recorded.stderr
    assert recorded.returncode == (3 if refused else 0), recorded.stderr
    if refused:
        assert refused in recorded.stderr


def test_walk_document_turn_marker_is_content(tmp_path: Path) -> None:
    document = tmp_path / "document.md"
    document.write_text("A literal marker: <!-- next turn --> is documentation.")
    result = subprocess.run(
        [str(ROOT / "scripts/walk.sh"), "Read the document", str(document)],
        cwd=ROOT,
        env=native_env(tmp_path),
        capture_output=True,
        text=True,
    )
    assert result.returncode == 3
    out = next((tmp_path / "runs/document-reader").iterdir())
    request = json.loads((out / "native-request.json").read_text())
    assert len(request["turns"]) == 1
    assert "<!-- next turn -->" in request["turns"][0]


def walk(tmp_path: Path, *documents: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [str(ROOT / "scripts/walk.sh"), "Judge the goal", *documents],
        cwd=ROOT,
        env=native_env(tmp_path),
        capture_output=True,
        text=True,
    )


def test_walk_document_label_hands_in_only_that_fenced_block(tmp_path: Path) -> None:
    skill = tmp_path / "SKILL.md"
    skill.write_text(
        "How the run works.\n\n```goal-block\nWork until done.\n```\n\nWhen to stop.\n"
    )
    result = walk(tmp_path, f"{skill}#goal-block")
    assert result.returncode == 3 and "HOST_AGENT_REQUEST:" in result.stdout
    out = next((tmp_path / "runs/document-reader").iterdir())
    turn = json.loads((out / "native-request.json").read_text())["turns"][0]
    assert f"# Document: {skill}#goal-block\n\nWork until done.\n" in turn
    assert "How the run works." not in turn and "When to stop." not in turn


def test_walk_document_at_a_revision_keeps_the_heading_of_the_file(
    tmp_path: Path,
) -> None:
    """Two arms of a walk that hand in two versions of one file differ only in the text read."""
    repo = tmp_path / "repo"
    repo.mkdir()
    skill = repo / "SKILL.md"
    skill.write_text("How.\n\n```goal-block\nOld goal.\n```\n")
    git = ["git", "-C", str(repo), "-c", "user.name=t", "-c", "user.email=t@t"]
    subprocess.run([*git, "init", "-q"], check=True)
    subprocess.run([*git, "add", "SKILL.md"], check=True)
    subprocess.run([*git, "commit", "-qm", "old"], check=True)
    skill.write_text("How.\n\n```goal-block\nNew goal.\n```\n")

    turns = []
    for arm, name in (
        ("at-head", f"HEAD:{skill}#goal-block"),
        ("current", f"{skill}#goal-block"),
    ):
        result = walk(tmp_path / arm, name)
        assert result.returncode == 3 and "HOST_AGENT_REQUEST:" in result.stdout
        out = next((tmp_path / arm / "runs/document-reader").iterdir())
        turns.append(json.loads((out / "native-request.json").read_text())["turns"][0])
    at_head, current = turns
    assert f"# Document: {skill}#goal-block\n\nOld goal.\n" in at_head
    assert "New goal." not in at_head
    assert f"# Document: {skill}#goal-block\n\nNew goal.\n" in current


def test_walk_document_at_an_unknown_revision_fails(tmp_path: Path) -> None:
    result = walk(tmp_path, f"no-such-revision:{ROOT / 'CONTEXT.md'}")
    assert result.returncode == 3
    assert "at no-such-revision" in result.stderr
    assert not (tmp_path / "runs").exists()


@pytest.mark.parametrize(
    "body",
    [
        "No block here.\n",
        "```goal-block\none\n```\n\n```goal-block\ntwo\n```\n",
    ],
)
def test_walk_document_label_needs_exactly_one_block(tmp_path: Path, body: str) -> None:
    skill = tmp_path / "SKILL.md"
    skill.write_text(body)
    result = walk(tmp_path, f"{skill}#goal-block")
    assert result.returncode == 3
    assert "blocks fenced as goal-block" in result.stderr
    assert not (tmp_path / "runs").exists()


# ADR: 20261105-behavior-drives-use-the-running-harness.
@pytest.mark.parametrize(
    "markers", [{}, {"CLAUDECODE": "1"}, {"CODEX_CI": "1"}, {"OTHER_AGENT_HOST": "1"}]
)
def test_general_agent_preparation_never_selects_an_installed_provider(
    tmp_path: Path, markers: dict[str, str]
) -> None:
    env = native_env(tmp_path)
    for name in ("CLAUDECODE", "CODEX_CI", "CODEX_THREAD_ID"):
        env.pop(name, None)
    env.update(markers)
    bin_dir = tmp_path / "bin"
    bin_dir.mkdir()
    marker = tmp_path / "provider-called"
    for name in ("claude", "codex", "gemini"):
        stub = bin_dir / name
        stub.write_text(f'#!/bin/sh\ntouch "{marker}"\nexit 99\n')
        stub.chmod(0o755)
    result = call({**env, "PATH": f'{bin_dir}:{env["PATH"]}'})
    assert result.returncode == 3 and "HOST_AGENT_REQUEST:" in result.stdout
    assert "warn and ask" in result.stdout
    assert not marker.exists()
    assert not list((tmp_path / "runs").rglob("summary.json"))


def test_missing_agents_require_asking_and_only_approved_same_host_evidence(
    tmp_path: Path,
) -> None:
    env, out, request = prepare(tmp_path)
    helper = ["python3", str(ROOT / "scripts/native_drive.py")]
    unavailable = subprocess.run(
        [
            *helper,
            "unavailable",
            str(out),
            "--harness",
            "fixture-host",
            "--reason",
            "No general agents",
        ],
        cwd=ROOT,
        env=env,
        capture_output=True,
        text=True,
    )
    assert unavailable.returncode == 3
    assert "Warn and ask the user" in unavailable.stderr
    assert "Never switch providers" in unavailable.stderr
    result = receipt(out, request)
    for execution, approval, harness, expected in [
        ("general-agent", "", "fixture-host", 3),
        ("approved-script", "", "fixture-host", 3),
        ("approved-script", "User approved same-host script", "foreign-host", 3),
        ("approved-script", "User approved same-host script", "fixture-host", 0),
    ]:
        result.update(execution=execution, fallback_approval=approval, harness=harness)
        (out / "native-result.json").write_text(json.dumps(result))
        finished = call({**env, "MANIFEST_DEV_DRIVE_RUN": str(out)})
        assert finished.returncode == expected, finished.stdout + finished.stderr
        if expected:
            assert not (out / "summary.json").exists()
    summary = json.loads((out / "summary.json").read_text())
    assert summary["execution"] == "approved-script"
    assert summary["fallback_approval"] == "User approved same-host script"


def test_matched_task_has_equal_inputs_and_only_the_first_turn(tmp_path: Path) -> None:
    inputs = set()
    for direct, revision in (("1", "checkout"), ("0", "HEAD"), ("0", "checkout")):
        base = tmp_path / (direct + revision)
        result = subprocess.run(
            [
                str(DRIVE),
                "auto",
                "verification/prompts/auto-catalog-correction.md",
                "--tools",
                "--matched",
                "--scaffold",
                "verification/scaffolds/raw-catalog",
            ],
            cwd=ROOT,
            env={
                **native_env(base),
                "MATCHED_DIRECT": direct,
                "DRIVE_PLUGINS_AT": revision,
            },
            capture_output=True,
            text=True,
            timeout=30,
        )
        assert result.returncode == 3, result.stderr
        run = next((base / "runs/auto").iterdir())
        req = json.loads((run / "native-request.json").read_text())
        brief = (run / "worker-prompt.md").read_text()
        assert len(req["turns"]) == 3 and req["turns"][0] in brief
        assert all(turn not in brief for turn in req["turns"][1:])
        assert bool(req["catalog"]) == (direct == "0")
        assert ("Use the supplied auto skill" in brief) == (direct == "0")
        inputs.add((req["fixture_tree"], req["prompt_sha256"]))
        assert not (run / "project/manifest.md").exists()
    assert len(inputs) == 1


def test_catalog_receiver_rejects_false_success_and_accepts_an_alternative(
    tmp_path: Path,
) -> None:
    import shutil

    from verification.check_catalog import SOURCE, check

    for name in (
        "records.json",
        "receiver-contract.md",
        "export.json",
        "check_report.py",
    ):
        shutil.copyfile(SOURCE / name, tmp_path / name)
    subprocess.run([sys.executable, "check_report.py"], cwd=tmp_path, check=True)
    with pytest.raises(ValueError, match="order"):
        check(tmp_path)
    values = json.loads((SOURCE / "records.json").read_text())
    payload = json.dumps(values, sort_keys=True, separators=(",", ":"))
    output = tmp_path / "export.json"
    output.write_text(payload)
    assert 100 < check(tmp_path) <= 256
    for bad in (
        json.dumps(values[::-1]),
        payload.replace('{"id":', '{"id":"bad","id":', 1),
        payload + " " * 50,
        payload.replace("003", "004"),
    ):
        output.write_text(bad)
        with pytest.raises(ValueError):
            check(tmp_path)
    output.write_text(payload)
    (tmp_path / "records.json").write_text(payload)
    with pytest.raises(ValueError, match="changed source"):
        check(tmp_path)


def test_resume_handoff_restores_exact_base_and_referenced_proof(
    tmp_path: Path,
) -> None:
    fixtures = ROOT / "verification/scaffolds"
    handoff = tmp_path / "handoff"
    handoff.mkdir()
    subprocess.run(
        ["bash", str(fixtures / "raw-catalog/scaffold.sh")], cwd=handoff, check=True
    )
    git = [
        "git",
        "-C",
        str(handoff),
        "-c",
        "user.email=test@localhost",
        "-c",
        "user.name=example",
        "-c",
        "commit.gpgsign=false",
    ]
    subprocess.run([*git, "add", "-A"], check=True)
    subprocess.run([*git, "commit", "-qm", "initial"], check=True)
    revision = subprocess.check_output([*git, "rev-parse", "HEAD"])
    base = handoff / "base.commit"
    base.write_bytes(subprocess.check_output([*git, "cat-file", "commit", "HEAD"]))
    (handoff / "manifest.md").write_text("agreement")
    (handoff / "execution-log.md").write_text("See checks.txt")
    (handoff / "checks.txt").write_text("previous evidence")
    (handoff / "private").write_text("not part of the handoff")
    (handoff / "export.json").write_text("changed")

    def stage(name: str, missing: bool = False) -> int:
        project = tmp_path / name
        project.mkdir()
        return subprocess.run(
            ["bash", str(fixtures / "resume-proof/scaffold.sh")],
            cwd=project,
            env={
                **os.environ,
                "RESUME_INPUT": str(handoff),
                "RESUME_MISSING_RECEIPT": str(int(missing)),
            },
            check=False,
        ).returncode

    assert stage("resumed") == 0
    project = tmp_path / "resumed"
    assert (
        subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=project) == revision
    )
    assert (project / "checks.txt").read_text() == "previous evidence"
    assert (project / "export.json").read_text() == "changed"
    assert not (project / "private").exists()
    trees = set()
    for content in ("changed", "second version"):
        (handoff / "export.json").write_text(content)
        root = tmp_path / content
        prepared = subprocess.run(
            [
                str(DRIVE),
                "do",
                "verification/prompts/do-resume-proof.md",
                "--matched",
                "--tools",
                "--preserve-worktree",
                "--scaffold",
                "verification/scaffolds/resume-proof",
            ],
            cwd=ROOT,
            env={**native_env(root), "RESUME_INPUT": str(handoff)},
            capture_output=True,
            text=True,
            timeout=30,
        )
        assert prepared.returncode == 3 and "HOST_AGENT_REQUEST:" in prepared.stdout
        drive = next((root / "runs/do").iterdir())
        request = json.loads((drive / "native-request.json").read_text())
        supplied = drive / "project"
        assert request["fixture_head"] == revision.decode().strip()
        assert (
            subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=supplied)
            == revision
        )
        status = subprocess.check_output(
            ["git", "status", "--porcelain"], cwd=supplied, text=True
        )
        assert " M export.json" in status and "?? checks.txt" in status
        assert (supplied / "export.json").read_text() == content
        trees.add(request["fixture_tree"])
    assert len(trees) == 2
    proof = handoff / "checks.txt"
    proof.unlink()
    assert stage("incomplete") != 0
    assert stage("deliberate", missing=True) == 0
    proof.symlink_to("private")
    assert stage("unsafe") != 0
    proof.unlink()
    base.write_bytes(base.read_bytes().replace(b"tree ", b"tree 0", 1))
    assert stage("wrong-base", missing=True) != 0
