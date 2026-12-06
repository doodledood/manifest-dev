"""Build a scaffold that links Playwright, and render its pages with a script, for fixture tests.

A test skips only where this machine cannot render: no Node, no Playwright, or a browser that will
not launch, which a render script reports by exiting with `CANNOT_LAUNCH`. Any other failure of the
script fails the test, and so does a configured `DESIGN_TOOLS_PLAYWRIGHT` that cannot render.
"""

from __future__ import annotations

import json
import os
import subprocess
from pathlib import Path
from typing import Any, NoReturn

import pytest

from tests.node import real_node

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLDS = ROOT / "verification/scaffolds"
DESIGN_CHECK = (
    ROOT / "claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs"
)
CANNOT_LAUNCH = 3
# What design-check prints when it could not render, so its other output proves nothing.
DESIGN_CHECK_CANNOT_RENDER = ("Playwright not available", "render checks failed to run")


def cannot_render(reason: str) -> NoReturn:
    """Skip a test this machine cannot render, unless rendering was configured: then fail it."""
    if os.environ.get("DESIGN_TOOLS_PLAYWRIGHT"):
        pytest.fail("Configured render capability failed: " + reason)
    pytest.skip("Render capability unavailable: " + reason)


def node() -> str:
    """Return the real Node executable, or skip the test when this machine has none."""
    found = real_node()
    if found is None:
        cannot_render("Node unavailable")
    return found


def playwright_dir() -> str:
    """Return Playwright's package directory: the configured one, or the one Node resolves."""
    configured = os.environ.get("DESIGN_TOOLS_PLAYWRIGHT")
    if configured:
        return configured
    found = subprocess.run(
        [
            node(),
            "-p",
            "require('path').dirname(require.resolve('playwright/package.json'))",
        ],
        capture_output=True,
        text=True,
        check=False,
    )
    if found.returncode != 0:
        cannot_render("Playwright unavailable; set DESIGN_TOOLS_PLAYWRIGHT to render")
    return found.stdout.strip()


def stub_playwright(directory: Path) -> str:
    """Make a stand-in Playwright module, enough for a scaffold built only to read its files."""
    module = directory / "playwright"
    module.mkdir(parents=True)
    (module / "package.json").write_text('{"name": "playwright"}\n', encoding="utf-8")
    return str(module)


def build_scaffold(scaffold: str, directory: Path, playwright: str) -> None:
    """Build `verification/scaffolds/<scaffold>` in `directory`, linking `playwright` into it."""
    run_scaffold(SCAFFOLDS / scaffold / "scaffold.sh", directory, playwright)


def run_scaffold(script: Path, directory: Path, playwright: str) -> None:
    """Run a scaffold script in `directory`, linking `playwright` into the project it writes.

    It gets the checkout as `DRIVE_CHECKOUT`, as a drive gives it, for a scaffold that copies a
    shipped file into its project.
    """
    run = subprocess.run(
        ["bash", str(script)],
        cwd=directory,
        env={
            **os.environ,
            "DESIGN_TOOLS_PLAYWRIGHT": playwright,
            "DRIVE_CHECKOUT": str(ROOT),
        },
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, run.stderr


def render(script: Path, playwright: str, *args: str) -> Any:
    """Run a render script as `node SCRIPT PLAYWRIGHT ARGS...` and return the JSON it prints."""
    run = subprocess.run(
        [node(), str(script), playwright, *args],
        capture_output=True,
        text=True,
        check=False,
        timeout=120,
    )
    if run.returncode == CANNOT_LAUNCH:
        cannot_render("the browser did not launch: " + run.stderr[-300:])
    assert run.returncode == 0, run.stderr
    return json.loads(run.stdout)


class Seen(dict[str, Any]):
    """What a render script recorded; a missing key names the step that failed before recording it."""

    def __missing__(self, key: str) -> Any:
        raise AssertionError(
            f"{key!r} was not recorded; failed steps: {self.get('failed')}"
        )


def design_check(project: Path, page: Path) -> str:
    """Run design-check on `page` inside `project` and return its report, skipping as above."""
    run = subprocess.run(
        [node(), str(DESIGN_CHECK), str(page.relative_to(project))],
        cwd=project,
        capture_output=True,
        text=True,
        check=False,
        timeout=120,
    )
    assert run.returncode == 0, run.stderr
    if any(sign in run.stdout for sign in DESIGN_CHECK_CANNOT_RENDER):
        cannot_render(run.stdout)
    return run.stdout
