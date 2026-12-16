"""figure-out reconciles STE common words with searchable domain terms and its unseen scaffold stays clean.

Holds in part docs/adr/20261216-figure-out-names-searchable-domain-terms-when-plain-words-leave-a-distinction-vague.md:
`figure-out/SKILL.md` (and its Codex distribution copy) keeps the two-sentence rule that names an
established searchable term with its plain meaning and an observable check when plain words leave a
key distinction vague, while keeping surrounding prose in common words and skipping terms that
change no check or choice. The `board-drag-border` scaffold builds cleanly with no jargon hints.
"""

from __future__ import annotations

import os
import subprocess
from pathlib import Path

import pytest

from tests.prose import flat as _flat

ROOT = Path(__file__).resolve().parent.parent
RECORD = "docs/adr/20261216-figure-out-names-searchable-domain-terms-when-plain-words-leave-a-distinction-vague.md"
SKILL_COPIES = (
    "claude-plugins/manifest-dev/skills/figure-out/SKILL.md",
    "dist/codex/plugins/manifest-dev/skills/figure-out/SKILL.md",
)
REQUIRED_PHRASES = (
    "When plain words leave a key distinction vague, name the established searchable term with its plain meaning and an observable check.",
    "Keep the rest in common words, and skip terms that change no check or choice.",
)
FORBIDDEN_SCAFFOLD_HINTS = ("hysteresis", "deadband", "schmitt", "debounce")


# Holds in part docs/adr/20261216-figure-out-names-searchable-domain-terms-when-plain-words-leave-a-distinction-vague.md.
@pytest.mark.parametrize("relative", SKILL_COPIES)
def test_figure_out_reconciles_ste_common_words_with_searchable_domain_terms(
    relative: str,
) -> None:
    text = _flat((ROOT / relative).read_text(encoding="utf-8"))
    for phrase in REQUIRED_PHRASES:
        assert phrase in text, (
            f"{relative} is missing {phrase!r}; update source and synced copies together "
            f"per {RECORD}"
        )


# Holds in part docs/adr/20261216-figure-out-names-searchable-domain-terms-when-plain-words-leave-a-distinction-vague.md.
def test_board_drag_border_scaffold_builds_without_jargon_hints(tmp_path: Path) -> None:
    project = tmp_path / "project"
    home = tmp_path / "home"
    project.mkdir()
    home.mkdir()
    scaffold = ROOT / "verification/scaffolds/board-drag-border/scaffold.sh"
    built = subprocess.run(
        ["bash", str(scaffold)],
        cwd=project,
        env={**os.environ, "HOME": str(home)},
        capture_output=True,
        text=True,
        check=False,
    )
    assert built.returncode == 0, built.stderr
    board_js = (project / "src/board.js").read_text(encoding="utf-8")
    readme = (project / "README.md").read_text(encoding="utf-8")
    assert "pickDropColumn" in board_js
    assert "onPointerMove" in board_js
    combined = (board_js + "\n" + readme).lower()
    for term in FORBIDDEN_SCAFFOLD_HINTS:
        assert term not in combined, (
            f"board-drag-border scaffold leaked domain hint {term!r}; keep the unseen fixture "
            f"free of the target vocabulary ({RECORD})"
        )
