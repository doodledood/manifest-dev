"""
Every pointer a shipped file makes to a named section of another shipped file resolves.

A pointer is written `FILE.md` → *Section*, with `FILE.md`'s *Section* accepted as the
same thing. The section must still exist in the target as a heading or as a bold
paragraph lead (`**Section.**`). A section renamed without its pointers updated sends the
reader to text that no longer exists, and nothing else notices.

A path written from the file it sits in — one starting `./` or `../` — is read from that file's
own folder, as its reader follows it, so it must resolve there and nowhere else. A bare name such
as `ADR_FORMAT.md` is looked for in that folder and the ones above it. Every relative path a
shipped file writes in backticks or as a link target must resolve the same way, pointer or not.
"""

from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).parent.parent
PLUGINS = ROOT / "claude-plugins"

POINTER = re.compile(r"`?([\w./-]+\.md)`?(?:'s| →)\s+\*([A-Z][^*]{2,80})\*")
RELATIVE = re.compile(r"`(\.\.?/[^`\s]+)`|\]\((\.\.?/[^)\s#]+)")


def shipped_markdown() -> list[Path]:
    return sorted(p for p in PLUGINS.rglob("*.md") if "evals" not in p.parts)


def resolve(source: Path, target: str) -> Path | None:
    if target.startswith(("./", "../")):
        candidate = source.parent / target
        return candidate if candidate.is_file() else None
    for base in (source.parent, *source.parents):
        candidate = base / target
        if candidate.is_file():
            return candidate
        if base == PLUGINS:
            break
    return None


def has_section(text: str, title: str) -> bool:
    name = re.escape(" ".join(title.split()))
    heading = re.compile(rf"^#+ {name}\s*$", re.MULTILINE)
    flat_text = " ".join(text.split())
    lead = re.compile(rf"\*\*{name}\.?\*\*")
    return bool(heading.search(text) or lead.search(flat_text))


POINTERS = [
    (source, match.group(1), " ".join(match.group(2).split()))
    for source in shipped_markdown()
    for match in POINTER.finditer(source.read_text())
]


def test_pointers_are_found() -> None:
    assert POINTERS, "the pointer pattern no longer matches anything; check POINTER"


def test_every_pointer_resolves() -> None:
    broken = []
    for source, target, title in POINTERS:
        where = source.relative_to(ROOT)
        resolved = resolve(source, target)
        if resolved is None:
            broken.append(f"{where} points to missing {target}")
        elif not has_section(resolved.read_text(), title):
            broken.append(
                f"{where} points to *{title}* in {resolved.relative_to(ROOT)}, "
                "which has no such heading or bold lead"
            )
    assert not broken, "\n".join(broken)


def test_every_relative_path_resolves_from_its_own_file() -> None:
    broken = [
        f"{source.relative_to(ROOT)} writes {target}, which is not there from its own folder"
        for source in shipped_markdown()
        for match in RELATIVE.finditer(source.read_text())
        for target in [match.group(1) or match.group(2)]
        if not (source.parent / target.split("#")[0]).exists()
    ]
    assert not broken, "\n".join(broken)
