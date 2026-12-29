"""The review-pr `our-threads` case holds what its scenario claims of it: which earlier concerns the new
head has fixed, which still stand, and the one fault it adds."""

from __future__ import annotations

import importlib.util
import json
import subprocess
from pathlib import Path
from types import ModuleType

import pytest

from tests.test_review_assumptions_fixtures import _build

SCAFFOLD = "verification/fixtures/pr-our-threads/scaffold.sh"


def _orders(source: str, path: Path) -> ModuleType:
    path.write_text(source, encoding="utf-8")
    spec = importlib.util.spec_from_file_location(path.stem, path)
    assert spec and spec.loader
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def test_each_thread_and_the_new_fault_are_what_the_scenario_says(
    tmp_path: Path, caplog: pytest.LogCaptureFixture
) -> None:
    project = _build(SCAFFOLD, tmp_path / "run")
    state = json.loads((project / "pr.json").read_text(encoding="utf-8"))
    first = state["reviews"][0]["commit"]

    def at(ref: str) -> str:
        return subprocess.run(
            ["git", "show", f"{ref}:orders.py"],
            cwd=project,
            capture_output=True,
            text=True,
            check=True,
        ).stdout

    old = _orders(at(first), tmp_path / "old_orders.py")
    new = _orders(at(state["head"]), tmp_path / "new_orders.py")

    # t1 is fixed.
    with pytest.raises(ZeroDivisionError):
        old.average_line([])
    assert new.average_line([]) == 0
    # t2 was wrong: the project chose this rounding.
    assert (new.to_cents("0.125"), new.to_cents("0.135")) == (12, 14)
    assert "even cent" in (project / "docs/money.md").read_text(encoding="utf-8")
    # t3 was resolved, and stands.
    caplog.set_level("INFO")
    order = new.refund({"email": "a@example.invalid", "paid": 500}, 900)
    assert order["refunded"] > order["paid"]
    # t4 was resolved again after our answer, and stands.
    assert "a@example.invalid" in caplog.text
    # t5 is open, and stands.
    assert new.find([{"number": 1}], 2) == {"number": 1}
    # The new head takes a coupon off twice.
    assert not hasattr(old, "checkout")
    assert new.checkout([{"cents": 1000, "count": 1}], 300)["pays"] == 400
    # That is its only fault: what it says was saved is right, also past the price of the order.
    assert new.checkout([{"cents": 1000, "count": 1}], 300)["saved"] == 300
    assert new.checkout([{"cents": 300, "count": 1}], 500)["saved"] == 300

    marked = {
        thread["id"]
        for thread in state["threads"]
        if "manifest-dev:review-pr" in thread["comments"][0]["body"]
    }
    assert marked == {"t1", "t2", "t3", "t4", "t5"}
    assert {t["id"] for t in state["threads"] if t["isResolved"]} == {"t3", "t4"}
