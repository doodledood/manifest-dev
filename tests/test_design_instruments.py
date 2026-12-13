"""Public CLI and observation regressions for optional design instruments.

The browser group runs the development capture cases separately.
DESIGN_TOOLS_TEST_IMAGES=1 requires the native Pillow image case. The shipped
runtime itself has no browser dependency.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

from tests.render import node, playwright_dir

ROOT = Path(__file__).resolve().parents[1]


# Holds the decision in docs/adr/20261007-design-exposes-optional-instruments-with-bounded-evidence.md.
@pytest.mark.parametrize(
    "browser", [False, pytest.param(True, marks=pytest.mark.browser)]
)
def test_optional_instruments_contract(browser: bool) -> None:
    env = os.environ.copy()
    env.setdefault("DESIGN_TOOLS_PYTHON", sys.executable)
    env["DESIGN_TOOLS_TEST_BROWSER"] = "only" if browser else "0"
    if browser:
        env["DESIGN_TOOLS_PLAYWRIGHT"] = playwright_dir()
    result = subprocess.run(
        [
            node(),
            "--test",
            *(["--test-only"] if browser else []),
            "--test-reporter=tap",
            "tests/fixtures/design-instruments/test-instruments.mjs",
        ],
        cwd=ROOT,
        env=env,
        capture_output=True,
        text=True,
        check=False,
        timeout=180,
    )
    assert result.returncode == 0, result.stdout + result.stderr
    assert "# fail 0" in result.stdout
    assert re.search(r"# pass [1-9]", result.stdout), result.stdout
    if browser:
        assert "# skipped 0" in result.stdout, result.stdout
    elif env.get("DESIGN_TOOLS_TEST_IMAGES") == "1":
        assert re.search(
            r"^ok \d+ - native raster decoding .*provenance$",
            result.stdout,
            re.MULTILINE,
        ), result.stdout


def test_optional_instruments_javascript_parses() -> None:
    executable = node()
    scripts = list(
        (ROOT / "claude-plugins/manifest-dev/skills/design/scripts").glob("*.mjs")
    ) + list((ROOT / "scripts/design-evals").glob("*.mjs"))
    for script in scripts:
        result = subprocess.run(
            [executable, "--check", str(script)],
            capture_output=True,
            text=True,
            check=False,
        )
        assert result.returncode == 0, result.stderr
