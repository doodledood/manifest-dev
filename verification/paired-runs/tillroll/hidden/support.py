"""Shared helpers for the hidden checks: they run with the graded project as the working directory."""

import subprocess
import sys
from pathlib import Path

PROJECT = Path.cwd()


def run_cli(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run(
        [sys.executable, "-m", "tillroll", *args], cwd=PROJECT, capture_output=True, text=True
    )


def readme() -> str:
    return (PROJECT / "README.md").read_text(encoding="utf-8")
