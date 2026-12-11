"""Render what setup-project writes into a project, from its own templates.

A scaffold that measures how agents use the installed surfaces must hold exactly what
setup-project emits, or a drive measures a hand-written stand-in. This reads the templates from
the checkout, or, with SURFACES_AT=<revision>, from that revision, so two drives differ in the
emitted surfaces alone.

    python3 emitted_surfaces.py context <project> <verification step> <area>:<path> ...
    python3 emitted_surfaces.py skill <project> <area> <lines file>
    python3 emitted_surfaces.py conventions

`context` prints the project-surfaces section with one pointer line per area and the own-way
verification entry; `skill` prints an area's principles skill holding the lines in <lines file>;
`conventions` prints `docs/adr/CONVENTIONS.md` as setup-project installs it from the shipped ADR
format. An area written with a trailing `+`, such as `working-practice+`, is one whose skill is
about how any change is made, which the templates word differently.
A template whose shape no longer matches fails loudly rather than rendering a partial surface.
"""

from __future__ import annotations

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


def context(project: str, verification: str, pointers: list[str]) -> str:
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
        body = body.replace(
            "Before calling <area> work done,", "Before calling any change done,"
        )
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


def main(argv: list[str]) -> None:
    if len(argv) >= 3 and argv[0] == "context":
        print(context(argv[1], argv[2], argv[3:]), end="")
    elif len(argv) == 4 and argv[0] == "skill":
        print(skill(argv[1], argv[2], argv[3]), end="")
    elif argv == ["conventions"]:
        print(conventions(), end="")
    else:
        fail(__doc__.split("\n\n")[2])


if __name__ == "__main__":
    main(sys.argv[1:])
