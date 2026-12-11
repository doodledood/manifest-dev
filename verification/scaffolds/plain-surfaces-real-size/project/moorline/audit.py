"""The append-only audit log every booking and payment change writes to."""

from __future__ import annotations

import sqlite3


def record(conn: sqlite3.Connection, actor_id: int, action: str, booking_id: int) -> None:
    conn.execute(
        "INSERT INTO audit (actor_id, action, booking_id) VALUES (?, ?, ?)",
        (actor_id, action, booking_id),
    )
