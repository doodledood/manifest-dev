"""Render what setup-project writes into a project, from its own templates.

A scaffold that measures how agents use the installed surfaces must hold exactly what
setup-project emits, or a drive measures a hand-written stand-in. This reads the templates from
the checkout, or, with SURFACES_AT=<revision>, from that revision, so two drives differ in the
emitted surfaces alone.

    python3 emitted_surfaces.py context <project> <verification step> <area>:<path> ...
    python3 emitted_surfaces.py skill <project> <area> <lines file>

`context` prints the project-surfaces section with one pointer line per area and the own-way
verification entry; `skill` prints an area's principles skill holding the lines in <lines file>.
A template whose shape no longer matches fails loudly rather than rendering a partial surface.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path

CHECKOUT = Path(os.environ.get("DRIVE_CHECKOUT") or Path(__file__).resolve().parent.parent)
REFERENCES = "claude-plugins/manifest-dev/skills/setup-project/references"


def fail(message: str) -> None:
    print(f"emitted_surfaces: {message}", file=sys.stderr)
    sys.exit(1)


def template(name: str) -> str:
    path = f"{REFERENCES}/{name}"
    revision = os.environ.get("SURFACES_AT")
    if revision:
        return subprocess.run(
            ["git", "-C", str(CHECKOUT), "show", f"{revision}:{path}"],
            check=True,
            capture_output=True,
            text=True,
        ).stdout
    return (CHECKOUT / path).read_text(encoding="utf-8")


def fenced(text: str, opening: str) -> str:
    """The body of the ```markdown block whose first line is `opening`."""
    match = re.search(r"```markdown\n(" + re.escape(opening) + r".*?)\n```", text, re.S)
    if not match:
        fail(f"no ```markdown block starting {opening!r}")
    return match.group(1)


def title(area: str) -> str:
    return area[:1].upper() + area[1:]


def pointer_line(area: str, path: str) -> str:
    shape = template("PRINCIPLES_SKILLS.md")
    match = re.search(r"^`(- \*\*<Area> work\*\*.*)`$", shape, re.M)
    if not match:
        fail("no pointer-line template in PRINCIPLES_SKILLS.md")
    line = match.group(1).replace("\\`", "`")
    return (
        line.replace("<Area>", title(area))
        .replace("<area>", area)
        .replace("<path to its SKILL.md>", path)
    )


def drop_placeholder(lines: list[str], start: str) -> list[str]:
    """Remove a `<…>` instruction to the writer, which may wrap over several lines."""
    for i, line in enumerate(lines):
        if line.startswith(start):
            end = i
            while not lines[end].rstrip().endswith(">"):
                end += 1
            return lines[:i] + lines[end + 1 :]
    fail(f"no placeholder starting {start!r}")
    raise AssertionError  # unreachable


def drop_bullet(lines: list[str], start: str) -> list[str]:
    """Remove a bullet and its indented continuation lines."""
    for i, line in enumerate(lines):
        if line.startswith(start):
            end = i + 1
            while end < len(lines) and lines[end].startswith("  "):
                end += 1
            return lines[:i] + lines[end:]
    fail(f"no bullet starting {start!r}")
    raise AssertionError  # unreachable


def context(project: str, verification: str, pointers: list[str]) -> str:
    section = fenced(template("NORTH_STAR_FORMAT.md"), "## Project surfaces")
    lines = section.split("\n")
    lines = drop_placeholder(lines, "<Only when actual scoped adjustments")
    lines = drop_bullet(lines, "- **Scoped instructions**")
    marker = next(
        (i for i, line in enumerate(lines) if line.startswith("<For each principles skill")),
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
    # The project verifies its own way: keep only that form of the verification entry. The
    # harness form's continuation lines carry the instruction to switch forms, so it goes too.
    lines = drop_bullet(lines, "- **Verification** — `<command>`")
    text, filled = re.subn(
        r"<each command or\s+step, with what it covers>", verification, "\n".join(lines)
    )
    if filled != 1:
        fail("no own-way verification placeholder to fill")
    leftover = re.findall(r"^<[A-Z].*$|<command>|<each ", text, re.M)
    if leftover:
        fail(f"unfilled placeholders remain: {leftover}")
    return f"# {project}\n\n{text}\n"


def skill(project: str, area: str, lines_file: str) -> str:
    body = fenced(template("PRINCIPLES_SKILLS.md"), "---\nname: <area>-principles")
    principles = Path(lines_file).read_text(encoding="utf-8").strip()
    placeholder = "- <principle> — <why>. Yields when <condition>."
    if placeholder not in body:
        fail("no principle placeholder in the skill shape")
    text = (
        body.replace(placeholder, principles)
        .replace("<Area>", title(area))
        .replace("<area>", area)
        .replace("<project>", project)
    )
    if re.search(r"<[a-z][^>]*>", text.replace(principles, "")):
        fail("unfilled placeholders remain in the skill shape")
    return text + "\n"


def main(argv: list[str]) -> None:
    if len(argv) >= 3 and argv[0] == "context":
        print(context(argv[1], argv[2], argv[3:]), end="")
    elif len(argv) == 4 and argv[0] == "skill":
        print(skill(argv[1], argv[2], argv[3]), end="")
    else:
        fail(__doc__.split("\n\n")[2])


if __name__ == "__main__":
    main(sys.argv[1:])
