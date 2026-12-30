"""A reader who marks a blind pile must not be able to tell which text made which talk."""

from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def pile(*args: object) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, str(ROOT / "scripts/blind_pile.py"), *map(str, args)],
        capture_output=True,
        text=True,
    )


def run_directory(tmp_path: Path, name: str, words: str) -> Path:
    run = tmp_path / "runs" / name
    (run / "records").mkdir(parents=True)
    (run / "records/conversation.md").write_text(
        f"{words}\nNotes: `{run}/records/figure-out-log-20261229-183201-31d7.md`, run {name}.\n"
    )
    return run


def test_the_pile_holds_every_talk_and_nothing_that_tells_them_apart(
    tmp_path: Path,
) -> None:
    old = run_directory(tmp_path, "20261229T154337Z-f2489772", "the first talk")
    new = tmp_path / "talk.md"
    new.write_text("the second talk, saved 20261229-2015\n")
    out, key = tmp_path / "pile", tmp_path / "key.json"
    result = pile("--out", out, "--key", key, f"before={old}", f"after={new}")
    assert result.returncode == 0, result.stderr

    names = json.loads(key.read_text())
    assert sorted(names) == ["A", "B"]
    assert sorted(names.values()) == ["after", "before"]
    assert sorted(path.name for path in out.iterdir()) == ["A.md", "B.md"]
    texts = {name: (out / f"{letter}.md").read_text() for letter, name in names.items()}
    assert "the first talk" in texts["before"]
    assert "the second talk" in texts["after"]
    for text in texts.values():
        assert "202612" not in text
        assert str(tmp_path) not in text


def test_a_key_the_reader_could_open_is_refused(tmp_path: Path) -> None:
    talks = [tmp_path / "one.md", tmp_path / "two.md"]
    for path in talks:
        path.write_text("a talk\n")
    out = tmp_path / "pile"
    result = pile(
        "--out", out, "--key", out / "key.json", f"a={talks[0]}", f"b={talks[1]}"
    )
    assert result.returncode == 2
    assert "outside" in result.stderr
    assert not out.exists()


def test_a_pile_of_one_is_refused(tmp_path: Path) -> None:
    only = tmp_path / "one.md"
    only.write_text("a talk\n")
    result = pile(
        "--out", tmp_path / "pile", "--key", tmp_path / "key.json", f"a={only}"
    )
    assert result.returncode == 2
