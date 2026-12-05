"""Locate the real Node binary, and Playwright for tests that render pages in a browser."""

from __future__ import annotations

import os
import shutil
import subprocess

import pytest


def real_node() -> str | None:
    """Return the real Node executable path, unwrapping PATH-dependent shims."""
    node = shutil.which("node")
    if node is None:
        return None
    try:
        probe = subprocess.run(
            [node, "-p", "process.execPath"],
            capture_output=True,
            text=True,
            check=False,
            timeout=10,
        )
    except (OSError, subprocess.TimeoutExpired):
        return node
    resolved = probe.stdout.strip()
    return resolved if probe.returncode == 0 and resolved else node


def playwright_dir() -> str:
    """Return Playwright's package directory, or skip the test when this machine has none.

    A configured `DESIGN_TOOLS_PLAYWRIGHT` is returned as given, so a test that then cannot render
    with it fails rather than skips.
    """
    configured = os.environ.get("DESIGN_TOOLS_PLAYWRIGHT")
    if configured:
        return configured
    node = real_node()
    if node is None:
        pytest.skip("Node unavailable")
    found = subprocess.run(
        [node, "-p", "require('path').dirname(require.resolve('playwright/package.json'))"],
        capture_output=True,
        text=True,
        check=False,
    )
    if found.returncode != 0:
        pytest.skip("Playwright unavailable; set DESIGN_TOOLS_PLAYWRIGHT to render")
    return found.stdout.strip()
