"""Render what setup-project writes into a project, from its own templates.

A scaffold that measures how agents use the installed surfaces must hold exactly what
setup-project emits, or a drive measures a hand-written stand-in. This reads the templates from
the checkout, or, with SURFACES_AT=<revision>, from that revision, so two drives differ in the
emitted surfaces alone.

    python3 emitted_surfaces.py context <project> <verification step> <area>:<path> ...
    python3 emitted_surfaces.py harness-context <project> <command> <area>:<path> ...
    python3 emitted_surfaces.py verify-tool <verify|verify.mts>
    python3 emitted_surfaces.py skill <project> <area> <lines file>
    python3 emitted_surfaces.py conventions
    python3 emitted_surfaces.py accepted [--other-side <choice>]... <area> [<condition the project meets> ...]

`context` prints the project-surfaces section with one pointer line per area and the own-way
verification entry; `harness-context` prints the same section using the harness-form verification
entry for `<command>`; `verify-tool` prints the shipped `verify` launcher or `verify.mts`; `skill`
prints an area's principles skill holding the lines in <lines file>; `conventions` prints
`docs/adr/CONVENTIONS.md` as setup-project installs it from the shipped ADR format; `accepted`
prints an area's starter lines as a setup the person accepted whole writes them: each line with no
condition, each `Only where` line whose condition is named without its marker, and each choice as
its default side alone (or its other side for each choice named with `--other-side <choice>`). A
named condition or `--other-side` choice no line of the set carries fails. An area written with a
trailing `+`, such as `working-practice+`, is one whose
skill is about how any change is made, which the templates word differently.
A template whose shape no longer matches fails loudly rather than rendering a partial surface.
"""

from __future__ import annotations

import itertools
import os
import re
import subprocess
import sys
from pathlib import Path
from typing import NoReturn

CHECKOUT = Path(
    os.environ.get("DRIVE_CHECKOUT") or Path(__file__).resolve().parent.parent
)
REFERENCES = "claude-plugins/manifest-dev/skills/setup-project/references"
ADR_FORMAT = "claude-plugins/manifest-dev/skills/figure-out/references/ADR_FORMAT.md"
BOUNDARY_COMMENT = re.compile(r"<!--(?:(?!-->).)*?fixed boundary.*?-->", re.S | re.I)
# The paragraph setup-project's step 2 writes in place of the self-contained note and the
# Precedence section; its wording is the installer's, so it is fixed here.
CONVENTIONS_GOVERN = (
    "**This file is this project's ADR convention, and it governs.** Everything needed to decide "
    "whether a decision deserves a record and to write one correctly is here — no tool, plugin, "
    "or prior knowledge required. Any tooling that carries its own ADR defaults defers to this "
    "file; edit it when the project's practice should change, and the tooling follows. That "
    "deference makes this copy a fork no sync will update — keeping it current is this "
    "project's job; re-running the setup that installed this file is one way to see what a "
    "current default carries."
)


def fail(message: str) -> NoReturn:
    print(f"emitted_surfaces: {message}", file=sys.stderr)
    sys.exit(1)


def template(name: str) -> str:
    return source(f"{REFERENCES}/{name}")


def source(path: str) -> str:
    """A file of the checkout, or of SURFACES_AT's revision where that is set."""
    revision = os.environ.get("SURFACES_AT")
    if revision:
        shown = subprocess.run(
            ["git", "-C", str(CHECKOUT), "show", f"{revision}:{path}"],
            check=False,
            capture_output=True,
            text=True,
        )
        if shown.returncode != 0:
            fail(f"SURFACES_AT={revision} gives no {path}: {shown.stderr.strip()}")
        return shown.stdout
    return (CHECKOUT / path).read_text(encoding="utf-8")


def fenced(text: str, opening: str) -> str:
    """The body of the ```markdown block whose first line is `opening`."""
    match = re.search(r"```markdown\n(" + re.escape(opening) + r".*?)\n```", text, re.S)
    if not match:
        fail(f"no ```markdown block starting {opening!r}")
    return match.group(1)


def title(area: str) -> str:
    return area[:1].upper() + area[1:]


def split_area(area: str) -> tuple[str, bool]:
    """The area's name, and whether its skill is about how any change is made."""
    if area.endswith("+"):
        return area[:-1], True
    return area, False


def any_change_phrases(shape: str) -> tuple[str, str]:
    match = re.search(
        r'its\s+description reads "([^"]+)",\s+and its pointer\s+line says to load\s+it ([^.]+)\.',
        shape,
    )
    if not match:
        fail("no any-change phrasing in PRINCIPLES_SKILLS.md")
    desc = " ".join(match.group(1).split())
    when = " ".join(match.group(2).split())
    return desc, when


def pointer_line(area: str, path: str) -> str:
    shape = template("PRINCIPLES_SKILLS.md")
    match = re.search(r"^`(- \*\*<Area> work\*\*.*)`$", shape, re.M)
    if not match:
        fail("no pointer-line template in PRINCIPLES_SKILLS.md")
    line = match.group(1).replace("\\`", "`")
    name, any_change = split_area(area)
    if any_change:
        # The template words this line in prose: the same line for any work, loaded at the
        # moment its own sentence names.
        line, replaced = re.subn(
            r" before [^.]*\.$",
            f" {any_change_phrases(shape)[1]}.",
            line.replace("<Area>", "Any"),
        )
        if replaced != 1:
            fail(
                "the pointer-line template in PRINCIPLES_SKILLS.md names no moment to load"
            )
    return (
        line.replace("<Area>", title(name))
        .replace("<area>", name)
        .replace("<path to its SKILL.md>", path)
    )


def drop_placeholder(lines: list[str], start: str) -> list[str]:
    """Remove a `<…>` instruction to the writer, which may wrap over several lines."""
    for i, line in enumerate(lines):
        if line.startswith(start):
            end = i
            while end < len(lines) and not lines[end].rstrip().endswith(">"):
                end += 1
            if end >= len(lines):
                fail(f"unclosed placeholder starting {start!r}")
            return lines[:i] + lines[end + 1 :]
    fail(f"no placeholder starting {start!r}")


def drop_bullet(lines: list[str], start: str) -> list[str]:
    """Remove a bullet and its indented continuation lines."""
    for i, line in enumerate(lines):
        if line.startswith(start):
            end = i + 1
            while end < len(lines) and lines[end].startswith("  "):
                end += 1
            return lines[:i] + lines[end:]
    fail(f"no bullet starting {start!r}")


def _context_base(pointers: list[str]) -> list[str]:
    section = fenced(template("NORTH_STAR_FORMAT.md"), "## Project surfaces")
    lines = section.split("\n")
    lines = drop_placeholder(lines, "<Only when actual scoped adjustments")
    lines = drop_bullet(lines, "- **Scoped instructions**")
    marker = next(
        (
            i
            for i, line in enumerate(lines)
            if line.startswith("<For each principles skill")
        ),
        None,
    )
    if marker is None:
        fail("no principles-skill placeholder in the project-surfaces section")
    rendered = []
    for pointer in pointers:
        area, _, path = pointer.partition(":")
        rendered.append(pointer_line(area, path))
    lines = drop_placeholder(lines, "<For each principles skill")
    lines[marker:marker] = rendered
    return lines


def _assert_no_template_placeholders(text: str) -> None:
    stripped = re.sub(r"<!--[\s\S]*?-->", "", text)
    leftover = re.findall(r"<[A-Za-z][^>]*>", stripped)
    if leftover:
        fail(f"unfilled placeholders remain: {leftover}")


def context(project: str, verification: str, pointers: list[str]) -> str:
    if not verification.strip():
        fail("context requires a non-empty verification step")
    lines = _context_base(pointers)
    # The project verifies its own way: keep only that form of the verification entry. The
    # harness form's continuation lines carry the instruction to switch forms, so it goes too.
    lines = drop_bullet(lines, "- **Verification** — `<command>`")
    raw = "\n".join(lines)
    placeholder_re = r"<each command or\s+step, with what it covers>"
    template_only, filled = re.subn(placeholder_re, "VERIFICATION_SENTINEL", raw)
    if filled != 1:
        fail("no own-way verification placeholder to fill")
    _assert_no_template_placeholders(template_only)
    text = re.sub(placeholder_re, lambda _: verification, raw, count=1)
    return f"# {project}\n\n{text}\n"


def harness_context(project: str, command: str, pointers: list[str]) -> str:
    if not command.strip():
        fail("harness-context requires a non-empty command")
    lines = _context_base(pointers)
    lines = drop_bullet(lines, "- **Verification** — how this project checks")
    text = "\n".join(lines)
    text, removed = re.subn(
        r"\s*<Where the harness setting is[\s\S]*?instead:>", "", text, count=1
    )
    if removed != 1:
        fail("no harness verification switch note to strip")
    if "<command>" not in text:
        fail("no <command> placeholder in harness verification bullet")
    _assert_no_template_placeholders(text.replace("<command>", "COMMAND_SENTINEL"))
    text = text.replace("<command>", command)
    return f"# {project}\n\n{text}\n"


def verify_tool(name: str) -> str:
    if name not in {"verify", "verify.mts"}:
        fail(f"verify-tool expects 'verify' or 'verify.mts', got {name!r}")
    return template(f"harness/{name}")


def skill(project: str, area: str, lines_file: str) -> str:
    shape = template("PRINCIPLES_SKILLS.md")
    body = fenced(shape, "---\nname: <area>-principles")
    principles = Path(lines_file).read_text(encoding="utf-8").strip()
    if not principles:
        fail("no principles in lines file")
    placeholders = (
        "- **<Short name>.** <principle> — <why>. Yields when <condition>.",
        "- <principle> — <why>. Yields when <condition>.",
    )
    placeholder = next((p for p in placeholders if p in body), None)
    if placeholder is None:
        fail("no principle placeholder in the skill shape")
    area, any_change = split_area(area)
    if any_change:
        desc, _ = any_change_phrases(shape)
        body, replaced = re.subn(
            r"^description: '[^']+'$",
            (
                f"description: '{title(area)} principles for <project>: "
                f"how its people want any change in this project carried out, and why. {desc}.'"
            ),
            body,
            count=1,
            flags=re.M,
        )
        if replaced != 1:
            fail("no description line in the skill shape")
        if body.count("calling <area> work done") != 1:
            fail("no closing-check work phrase in the skill shape")
        body = body.replace("calling <area> work done", "calling any change done", 1)
    rendered = (
        body.replace("<Area>", title(area))
        .replace("<area>", area)
        .replace("<project>", project)
    )
    if re.search(r"<[A-Za-z][^>]*>", rendered.replace(placeholder, "", 1)):
        fail("unfilled placeholders remain in the skill shape")
    return rendered.replace(placeholder, principles, 1) + "\n"


def conventions() -> str:
    """`docs/adr/CONVENTIONS.md` as setup-project's step 2 copies it from the ADR format."""
    default = source(ADR_FORMAT)
    opening = re.search(r"^Architecture Decision Records capture.*$", default, re.M)
    start = default.find("\n## When a decision deserves a record\n")
    if not opening or start < 0:
        fail(
            "the ADR format no longer has the opening sentence or the section copying resumes at"
        )
    body = re.sub(r"\n{3,}", "\n\n", BOUNDARY_COMMENT.sub("", default[start + 1 :]))
    return f"# ADR Conventions\n\n{opening.group(0)}\n\n{CONVENTIONS_GOVERN}\n\n{body.rstrip()}\n"


def accepted(area: str, met: list[str], *, other_sides: list[str] | None = None) -> str:
    text = template(f"starter-principles/{area}.md")
    if "## Lines" not in text:
        fail(f"no '## Lines' in the {area} starter set")
    lines = text.split("## Lines", 1)[1].splitlines()
    conditional = re.compile(r"^- Only where ([^:]+): (.*)$")
    choice_topic = re.compile(r"^Choice — ([^.]+)\.")
    requested_other = set(other_sides or [])
    matched_other: set[str] = set()
    seen: set[str] = set()
    out: list[str] = []
    for i, line in enumerate(lines):
        if not line.startswith("- "):
            continue
        entry = line[2:]
        found = conditional.match(line)
        if found:
            seen.add(found.group(1))
            if found.group(1) not in met:
                continue
            entry = found.group(2)
        if entry.startswith("Choice — "):
            topic_match = choice_topic.match(entry)
            topic = topic_match.group(1) if topic_match else ""
            use_other = topic in requested_other
            if use_other:
                matched_other.add(topic)
            side_prefix = "  - Other side: " if use_other else "  - Default side: "
            side_label = "other side" if use_other else "default side"
            children = itertools.takewhile(lambda s: s.startswith("  "), lines[i + 1 :])
            side = next((s for s in children if s.startswith(side_prefix)), None)
            if side is None:
                fail(f"a choice in the {area} starter set has no {side_label}")
            entry = side[len(side_prefix) :]
        out.append("- " + entry)
    unknown = [c for c in met if c not in seen]
    if unknown:
        fail(f"no {area} starter line has the condition {unknown[0]!r}")
    unknown_choices = [c for c in (other_sides or []) if c not in matched_other]
    if unknown_choices:
        fail(f"no {area} starter choice matches {unknown_choices[0]!r}")
    if not out:
        fail(f"the {area} starter set gave no lines")
    return "\n".join(out) + "\n"


def main(argv: list[str]) -> None:
    if len(argv) >= 3 and argv[0] == "context":
        print(context(argv[1], argv[2], argv[3:]), end="")
    elif len(argv) >= 3 and argv[0] == "harness-context":
        print(harness_context(argv[1], argv[2], argv[3:]), end="")
    elif len(argv) == 2 and argv[0] == "verify-tool":
        print(verify_tool(argv[1]), end="")
    elif len(argv) == 4 and argv[0] == "skill":
        print(skill(argv[1], argv[2], argv[3]), end="")
    elif argv == ["conventions"]:
        print(conventions(), end="")
    elif len(argv) >= 2 and argv[0] == "accepted":
        other_sides: list[str] = []
        idx = 1
        while idx < len(argv) and argv[idx] == "--other-side":
            if idx + 1 >= len(argv):
                fail(__doc__.split("\n\n")[2])
            other_sides.append(argv[idx + 1])
            idx += 2
        if idx >= len(argv):
            fail(__doc__.split("\n\n")[2])
        print(accepted(argv[idx], argv[idx + 1 :], other_sides=other_sides), end="")
    else:
        fail(__doc__.split("\n\n")[2])


if __name__ == "__main__":
    main(sys.argv[1:])
