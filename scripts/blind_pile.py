#!/usr/bin/env python3
"""Shuffle finished conversations into a folder for a reader who must not know which text made which.

    python3 scripts/blind_pile.py --out FOLDER --key FILE NAME=PATH NAME=PATH ...

PATH is a run directory that `scripts/native_drive.py` prepared, with the whole talk in
`records/conversation.md`, or a file. Each one is copied to FOLDER as `A.md`, `B.md` and so on, in
random order, with run folders and clock stamps taken out. FILE gets the letters and their names; it
has to lie outside FOLDER, which is all the reader is given. The rules to mark by, and a talk known to
be bad, are the caller's to add.
"""

from __future__ import annotations

import argparse
import json
import random
import re
import string
from pathlib import Path

STAMP = re.compile(r"\b20\d{6}[T-]?\d{4,6}Z?(?:-[0-9a-f]{4,8})?\b")


def talk(path: Path) -> str:
    text = (path / "records/conversation.md" if path.is_dir() else path).read_text()
    if path.is_dir():
        text = text.replace(str(path.resolve()), "<run>").replace(
            path.resolve().name, "<run>"
        )
    return STAMP.sub("<stamp>", text)


def main() -> None:
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawTextHelpFormatter
    )
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--key", type=Path, required=True)
    parser.add_argument("talks", nargs="+", metavar="NAME=PATH")
    args = parser.parse_args()

    talks = [entry.partition("=") for entry in args.talks]
    names = [name for name, _, _ in talks]
    if not all(name and path for name, _, path in talks) or len(set(names)) < len(
        names
    ):
        parser.error("give every talk once, as NAME=PATH")
    if not 2 <= len(names) <= len(string.ascii_uppercase):
        parser.error("a pile takes 2 to 26 talks: one alone cannot be shuffled")
    if args.out.resolve() in args.key.resolve().parents:
        parser.error("the key must lie outside the folder the reader is given")
    texts = {name: talk(Path(path)) for name, _, path in talks}

    random.SystemRandom().shuffle(names)
    key = dict(zip(string.ascii_uppercase, names, strict=False))
    args.out.mkdir(parents=True)
    for letter, name in key.items():
        (args.out / f"{letter}.md").write_text(texts[name])
    args.key.write_text(json.dumps(key, indent=2) + "\n")


if __name__ == "__main__":
    main()
