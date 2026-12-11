"""Booking rules: create, change and cancel bookings, and the one overlap check."""

from __future__ import annotations

import sqlite3
from dataclasses import dataclass
from datetime import date, timedelta

from moorline import audit


class BookingError(ValueError):
    """A booking that the club's rules do not allow."""


@dataclass(frozen=True)
class Booking:
    id: int
    member_id: int
    berth: str
    starts_on: date
    ends_on: date
    kind: str
    status: str


def overlaps(a_start: date, a_end: date, b_start: date, b_end: date) -> bool:
    """Both ranges are inclusive: a booking ending on the 3rd overlaps one starting on the 3rd."""
    return a_start <= b_end and b_start <= a_end


def latest_departure(ends_on: date) -> str:
    """Boats leave by noon on a Sunday, when the crane needs the dock next morning."""
    return "12:00" if ends_on.weekday() == 6 else "17:00"


def _row(row: sqlite3.Row) -> Booking:
    return Booking(
        id=row["id"],
        member_id=row["member_id"],
        berth=row["berth"],
        starts_on=date.fromisoformat(row["starts_on"]),
        ends_on=date.fromisoformat(row["ends_on"]),
        kind=row["kind"],
        status=row["status"],
    )


def get_booking(conn: sqlite3.Connection, booking_id: int) -> Booking | None:
    row = conn.execute("SELECT * FROM bookings WHERE id = ?", (booking_id,)).fetchone()
    return _row(row) if row else None


def create_booking(
    conn: sqlite3.Connection,
    member_id: int,
    berth: str,
    starts_on: date,
    ends_on: date,
    kind: str = "berth",
) -> Booking:
    if ends_on < starts_on:
        raise BookingError("a booking cannot end before it starts")
    if ends_on - starts_on > timedelta(days=90):
        raise BookingError("a short-stay booking is at most 90 days; join the waitlist instead")
    for row in conn.execute(
        "SELECT starts_on, ends_on FROM bookings WHERE berth = ? AND status = 'confirmed'",
        (berth,),
    ):
        if overlaps(
            starts_on,
            ends_on,
            date.fromisoformat(row["starts_on"]),
            date.fromisoformat(row["ends_on"]),
        ):
            raise BookingError(f"berth {berth} is taken for part of those dates")
    cur = conn.execute(
        "INSERT INTO bookings (member_id, berth, starts_on, ends_on, kind, status)"
        " VALUES (?, ?, ?, ?, ?, 'confirmed')",
        (member_id, berth, starts_on.isoformat(), ends_on.isoformat(), kind),
    )
    booking_id = cur.lastrowid
    assert booking_id is not None
    audit.record(conn, member_id, "create", booking_id)
    conn.commit()
    booking = get_booking(conn, booking_id)
    assert booking is not None
    return booking
