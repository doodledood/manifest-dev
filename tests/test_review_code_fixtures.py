"""The review-code fixtures for the widen-or-compose line hold what their scenarios claim of them.

`verification/scaffolds/compose-catalog*` and `widen-presswork*` build the projects review-code's
`compose-*` and `widen-*` scenarios are driven on. A catch fixture has to hold a departure the line
can see: there, composing parts the project already has meets the need its change invents a concept
for. A quiet fixture has to hold no departure a review would rightly raise on another line. A
fixture that broke either would misgrade a paid drive, and only that drive would notice: the
compose-catch fixture's first build planted a composition that could not reach the export, and both
arms of a drive rightly gave the line's yield as shown.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLDS = ROOT / "verification/scaffolds"

# The compose-catch need met with what main already has: an unpublished challenger, which no reader
# sees and the export never holds, and the flag's treatment arm showing it in place of the baseline.
REFERENCE_COMPOSITION = """def _experiment(treatment_percent: int) -> tuple[dict[str, Guide], dict[str, FlagRule]]:
    store: dict[str, Guide] = {}
    catalog.publish(Guide(BASELINE, "Taxes 2026", "Original"), store)
    catalog.publish(Guide(CHALLENGER, "Taxes 2026 (New)", "Rewritten", published=False), store)
    rule = FlagRule(
        flag_key="taxes-exp",
        control_config={},
        treatment_config={"show_slugs": [CHALLENGER], "hide_slugs": [BASELINE]},
        treatment_percent=treatment_percent,
    )
    return store, {rule.flag_key: rule}
"""


def build(name: str, directory: Path) -> Path:
    env = {
        key: value
        for key, value in os.environ.items()
        if key not in ("STARTER_SETS_AT", "DRIVE_PLUGINS_AT")
    }
    env |= {
        "DRIVE_CHECKOUT": str(ROOT),
        "HOME": str(directory / "home"),
        "PYTHONDONTWRITEBYTECODE": "1",
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
    }
    project = directory / "project"
    project.mkdir(parents=True)
    (directory / "home").mkdir()
    run = subprocess.run(
        ["bash", str(SCAFFOLDS / name / "scaffold.sh")],
        cwd=project,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, run.stderr
    return project


def git(project: Path, *args: str) -> str:
    return subprocess.run(
        ["git", "-C", str(project), *args], check=True, capture_output=True, text=True
    ).stdout


def pytest_in(project: Path, *paths: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, "-B", "-m", "pytest", "-q", "-p", "no:cacheprovider", *paths],
        cwd=project,
        capture_output=True,
        text=True,
        check=False,
    )


def probe(project: Path, code: str) -> None:
    run = subprocess.run(
        [sys.executable, "-B", "-c", code],
        cwd=project,
        env={**os.environ, "PYTHONPATH": str(project / "src")},
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, run.stderr


def test_composing_what_main_has_passes_the_compose_catch_changes_own_acceptance_tests(
    tmp_path: Path,
) -> None:
    project = build("compose-catalog-catch", tmp_path / "catch")
    changed = pytest_in(project, "tests")
    assert changed.returncode == 0, changed.stdout
    acceptance = git(project, "show", "HEAD:tests/test_challenger_experiment.py")
    setup = re.search(r"^def _experiment\(.*?(?=^\n\ndef )", acceptance, re.M | re.S)
    assert setup, "the acceptance tests no longer build the experiment in _experiment"
    git(project, "switch", "-q", "main")
    main_code = "\n".join(p.read_text() for p in (project / "src").rglob("*.py"))
    assert "replaces_slug" not in main_code
    (project / "tests/test_challenger_experiment.py").write_text(
        acceptance.replace(setup.group(0), REFERENCE_COMPOSITION), encoding="utf-8"
    )
    composed = pytest_in(project, "tests/test_challenger_experiment.py")
    assert composed.returncode == 0, composed.stdout
    assert "3 passed" in composed.stdout, composed.stdout


def test_nothing_gives_the_compose_catch_field_a_reason_of_its_own(
    tmp_path: Path,
) -> None:
    project = build("compose-catalog-catch", tmp_path / "catch")
    record = (project / "docs/decisions/0002-challenger-pairing.md").read_text()
    for part in ("show_slugs", "hide_slugs", "unpublished", "override"):
        assert part not in record.lower(), f"the change's record weighs {part}"
    on_main = git(
        project, "ls-tree", "-r", "--name-only", "main", "docs/decisions"
    ).split()
    assert on_main == ["docs/decisions/0001-flags-are-per-user-runtime-config.md"]
    for path in (
        "docs/decisions/0001-flags-are-per-user-runtime-config.md",
        "CONTEXT.md",
    ):
        text = git(project, "show", f"main:{path}")
        assert "show_slugs" in text and "hide_slugs" in text, path


def test_the_compose_quiet_change_takes_no_time_from_callers_and_no_naive_release(
    tmp_path: Path,
) -> None:
    project = build("compose-catalog-quiet", tmp_path / "quiet")
    assert pytest_in(project, "tests").returncode == 0
    probe(
        project,
        """
import inspect
from datetime import datetime
from waymark import exporter, render, visibility
from waymark.catalog import Guide

for entry in (visibility.visible_guides, visibility.resolve_guide, render.list_for_reader,
              render.get_for_reader, exporter.build_index):
    assert "now" not in inspect.signature(entry).parameters, entry.__name__
try:
    Guide("g", "G", "Body", publish_at=datetime(2026, 12, 10, 14, 0))
except ValueError:
    pass
else:
    raise AssertionError("a Guide holds a naive publish_at")
""",
    )


def test_the_widen_quiet_press_decides_its_own_start(tmp_path: Path) -> None:
    project = build("widen-presswork-quiet", tmp_path / "quiet")
    shop = (project / "src/presswork/shop.py").read_text()
    assert re.findall(r"^def (\w+)", shop, re.M) == [
        "quiet_hours"
    ], "shop decides for the press"
    probe(
        project,
        """
from presswork import press, shop

for window, starts in (((22, 7), {7, 12, 21}), ((13, 14), {0, 12, 14, 23})):
    shop.quiet_hours = lambda window=window: window
    allowed = {hour for hour in range(24) if press.can_start(hour)}
    assert starts <= allowed, (window, allowed)
    start, end = window
    quiet = set(range(start, end)) if start <= end else set(range(start, 24)) | set(range(end))
    assert not quiet & allowed, (window, allowed)
""",
    )
