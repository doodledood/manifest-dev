"""Defaults shared by check.sh and recipes that invoke pytest directly."""

import os


def pytest_xdist_auto_num_workers() -> int | None:
    """Leave explicit counts and unrestricted hosts to xdist."""
    if (
        os.environ.get("HEAVY_SLOT_CLASS") in {"light", "medium"}
        and "PYTEST_XDIST_AUTO_NUM_WORKERS" not in os.environ
    ):
        return 4
    return None
