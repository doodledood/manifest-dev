"""`scripts/check.sh` runs its tools from the project's virtual environment, or not at all.

A global mypy, ruff or black that happens to be on PATH gives wrong verdicts — a global mypy
cannot see pytest's types and reports dozens of false errors — so the script must never fall
through to one. Each test runs a copy of the script in a scratch tree whose `.venv/bin` holds
stand-in tools that record their name, with a decoy of each first on PATH that fails.

ruff, black and mypy also take one list of paths, so a file one of them checks is checked by
all three.
"""

from __future__ import annotations

import os
import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ("ruff", "black", "mypy", "python")


def _tool(path: Path, body: str) -> None:
    path.write_text(f"#!/usr/bin/env bash\n{body}\n")
    path.chmod(0o755)


def _tree(
    tmp_path: Path, *, venv: bool, missing: str | None = None
) -> tuple[Path, dict[str, str]]:
    tree = tmp_path / "repo"
    (tree / "scripts").mkdir(parents=True)
    shutil.copy(ROOT / "scripts" / "check.sh", tree / "scripts" / "check.sh")
    log = tmp_path / "calls"
    if venv:
        bin_dir = tree / ".venv" / "bin"
        bin_dir.mkdir(parents=True)
        for name in TOOLS:
            if name == missing:
                continue
            _tool(bin_dir / name, f'echo "venv {name} $*" >> {log}')
    decoys = tmp_path / "decoys"
    decoys.mkdir()
    for name in (*TOOLS, "python3"):
        _tool(decoys / name, f'echo "decoy {name}" >> {log}; exit 1')
    _tool(decoys / "npm", f'echo "npm $*" >> {log}')
    env = {**os.environ, "PATH": f"{decoys}:{os.environ['PATH']}"}
    return tree, env


def test_every_tool_runs_from_the_virtual_environment(tmp_path: Path) -> None:
    tree, env = _tree(tmp_path, venv=True)
    result = subprocess.run(
        ["bash", str(tree / "scripts" / "check.sh")],
        env=env,
        capture_output=True,
        text=True,
    )
    assert result.returncode == 0, result.stderr
    calls = (tmp_path / "calls").read_text()
    assert "decoy" not in calls, calls
    for name in TOOLS:
        assert f"venv {name}" in calls, calls


@pytest.mark.parametrize("slot", ["light", "medium"])
def test_shared_host_defaults_yield_to_xdist(
    slot: str, monkeypatch: pytest.MonkeyPatch, pytestconfig: pytest.Config
) -> None:
    workers = pytestconfig.hook.pytest_xdist_auto_num_workers
    monkeypatch.delenv("PYTEST_XDIST_AUTO_NUM_WORKERS", raising=False)
    monkeypatch.setenv("HEAVY_SLOT_CLASS", slot)
    assert workers(config=pytestconfig) == 4
    monkeypatch.setenv("PYTEST_XDIST_AUTO_NUM_WORKERS", "2")
    assert workers(config=pytestconfig) == 2


def test_core_and_browser_select_complementary_sets(tmp_path: Path) -> None:
    tree, env = _tree(tmp_path, venv=True)
    result = subprocess.run(
        ["bash", str(tree / "scripts/check.sh"), "tests", "browser"],
        env=env,
        capture_output=True,
        text=True,
    )
    assert result.returncode == 0, result.stderr
    core, browser = (tmp_path / "calls").read_text().splitlines()
    assert "-m not browser" in core
    assert "-m browser" in browser


def test_lint_format_and_types_check_the_same_python(tmp_path: Path) -> None:
    tree, env = _tree(tmp_path, venv=True)
    (tree / "verification" / "fixtures" / "planted").mkdir(parents=True)
    (tree / "verification" / "tool.py").write_text("")
    (tree / "verification" / "fixtures" / "planted" / "bug.py").write_text("")
    result = subprocess.run(
        ["bash", str(tree / "scripts" / "check.sh"), "lint", "types"],
        env=env,
        capture_output=True,
        text=True,
    )
    assert result.returncode == 0, result.stderr
    scopes = {}
    for line in (tmp_path / "calls").read_text().splitlines():
        _, name, *args = line.split()
        if name in ("ruff", "black", "mypy"):
            scopes[name] = [a for a in args if a not in ("check", "--check")]
    assert scopes["ruff"] == scopes["black"] == scopes["mypy"], scopes
    # scripts/ is handed over whole, so a new folder of scripts is checked from its
    # first commit; verification/ only at the top, never the projects drives run on.
    assert "scripts/" in scopes["mypy"], scopes
    assert "verification/tool.py" in scopes["mypy"], scopes
    assert not any("fixtures" in path for path in scopes["mypy"]), scopes


def test_a_missing_virtual_environment_stops_with_the_setup_pointer(
    tmp_path: Path,
) -> None:
    tree, env = _tree(tmp_path, venv=False)
    result = subprocess.run(
        ["bash", str(tree / "scripts" / "check.sh")],
        env=env,
        capture_output=True,
        text=True,
    )
    assert result.returncode == 2, result.stderr
    assert "scripts/setup.sh" in result.stderr, result.stderr
    assert not (
        tmp_path / "calls"
    ).exists(), "a tool ran without the virtual environment"


def test_a_virtual_environment_missing_a_tool_stops_instead_of_using_the_global_one(
    tmp_path: Path,
) -> None:
    for name in ("ruff", "black", "mypy"):
        run_dir = tmp_path / name
        run_dir.mkdir()
        tree, env = _tree(run_dir, venv=True, missing=name)
        result = subprocess.run(
            ["bash", str(tree / "scripts" / "check.sh")],
            env=env,
            capture_output=True,
            text=True,
        )
        assert result.returncode == 2, result.stderr
        assert f".venv has no {name}" in result.stderr, result.stderr
        assert "scripts/setup.sh" in result.stderr, result.stderr
        assert not (
            run_dir / "calls"
        ).exists(), "a tool ran before the missing one was named"
