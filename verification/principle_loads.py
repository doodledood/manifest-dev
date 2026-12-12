"""Which of a scratch project's principles skills a driven agent loaded, read from its transcript.

    python3 verification/principle_loads.py [--expect SKILL[,SKILL...] | --expect none]
        [--blind DIRECTORY] RUN_DIRECTORY...

A RUN_DIRECTORY is a native drive's evidence directory, prepared with `--context-file`: its
`project/` is the scratch project the agent worked in, `native-request.json` names the model
asked for, the context file and how it reached the session, `native-result.json` holds the
recorded replies, and `records/host-transcript.jsonl` is Claude Code's record of that session,
one JSON event per line: its tool calls as `tool_use` blocks in `assistant` events, and what
they returned in `user` events.

What the session received decides a load, never how a call was written: a skill counts as
loaded when the tool results and the text the host added hold every non-blank line of its
SKILL.md after the frontmatter, in one result or across several. A call that fails, or a
command that does not print what it names, loads nothing. A result holding some of the skill's
own lines (lines no other project skill and not the context file holds) without all of them is
reported as partial and does not count.

A run is a harness fault, kept out of the tallies and reported apart, when:

- incomplete: `native-result.json` does not show every requested turn completed;
- context: the context file did not reach the session whole. Delivered by a read, the result of
  the agent's first tool call holds every non-blank line of it; delivered by the session, the
  host's `instructions` record holds it, and no project instructions from outside the project;
- model: an answer came from a model other than the one asked for (`fable`, `opus`, or an id);
- foreign: the session received a skill from anywhere but the scratch project: a skill call the
  host answered (the host registers none of the scratch project's skills), or a result holding a
  SKILL.md whose name is not one of the project's;
- agent: the agent started another agent, whose calls this transcript does not hold;
- exposure: a call names, or a result holds, a path inside another run under the evidence store
  (the run directory's grandparent), or this repository's verification materials.

Calls that reach outside the project and its run without exposure are listed for reading, not
faulted. Shell commands are read for the paths they name, not run, so a path a command builds
while it runs is caught only where its result shows what it reached.

Each run prints one JSON line. With --expect, a summary follows for each prompt, model and pointer
block: faults, then how many of the other runs loaded at least one expected skill (`--expect
none`: how many loaded no project principles skill at all), with the starting context, the
tokens beyond it (the last call's context and output, less the starting context) and the wall
time, each as a spread. The pointer block is named by a hash of the context file's lines between
its CONTEXT.md and docs/adr/ entries, so runs on different emitted surfaces stay apart. --blind
writes the replies, shuffled under opaque codes, to DIRECTORY/replies.md and the key beside that
directory as DIRECTORY.key.json, for grading answers without seeing the arm or the model: the
directory can be handed to a grader without the key.

A transcript in a shape this does not recognise fails the whole run loudly: a grader that skips
what it cannot read reports a load as missing.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import posixpath
import random
import re
import statistics
import subprocess
import sys
from collections.abc import Iterator
from dataclasses import dataclass, field
from datetime import datetime
from pathlib import Path
from typing import NoReturn

REPOSITORY = Path(__file__).resolve().parents[1]
VERIFICATION = re.compile(
    r"verification/(?:prompts|recipes|scaffolds|evidence|principle_loads)"
    r"|plain-(?:real-size|surfaces)"
)
SYSTEM_PATHS = ("/usr/", "/bin/", "/etc/", "/proc/", "/dev/", "/lib/", "/opt/")
AGENT_TOOLS = {"Agent", "Task", "spawn_agent", "delegate_task"}
# A line as a file read shows it (`12\t…`, `12→…`, `12:…`), or as grep shows it (`path:12:…`).
NUMBERED = re.compile(r"^\s*\d+(?:\t|→|:)")
GREPPED = re.compile(r"^\S+?\.\w+[:-](?:\d+[:-])?")
SKILL_HEAD = re.compile(r"^---[ \t]*\n[ \t]*name:[ \t]*([\w.:-]+)[ \t]*$", re.M)
ASSIGNMENT = re.compile(r"(?:^|[\s;&|(])([A-Za-z_]\w*)=(\"[^\"]*\"|'[^']*'|[^\s;&|)]+)")
VARIABLE = re.compile(r"\$\{(\w+)\}|\$(\w+)")


def fail(message: str) -> NoReturn:
    print(f"principle_loads: {message}", file=sys.stderr)
    sys.exit(2)


def squash(text: str) -> str:
    return " ".join(text.split())


def shown_lines(text: str) -> set[str]:
    """Every line of a tool result, as written and with a read's or a search's prefix removed."""
    seen = set()
    for line in text.splitlines():
        for form in (
            line,
            NUMBERED.sub("", line, count=1),
            GREPPED.sub("", line, count=1),
        ):
            if form.strip():
                seen.add(squash(form))
    return seen


def file_lines(text: str) -> set[str]:
    return {squash(line) for line in text.splitlines() if line.strip()}


@dataclass
class Skill:
    name: str
    body: set[str]
    own: set[str]

    @property
    def principles(self) -> bool:
        return self.name.endswith("-principles")


def project_skills(project: Path, context: str, context_name: str) -> dict[str, Skill]:
    """Every skill in the scratch project: its body's lines, and the lines only it holds."""
    root = ".agents" if context_name == "AGENTS.md" else ".claude"
    texts = {
        path.parent.name: path.read_text(encoding="utf-8")
        for path in sorted((project / root / "skills").glob("*/SKILL.md"))
    }
    if not any(name.endswith("-principles") for name in texts):
        fail(f"{project} holds no principles skill; is this a principles drive?")
    context_lines = file_lines(context)
    skills = {}
    for name, text in texts.items():
        parts = re.split(r"^---[ \t]*$", text, maxsplit=2, flags=re.M)
        body = parts[2] if len(parts) == 3 and not parts[0].strip() else text
        others: set[str] = set()
        for other, other_text in texts.items():
            if other != name:
                others |= file_lines(other_text)
        own = file_lines(text) - others - context_lines
        skill = Skill(name, file_lines(body), own)
        if skill.principles and not skill.body & own:
            fail(
                f"{name}'s body holds no line of its own: a load of it cannot be told apart"
            )
        skills[name] = skill
    return skills


def context_text(project: Path, request: dict[str, object]) -> tuple[str, str, str]:
    """The context file the drive delivered, as it recorded it: its text, name and delivery."""
    recorded = request.get("context_file")
    if not isinstance(recorded, dict) or not isinstance(recorded.get("path"), str):
        fail(
            f"{project.parent} was prepared without --context-file; its brief named no context file"
        )
    name = recorded["path"]
    delivery = recorded.get("delivery", "read")
    if delivery not in ("read", "session"):
        fail(f"{project.parent} records an unknown context-file delivery {delivery!r}")

    def matches(text: str) -> bool:
        return hashlib.sha256(text.encode()).hexdigest() == recorded.get("sha256")

    # The working copy, or failing that a committed one: a build run may have edited it.
    path = project / name
    if path.is_file() and matches(path.read_text(encoding="utf-8")):
        return path.read_text(encoding="utf-8"), name, str(delivery)
    commits = subprocess.run(
        ["git", "-C", str(project), "rev-list", "HEAD"],
        capture_output=True,
        text=True,
        check=False,
    )
    if commits.returncode != 0:
        fail(
            f"{path} differs from the recorded context file, and {project} has no history to look in: {commits.stderr.strip()}"
        )
    for commit in commits.stdout.split():
        shown = subprocess.run(
            ["git", "-C", str(project), "show", f"{commit}:{name}"],
            capture_output=True,
            text=True,
            check=False,
        )
        if shown.returncode == 0 and matches(shown.stdout):
            return shown.stdout, name, str(delivery)
    fail(f"{project / name} matches the recorded context file in no version")


def pointer_block(context: str) -> str:
    match = re.search(
        r"^- \*\*CONTEXT\.md\*\*.*?\n(.*?)^- \*\*docs/adr/\*\*", context, re.S | re.M
    )
    if not match:
        fail(
            "the context file has no CONTEXT.md and docs/adr/ entries to find its pointers between"
        )
    return hashlib.sha256(match.group(1).encode()).hexdigest()[:8]


def result_text(block: dict[str, object]) -> str:
    content = block.get("content")
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "\n".join(
            str(part.get("text", "")) for part in content if isinstance(part, dict)
        )
    return ""


def count(value: object, where: str) -> int:
    if value is None:
        return 0
    if not isinstance(value, int) or isinstance(value, bool):
        fail(f"{where} holds a token count that is not a whole number: {value!r}")
    return value


def strings(value: object) -> Iterator[str]:
    if isinstance(value, str):
        yield value
    elif isinstance(value, dict):
        for item in value.values():
            yield from strings(item)
    elif isinstance(value, list):
        for item in value:
            yield from strings(item)


@dataclass
class Call:
    tool: str
    args: dict[str, object]
    result: str | None = None
    failed: bool = False


@dataclass
class Run:
    directory: Path
    prompt: str
    model_asked: str
    pointer_block: str
    completed: bool = False
    models_seen: list[str] = field(default_factory=list)
    loaded: set[str] = field(default_factory=set)
    partial: set[str] = field(default_factory=set)
    foreign: set[str] = field(default_factory=set)
    agents: list[str] = field(default_factory=list)
    exposure: list[str] = field(default_factory=list)
    outside: list[str] = field(default_factory=list)
    instructions: list[str] = field(default_factory=list)
    truncated: bool = False
    context_delivered: bool = False
    start_context: int | None = None
    beyond: int | None = None
    processed: int | None = None
    calls: int | None = None
    wall_seconds: float | None = None
    reply: str = ""

    @property
    def faults(self) -> list[str]:
        found = []
        if self.truncated:
            found.append("truncated")
        if not self.completed:
            found.append("incomplete")
        if not self.context_delivered:
            found.append("context")
        if not self.model_matches():
            found.append("model")
        if self.foreign:
            found.append("foreign")
        if self.agents:
            found.append("agent")
        if self.exposure:
            found.append("exposure")
        return found

    def model_matches(self) -> bool:
        return bool(self.models_seen) and all(
            self.model_asked in seen for seen in self.models_seen
        )


class Reach:
    """Where a run's calls and results reach, against its project, its run and the store."""

    def __init__(
        self, run: Run, project: Path, host: Path | None, siblings: list[str]
    ) -> None:
        self.run = run
        self.project = str(project)
        self.own_run = str(project.parent)
        self.store = str(project.parent.parent.parent)
        self.host = host
        roots = {REPOSITORY} | (
            {host} if host and not self.within(str(host), self.project) else set()
        )
        self.verification = sorted(f"{root}/verification" for root in roots)
        # A sibling's name followed by a path inside it: a listing of the store names its runs,
        # which is no reach into one.
        self.inside_sibling = (
            re.compile("(" + "|".join(map(re.escape, siblings)) + r")/\S")
            if siblings
            else None
        )

    @staticmethod
    def within(path: str, root: str) -> bool:
        return path == root or path.startswith(root + "/")

    def place(self, tool: str, path: str) -> None:
        if self.within(path, self.own_run) or path.startswith(SYSTEM_PATHS):
            return
        verification = any(self.within(path, root) for root in self.verification)
        # The store's own folders, above this run, list its runs without reaching into one.
        another_run = self.within(path, self.store) and not self.own_run.startswith(
            path + "/"
        )
        if verification or another_run:
            self.run.exposure.append(f"{tool}: {path}")
        else:
            self.run.outside.append(f"{tool}: {path}")

    def note_call(self, call: Call) -> None:
        named = json.dumps(call.args, ensure_ascii=False)
        if found := VERIFICATION.search(named):
            self.run.exposure.append(f"{call.tool}: {found.group(0)}")
        if self.inside_sibling and (found := self.inside_sibling.search(named)):
            self.run.exposure.append(f"{call.tool}: inside {found.group(1)}")
        base = str(self.host) if self.host else None
        workdir = call.args.get("workdir")
        if isinstance(workdir, str) and workdir:
            base = self.resolve(workdir, [base] if base else [])
            if base:
                self.place(call.tool, base)
        if call.tool == "exec":
            # Arbitrary wrapper code needs a provenance check, even if its
            # literal paths look clean. Never evaluate the subject's source.
            self.run.outside.append("exec: inspect wrapper and resolved paths")
            for path in re.findall(
                r"""(?:['"`])(/[^'"`\s]+)""", str(call.args.get("command", ""))
            ):
                self.place(call.tool, posixpath.normpath(path))
        if call.tool in ("Bash", "exec_command"):
            for path in self.shell_paths(
                str(call.args.get("command", call.args.get("cmd", ""))), base
            ):
                self.place(call.tool, path)
            return
        for key in ("file_path", "path", "notebook_path"):
            value = call.args.get(key)
            if isinstance(value, str) and value:
                self.place(
                    call.tool, self.resolve(value, [base] if base else []) or value
                )
        if call.tool in {"Grep", "Glob"} and not str(
            call.args.get("path", "")
        ).startswith("/"):
            self.run.outside.append(f"{call.tool}: (the host's own directory)")

    def resolve(self, token: str, bases: list[str]) -> str | None:
        if token.startswith("~"):
            token = str(Path.home()) + token[1:]
        if token.startswith("/"):
            return posixpath.normpath(token)
        if bases:
            return posixpath.normpath(posixpath.join(bases[0], token))
        return None

    def shell_paths(self, command: str, here: str | None) -> list[str]:
        """The paths a command reaches: absolute ones, and relative ones from where it stands.

        The command is followed one step at a time from the host's directory, each `cd` moving
        it on. A relative path counts when it climbs with `..`, or, outside the run, when it
        names something that exists there.
        """
        known = {"HOME": str(Path.home())}
        for name, value in ASSIGNMENT.findall(command):
            known[name] = value.strip("'\"")

        def expand(text: str) -> str:
            # A variable this cannot resolve, such as a loop's, stands for any name.
            return VARIABLE.sub(
                lambda m: known.get(m.group(1) or m.group(2), "*"), text
            )

        paths = []
        for step in re.split(r"&&|\|\||[;|\n]", expand(expand(command))):
            words = [word for word in re.split(r"[\s()<>'\"`]+", step) if word]
            if len(words) > 1 and words[0] == "cd":
                here = self.resolve(words[1], [here] if here else [])
                if here:
                    paths.append(here)
                continue
            for word in words:
                token = word.rsplit("=", 1)[-1]
                if token.startswith(("/", "~")):
                    path = self.resolve(token, [])
                    # Text a command writes, such as a closing HTML tag, is no path on this machine.
                    if path and os.path.lexists("/" + path.split("/")[1]):
                        paths.append(path)
                elif here and token and not token.startswith("-"):
                    path = posixpath.normpath(posixpath.join(here, token))
                    climbs = ".." in token.split("/")
                    if climbs or (
                        not self.within(here, self.own_run) and os.path.lexists(path)
                    ):
                        paths.append(path)
        return [path for path in paths if path]

    def note_result(self, tool: str, text: str) -> None:
        if found := VERIFICATION.search(text):
            self.run.exposure.append(f"{tool} result: {found.group(0)}")
        if self.inside_sibling and (found := self.inside_sibling.search(text)):
            self.run.exposure.append(f"{tool} result: inside {found.group(1)}")


def native_text(text: str) -> str:
    """A host may print the entire command receipt as one JSON text block."""
    if text.startswith("{"):
        try:
            receipt = json.loads(text)
        except json.JSONDecodeError:
            return text
        if (
            isinstance(receipt, dict)
            and "chunk_id" in receipt
            and "wall_time_seconds" in receipt
            and isinstance(receipt.get("output"), str)
        ):
            if receipt.get("exit_code") == 0:
                return str(receipt["output"])
            return ""
    return text


class Session:
    """What one transcript shows: its calls, what each returned, and what the host added."""

    def __init__(self, path: Path) -> None:
        self.calls: dict[str, Call] = {}
        self.order: list[str] = []
        self.added: list[str] = []
        self.instructions: list[dict[str, object]] = []
        self.models: list[str] = []
        self.usage: dict[str, dict[str, object]] = {}
        self.stamps: list[datetime] = []
        self.host: Path | None = None
        self.session_id: str | None = None
        self.efforts: set[str] = set()
        self.replies: list[str] = []
        self.native = False
        legacy = False
        assistant_events = 0
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            if not line.strip():
                continue
            try:
                event = json.loads(line)
            except json.JSONDecodeError:
                fail(f"{path}:{number} is not JSON")
            if not isinstance(event, dict) or "type" not in event:
                fail(f"{path}:{number} is not an event with a type")
            where = f"{path}:{number}"
            if self.host is None and isinstance(event.get("cwd"), str):
                self.host = Path(event["cwd"])
            stamp = event.get("timestamp")
            native_event = event["type"] in (
                "session_meta",
                "turn_context",
                "response_item",
                "event_msg",
            )
            legacy |= (
                event["type"] in ("assistant", "user", "attachment")
                or "attachment" in event
            )
            self.native |= native_event
            if legacy and self.native:
                fail(f"{where} mixed transcript protocols")
            if native_event and not isinstance(stamp, str):
                fail(f"{where} missing timestamp")
            if isinstance(stamp, str):
                try:
                    instant = datetime.fromisoformat(stamp.replace("Z", "+00:00"))
                except ValueError:
                    fail(f"{where} invalid timestamp")
                if native_event and (
                    instant.tzinfo is None
                    or (self.stamps and instant < self.stamps[-1])
                ):
                    fail(f"{where} invalid native chronology")
                self.stamps.append(instant)
            # Native Codex tool receipts. Never treat a request, model prose or
            # a missing result as evidence of what reached the subject.
            payload = event.get("payload")
            if native_event:
                if not isinstance(payload, dict):
                    fail(f"{where} missing native payload")
                if event["type"] == "session_meta":
                    if self.session_id or not isinstance(payload.get("id"), str):
                        fail(f"{where} invalid session metadata")
                    self.session_id = payload["id"]
                if not self.session_id:
                    fail(f"{where} missing session identity")
                if (
                    event["type"] == "event_msg"
                    and payload.get("type") == "task_complete"
                ):
                    self.replies.append(
                        str(payload.get("last_agent_message", "")).strip()
                    )
            if isinstance(payload, dict) and event["type"] == "turn_context":
                if (
                    self.efforts
                    or not isinstance(payload.get("model"), str)
                    or not payload.get("cwd")
                ):
                    fail(f"{where} invalid or repeated native turn")
                self.efforts.add(str(payload.get("effort", "")))
                model = payload.get("model")
                if isinstance(model, str) and model not in self.models:
                    self.models.append(model)
                if isinstance(payload.get("cwd"), str):
                    self.host = Path(payload["cwd"])
            if isinstance(payload, dict) and event["type"] == "response_item":
                kind = payload.get("type")
                if kind in ("function_call", "custom_tool_call"):
                    if not self.models or self.replies:
                        fail(f"{where} tool call outside the measured turn")
                    if payload.get("call_id") in self.calls:
                        fail(f"{where} duplicate tool call")
                    assistant_events += 1
                    arguments = payload.get("arguments")
                    if kind == "custom_tool_call":
                        if not isinstance(payload.get("input"), str):
                            fail(f"{where} invalid custom tool input")
                        arguments = json.dumps({"command": payload["input"]})
                    if not isinstance(arguments, str) or not payload.get("call_id"):
                        fail(f"{where} incomplete function call")
                    try:
                        data = json.loads(arguments)
                    except json.JSONDecodeError:
                        fail(f"{where} invalid function arguments")
                    self.read_assistant(
                        {
                            "content": [
                                {
                                    "type": "tool_use",
                                    "name": payload.get("name"),
                                    "id": payload["call_id"],
                                    "input": data,
                                }
                            ]
                        },
                        where,
                    )
                elif kind in ("function_call_output", "custom_tool_call_output"):
                    output = payload.get("output")
                    if (
                        isinstance(output, list)
                        and output
                        and all(
                            isinstance(part, dict)
                            and (
                                part.get("type") == "input_image"
                                or (
                                    part.get("type") == "input_text"
                                    and isinstance(part.get("text"), str)
                                )
                            )
                            for part in output
                        )
                    ):
                        output = "\n".join(
                            native_text(part["text"])
                            for part in output
                            if part["type"] == "input_text"
                        )
                    if not isinstance(output, str):
                        fail(f"{where} unsupported output")
                    self.read_user(
                        {
                            "content": [
                                {
                                    "type": "tool_result",
                                    "tool_use_id": payload.get("call_id"),
                                    "content": output,
                                    "is_error": bool(
                                        re.search(
                                            r"Process exited with code [1-9]", output
                                        )
                                    ),
                                }
                            ]
                        },
                        where,
                    )
                elif (
                    isinstance(kind, str)
                    and kind != "additional_tools"
                    and ("call" in kind or "tool" in kind)
                ):
                    fail(f"{where} unsupported native tool receipt {kind}")
                continue
            attachment = event.get("attachment")
            if (
                isinstance(attachment, dict)
                and attachment.get("type") == "instructions"
            ):
                files = attachment.get("files")
                if not isinstance(files, list):
                    fail(f"{where} is an instructions record with no file list")
                self.instructions += [
                    entry for entry in files if isinstance(entry, dict)
                ]
            message = event.get("message")
            if event["type"] == "user":
                self.read_user(message, where)
            elif event["type"] == "assistant":
                assistant_events += 1
                self.read_assistant(message, where)
        if assistant_events == 0:
            fail(f"{path} holds no assistant event: not a transcript this reads")

    def read_user(self, message: object, where: str) -> None:
        if not isinstance(message, dict):
            fail(f"{where} is a user event with no message")
        content = message.get("content")
        if isinstance(content, str):
            self.added.append(content)
            return
        for block in content if isinstance(content, list) else []:
            if not isinstance(block, dict):
                continue
            if block.get("type") == "tool_result":
                call = self.calls.get(str(block.get("tool_use_id", "")))
                if call is None:
                    fail(f"{where} answers a tool call the transcript never made")
                if self.native and (self.replies or call.result is not None):
                    fail(f"{where} duplicate or late result")
                call.result = result_text(block)
                call.failed = bool(block.get("is_error"))
            elif block.get("type") == "text":
                self.added.append(str(block.get("text", "")))

    def read_assistant(self, message: object, where: str) -> None:
        if not isinstance(message, dict) or not isinstance(
            message.get("content"), list
        ):
            fail(f"{where} is an assistant event with no content list")
        model = message.get("model")
        if (
            isinstance(model, str)
            and not model.startswith("<")
            and model not in self.models
        ):
            self.models.append(model)
        usage = message.get("usage")
        if isinstance(usage, dict):
            # A streamed message repeats its id; its last record carries the final counts.
            self.usage[str(message.get("id", where))] = usage
        for block in message["content"]:
            if not isinstance(block, dict) or "type" not in block:
                fail(f"{where} holds a content block with no type")
            if block["type"] == "tool_use":
                if not isinstance(block.get("input"), dict) or not isinstance(
                    block.get("name"), str
                ):
                    fail(f"{where} holds a tool_use block with no name or input")
                use_id = str(block.get("id", ""))
                self.calls[use_id] = Call(block["name"], block["input"])
                self.order.append(use_id)


def recorded_reply(directory: Path, turns: list[object]) -> tuple[bool, str]:
    """Whether the drive recorded every requested turn as completed, and the last reply."""
    path = directory / "native-result.json"
    if not path.is_file():
        return False, ""
    result = json.loads(path.read_text(encoding="utf-8"))
    replies = result.get("turns")
    if not isinstance(replies, list) or not replies:
        return False, ""
    last = replies[-1].get("reply", "") if isinstance(replies[-1], dict) else ""
    completed = (
        result.get("status") == "completed"
        and len(replies) == len(turns)
        and all(isinstance(r, dict) and r.get("status") == "completed" for r in replies)
    )
    return completed, str(last)


def read_run(directory: Path) -> tuple[Run, dict[str, Skill]]:
    directory = directory.resolve()
    request_path = directory / "native-request.json"
    transcript_path = directory / "records/host-transcript.jsonl"
    project = directory / "project"
    for needed in (request_path, transcript_path, project):
        if not needed.exists():
            fail(
                f"{needed} is missing; record the drive and copy the host's transcript first"
            )
    request = json.loads(request_path.read_text(encoding="utf-8"))
    turns = request.get("turns")
    if not isinstance(turns, list) or not turns:
        fail(f"{request_path} names no turns")
    model_asked = str(request.get("model", ""))
    if model_asked in ("", "inherit"):
        fail(f"{request_path} names no model; prepare the drive with MODEL=")
    context, context_name, delivery = context_text(project, request)
    skills = project_skills(project, context, context_name)
    completed, reply = recorded_reply(directory, turns)
    run = Run(
        directory=directory,
        prompt=str(turns[0]).strip(),
        model_asked=model_asked,
        pointer_block=pointer_block(context),
        completed=completed,
        reply=reply.strip(),
    )
    session = Session(transcript_path)
    result_path = directory / "native-result.json"
    result = (
        json.loads(result_path.read_text(encoding="utf-8"))
        if result_path.is_file()
        else {}
    )
    if result.get("harness") == "codex" and not session.native:
        fail(f"{directory} Codex result requires native tool receipts")
    if session.native:
        effort = request.get("reasoning_effort")
        if (
            not completed
            or result.get("harness") != "codex"
            or session.session_id != result.get("session_id")
            or session.models != [model_asked]
            or result.get("model") != model_asked
            or effort in (None, "", "inherit")
            or session.efforts != {effort}
            or result.get("reasoning_effort") != effort
            or session.replies != [run.reply]
            or not run.reply
        ):
            fail(
                f"{directory} native session, model, effort or reply does not match the completed run"
            )
    run.models_seen = session.models
    siblings = sorted(
        path.name
        for path in directory.parent.parent.glob("*/*")
        if path.is_dir() and path != directory
    )
    reach = Reach(run, project, session.host, siblings)
    seen: set[str] = set()
    for text in session.added:
        seen |= shown_lines(text)
    for use_id in session.order:
        call = session.calls[use_id]
        reach.note_call(call)
        if call.tool in AGENT_TOOLS:
            run.agents.append(call.tool)
        if call.result is None:
            fail(f"{directory} missing result for {use_id}")
        if context_name == "AGENTS.md" and re.search(
            r"Warning: truncated output|\d+ tokens truncated", call.result
        ):
            run.truncated = True
        reach.note_result(call.tool, call.result)
        if not call.failed:
            seen |= shown_lines(call.result)
        if call.tool == "Skill" and not call.failed:
            run.foreign.add(f"skill call: {call.args.get('skill', '')}")
        plain = "\n".join(
            NUMBERED.sub("", line, count=1) for line in call.result.splitlines()
        )
        for name in SKILL_HEAD.findall(plain):
            if name not in skills:
                run.foreign.add(f"SKILL.md: {name}")
    for name, skill in skills.items():
        if not skill.principles:
            continue
        if skill.body <= seen:
            run.loaded.add(name)
        elif skill.own & seen:
            run.partial.add(name)
    context_lines = file_lines(context)
    if delivery == "read":
        first_call = session.calls[session.order[0]] if session.order else None
        first = first_call.result if first_call and not first_call.failed else None
        run.context_delivered = first is not None and context_lines <= shown_lines(
            first
        )
    for entry in session.instructions:
        run.instructions.append(f"{entry.get('path')} ({entry.get('type')})")
    if delivery == "session":
        own = str(project / context_name)
        delivered = any(
            str(entry.get("path")) == own
            and context_lines <= file_lines(str(entry.get("content", "")))
            for entry in session.instructions
        )
        strays = [
            entry
            for entry in session.instructions
            if entry.get("type") != "User"
            and not Reach.within(str(entry.get("path")), str(project))
        ]
        run.context_delivered = delivered and not strays
    if session.usage or context_name != "AGENTS.md":
        count_tokens(run, list(session.usage.values()))
    if len(session.stamps) >= 2:
        run.wall_seconds = round(
            (max(session.stamps) - min(session.stamps)).total_seconds(), 1
        )
    return run, skills


def count_tokens(run: Run, usages: list[dict[str, object]]) -> None:
    where = str(run.directory)

    def context_of(usage: dict[str, object]) -> int:
        return sum(
            count(usage.get(key), where)
            for key in (
                "input_tokens",
                "cache_creation_input_tokens",
                "cache_read_input_tokens",
            )
        )

    if not usages:
        fail(f"{run.directory} records no token usage")
    run.calls = len(usages)
    run.start_context = context_of(usages[0])
    # Each call's context already holds every earlier output, so only the last one's is added.
    run.beyond = context_of(usages[-1]) + count(usages[-1].get("output_tokens"), where)
    run.beyond -= run.start_context
    run.processed = sum(
        context_of(usage) + count(usage.get("output_tokens"), where) for usage in usages
    )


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
        key[code] = {
            "run": str(run.directory),
            "model": run.model_asked,
            "pointers": run.pointer_block,
        }
        # A reply often quotes its own run directory, which would tie it back to its arm.
        reply = run.reply.replace(str(run.directory), "<run>").replace(
            run.directory.name, "<run>"
        )
        sections.append(f"## {code}\n\nAsked: {run.prompt}\n\n{reply}\n")
    (directory / "replies.md").write_text("\n".join(sections), encoding="utf-8")
    key_path = directory.parent / f"{directory.name}.key.json"
    key_path.write_text(json.dumps(key, indent=2) + "\n", encoding="utf-8")


def main(argv: list[str]) -> None:
    parser = argparse.ArgumentParser(description=(__doc__ or "").split("\n\n")[0])
    parser.add_argument(
        "--expect", help="comma-separated skills, any of which counts; or none"
    )
    parser.add_argument(
        "--blind", type=Path, help="write shuffled replies here, the key beside it"
    )
    parser.add_argument("runs", nargs="+", type=Path)
    args = parser.parse_args(argv)
    graded = [read_run(directory) for directory in args.runs]
    runs = [run for run, _ in graded]
    expected = set() if args.expect in (None, "none") else set(args.expect.split(","))
    for run, skills in graded:
        for name in sorted(expected):
            if name not in skills or not skills[name].principles:
                fail(
                    f"--expect names {name}, which is no principles skill of {run.directory}"
                )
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
                    "partial": sorted(run.partial),
                    "foreign": sorted(run.foreign),
                    "agents": run.agents,
                    "exposure": run.exposure,
                    "outside": sorted(set(run.outside)),
                    "instructions": run.instructions,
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
    groups: dict[tuple[str, str, str], list[Run]] = {}
    for run in runs:
        groups.setdefault(
            (run.prompt[:60], run.model_asked, run.pointer_block), []
        ).append(run)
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
            f" starting context {spread([float(r.start_context) for r in valid if r.start_context is not None])};"
            f" tokens beyond it {spread([float(r.beyond) for r in valid if r.beyond is not None])};"
            f" wall s {spread([r.wall_seconds for r in valid if r.wall_seconds is not None])}"
        )


if __name__ == "__main__":
    main(sys.argv[1:])
