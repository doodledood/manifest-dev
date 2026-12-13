"""Drives walk-pr's canvas reference shell in headless Chromium.

The shell is code every canvas walk copies (`walk-pr/references/CANVAS_MODE.md` → *The
reference shell*), so its interaction rules are checked by running it, not by reading it:
`tests/fixtures/walk-pr-canvas/drive-canvas.mjs` presses keys and clicks as a reviewer would and
reads the page state and the copied review bundle.
"""

from __future__ import annotations

import subprocess
from pathlib import Path

import pytest

from tests.render import node, playwright_dir

ROOT = Path(__file__).resolve().parents[1]
DRIVE = ROOT / "tests/fixtures/walk-pr-canvas/drive-canvas.mjs"


# Partly holds docs/adr/20260730-walk-pr-attention-contract-picture-not-document.md.
@pytest.mark.browser
def test_canvas_shell_interactions() -> None:
    result = subprocess.run(
        [node(), str(DRIVE), playwright_dir()],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=False,
        timeout=180,
    )
    assert result.returncode == 0, result.stdout + result.stderr
