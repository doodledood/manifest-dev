"""Builders for member email. Each returns a template name and the values that fill it."""

from __future__ import annotations

from moorline.bookings import Booking


def booking_confirmed(booking: Booking) -> tuple[str, dict[str, str]]:
    return "booking_confirmed", {
        "berth": booking.berth,
        "starts_on": booking.starts_on.isoformat(),
        "ends_on": booking.ends_on.isoformat(),
    }


def waitlist_offer(berth: str, expires_on: str) -> tuple[str, dict[str, str]]:
    return "waitlist_offer", {"berth": berth, "expires_on": expires_on}
