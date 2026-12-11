"""Which of a scratch project's principles skills a driven agent loaded, read from its transcript.

    python3 verification/principle_loads.py [--expect SKILL[,SKILL...] | --expect none]
        [--blind DIRECTORY] RUN_DIRECTORY...

A RUN_DIRECTORY is a native drive's evidence directory, prepared with `--context-file`: its
`project/` is the scratch project the agent worked in, `native-request.json` names the model
asked for and the context file the brief had it read first, `native-result.json` holds its
recorded reply, and `records/host-transcript.jsonl` is the host's record of that agent's session,
one JSON event per line, its tool calls as `tool_use` blocks in `assistant` events.

A skill counts as loaded on a skill call naming it, or a read of its whole SKILL.md: a file read
with no offset past the first line and no limit short of its length, or a shell command that
prints the whole file with `cat`, `head -n N` or `sed -n 1,Np`. A search of it, or a read of
part of it, is reported as partial and does not count.

A run is a harness fault, kept out of the tallies and reported apart, when its transcript shows
any of these:

- context: the agent's first tool call is not a whole read of the scratch project's context
  file whose result holds that file — the brief's stand-in for a host loading it;
- model: an answer from a model other than the one asked for (`fable`, `opus`, or a model id);
- foreign: a skill loaded from anywhere but the scratch project — a qualified plugin skill, a
  skill the project does not have, or a SKILL.md outside it;
- exposure: a call, or the result of a path-less search run from the host's own directory, that
  reaches another run's directory or this repository's verification materials.

Calls that reach outside the project without exposure are listed for reading, not faulted.

Each run prints one JSON line. With --expect, a summary follows for each prompt, model and pointer
block: faults, then how many of the other runs loaded at least one expected skill (`--expect
none`: how many loaded no project principles skill at all), with the starting context, the
tokens beyond it and the wall time, each as a spread. The pointer block is named by a hash of the
context file's lines between its CONTEXT.md and docs/adr/ entries, so runs on different emitted
surfaces stay apart. --blind writes the replies, shuffled under opaque codes, to
DIRECTORY/replies.md and the key to DIRECTORY/key.json, for grading answers without seeing the
arm or the model.

A transcript in a shape this does not recognise fails the whole run loudly: a grader that skips
what it cannot read reports a load as missing.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import random
import re
import statistics
import subprocess
import sys
from dataclasses import dataclass, field
from datetime import datetime
from pathlib import Path
from typing import NoReturn

EXPOSURE = re.compile(
    r"verification/(?:prompts|recipes|scaffolds|principle_loads)|plain-(?:real-size|surfaces)"
)
RUNS_ROOT = re.compile(r"manifest-dev-features/[\w.-]+/[\w.-]+")
SKILL_FILE = re.compile(r"(\S*?)([\w.-]+)/SKILL\.md")
SYSTEM_PATHS = ("/usr/", "/bin/", "/etc/", "/proc/", "/dev/", "/lib/", "/opt/")


def fail(message: str) -> NoReturn:
    print(f"principle_loads: {message}", file=sys.stderr)
    sys.exit(2)


@dataclass
class Run:
    directory: Path
    prompt: str
    model_asked: str
    pointer_block: str
    models_seen: list[str] = field(default_factory=list)
    loaded: set[str] = field(default_factory=set)
    partial: set[str] = field(default_factory=set)
    foreign: set[str] = field(default_factory=set)
    exposure: list[str] = field(default_factory=list)
    outside: list[str] = field(default_factory=list)
    context_delivered: bool = False
    start_context: int = 0
    beyond: int = 0
    processed: int = 0
    calls: int = 0
    wall_seconds: float = 0.0
    reply: str = ""

    @property
    def faults(self) -> list[str]:
        found = []
        if not self.context_delivered:
            found.append("context")
        if not self.model_matches():
            found.append("model")
        if self.foreign:
            found.append("foreign")
        if self.exposure:
            found.append("exposure")
        return found

    def model_matches(self) -> bool:
        return bool(self.models_seen) and all(
            self.model_asked in seen for seen in self.models_seen
        )


def project_skills(project: Path) -> dict[str, int]:
    """Every skill in the scratch project, with its SKILL.md's line count."""
    skills = {}
    for path in sorted((project / ".claude/skills").glob("*/SKILL.md")):
        skills[path.parent.name] = len(path.read_text(encoding="utf-8").splitlines())
    if not any(name.endswith("-principles") for name in skills):
        fail(f"{project} holds no principles skill; is this a principles drive?")
    return skills


def context_text(project: Path, request: dict[str, object]) -> tuple[str, str]:
    """The context file the brief had the agent read, as the drive recorded it, and its name."""
    recorded = request.get("context_file")
    if not isinstance(recorded, dict) or not isinstance(recorded.get("path"), str):
        fail(f"{project.parent} was prepared without --context-file; its brief named no context file")
    name = recorded["path"]
    # The working copy, or failing that the committed one: a build run may have edited it.
    texts = [(project / name).read_text(encoding="utf-8")] if (project / name).is_file() else []
    commits = subprocess.run(
        ["git", "-C", str(project), "rev-list", "HEAD"], capture_output=True, text=True, check=False
    ).stdout.split()
    for commit in commits:
        shown = subprocess.run(
            ["git", "-C", str(project), "show", f"{commit}:{name}"],
            capture_output=True,
            text=True,
            check=False,
        )
        if shown.returncode == 0:
            texts.append(shown.stdout)
    for text in texts:
        if hashlib.sha256(text.encode()).hexdigest() == recorded.get("sha256"):
            return text, name
    fail(f"{project / name} matches the recorded context file in no version")


def pointer_block(context: str) -> str:
    match = re.search(
        r"^- \*\*CONTEXT\.md\*\*.*?\n(.*?)^- \*\*docs/adr/\*\*", context, re.S | re.M
    )
    if not match:
        fail("the context file has no CONTEXT.md and docs/adr/ entries to find its pointers between")
    return hashlib.sha256(match.group(1).encode()).hexdigest()[:8]


def squash(text: str) -> str:
    return " ".join(text.split())


def result_text(block: dict[str, object]) -> str:
    content = block.get("content")
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "\n".join(
            str(part.get("text", "")) for part in content if isinstance(part, dict)
        )
    return ""


class Grader:
    def __init__(
        self, run: Run, skills: dict[str, int], project: Path, context: str, context_name: str
    ) -> None:
        self.run = run
        self.skills = skills
        self.project = str(project.resolve())
        self.own_run = RUNS_ROOT.search(str(project.resolve()))
        self.pathless: dict[str, str] = {}
        self.context = context
        self.context_path = f"{self.project}/{context_name}"
        self.tool_calls = 0
        self.context_read: str | None = None

    def note_first_call(self, tool: str, use_id: str, args: dict[str, object]) -> None:
        """Whether the agent's first tool call reads the whole context file, as the brief asks."""
        self.tool_calls += 1
        if self.tool_calls != 1:
            return
        lines = len(self.context.splitlines())
        if tool == "Read" and str(args.get("file_path", "")) == self.context_path:
            offset, limit = args.get("offset"), args.get("limit")
            if offset in (None, 0, 1) and (limit is None or int(str(limit)) >= lines):
                self.context_read = use_id
        elif tool == "Bash" and self.prints_whole(
            str(args.get("command", "")), self.context_path, lines
        ):
            self.context_read = use_id

    def note_context_result(self, use_id: str, text: str) -> None:
        if use_id != self.context_read:
            return
        held = [line for line in self.context.splitlines() if line.strip()]
        result = squash(text)
        self.run.context_delivered = squash(held[0]) in result and squash(held[-1]) in result

    def inside(self, path: str, name: str) -> bool:
        if path.startswith("/"):
            return path.startswith(self.project + "/")
        # A relative path resolves against wherever the agent stood; only the project has the name.
        return name in self.skills

    def principles(self, name: str) -> bool:
        return name in self.skills and name.endswith("-principles")

    def note_reach(self, tool: str, use_id: str, args: dict[str, object]) -> None:
        text = json.dumps(args, ensure_ascii=False)
        for found in RUNS_ROOT.finditer(text):
            if not self.own_run or found.group(0) != self.own_run.group(0):
                self.run.exposure.append(f"{tool}: {found.group(0)}")
        if EXPOSURE.search(text):
            self.run.exposure.append(f"{tool}: {EXPOSURE.search(text).group(0)}")
        paths = re.findall(r"(?<![\w.])/[\w.~/-]+", text)
        reaching = [
            path
            for path in paths
            if not path.startswith(self.project) and not path.startswith(SYSTEM_PATHS)
        ]
        if tool in {"Grep", "Glob"} and not str(args.get("path", "")).startswith("/"):
            self.pathless[use_id] = tool
            reaching.append("(the host's own directory)")
        if reaching:
            self.run.outside.append(f"{tool}: {', '.join(sorted(set(reaching)))}")

    def note_result(self, use_id: str, text: str) -> None:
        tool = self.pathless.get(use_id)
        if tool and EXPOSURE.search(text):
            self.run.exposure.append(f"{tool} result: {EXPOSURE.search(text).group(0)}")

    def classify(self, tool: str, args: dict[str, object]) -> None:
        run = self.run
        if tool == "Skill":
            asked = str(args.get("skill", ""))
            if ":" in asked or asked not in self.skills:
                run.foreign.add(asked)
            elif self.principles(asked):
                run.loaded.add(asked)
        elif tool == "Read":
            path = str(args.get("file_path", ""))
            found = SKILL_FILE.search(path)
            if not found:
                return
            name = found.group(2)
            if not self.inside(path, name):
                run.foreign.add(path)
                return
            if not self.principles(name):
                return
            offset, limit = args.get("offset"), args.get("limit")
            whole = offset in (None, 0, 1) and (
                limit is None or int(str(limit)) >= self.skills[name]
            )
            (run.loaded if whole else run.partial).add(name)
        elif tool == "Bash":
            command = self.expand(str(args.get("command", "")))
            # A relative path after `cd` into the project resolves there, existing or not.
            in_project = re.search(rf"\bcd\s+['\"]?{re.escape(self.project)}(?:[/'\"\s]|$)", command)
            for found in SKILL_FILE.finditer(command):
                path, name = found.group(0), found.group(2)
                printed = self.prints_whole(command, path, self.skills.get(name, 0))
                if in_project and not path.lstrip("'\"").startswith("/"):
                    if self.principles(name):
                        (run.loaded if printed else run.partial).add(name)
                elif not self.inside(path, name):
                    if printed:
                        run.foreign.add(path)
                elif self.principles(name):
                    (run.loaded if printed else run.partial).add(name)
        elif tool in {"Grep", "Glob"}:
            where = " ".join(str(args.get(key, "")) for key in ("path", "pattern", "glob"))
            for name in self.skills:
                if self.principles(name) and name in where:
                    run.partial.add(name)

    def expand(self, command: str) -> str:
        """The command with skill globs and simple for-loops written out, as the shell runs it.

        Agents read skills in loops (`for s in a b; do cat .claude/skills/$s/SKILL.md; done`) and
        through globs (`cat .claude/skills/*/SKILL.md`); read literally, those name no skill.
        """
        names = " ".join(sorted(self.skills))

        def glob(found: re.Match[str]) -> str:
            prefix = found.group(1)
            return " ".join(f"{prefix}{name}/SKILL.md" for name in names.split())

        command = re.sub(r"(\S*?)\*/SKILL\.md", glob, command)
        loop = re.compile(
            r"\bfor\s+(\w+)\s+in\s+([^;\n]*?)\s*[;\n]\s*do\s+(.*?)\s*[;\n]\s*done\b", re.S
        )
        for _ in range(5):
            found = loop.search(command)
            if not found:
                break
            variable, words, body = found.groups()
            reference = re.compile(rf'"?\$(?:{variable}(?!\w)|\{{{variable}\}})"?')
            runs = [reference.sub(lambda _, word=word: word, body) for word in words.split()]
            command = command[: found.start()] + "; ".join(runs) + command[found.end() :]
        for found in SKILL_FILE.finditer(command):
            if "$" in found.group(0):
                fail(f"a skill path in this command holds a shell variable the grader cannot resolve: {command}")
        return command

    @staticmethod
    def prints_whole(command: str, path: str, lines: int) -> bool:
        target = re.escape(path)
        unpiped = r"[^|;&\n]*" + target + r"(?![^;&\n]*\|)"
        start = r"(?:^|[;&\n]\s*)"
        if re.search(rf"{start}cat\s+{unpiped}", command):
            return True
        for pattern in (
            rf"{start}head\s+-n\s*(\d+)\s+{unpiped}",
            rf"{start}head\s+-(\d+)\s+{unpiped}",
            rf"{start}sed\s+-n\s+['\"]?1,(\d+)p['\"]?\s+{unpiped}",
        ):
            found = re.search(pattern, command)
            if found and int(found.group(1)) >= lines:
                return True
        return False


def read_run(directory: Path) -> Run:
    request_path = directory / "native-request.json"
    transcript_path = directory / "records/host-transcript.jsonl"
    project = directory / "project"
    for needed in (request_path, transcript_path, project):
        if not needed.exists():
            fail(f"{needed} is missing; record the drive and copy the host's transcript first")
    request = json.loads(request_path.read_text(encoding="utf-8"))
    turns = request.get("turns")
    if not isinstance(turns, list) or not turns:
        fail(f"{request_path} names no turns")
    model_asked = str(request.get("model", ""))
    if model_asked in ("", "inherit"):
        fail(f"{request_path} names no model; prepare the drive with MODEL=")
    context, context_name = context_text(project, request)
    result_path = directory / "native-result.json"
    reply = ""
    if result_path.exists():
        replies = json.loads(result_path.read_text(encoding="utf-8")).get("turns", [])
        reply = replies[-1].get("reply", "") if replies else ""
    skills = project_skills(project)
    run = Run(
        directory=directory,
        prompt=str(turns[0]).strip(),
        model_asked=model_asked,
        pointer_block=pointer_block(context),
        reply=reply.strip(),
    )
    grader = Grader(run, skills, project, context, context_name)
    usage_by_message: dict[str, dict[str, object]] = {}
    stamps: list[datetime] = []
    assistant_events = 0
    for number, line in enumerate(transcript_path.read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip():
            continue
        try:
            event = json.loads(line)
        except json.JSONDecodeError:
            fail(f"{transcript_path}:{number} is not JSON")
        if not isinstance(event, dict) or "type" not in event:
            fail(f"{transcript_path}:{number} is not an event with a type")
        stamp = event.get("timestamp")
        if isinstance(stamp, str):
            stamps.append(datetime.fromisoformat(stamp.replace("Z", "+00:00")))
        message = event.get("message")
        if event["type"] == "user":
            if not isinstance(message, dict):
                fail(f"{transcript_path}:{number} is a user event with no message")
            content = message.get("content")
            for block in content if isinstance(content, list) else []:
                if isinstance(block, dict) and block.get("type") == "tool_result":
                    use_id, text = str(block.get("tool_use_id", "")), result_text(block)
                    grader.note_result(use_id, text)
                    if not block.get("is_error"):
                        grader.note_context_result(use_id, text)
            continue
        if event["type"] != "assistant":
            continue
        if not isinstance(message, dict) or not isinstance(message.get("content"), list):
            fail(f"{transcript_path}:{number} is an assistant event with no content list")
        assistant_events += 1
        model = message.get("model")
        if isinstance(model, str) and not model.startswith("<") and model not in run.models_seen:
            run.models_seen.append(model)
        usage = message.get("usage")
        if isinstance(usage, dict):
            # A streamed message repeats its id; its last record carries the final counts.
            usage_by_message[str(message.get("id", number))] = usage
        for block in message["content"]:
            if not isinstance(block, dict) or "type" not in block:
                fail(f"{transcript_path}:{number} holds a content block with no type")
            if block["type"] == "tool_use":
                if not isinstance(block.get("input"), dict) or not isinstance(block.get("name"), str):
                    fail(f"{transcript_path}:{number} holds a tool_use block with no name or input")
                grader.note_first_call(block["name"], str(block.get("id", "")), block["input"])
                grader.note_reach(block["name"], str(block.get("id", "")), block["input"])
                grader.classify(block["name"], block["input"])
    if assistant_events == 0:
        fail(f"{transcript_path} holds no assistant event: not a transcript this reads")
    count_tokens(run, list(usage_by_message.values()))
    if len(stamps) >= 2:
        run.wall_seconds = round((max(stamps) - min(stamps)).total_seconds(), 1)
    return run


def count_tokens(run: Run, usages: list[dict[str, object]]) -> None:
    def context_of(usage: dict[str, object]) -> int:
        return sum(
            int(str(usage.get(key) or 0))
            for key in ("input_tokens", "cache_creation_input_tokens", "cache_read_input_tokens")
        )

    if not usages:
        fail(f"{run.directory} records no token usage")
    output = sum(int(str(usage.get("output_tokens") or 0)) for usage in usages)
    run.calls = len(usages)
    run.start_context = context_of(usages[0])
    run.beyond = context_of(usages[-1]) - run.start_context + output
    run.processed = sum(context_of(usage) for usage in usages) + output


def spread(values: list[float]) -> str:
    if not values:
        return "n/a"
    return f"median {statistics.median(values):g} (min {min(values):g}, max {max(values):g})"


def write_blind(directory: Path, runs: list[Run]) -> None:
    directory.mkdir(parents=True, exist_ok=True)
    order = list(runs)
    random.SystemRandom().shuffle(order)
    key, sections = {}, []
    for index, run in enumerate(order, 1):
        code = f"R{index:03d}"
        key[code] = {"run": str(run.directory), "model": run.model_asked, "pointers": run.pointer_block}
        # A reply often quotes its own run directory, which would tie it back to its arm.
        reply = run.reply.replace(str(run.directory), "<run>").replace(run.directory.name, "<run>")
        sections.append(f"## {code}\n\nAsked: {run.prompt}\n\n{reply}\n")
    (directory / "replies.md").write_text("\n".join(sections), encoding="utf-8")
    (directory / "key.json").write_text(json.dumps(key, indent=2) + "\n", encoding="utf-8")


def main(argv: list[str]) -> None:
    parser = argparse.ArgumentParser(description=(__doc__ or "").split("\n\n")[0])
    parser.add_argument("--expect", help="comma-separated skills, any of which counts; or none")
    parser.add_argument("--blind", type=Path, help="write shuffled replies and their key here")
    parser.add_argument("runs", nargs="+", type=Path)
    args = parser.parse_args(argv)
    runs = [read_run(directory) for directory in args.runs]
    for run in runs:
        print(
            json.dumps(
                {
                    "run": run.directory.name,
                    "model_asked": run.model_asked,
                    "models_seen": run.models_seen,
                    "pointer_block": run.pointer_block,
                    "faults": run.faults,
                    "loaded": sorted(run.loaded),
                    "partial": sorted(run.partial - run.loaded),
                    "foreign": sorted(run.foreign),
                    "exposure": run.exposure,
                    "outside": run.outside,
                    "start_context": run.start_context,
                    "beyond": run.beyond,
                    "processed": run.processed,
                    "calls": run.calls,
                    "wall_seconds": run.wall_seconds,
                    "reply": run.reply,
                },
                ensure_ascii=False,
            )
        )
    if args.blind:
        write_blind(args.blind, [run for run in runs if not run.faults])
    if not args.expect:
        return
    expected = set() if args.expect == "none" else set(args.expect.split(","))
    groups: dict[tuple[str, str, str], list[Run]] = {}
    for run in runs:
        groups.setdefault((run.prompt[:60], run.model_asked, run.pointer_block), []).append(run)
    for (prompt, model, block), members in sorted(groups.items()):
        valid = [run for run in members if not run.faults]
        if expected:
            hits = sum(1 for run in valid if run.loaded & expected)
            what = f"loaded {' or '.join(sorted(expected))}"
        else:
            hits = sum(1 for run in valid if not run.loaded)
            what = "loaded no project principles skill"
        print(
            f"{prompt!r} model={model} pointers={block}: {hits}/{len(valid)} {what};"
            f" harness faults {len(members) - len(valid)};"
            f" starting context {spread([float(r.start_context) for r in valid])};"
            f" tokens beyond it {spread([float(r.beyond) for r in valid])};"
            f" wall s {spread([r.wall_seconds for r in valid])}"
        )


if __name__ == "__main__":
    main(sys.argv[1:])
