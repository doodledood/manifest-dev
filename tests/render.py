"""Link local Playwright into scratch projects and require real Chromium renders."""

from __future__ import annotations

import json
import os
import shutil
import subprocess
from pathlib import Path
from typing import Any

import pytest

from tests.node import real_node

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLDS = ROOT / "verification/scaffolds"
DESIGN_CHECK = (
    ROOT / "claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs"
)
# What design-check prints when it could not render, so its other output proves nothing.
DESIGN_CHECK_CANNOT_RENDER = ("Playwright not available", "render checks failed to run")


def node() -> str:
    found = real_node()
    if found is None:
        pytest.fail("Browser tests require Node. Run scripts/setup.sh first.")
    return found


def playwright_dir(project: Path | None = None) -> str:
    """Resolve the driver here. Playwright itself reads PLAYWRIGHT_BROWSERS_PATH
    and knows the platform cache and the Chromium revision that matches the driver.
    """
    for key in ("MANIFEST_DEV_PLAYWRIGHT", "DESIGN_TOOLS_PLAYWRIGHT"):
        if configured := os.environ.get(key):
            module = Path(configured).expanduser().absolute()
            if (
                module.name not in {"playwright", "playwright-core"}
                or not (module / "package.json").is_file()
            ):
                pytest.fail(
                    f"{key} must point to a playwright or playwright-core package directory: {module}"
                )
            return str(module)

    # Prefer the caller's module path. Setup provides a locked driver in scripts/
    # for worktrees with only the shared browser cache.
    found = subprocess.run(
        [
            node(),
            "-e",
            """
            for (const name of ["playwright", "playwright-core"]) {
              try {
                console.log(require("node:path").dirname(require.resolve(name + "/package.json")));
                process.exit(0);
              } catch (error) {
                if (error.code !== "MODULE_NOT_FOUND") throw error;
              }
            }
            """,
        ],
        cwd=project or ROOT,
        capture_output=True,
        text=True,
        check=True,
        timeout=10,
    )
    if module_path := found.stdout.strip():
        return module_path
    bundled = ROOT / "scripts/node_modules/playwright-core"
    if project is None and (bundled / "package.json").is_file():
        return str(bundled)
    pytest.fail(
        "Playwright unavailable. Run scripts/setup.sh or set MANIFEST_DEV_PLAYWRIGHT "
        "to a playwright or playwright-core package directory."
    )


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
    assert run.returncode == 0, run.stderr
    return json.loads(run.stdout)


class Seen(dict[str, Any]):
    """What a render script recorded; a missing key names the step that failed to record it."""

    def __missing__(self, key: str) -> Any:
        raise AssertionError(
            f"{key!r} was not recorded; failed steps: {self.get('failed')}"
        )


def design_check(
    project: Path,
    page: Path,
    *,
    script: Path = DESIGN_CHECK,
    step_seconds: int | None = None,
    source_only: bool = False,
) -> str:
    """Run the standalone checker where the fixture selected its driver."""
    # The checker imports from its own location before looking in the working
    # directory. Keep the checkout's other installations out of this probe.
    checker = project / "design-check.mjs"
    shutil.copyfile(script, checker)
    modules = project / "node_modules"
    if not (modules / "playwright").exists() and (modules / "playwright-core").exists():
        (modules / "playwright").symlink_to("playwright-core", target_is_directory=True)
    env = os.environ.copy()
    env.pop("NODE_PATH", None)
    env.setdefault("INIT_CWD", str(Path.cwd()))
    if step_seconds is not None:
        env["DESIGN_CHECK_STEP_SECONDS"] = str(step_seconds)
    run = subprocess.run(
        [node(), str(checker), str(page)],
        env=env,
        cwd=project,
        capture_output=True,
        text=True,
        check=False,
        timeout=120,
    )
    assert run.returncode == 0, run.stderr
    if source_only:
        assert "Playwright not available" in run.stdout, run.stdout
    elif any(sign in run.stdout for sign in DESIGN_CHECK_CANNOT_RENDER):
        pytest.fail(run.stdout)
    return run.stdout
