"""Driver selection must work without a browser in the core suite."""

from pathlib import Path

import pytest

from tests import render


def test_a_configured_driver_wins_or_fails(
    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
) -> None:
    first = render.stub_playwright(tmp_path / "selected")
    second = render.stub_playwright(tmp_path / "other")
    monkeypatch.setenv("DESIGN_TOOLS_PLAYWRIGHT", second)
    monkeypatch.setenv("MANIFEST_DEV_PLAYWRIGHT", first)
    assert render.playwright_dir() == first
    monkeypatch.setenv("MANIFEST_DEV_PLAYWRIGHT", str(tmp_path / "missing/playwright"))
    with pytest.raises(pytest.fail.Exception, match="MANIFEST_DEV_PLAYWRIGHT"):
        render.playwright_dir()
    monkeypatch.delenv("MANIFEST_DEV_PLAYWRIGHT")
    assert render.playwright_dir() == second


def test_shared_module_precedes_the_setup_driver(
    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
) -> None:
    monkeypatch.setattr(render, "ROOT", tmp_path)
    for key in ("MANIFEST_DEV_PLAYWRIGHT", "DESIGN_TOOLS_PLAYWRIGHT"):
        monkeypatch.delenv(key, raising=False)
    modules = tmp_path / "shared modules"
    shared = render.stub_playwright(modules)
    monkeypatch.setenv("NODE_PATH", str(modules))
    driver = tmp_path / "scripts/node_modules/playwright-core"
    driver.mkdir(parents=True)
    (driver / "package.json").write_text('{"name": "playwright-core"}')
    assert Path(render.playwright_dir()).samefile(shared)
    monkeypatch.delenv("NODE_PATH")
    assert Path(render.playwright_dir()).samefile(driver)
