"""The commit rule both drive scripts owe a scaffold, as one case table their tests share.

A drive commits only what the scaffold left uncommitted, or an empty first commit where the scaffold
made none, so a scaffold that commits its own work keeps that commit as HEAD and a prompt that
reviews `git show HEAD` reviews the change rather than an empty commit stacked on it.
"""

from __future__ import annotations

import pytest

COMMIT = (
    'git -c user.name=Sam -c user.email=sam@example.test commit -qm "fix: the change"\n'
)

# Each case: the scaffold's script, the project's commit subjects newest first, and the files HEAD
# tracks.
SCAFFOLD_COMMITS = pytest.mark.parametrize(
    ("script", "subjects", "tracked"),
    [
        ("echo a > f\ngit add f\n" + COMMIT, ["fix: the change"], ["f"]),
        ("echo b > g\n", ["scaffold"], ["g"]),
        (
            "echo a > f\ngit add f\n" + COMMIT + "echo c > h\n",
            ["scaffold", "fix: the change"],
            ["f", "h"],
        ),
        ("true\n", ["scaffold"], []),
    ],
    ids=["commits-its-work", "leaves-files", "commits-then-leaves-files", "empty"],
)
