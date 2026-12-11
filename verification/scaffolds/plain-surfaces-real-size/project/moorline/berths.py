"""Berths, their sizes in centimetres and their prices in pence."""

from __future__ import annotations

import sqlite3


class NoPriceError(LookupError):
    """No price row for a berth class and season: the treasurer has not set one yet."""


def fits(berth_length_cm: int, berth_beam_cm: int, boat_length_cm: int, boat_beam_cm: int) -> bool:
    return boat_length_cm <= berth_length_cm and boat_beam_cm <= berth_beam_cm


def price_for(conn: sqlite3.Connection, berth_class: str, season: int) -> int:
    """The nightly price in pence; raises NoPriceError when the season has no price yet."""
    row = conn.execute(
        "SELECT pence_per_night FROM berth_prices WHERE berth_class = ? AND season = ?",
        (berth_class, season),
    ).fetchone()
    if row is None:
        raise NoPriceError(f"no price for {berth_class} in {season}")
    return int(row["pence_per_night"])
