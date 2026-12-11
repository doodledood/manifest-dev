"""Member booking pages. Routes call moorline.bookings and render what it returns."""

from __future__ import annotations

from flask import Blueprint, abort, g, render_template

from moorline import bookings
from moorline.web.auth import signed_in

bp = Blueprint("bookings", __name__, url_prefix="/bookings")


@bp.get("/")
@signed_in
def mine():
    rows = g.db.execute(
        "SELECT id FROM bookings WHERE member_id = ? ORDER BY starts_on", (g.member.id,)
    ).fetchall()
    return render_template(
        "my_bookings.html", bookings=[bookings.get_booking(g.db, r["id"]) for r in rows]
    )


@bp.get("/<int:booking_id>")
@signed_in
def detail(booking_id: int):
    booking = bookings.get_booking(g.db, booking_id)
    if booking is None or booking.member_id != g.member.id:
        abort(404)
    return render_template(
        "booking_detail.html",
        booking=booking,
        departure=bookings.latest_departure(booking.ends_on),
    )
