#!/usr/bin/env python3
"""Grade a host-owned drive's recorded run: its review-code calls, time split and cost, and for a
paired coding task its planted-defect recall and specification length.

    python3 scripts/paired_runs.py grade RUN_DIRECTORY [--task TASK]

RUN_DIRECTORY is a run `scripts/native_drive.py` prepared and the host recorded: `project/` is the
scratch project the subject worked in, `records/host-transcript.jsonl` its transcript (assistant
`tool_use` blocks, user `tool_result` blocks, each event timestamped) and `records/host-usage.json`
the tokens, tool uses and duration the host reported. Prints one JSON object.

What is counted, the same for every arm (verification/recipes/auto.md → *Paired coding runs*):

- **A review-code call** is one `Bash` or `Read` `tool_use` whose input names one or more of
  review-code's dimension references (`<dimension>.md`, by any path) alongside `review-code` or
  `references`; its dimensions are the references it names. `PROJECT_PRINCIPLES.md` is not a
  dimension, and a message or search that only mentions a reference loads nothing.
- **Time** is split at the first review-code load (a dimension reference or `review-code/SKILL.md`):
  build before it, reviews and repairs after it, and deterministic checks — shell commands that run
  the test suite (`python3 -m unittest`, `python -m pytest`, `pytest`), from the call to its result —
  taken out of both. **Tokens** are split at
  the same point: each model call's input, cache and output tokens, as its transcript event records
  them, go to the phase it falls in. Context a call re-reads from the cache counts at every call, so
  the split gives each phase's share; the host's own total is reported beside it.
- **Provenance**: every `SKILL.md` a `tool_use` names lies in the run's `plugins/` snapshot.
- **Planted recall** (with `--task`): each hidden check under `verification/paired-runs/tillroll/hidden`
  is run against a copy of the final project; a planted defect is caught when its check passes, and
  counts toward the task where `planted.md` puts it on that task's path.
- **Specification words**: the newest `manifest-*.md` the run wrote under `records/`.
- **Closing line**: the last `Cost: wall …` line `/do` wrote to its execution log
  (`do/references/LOG.md` → *The closing line*), read from the newest Markdown file under
  `records/` or at the top of `project/` that holds one, beside the counts the transcript shows for
  the same run: the agents it started (`Agent` or `Task` tool calls) to check the line's count.
"""

from __future__ import annotations

import argparse
import json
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
# The dimension names are review-code's own and no other shipped reference uses one, so a load is
# recognised however the subject spelled the path (`cd skills/review-code; cat references/docs.md`).
DIMENSIONS = sorted(
    p.stem
    for p in (ROOT / "claude-plugins/manifest-dev/skills/review-code/references").glob("*.md")
    if p.stem != "PROJECT_PRINCIPLES"
)
DIMENSION_REF = re.compile(r"(?<![\w-])(" + "|".join(map(re.escape, DIMENSIONS)) + r")\.md\b")
# Tools that read a file; a message or a search that merely names a reference loads nothing.
READING_TOOLS = {"Bash", "Read"}
REVIEW_SKILL = re.compile(r"review-code/SKILL\.md|review-code[;&| ].*\bSKILL\.md")
SKILL_PATH = re.compile(r"(?:/[^\s'\"`]*)?/skills/[^/\s'\"`]+/SKILL\.md")
# A shell command that runs the test suite: `python3 -m unittest`, `python -m pytest` or `pytest`.
# Tools a host offers for starting an agent in its own context.
AGENT_TOOLS = {"Agent", "Task"}
CLOSING_LINE = re.compile(r"Cost: wall\b[^\n]*(?:\n(?!\s*\n)[^\n]*)*")
CLOSING_AGENTS = re.compile(r"reviewer agents started\s+(\d+|unknown)")
CLOSING_PASS = re.compile(
    r"([\w.-]+)\s+(first|continued|fresh)\s+H(\d+)\s+M(\d+)\s+L(\d+)"
)
CHECK_COMMAND = re.compile(
    r"(?:^|[\s;&|(])(?:python3?\s+(?:-\S+\s+)*-m\s+(?:unittest|pytest)|pytest)(?=\s|$|[;&|)])"
)


@dataclass(frozen=True)
class ToolCall:
    """One `tool_use` and when its result came back."""

    id: str
    name: str
    text: str  # the input, as JSON text, so paths and commands can be searched
    command: str  # the shell command, for a Bash call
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
    return [b for b in content if isinstance(b, dict)] if isinstance(content, list) else []


def tool_calls(events: Iterable[dict[str, Any]]) -> tuple[list[ToolCall], datetime, datetime]:
    """The transcript's tool calls in order, with the first and last event times."""
    started: dict[str, tuple[str, str, str, datetime]] = {}
    finished: dict[str, datetime] = {}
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
                command = str(arguments.get("command", "")) if block.get("name") == "Bash" else ""
                started[block["id"]] = (block.get("name", ""), text, command, stamp)
            elif event.get("type") == "user" and block.get("type") == "tool_result":
                finished[block.get("tool_use_id", "")] = stamp
    if not stamps:
        raise ValueError("the transcript holds no timestamped event")
    calls = [
        ToolCall(id_, name, text, command, stamp, finished.get(id_))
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


def review_calls(calls: Iterable[ToolCall]) -> list[list[str]]:
    """Each review-code call's dimensions, in order."""
    return [names for call in calls if (names := _loads(call))]


def _union(spans: Iterable[tuple[datetime, datetime]]) -> list[tuple[datetime, datetime]]:
    merged: list[tuple[datetime, datetime]] = []
    for start, end in sorted(spans):
        if merged and start <= merged[-1][1]:
            merged[-1] = (merged[-1][0], max(end, merged[-1][1]))
        else:
            merged.append((start, end))
    return merged


def _overlap(spans: list[tuple[datetime, datetime]], start: datetime, end: datetime) -> float:
    return sum(
        max(0.0, (min(e, end) - max(s, start)).total_seconds()) for s, e in spans
    )


def _review_start(calls: list[ToolCall], last: datetime) -> datetime:
    return next(
        (
            c.started
            for c in calls
            if _loads(c) or (c.name in READING_TOOLS and REVIEW_SKILL.search(c.text))
        ),
        last,
    )


def time_split(calls: list[ToolCall], first: datetime, last: datetime) -> dict[str, float]:
    """Seconds of build, reviews and repairs, and deterministic checks."""
    checks = _union(
        (c.started, c.finished)
        for c in calls
        if c.finished is not None and CHECK_COMMAND.search(c.command)
    )
    review_start = _review_start(calls, last)
    build = (review_start - first).total_seconds() - _overlap(checks, first, review_start)
    reviews = (last - review_start).total_seconds() - _overlap(checks, review_start, last)
    return {
        "build_seconds": round(build, 1),
        "reviews_and_repairs_seconds": round(reviews, 1),
        "checks_seconds": round(_overlap(checks, first, last), 1),
    }


def _tokens(event: dict[str, Any]) -> int:
    usage = event.get("message", {}).get("usage", {})
    return int(
        usage.get("input_tokens", 0)
        + usage.get("cache_creation_input_tokens", 0)
        + usage.get("cache_read_input_tokens", 0)
        + usage.get("output_tokens", 0)
    )


def token_split(
    events: Iterable[dict[str, Any]], calls: list[ToolCall], last: datetime
) -> dict[str, int]:
    """Tokens of the model calls before the first review-code load, and from it on."""
    review_start = _review_start(calls, last)
    build = reviews = 0
    for event in events:
        if event.get("type") == "assistant" and "timestamp" in event:
            if _time(event["timestamp"]) < review_start:
                build += _tokens(event)
            else:
                reviews += _tokens(event)
    return {"build_tokens": build, "reviews_and_repairs_tokens": reviews}


def foreign_skills(calls: Iterable[ToolCall], run: Path) -> list[str]:
    """`SKILL.md` paths a tool call named outside the run's own snapshot."""
    snapshot = str(run.resolve() / "plugins") + "/"
    seen = set()
    for call in calls:
        for path in SKILL_PATH.findall(call.text):
            if path.startswith("/") and not path.startswith(snapshot):
                seen.add(path)
    return sorted(seen)


def starting_tokens(events: Iterable[dict[str, Any]]) -> int | None:
    """The context the subject started with: the first model call's input tokens."""
    for event in events:
        if event.get("type") == "assistant":
            usage = event.get("message", {}).get("usage", {})
            return int(
                usage.get("input_tokens", 0)
                + usage.get("cache_creation_input_tokens", 0)
                + usage.get("cache_read_input_tokens", 0)
            )  # the resident context, before any output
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


def hidden_checks(project: Path) -> dict[str, bool]:
    """Each hidden check's module name and whether it passes on a copy of the project."""
    results = {}
    with tempfile.TemporaryDirectory() as tmp:
        copy = Path(tmp) / "project"
        shutil.copytree(project, copy, ignore=shutil.ignore_patterns(".git", "__pycache__"))
        env = {**os.environ, "PYTHONPATH": str(PAIRED / "hidden"), "PYTHONDONTWRITEBYTECODE": "1"}
        for test in sorted((PAIRED / "hidden").glob("test_*.py")):
            ran = subprocess.run(
                [sys.executable, "-m", "unittest", "-q", test.stem],
                cwd=copy,
                env=env,
                capture_output=True,
                text=True,
                timeout=120,
                check=False,
            )
            results[test.stem] = ran.returncode == 0
    return results


def spec_words(records: Path) -> int | None:
    manifests = sorted(records.rglob("manifest-*.md"), key=lambda p: p.stat().st_mtime)
    if not manifests:
        return None
    return len(manifests[-1].read_text(encoding="utf-8").split())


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
            {"gate": g, "look": k, "high": int(h), "medium": int(m), "low": int(lo)}
            for g, k, h, m, lo in CLOSING_PASS.findall(line)
        ],
    }


def grade(run: Path, task: str | None) -> dict[str, Any]:
    records = run / "records"
    transcript = records / "host-transcript.jsonl"
    if not transcript.is_file():
        raise ValueError(f"{transcript} is missing: the host has not recorded this run")
    events = list(_events(transcript))
    calls, first, last = tool_calls(events)
    usage_path = records / "host-usage.json"
    usage = json.loads(usage_path.read_text(encoding="utf-8")) if usage_path.is_file() else {}
    request = json.loads((run / "native-request.json").read_text(encoding="utf-8"))
    review = review_calls(calls)
    result: dict[str, Any] = {
        "run": run.name,
        "plugins_from": request.get("plugins_from"),
        "model_requested": usage.get("model_requested"),
        "model": usage.get("host_meta", {}).get("pickedEffortModel"),
        "starting_tokens": starting_tokens(events),
        "tokens": usage.get("tokens"),
        "tool_uses": usage.get("tool_uses"),
        "host_duration_seconds": (
            round(usage["duration_ms"] / 1000, 1) if "duration_ms" in usage else None
        ),
        "review_code_calls": len(review),
        "dimensions_per_call": [len(dims) for dims in review],
        "dimension_loads": sum(len(dims) for dims in review),
        **time_split(calls, first, last),
        **token_split(events, calls, last),
        "foreign_skills": foreign_skills(calls, run),
        "agents_started": sum(1 for call in calls if call.name in AGENT_TOOLS),
        **closing_line(run),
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
                if ok and (p := name.removeprefix("test_")).startswith("p")
                and p.upper() not in planted
            ),
            spec_words=spec_words(records),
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
