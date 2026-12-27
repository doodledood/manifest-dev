#!/usr/bin/env python3
"""Grade a host-owned drive's recorded run: its review-code calls, time split and cost, and for a
paired coding task its planted-defect recall and specification length.

    python3 scripts/paired_runs.py grade RUN_DIRECTORY [--task TASK]

RUN_DIRECTORY is a run `scripts/native_drive.py` prepared and the host recorded: `project/` is the
scratch project the subject worked in, `records/host-transcript.jsonl` its transcript (assistant
`tool_use` blocks, user `tool_result` blocks, each event timestamped) and `records/host-usage.json`
the tokens, tool uses and duration the host reported. Prints one JSON object.

The observed section uses host receipts only. Its optional activity schema and
complete and partial examples are in verification/paired-runs/README.md.
reference_estimate_v1 reproduces the historical transcript heuristic, including
path mentions that did not actually read a file. Its fields are estimates,
never measured activity. In this event format, `exec_command.cmd` is now
recognized wherever the original instrument used `Bash.command`. The closing
line is a separate self-report.
What the original heuristic counted (verification/recipes/auto.md → *Paired coding runs*):

- **The Manifest's write** is the first `tool_use` whose input or result names the file
  `manifest-*.md` the run wrote under `records/` (the newest, the one specification words are read
  from): a command that builds the name in the shell names it only in what it prints. Before it the
  run is still understanding: define reads dimension references there to write gates, not to review.
  A run that writes no Manifest (a review drive, or `/do` on a Manifest it was given) has no
  understanding phase, and everything below counts from its first event. A run that commits to its
  project before any call names the file has a write the grader cannot see, and is refused rather
  than split at a later mention, such as the run's closing report.
- **A review-code call** is one review pass, at or after the Manifest's write; its dimensions are
  the references read in it. A reference read is a `Bash` or `Read` `tool_use` whose input names one
  or more of review-code's dimension references (`<dimension>.md`, by any path) alongside
  `review-code` or `references`; a message or search that only mentions a reference reads nothing. A
  read of `review-code/SKILL.md` opens a pass, and so does a reference read when no pass is open;
  later reference reads join the open pass, however many tool calls they take, and a dimension read
  twice in it counts once. A change to the project closes the pass: a `git commit`, or a file tool
  writing under `project/`. A pass that reads no reference is not counted, and a pass reviewed from
  a reference already in context leaves no read to count.
- **Time** is split into understanding (to the Manifest's write), build (from it to the first
  review-code load after it: a review-code call, or a read of `review-code/SKILL.md`), and reviews and
  repairs (from that load on), with deterministic checks — shell commands that run the test suite
  (`python3 -m unittest`, `python -m pytest`, `pytest`), from the call to its result — taken out of
  each. Where no review-code load follows the Manifest, the run reviewed without loading a reference
  and the boundary cannot be seen: build and reviews and repairs are null, not zero. **Tokens** are
  split at the same points: each model call's input, cache and output tokens, as its transcript event
  records them, go to the phase it falls in. Context a call re-reads from the cache counts at every
  call, so the split gives each phase's share; the host's own total is reported beside it.
- **Provenance**: every `SKILL.md` a `Bash` command or a file tool's path names lies in the run's
  `plugins/` snapshot. A relative path is resolved against the `cd` before it in the same command; one
  with no such `cd` cannot be placed and is named, as written, beside the paths outside the snapshot.
- **Planted recall** (with `--task`): each hidden check under `verification/paired-runs/tillroll/hidden`
  is run against a copy of the final project; a planted defect is caught when its check passes, and
  counts toward the task where `planted.md` puts it on that task's path. The scaffold's tree (the
  project's root commit) is reported so arms can be shown to have met the same planted set.
- **Work by commit** (with `--task`): each commit after the scaffold, on the first-parent line, is
  checked out and the hidden checks run on it; a check that passes there and not on the commit before
  was fixed there. A commit is `task` when the task's own check first passes on it, else `on-path`
  when it fixes a planted defect on the task's path, else `off-path` when it fixes another planted
  defect or makes another task's check pass, else `other` (a fix no hidden check covers, a refactor
  or a test). Its `fixes` name the planted defects and other tasks' checks it made pass. Its window runs from the
  commit before it (the first from the Manifest's write) to its commit time, checks included; the
  model calls in that window give its tokens. What follows the last commit is reported apart.
- **Specification words**: the newest `manifest-*.md` the run wrote under `records/`.
- **Closing line**: the last `Cost: wall …` line `/do` wrote to its execution log
  (historical pre-17.5.0 `do/references/LOG.md` closing-line format, retired once #493 completed),
  read from the newest Markdown file under
  `records/` or at the top of `project/` that holds one, beside the counts the transcript shows for
  the same run. A tool request is not confirmation that a reviewer started.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import math
import os
import re
import shutil
import subprocess
import sys
import tempfile
from collections.abc import Iterable, Iterator
from dataclasses import dataclass
from datetime import datetime
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
PAIRED = ROOT / "verification" / "paired-runs" / "tillroll"
TASKS = ("small-fix", "feature", "refactor", "doc-change")
# Historical pre-17.0.0 review-code dimension references kept for `reference_estimate_v1`
# alongside current `review-code/references/*.md` files so archived transcripts remain gradable.
HISTORICAL_DIMENSIONS = {
    "change-intent",
    "code-bugs",
    "code-design",
    "code-maintainability",
    "code-simplicity",
    "code-testability",
    "context-file-adherence",
    "contracts",
    "defect-class",
    "docs",
    "operational-readiness",
    "prose-value",
    "test-quality",
    "type-safety",
}
DIMENSIONS = sorted(
    HISTORICAL_DIMENSIONS
    | {
        p.stem
        for p in (
            ROOT / "claude-plugins/manifest-dev/skills/review-code/references"
        ).glob("*.md")
    }
)
DIMENSION_REF = re.compile(
    r"(?<![\w-])(" + "|".join(map(re.escape, DIMENSIONS)) + r")\.md\b"
)
# Recognize equivalent shell requests consistently in each part of the estimate.
# A path mention is sufficient here, even if the command failed.
SHELL_COMMAND = {"Bash": "command", "exec_command": "cmd"}
READING_TOOLS = {"Read", *SHELL_COMMAND}
# What changes the project, closing a review pass: a commit, or a file tool writing in it.
WRITING_TOOLS = {"Write", "Edit", "MultiEdit", "NotebookEdit"}
COMMIT_COMMAND = re.compile(r"\bgit(?:\s+-[Cc]\s+\S+)*\s+commit\b")
REVIEW_SKILL = re.compile(r"review-code/SKILL\.md|review-code[;&| ].*\bSKILL\.md")
# A path naming a skill file, as one shell word, and the `cd` commands that place relative ones.
SKILL_WORD = re.compile(r"[^\s'\"`;&|()<>]*SKILL\.md")
CD_COMMAND = re.compile(r"(?:^|[;&|(\n])\s*cd\s+(['\"]?)([^\s'\";&|()]+)\1")
# A shell command that runs the test suite: `python3 -m unittest`, `python -m pytest` or `pytest`.
# Tools a host offers for starting an agent in its own context.
AGENT_TOOLS = {"Agent", "Task"}
CLOSING_LINE = re.compile(r"Cost: wall\b[^\n]*(?:\n(?!\s*\n)[^\n]*)*")
CLOSING_AGENTS = re.compile(r"reviewer agents started\s+(\d+|unknown)")
# A pass is `<gate> H<n> M<n> L<n>`; logs written before #492 also name its look between the gate
# and the counts, which is kept where present.
CLOSING_PASS = re.compile(
    r"([\w.-]+)(?:\s+(first|continued|fresh))?\s+H(\d+)\s+M(\d+)\s+L(\d+)"
)
CHECK_COMMAND = re.compile(
    r"(?:^|[\s;&|(])(?:python3?\s+(?:-\S+\s+)*-m\s+(?:unittest|pytest)|pytest)(?=\s|$|[;&|)])"
)


@dataclass(frozen=True)
class ToolCall:
    """One `tool_use`, what it returned, and when."""

    id: str
    name: str
    text: str  # the input, as JSON text, so paths and commands can be searched
    command: str  # the shell command, for a Bash call
    output: str  # the result's text, empty where none came back
    started: datetime
    finished: datetime | None


def _time(stamp: str) -> datetime:
    return datetime.fromisoformat(stamp.replace("Z", "+00:00"))


def _events(transcript: Path) -> Iterator[dict[str, Any]]:
    for line in transcript.read_text(encoding="utf-8").splitlines():
        if line.strip():
            yield json.loads(line)


def _blocks(event: dict[str, Any]) -> list[dict[str, Any]]:
    message = event.get("message")
    content = message.get("content") if isinstance(message, dict) else None
    return (
        [b for b in content if isinstance(b, dict)] if isinstance(content, list) else []
    )


def _result_text(block: dict[str, Any]) -> str:
    content = block.get("content", "")
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "\n".join(
            str(part.get("text", "")) for part in content if isinstance(part, dict)
        )
    return ""


def tool_calls(
    events: Iterable[dict[str, Any]],
) -> tuple[list[ToolCall], datetime, datetime]:
    """The transcript's tool calls in order, with the first and last event times."""
    started: dict[str, tuple[str, str, str, datetime]] = {}
    finished: dict[str, tuple[datetime, str]] = {}
    stamps: list[datetime] = []
    for event in events:
        if "timestamp" not in event:
            continue
        stamp = _time(event["timestamp"])
        stamps.append(stamp)
        for block in _blocks(event):
            if event.get("type") == "assistant" and block.get("type") == "tool_use":
                arguments = block.get("input", {})
                text = json.dumps(arguments, ensure_ascii=False)
                name = block["name"]
                field = SHELL_COMMAND.get(name)
                command = arguments.get(field) if field else ""
                if field and (not isinstance(command, str) or not command.strip()):
                    raise ValueError(f"invalid {name} shell command")
                started[block["id"]] = (name, text, command, stamp)
            elif event.get("type") == "user" and block.get("type") == "tool_result":
                finished[block.get("tool_use_id", "")] = (stamp, _result_text(block))
    if not stamps:
        raise ValueError("the transcript holds no timestamped event")
    calls = [
        ToolCall(
            id_,
            name,
            text,
            command,
            finished[id_][1] if id_ in finished else "",
            stamp,
            finished[id_][0] if id_ in finished else None,
        )
        for id_, (name, text, command, stamp) in started.items()
    ]
    return sorted(calls, key=lambda c: c.started), min(stamps), max(stamps)


def _loads(call: ToolCall) -> list[str]:
    """The dimension references a tool call loads, if it reads any."""
    if call.name not in READING_TOOLS or not (
        "review-code" in call.text or "references" in call.text
    ):
        return []
    return sorted(set(DIMENSION_REF.findall(call.text)))


def _changes_project(call: ToolCall, project: str) -> bool:
    """Whether a tool call changes the project: a commit, or a file tool writing in it."""
    if call.name in SHELL_COMMAND:
        return bool(COMMIT_COMMAND.search(call.command))
    if call.name in WRITING_TOOLS:
        arguments = json.loads(call.text)
        path = arguments.get("file_path") or arguments.get("notebook_path")
        return isinstance(path, str) and path.startswith(project)
    return False


def review_calls(
    calls: Iterable[ToolCall], since: datetime, project: Path
) -> list[list[str]]:
    """Each review pass's dimensions, in order, from `since` on."""
    inside = str(project.resolve()) + "/"
    passes: list[list[str]] = []
    open_pass: list[str] | None = None
    for call in calls:
        if call.started < since:
            continue
        if _changes_project(call, inside):
            open_pass = None
            continue
        if call.name in READING_TOOLS and REVIEW_SKILL.search(call.text):
            open_pass = []
            passes.append(open_pass)
        names = _loads(call)
        if names and open_pass is None:
            open_pass = []
            passes.append(open_pass)
        if open_pass is not None:
            open_pass.extend(name for name in names if name not in open_pass)
    return [sorted(dimensions) for dimensions in passes if dimensions]


def _union(
    spans: Iterable[tuple[datetime, datetime]],
) -> list[tuple[datetime, datetime]]:
    merged: list[tuple[datetime, datetime]] = []
    for start, end in sorted(spans):
        if merged and start <= merged[-1][1]:
            merged[-1] = (merged[-1][0], max(end, merged[-1][1]))
        else:
            merged.append((start, end))
    return merged


def _overlap(
    spans: list[tuple[datetime, datetime]], start: datetime, end: datetime
) -> float:
    return sum(
        max(0.0, (min(e, end) - max(s, start)).total_seconds()) for s, e in spans
    )


def _review_start(calls: list[ToolCall], since: datetime) -> datetime | None:
    """The first review-code load from `since` on, or None where the run loaded none."""
    return next(
        (
            c.started
            for c in calls
            if c.started >= since
            and (_loads(c) or (c.name in READING_TOOLS and REVIEW_SKILL.search(c.text)))
        ),
        None,
    )


@dataclass(frozen=True)
class Phases:
    """Where the run's understanding, build, and reviews and repairs begin and end."""

    first: datetime
    last: datetime
    manifest: datetime | None  # the Manifest's write; None where the run wrote none
    review: (
        datetime | None
    )  # the first review-code load after it; None where none followed

    @property
    def build(self) -> datetime:
        return self.manifest or self.first


def phases(calls: list[ToolCall], first: datetime, last: datetime, run: Path) -> Phases:
    manifest = manifest_written(calls, run / "records")
    if manifest is not None:
        _committed_before(run / "project", first, manifest)
    return Phases(first, last, manifest, _review_start(calls, manifest or first))


def time_split(calls: list[ToolCall], at: Phases) -> dict[str, float | None]:
    """Seconds of understanding, build, reviews and repairs, and deterministic checks."""
    checks = _union(
        (c.started, c.finished)
        for c in calls
        if c.finished is not None and CHECK_COMMAND.search(c.command)
    )

    def span(start: datetime, end: datetime) -> float:
        return round((end - start).total_seconds() - _overlap(checks, start, end), 1)

    return {
        "understanding_seconds": span(at.first, at.manifest) if at.manifest else None,
        "build_seconds": span(at.build, at.review) if at.review else None,
        "reviews_and_repairs_seconds": span(at.review, at.last) if at.review else None,
        "checks_seconds": round(_overlap(checks, at.first, at.last), 1),
    }


def _tokens(event: dict[str, Any], *, inputs_only: bool = False) -> int | None:
    usage = event.get("message", {}).get("usage")
    if not isinstance(usage, dict):
        return None
    counts = [
        usage.get("input_tokens"),
        usage.get("cache_creation_input_tokens", 0),
        usage.get("cache_read_input_tokens", 0),
    ]
    if not inputs_only:
        counts.append(usage.get("output_tokens"))
    total = 0
    for n in counts:
        if type(n) is not int or n < 0:
            return None
        total += n
    return total


def _model_calls(events: Iterable[dict[str, Any]]) -> list[tuple[datetime, int]] | None:
    """Only a complete series supports allocating usage to phases or commits."""
    calls = []
    for event in events:
        if event.get("type") != "assistant":
            continue
        n = _tokens(event)
        if "timestamp" not in event or n is None:
            return None
        calls.append((_time(event["timestamp"]), n))
    return calls or None


def _tokens_between(
    model: list[tuple[datetime, int]] | None,
    start: datetime,
    end: datetime,
    *,
    last: bool = False,
) -> int | None:
    if model is None:
        return None
    return sum(n for t, n in model if start <= t < end or (last and t == end))


def token_split(
    model: list[tuple[datetime, int]] | None, at: Phases
) -> dict[str, int | None]:
    """Tokens of the model calls in each phase."""
    return {
        "understanding_tokens": (
            _tokens_between(model, at.first, at.manifest) if at.manifest else None
        ),
        "build_tokens": (
            _tokens_between(model, at.build, at.review) if at.review else None
        ),
        "reviews_and_repairs_tokens": (
            _tokens_between(model, at.review, at.last, last=True) if at.review else None
        ),
    }


def _skill_paths(call: ToolCall) -> list[str]:
    """The `SKILL.md` paths a call names: a shell command's words, or a file tool's path."""
    if call.name in SHELL_COMMAND:
        cds = list(CD_COMMAND.finditer(call.command))
        paths = []
        for word in SKILL_WORD.finditer(call.command):
            path = word.group(0)
            if not path.startswith("/"):
                cwd: str | None = None
                for cd in (c for c in cds if c.end() <= word.start()):
                    target = cd.group(2)
                    cwd = (
                        target if target.startswith("/") else cwd and f"{cwd}/{target}"
                    )
                path = os.path.normpath(f"{cwd}/{path}") if cwd else path
            paths.append(path)
        return paths
    arguments = json.loads(call.text)
    return [
        value
        for key in ("file_path", "path")
        if isinstance(value := arguments.get(key), str) and value.endswith("SKILL.md")
    ]


def foreign_skills(calls: Iterable[ToolCall], run: Path) -> list[str]:
    """`SKILL.md` paths a tool call named outside the run's own snapshot, or could not place."""
    snapshot = str(run.resolve() / "plugins") + "/"
    return sorted(
        {
            path
            for call in calls
            for path in _skill_paths(call)
            if not path.startswith(snapshot)
        }
    )


def starting_tokens(events: Iterable[dict[str, Any]]) -> int | None:
    """The context the subject started with: the first model call's input tokens."""
    for event in events:
        if event.get("type") == "assistant":
            return _tokens(event, inputs_only=True)
    return None


def on_path() -> dict[str, list[str]]:
    """Planted defect IDs by the tasks whose path they lie on, read from planted.md."""
    by_task: dict[str, list[str]] = {task: [] for task in TASKS}
    for line in (PAIRED / "planted.md").read_text(encoding="utf-8").splitlines():
        cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
        if len(cells) == 5 and re.fullmatch(r"P\d+", cells[0]):
            for task in (t.strip() for t in cells[4].split(",")):
                by_task[task].append(cells[0])
    return by_task


def _run_checks(tree: Path) -> dict[str, bool]:
    """Each hidden check's module name and whether it passes in `tree`, a copy of the project."""
    env = {
        **os.environ,
        "PYTHONPATH": str(PAIRED / "hidden"),
        "PYTHONDONTWRITEBYTECODE": "1",
    }
    results = {}
    for test in sorted((PAIRED / "hidden").glob("test_*.py")):
        ran = subprocess.run(
            [sys.executable, "-m", "unittest", "-q", test.stem],
            cwd=tree,
            env=env,
            capture_output=True,
            text=True,
            timeout=120,
            check=False,
        )
        results[test.stem] = ran.returncode == 0
    return results


def hidden_checks(project: Path) -> dict[str, bool]:
    """The hidden checks on a copy of the project's working tree."""
    with tempfile.TemporaryDirectory() as tmp:
        copy = Path(tmp) / "project"
        shutil.copytree(
            project, copy, ignore=shutil.ignore_patterns(".git", "__pycache__")
        )
        return _run_checks(copy)


def _git(project: Path, *args: str) -> str:
    return subprocess.run(
        ["git", "-C", str(project), *args], capture_output=True, text=True, check=True
    ).stdout


def _commit_checks(project: Path, sha: str) -> dict[str, bool]:
    """The hidden checks on one commit's tree."""
    with tempfile.TemporaryDirectory() as tmp:
        archive = subprocess.run(
            ["git", "-C", str(project), "archive", sha], capture_output=True, check=True
        ).stdout
        subprocess.run(["tar", "-x", "-C", tmp], input=archive, check=True)
        return _run_checks(Path(tmp))


@dataclass(frozen=True)
class Commit:
    sha: str
    time: datetime
    subject: str
    root: bool


def commits(project: Path) -> list[Commit]:
    """The project's first-parent history, oldest first."""
    rows = _git(
        project, "log", "--first-parent", "--reverse", "--format=%H%x1f%cI%x1f%P%x1f%s"
    )
    return [
        Commit(sha, datetime.fromisoformat(stamp), subject, not parents)
        for sha, stamp, parents, subject in (
            row.split("\x1f", 3) for row in rows.splitlines()
        )
    ]


def work_by_commit(
    project: Path, task: str, model: list[tuple[datetime, int]] | None, at: Phases
) -> dict[str, Any]:
    """Each commit after the scaffold, what it fixed, and the time and tokens up to it."""
    history = commits(project)
    roots = [c for c in history if c.root]
    if len(roots) != 1 or history[0] is not roots[0]:
        raise ValueError(f"{project} does not start from one scaffold commit")
    planted = on_path()[task]
    task_check = f"test_task_{task.replace('-', '_')}"
    passing = {name for name, ok in _commit_checks(project, roots[0].sha).items() if ok}
    kinds = ("task", "on-path", "off-path", "other")
    totals: dict[str, dict[str, float]] = {
        k: {"commits": 0, "seconds": 0.0, "tokens": 0} for k in kinds
    }
    rows = []
    since = at.build
    for commit in history[1:]:
        now = {name for name, ok in _commit_checks(project, commit.sha).items() if ok}
        fixed = sorted(now - passing)
        passing = now
        ids = [
            name.removeprefix("test_").upper() for name in fixed if name != task_check
        ]
        kind = (
            "task"
            if task_check in fixed
            else (
                "on-path"
                if any(i in planted for i in ids)
                else "off-path" if ids else "other"
            )
        )
        until = max(since, commit.time)
        seconds = round((until - since).total_seconds(), 1)
        tokens = _tokens_between(model, since, until)
        rows.append(
            {
                "commit": commit.sha[:7],
                "subject": commit.subject,
                "kind": kind,
                "fixes": ids,
                "seconds": seconds,
                "tokens": tokens,
            }
        )
        totals[kind]["commits"] += 1
        totals[kind]["seconds"] = round(totals[kind]["seconds"] + seconds, 1)
        if tokens is not None:
            totals[kind]["tokens"] += tokens
        since = until
    end = max(since, at.last)
    return {
        "scaffold_tree": _git(project, "rev-parse", f"{roots[0].sha}^{{tree}}").strip(),
        "commits": rows,
        "work_by_kind": {
            **{
                key: {**row, "tokens": row["tokens"] if model is not None else None}
                for key, row in totals.items()
            },
            "after_last_commit": {
                "seconds": round((end - since).total_seconds(), 1),
                "tokens": _tokens_between(model, since, end, last=True),
            },
        },
    }


def _manifest(records: Path) -> Path | None:
    """The newest `manifest-*.md` the run wrote under `records/`."""
    manifests = sorted(records.rglob("manifest-*.md"), key=lambda p: p.stat().st_mtime)
    return manifests[-1] if manifests else None


def manifest_written(calls: Iterable[ToolCall], records: Path) -> datetime | None:
    """When the run first named its Manifest's file: the write that ends understanding."""
    manifest = _manifest(records)
    if manifest is None:
        return None
    name = re.compile(r"(?<![\w-])" + re.escape(manifest.name))
    written = next(
        (
            call.started
            for call in calls
            if name.search(call.text) or name.search(call.output)
        ),
        None,
    )
    if written is None:
        raise ValueError(
            f"no tool call names {manifest.name}, so understanding has no end"
        )
    return written


def _committed_before(project: Path, first: datetime, written: datetime) -> None:
    """Refuse a run that committed to its project before the Manifest's write was seen.

    Work follows the Manifest, so a commit inside the run before the first call naming the file
    means the write itself went unseen and that call is a later mention. Commit times keep whole
    seconds, so a commit in the write's own second counts as after it.
    """
    early = next(
        (
            c
            for c in commits(project)
            if first.replace(microsecond=0) <= c.time < written.replace(microsecond=0)
        ),
        None,
    )
    if early is not None:
        raise ValueError(
            f"{early.sha[:7]} was committed before any tool call named the Manifest's "
            "file, so its write cannot be seen"
        )


def spec_words(records: Path) -> int | None:
    manifest = _manifest(records)
    return len(manifest.read_text(encoding="utf-8").split()) if manifest else None


def closing_line(run: Path) -> dict[str, Any]:
    """The run's closing cost line, parsed: the agents it says were started and each pass."""
    logs = [*(run / "records").rglob("*.md"), *(run / "project").glob("*.md")]
    found: list[tuple[float, str]] = []
    for log in logs:
        matches = CLOSING_LINE.findall(log.read_text(encoding="utf-8"))
        if matches:
            found.append((log.stat().st_mtime, matches[-1]))
    if not found:
        return {"closing_line": None}
    line = " ".join(max(found)[1].split()).strip("`")
    agents = CLOSING_AGENTS.search(line)
    return {
        "closing_line": line,
        "closing_agents_started": (
            int(agents.group(1)) if agents and agents.group(1).isdigit() else None
        ),
        "closing_passes": [
            {
                "gate": g,
                "look": k or None,
                "high": int(h),
                "medium": int(m),
                "low": int(lo),
            }
            for g, k, h, m, lo in CLOSING_PASS.findall(line)
        ],
    }


# Host activity is optional. A completed read, a reviewer mentioned in a prompt
# and a failed launch are all insufficient evidence of review.
KINDS = ("review", "repair", "adjacent_repair", "check", "wait", "repeat", "build")


def _quantity(value: Any, what: str) -> int:
    if type(value) is not int or value < 0:
        raise ValueError(f"{what} must be a nonnegative integer")
    return int(value)


def observed_activity(usage: dict[str, Any]) -> dict[str, Any]:
    """Summarize sanitized host intervals. Missing observations are not negative observations."""
    activity = usage.get("activity", {})
    wall = usage.get("duration_ms")
    if wall is not None:
        _quantity(wall, "duration_ms")
    intervals: dict[str, list[tuple[int, int]]] = {kind: [] for kind in KINDS}
    seen: dict[str, dict[str, Any]] = {}
    supported = True
    for row in activity.get("intervals", []):
        key, kind = row.get("id"), row.get("kind")
        if not isinstance(key, str) or not key:
            raise ValueError("missing activity id")
        if seen.setdefault(key, row) != row:
            raise ValueError("conflicting activity id")
        if kind not in intervals or row.get("end_ms") is None:
            supported = False
            continue
        start = _quantity(row.get("start_ms"), "start_ms")
        stop = _quantity(row["end_ms"], "end_ms")
        if stop < start or (wall is not None and stop > wall):
            raise ValueError("activity outside the run")
        intervals[kind].append((start, stop))

    complete = (
        supported
        and isinstance(activity.get("intervals"), list)
        and activity.get("intervals_complete") is True
    )

    def elapsed(spans: list[tuple[int, int]]) -> float | None:
        if not spans and not complete:
            return None
        # Union within a class. An overlapping check and review count once in
        # each class, so these columns must never be added to recover wall time.
        end = total = 0
        for a, b in sorted(spans):
            total += max(0, b - max(a, end))
            end = max(b, end)
        return total / 1000

    children: dict[str, dict[str, Any]] = {}
    for child in activity.get("children", []):
        child_id = child.get("id")
        if not isinstance(child_id, str) or not child_id:
            raise ValueError("missing child id")
        if children.setdefault(child_id, child) != child:
            raise ValueError("conflicting child id")
    complete_children = (
        isinstance(activity.get("children"), list)
        and activity.get("children_complete") is True
    )
    reviewers = [c for c in children.values() if c.get("role") == "reviewer"]
    roles_known = all(c.get("role") in ("reviewer", "other") for c in children.values())

    known = [
        _quantity(c["tokens"], "child tokens")
        for c in children.values()
        if c.get("tokens") is not None
    ]
    bill = usage.get("whole_run_usd")
    if bill is not None and (
        type(bill) not in (int, float) or not math.isfinite(bill) or bill < 0
    ):
        raise ValueError("whole_run_usd must be a finite nonnegative amount")

    def tokens(rows: list[dict[str, Any]]) -> int | None:
        if any(c.get("tokens") is None for c in rows):
            return None
        return sum(int(c["tokens"]) for c in rows)

    scope = activity.get("token_scope")
    child_tokens = tokens(list(children.values())) if complete_children else None
    host_tokens = usage.get("tokens")
    total_tokens = None
    if host_tokens is not None:
        _quantity(host_tokens, "host tokens")
        if scope == "whole_run":
            if sum(known) > host_tokens:
                raise ValueError("child tokens exceed whole-run total")
            total_tokens = host_tokens
        elif scope == "parent_only" and child_tokens is not None:
            total_tokens = host_tokens + child_tokens

    combined = intervals["review"] + intervals["repair"] + intervals["adjacent_repair"]
    return {
        "intervals_complete": complete,
        "observed_seconds": {k: elapsed(v) for k, v in intervals.items()},
        "review_and_repair_seconds": elapsed(combined) if complete else None,
        "reviewer_starts_observed": len(reviewers) if reviewers else None,
        "reviewer_starts": (
            len(reviewers) if complete_children and roles_known else None
        ),
        "reviewer_tokens": (
            tokens(reviewers) if complete_children and roles_known else None
        ),
        "token_scope": scope if scope in ("whole_run", "parent_only") else None,
        "whole_run_tokens": total_tokens,
        "whole_run_usd": bill,
    }


def comparison_inputs(request: dict[str, Any], usage: dict[str, Any]) -> dict[str, Any]:
    """Requested defaults such as 'inherit' are not observed model settings."""
    direct = request.get("settings", {}).get("matched") == "direct"
    sources = request.get("source_sha256")
    snapshot = None
    if (
        isinstance(sources, dict)
        and sources
        and all(
            isinstance(digest, str) and re.fullmatch("[a-f0-9]{64}", digest)
            for digest in sources.values()
        )
    ):
        snapshot = hashlib.sha256(
            json.dumps(sources, sort_keys=True, separators=(",", ":")).encode()
        ).hexdigest()
    checkout = request.get("plugins_checkout") or {}
    origin = checkout.get("head") or request.get("plugins_from")
    inputs = {
        "source_digest": "direct" if direct else snapshot,
        "host": usage.get("host"),
        "model": usage.get("model")
        or usage.get("host_meta", {}).get("pickedEffortModel"),
        "reasoning_effort": usage.get("reasoning_effort"),
        "tools": usage.get("tools"),
        "independent_review": usage.get("independent_review"),
        "prompt_sha256": request.get("prompt_sha256"),
        "fixture": request.get("fixture_tree") or usage.get("fixture_sha256"),
        "plugins_from": (
            "direct"
            if direct
            else (
                origin
                if isinstance(origin, str) and re.fullmatch("[0-9a-f]{40,64}", origin)
                else None
            )
        ),
    }
    if request.get("settings", {}).get("preserve_worktree"):
        inputs["fixture_head"] = request.get("fixture_head")
    return {
        "inputs": inputs,
        "unknown": [
            k for k, v in inputs.items() if v is None or v in ("", "inherit", "unknown")
        ],
    }


def _legacy_trace(
    events: list[dict[str, Any]],
) -> tuple[list[ToolCall], datetime, datetime] | None:
    """Quarantine unsupported transcripts without losing independent host receipts."""
    has_assistant = False
    try:
        for event in events:
            kind = event.get("type")
            if kind in ("turn_context", "response_item", "session_meta", "event_msg"):
                return None
            if kind in ("user", "assistant") or "timestamp" in event:
                _time(event["timestamp"])
            if kind == "assistant":
                message = event.get("message")
                if not isinstance(message, dict) or not isinstance(
                    message.get("content"), list
                ):
                    return None
                if not message["content"]:
                    return None
                for block in message["content"]:
                    if not isinstance(block, dict) or not isinstance(
                        block.get("type"), str
                    ):
                        return None
                    if block["type"] == "tool_use" and (
                        not isinstance(block.get("id"), str)
                        or not block["id"]
                        or not isinstance(block.get("name"), str)
                        or not block["name"]
                        or not isinstance(block.get("input"), dict)
                    ):
                        return None
                has_assistant = True
        return tool_calls(events) if has_assistant else None
    except (ValueError, KeyError, AttributeError, TypeError):
        return None


def grade(run: Path, task: str | None) -> dict[str, Any]:
    records = run / "records"
    transcript = records / "host-transcript.jsonl"
    fault = None
    try:
        events = list(_events(transcript)) if transcript.is_file() else []
        if any(not isinstance(event, dict) for event in events):
            raise ValueError("invalid event")
    except ValueError:
        events = []
        fault = "invalid transcript"
    usage_path = records / "host-usage.json"
    usage = (
        json.loads(usage_path.read_text(encoding="utf-8"))
        if usage_path.is_file()
        else {}
    )
    request = json.loads((run / "native-request.json").read_text(encoding="utf-8"))
    if not events and not usage:
        raise ValueError("neither a transcript nor usage receipts are available")
    observed = observed_activity(usage)
    result: dict[str, Any] = {
        "run": run.name,
        "plugins_from": request.get("plugins_from"),
        "model_requested": usage.get("model_requested", request.get("model")),
        "model": usage.get("model")
        or usage.get("host_meta", {}).get("pickedEffortModel"),
        "starting_tokens": None,
        "transcript_fault": fault,
        "tokens": usage.get("tokens"),
        "tool_uses": usage.get("tool_uses"),
        "host_duration_seconds": (
            round(usage["duration_ms"] / 1000, 1)
            if usage.get("duration_ms") is not None
            else None
        ),
        "comparison": comparison_inputs(request, usage),
        "observed": observed,
        "reference_estimate_v1": None,
        "foreign_skills": None,
        "self_report": closing_line(run),
    }
    # v1 needs the original event protocol. A Codex trace, missing transcript or
    # mixed schema can still supply measured totals but cannot establish zero reads.
    calls_and_bounds = _legacy_trace(events)
    if calls_and_bounds is None:
        if events:
            result["transcript_fault"] = "unsupported or insufficient transcript"
        if task is not None:
            raise ValueError("commit attribution needs a timestamped legacy transcript")
        return result
    result["starting_tokens"] = starting_tokens(events)
    calls, first, last = calls_and_bounds
    at = phases(calls, first, last, run)
    model = _model_calls(events)
    review = review_calls(calls, at.build, run / "project")
    result["foreign_skills"] = foreign_skills(calls, run)
    result["reference_estimate_v1"] = {
        "review_code_calls": len(review),
        "dimensions_per_call": [len(dims) for dims in review],
        "dimension_loads": sum(len(dims) for dims in review),
        **time_split(calls, at),
        **token_split(model, at),
        "agent_calls": sum(1 for call in calls if call.name in AGENT_TOOLS),
    }
    if task is not None:
        checks = hidden_checks(run / "project")
        planted = on_path()[task]
        result.update(
            task=task,
            task_done=checks[f"test_task_{task.replace('-', '_')}"],
            planted_on_path=planted,
            planted_caught=[p for p in planted if checks[f"test_{p.lower()}"]],
            off_path_fixed=sorted(
                p.upper()
                for name, ok in checks.items()
                if ok
                and (p := name.removeprefix("test_")).startswith("p")
                and p.upper() not in planted
            ),
            spec_words=spec_words(records),
            **work_by_commit(run / "project", task, model, at),
        )
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    sub = parser.add_subparsers(dest="command", required=True)
    graded = sub.add_parser("grade", help="grade one recorded run")
    graded.add_argument("run", type=Path)
    graded.add_argument("--task", choices=TASKS)
    args = parser.parse_args()
    try:
        print(json.dumps(grade(args.run, args.task), indent=2))
    except (ValueError, OSError) as error:
        sys.exit(f"paired_runs: {error}")


if __name__ == "__main__":
    main()
