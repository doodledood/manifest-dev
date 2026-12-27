"""Every eval case loads the way `claude plugin eval` loads it.

The harness rejects a case outright on an unknown frontmatter key, a grader field its type does
not take, or a scaffold script that exits non-zero — and it only finds out when a paid suite
run reaches that case. These checks find it first. The key sets mirror the harness's case
schema; when the CLI accepts a new key, add it here in the same change that first uses it.
"""

from __future__ import annotations

import os
import re
import subprocess
import tempfile
from pathlib import Path
from typing import Any

import pytest
import yaml

from tests.prose import flat

ROOT = Path(__file__).resolve().parent.parent
EVALS = ROOT / "claude-plugins/manifest-dev/evals"
SCHEMA = ROOT / "claude-plugins/manifest-dev/skills/define/references/MANIFEST.md"

TOP_KEYS = {"schema_version", "name", "description", "tags", "plugins", "runs"}
TOP_KEYS |= {"expected_outcome"}
EXECUTION_KEYS = {"model", "max_turns", "timeout_seconds", "allowed_tools"}
EXECUTION_KEYS |= {
    "artifact_publish",
    "growthbook_overrides",
    "append_system_prompt",
    "env",
}
CASE_YAML_KEYS = TOP_KEYS | {"context", "execution", "graders"}
CONTEXT_KEYS = {"scaffold_script", "history_file", "add_dirs"}
COMMON_GRADER_KEYS = {"type", "weight", "arm"}
GRADER_KEYS = {
    "regex": {"target", "pattern", "flags", "match"},
    "tool_order": {"before", "after"},
    "tool_used": {"tool", "input_match", "min", "max"},
    "file_exists": {"path", "exists"},
    "llm": {"criteria", "focus"},
    "baseline": {"baseline_file", "criteria"},
}
SCAFFOLD_LIMIT_SECONDS = 120
INLINE_FLAGS = re.compile(r"\(\?[aiLmsux]+\)")

CASES = sorted(
    p.parent for p in EVALS.rglob("*") if p.name in ("prompt.md", "case.yaml")
)
CASES = sorted(set(CASES))
SCAFFOLDS = sorted(EVALS.rglob("scaffold.sh"))


def _frontmatter(path: Path) -> tuple[dict[str, Any], str]:
    text = path.read_text(encoding="utf-8")
    match = re.match(r"---\n(.*?)\n---\n?(.*)", text, re.DOTALL)
    assert match, f"{path.relative_to(EVALS)}: no frontmatter"
    data = yaml.safe_load(match.group(1)) or {}
    assert isinstance(
        data, dict
    ), f"{path.relative_to(EVALS)}: frontmatter not a mapping"
    return data, match.group(2)


def _case_id(case: Path) -> str:
    return case.relative_to(EVALS).as_posix()


@pytest.mark.parametrize("case", CASES, ids=_case_id)
def test_case_files_use_only_accepted_keys(case: Path) -> None:
    prompt = case / "prompt.md"
    if prompt.exists():
        data, body = _frontmatter(prompt)
        unknown = set(data) - TOP_KEYS - EXECUTION_KEYS
        assert not unknown, f"prompt.md: unknown keys {sorted(unknown)}"
        assert body.strip(), "prompt.md: empty prompt"
    case_yaml = case / "case.yaml"
    if case_yaml.exists():
        data = yaml.safe_load(case_yaml.read_text(encoding="utf-8"))
        assert isinstance(data, dict)
        assert isinstance(data.get("schema_version"), str)
        assert not set(data) - CASE_YAML_KEYS, f"case.yaml: unknown keys {set(data)}"
        context = data.get("context", {})
        assert not set(context) - CONTEXT_KEYS, f"case.yaml: unknown context {context}"
        scaffold = context.get("scaffold_script")
        if scaffold:
            assert (case / scaffold).is_file(), f"missing scaffold {scaffold}"
        execution = data.get("execution", {})
        assert not set(execution) - EXECUTION_KEYS - {"prompt"}


NEXT_TURN = "<!-- next turn -->"
MULTI_TURN_TAG = "figure-out-multi-turn"


@pytest.mark.parametrize("case", CASES, ids=_case_id)
def test_a_case_of_several_turns_runs_only_as_a_drive(case: Path) -> None:
    # `claude plugin eval` sends a prompt as one message, so a case written as several turns
    # would reach the session all at once. Only drives play the turns; the tag keeps suites off it.
    prompt = case / "prompt.md"
    if prompt.exists():
        data, body = _frontmatter(prompt)
    else:
        data = yaml.safe_load((case / "case.yaml").read_text(encoding="utf-8"))
        body = str((data.get("execution") or {}).get("prompt") or "")
    several = any(line.strip() == NEXT_TURN for line in body.splitlines())
    tags = data.get("tags") or []
    if several:
        assert tags == [MULTI_TURN_TAG], f"several turns need tags: [{MULTI_TURN_TAG}]"
    else:
        assert MULTI_TURN_TAG not in tags, f"{MULTI_TURN_TAG} on a one-turn prompt"


@pytest.mark.parametrize("case", CASES, ids=_case_id)
def test_graders_use_only_their_types_keys(case: Path) -> None:
    graders = sorted((case / "graders").glob("*.md"))
    assert graders, "case has no graders"
    for grader in graders:
        data, body = _frontmatter(grader)
        kind = data.get("type")
        assert kind in GRADER_KEYS, f"{grader.name}: type {kind!r}"
        unknown = set(data) - COMMON_GRADER_KEYS - GRADER_KEYS[kind]
        assert not unknown, f"{grader.name}: keys {sorted(unknown)} not taken by {kind}"
        assert data.get("arm") in (None, "with-only", "both"), grader.name
        for key in ("focus", "target"):
            if key in data:
                value = data[key]
                assert (
                    isinstance(value, str)
                    and value in {"trace", "last_message", "files", "mock_calls"}
                ) or (
                    isinstance(value, dict)
                    and set(value) == {"source", "path"}
                    and value["source"] == "file"
                    and isinstance(value["path"], str)
                    and value["path"]
                ), f"{grader}: invalid {key} {value!r}; use {{source: file, path: ...}} for content"
        if kind == "llm":
            assert body.strip(), f"{grader.name}: empty rubric"
        if kind == "tool_used" and "max" in data:
            # The harness defaults `min` to 1, so a "never called" grader without `min: 0`
            # fails every run, including the ones that never call the tool.
            assert "min" in data, f"{grader.name}: `max` without `min`"
        for key in ("pattern", "input_match"):
            if key in data:
                # The harness compiles these as JavaScript regular expressions, which take
                # flags in the `flags` field and reject Python's inline `(?i)` groups.
                assert not INLINE_FLAGS.search(str(data[key])), f"{grader.name}: {key}"
                re.compile(str(data[key]))


@pytest.mark.parametrize("script", SCAFFOLDS, ids=lambda p: _case_id(p.parent))
def test_scaffold_runs_in_an_empty_directory(script: Path) -> None:
    # The harness runs a scaffold with HOME set to the run's own temporary home, and some
    # scaffolds write fixture logs there; the user's real HOME must never receive them.
    with (
        tempfile.TemporaryDirectory() as workdir,
        tempfile.TemporaryDirectory() as home,
    ):
        result = subprocess.run(
            ["bash", str(script)],
            cwd=workdir,
            env={**os.environ, "HOME": home},
            capture_output=True,
            text=True,
            timeout=SCAFFOLD_LIMIT_SECONDS,
            check=False,
        )
        assert result.returncode == 0, result.stderr
        assert any(Path(workdir).iterdir()), "scaffold wrote nothing"


# Holds the slim Delta Manifest schema contract across define's generated schema graders.
def test_slim_schema_grader_matches_valid_slim_manifests() -> None:
    copies = sorted(EVALS.glob("define/*/graders/slim-schema.md"))
    assert len(copies) == 12
    pattern = str(_frontmatter(copies[0])[0]["pattern"])
    valid = (
        "# Definition: Example\n\n"
        "## 1. Intent\n- **Outcome:** Something works.\n\n"
        "## 3. Deliverables\n### Deliverable 1: Feature\n"
        "#### AC-1.1 — Works\nAuthority: hard — user.\nDone.\nDeterministic gate.\n"
    )
    assert re.search(pattern, valid)


def test_slim_schema_grader_rejects_legacy_or_incomplete_manifests() -> None:
    pattern = str(
        _frontmatter(next(EVALS.glob("define/*/graders/slim-schema.md")))[0]["pattern"]
    )
    valid = (
        "# Definition: Example\n\n"
        "## 1. Intent\n- **Outcome:** Something works.\n\n"
        "## 3. Deliverables\n### Deliverable 1: Feature\n"
        "#### AC-1.1 — Works\nAuthority: hard — user.\nDone.\nDeterministic gate.\n"
    )
    mutations = [
        valid + "\n## 2. Initial Approach\n- **Architecture:** Legacy.\n",
        valid + "\n## 3. Initial Approach\n- **Architecture:** Legacy.\n",
        valid + "\n## 4. Process Guidance\n- [PG-1] Legacy.\n",
        valid + "\n## 5. Process Guidance\n- Keep pure.\n",
        valid + "\n## 3. Global Invariants\n",
        valid + "\n## 5. Known Assumptions\n",
        valid + "\n## 6. Known Assumptions\n",
        valid + "\n## 6. Deliverables\n",
        valid + "\n- [PG-2] Stray bullet.\n",
        valid + "\n### INV-G1 — The change stops at what this Manifest authorized\n",
        valid + "\nverify: legacy\n",
        valid + "\nphase: 1\n",
        valid.replace("**Outcome:**", "**Goal:**"),
        valid.replace("Authority: hard — user.\n", ""),
        valid.replace("Deterministic gate.", ""),
    ]
    for mutation in mutations:
        assert not re.search(pattern, mutation), mutation


def test_generated_graders_are_current() -> None:
    result = subprocess.run(
        ["python3", str(ROOT / "scripts/evals/sync_graders.py"), "--check"],
        capture_output=True,
        text=True,
        check=False,
    )
    assert result.returncode == 0, result.stdout + result.stderr


def test_rubrics_quote_their_cases_current_request() -> None:
    # A rubric that embeds the request goes stale silently when the prompt is edited.
    stale = []
    for grader in sorted(EVALS.rglob("graders/*.md")):
        text = grader.read_text(encoding="utf-8")
        if "\nThe request:\n" not in text:
            continue
        quoted = text.split("\nThe request:\n", 1)[1]
        _, body = _frontmatter(grader.parent.parent / "prompt.md")
        if flat(quoted) != flat(body):
            stale.append(_case_id(grader.parent.parent))
    assert not stale, f"rubric request differs from prompt.md: {stale}"


HOME_WRITERS = [
    p for p in SCAFFOLDS if ".manifest-dev" in p.read_text(encoding="utf-8")
]


@pytest.mark.parametrize("script", HOME_WRITERS, ids=lambda p: _case_id(p.parent))
def test_scaffold_writing_home_refuses_a_home_with_logs(script: Path) -> None:
    # Run by hand without a scratch HOME, such a scaffold would plant fixture logs among the
    # user's own, where recall reads them as real history.
    with (
        tempfile.TemporaryDirectory() as workdir,
        tempfile.TemporaryDirectory() as home,
    ):
        logs = Path(home, ".manifest-dev", "logs")
        logs.mkdir(parents=True)
        (logs / "existing.md").write_text("# a real session\n", encoding="utf-8")
        result = subprocess.run(
            ["bash", str(script)],
            cwd=workdir,
            env={**os.environ, "HOME": home},
            capture_output=True,
            text=True,
            timeout=SCAFFOLD_LIMIT_SECONDS,
            check=False,
        )
        assert result.returncode != 0, "ran over a HOME that already holds logs"
        assert "scratch HOME" in result.stderr
        assert [p.name for p in logs.iterdir()] == [
            "existing.md"
        ], "wrote into the user's logs"
        assert not any(Path(workdir).iterdir()), "wrote fixtures before refusing"


CASE_ROW = re.compile(r"^\| `([^`]+)` \|", re.MULTILINE)


def _case_dirs(suite: Path) -> set[str]:
    return {case.name for case in CASES if case.parent == suite}


def _case_table_rows(readme: Path) -> set[str]:
    # Case tables sit under headings that start with "## Cases"; other tables in the same
    # README name graders or prompts, not cases.
    sections = re.split(r"^## ", readme.read_text(encoding="utf-8"), flags=re.MULTILINE)
    return {
        name
        for section in sections
        if re.match(r"Cases\b", section)
        for name in CASE_ROW.findall(section)
    }


CLASSIFICATION_ROW = re.compile(
    r"^\| `([^`]+)` \| (keep|first run decides) \| \S", re.MULTILINE
)


@pytest.mark.parametrize(
    "suite", [EVALS, EVALS / "define"], ids=["figure-out", "define"]
)
def test_every_case_is_classified_with_a_reason(suite: Path) -> None:
    # A run is expensive, so each case says why it stays — measured uplift, a declared guard,
    # or a first run still owed — and a case nobody can justify is the one to retire.
    sections = re.split(
        r"^## ", (suite / "README.md").read_text(encoding="utf-8"), flags=re.MULTILINE
    )
    (section,) = [s for s in sections if s.startswith("Classification\n")]
    rows = set(CLASSIFICATION_ROW.findall(section))
    ids = {case_id for case_id, _ in rows}
    dirs = {name.split("-", 1)[0] for name in _case_dirs(suite)}
    assert not dirs - ids, f"cases with no classification row: {sorted(dirs - ids)}"
    assert not ids - dirs, f"classification rows with no case: {sorted(ids - dirs)}"


# Holds the decision in docs/adr/20261013-runs-build-and-maintain-a-project-verification-surface.md.
# Holds in part docs/adr/20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills.md.
# Holds in part docs/adr/20261202-situational-tone-voice-boundaries-and-opt-in-redesign-transitions.md.
# Holds in part docs/adr/20261202-visual-hierarchy-de-emphasis-destructive-restraint-and-ui-craft-defaults.md.
@pytest.mark.parametrize(
    "suite", [EVALS, EVALS / "define"], ids=["figure-out", "define"]
)
def test_suite_readme_lists_exactly_its_cases(suite: Path) -> None:
    # The README is the suite's index and carries each case's status; a case missing from it
    # has no status, and a row for a removed case points at nothing.
    dirs, rows = _case_dirs(suite), _case_table_rows(suite / "README.md")
    assert not dirs - rows, f"cases with no README row: {sorted(dirs - rows)}"
    assert not rows - dirs, f"README rows with no case: {sorted(rows - dirs)}"


def test_every_figure_out_case_row_names_its_split() -> None:
    # The case table is where the held-out split lives; a row naming neither split counts toward
    # neither side of it.
    sections = re.split(
        r"^## ", (EVALS / "README.md").read_text(encoding="utf-8"), flags=re.MULTILINE
    )
    rows = [
        line
        for section in sections
        if re.match(r"Cases\b", section)
        for line in section.splitlines()
        if line.startswith("| `")
    ]
    unsplit = [
        row.split("`")[1]
        for row in rows
        if not re.search(r"\| (tuning|held out) \|$", row)
    ]
    assert rows and not unsplit, f"case rows with no split: {unsplit}"


# The owner's 2026-10-15 call: every case runs once per arm under a sonnet judge, and the
# suites' READMEs say how to read a result at that depth. A case left at another count, or a
# documented command naming another judge, would make one baseline mix depths or judges.
RUNS_PER_ARM = 1
JUDGE = "sonnet"
JUDGE_DOCS = [
    EVALS / "README.md",
    EVALS / "define/README.md",
    ROOT / "verification/recipes/figure-out-evals.md",
    ROOT / "verification/recipes/define-evals.md",
    ROOT / "scripts/evals/run_eval.sh",
]


def test_every_case_runs_the_agreed_depth() -> None:
    off = {
        _case_id(p.parent): data.get("runs")
        for p in sorted(EVALS.rglob("prompt.md"))
        for data, _ in [_frontmatter(p)]
        if data.get("runs") != RUNS_PER_ARM
    }
    assert not off, f"cases not at runs: {RUNS_PER_ARM}: {off}"


def test_every_documented_run_uses_the_agreed_judge() -> None:
    found = {
        f"{doc.relative_to(ROOT)}: {model}"
        for doc in JUDGE_DOCS
        for model in re.findall(r"--judge-model (\S+)", doc.read_text(encoding="utf-8"))
        if model != JUDGE and not model.startswith("<")
    }
    assert not found, f"commands naming another judge: {sorted(found)}"


def test_every_documented_run_carries_a_cost_ceiling() -> None:
    # A documented command copied without `--max-cost-usd` runs a whole suite with no stop.
    bare = [
        f"{doc.relative_to(ROOT)}: {command.strip()[:80]}"
        for doc in JUDGE_DOCS
        for command in re.sub(
            r"\\\n#?\s*", " ", doc.read_text(encoding="utf-8")
        ).splitlines()
        if "--judge-model" in command
        and "--max-cost-usd" not in command
        and (doc.suffix != ".sh" or command.lstrip().startswith("#"))
    ]
    assert not bare, f"documented eval runs with no cost ceiling: {bare}"
