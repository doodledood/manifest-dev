import unittest
from datetime import date

from moorline import bookings
from tests.helpers import fresh_db


class OverlapTest(unittest.TestCase):
    def test_ranges_touching_on_one_day_overlap(self) -> None:
        self.assertTrue(
            bookings.overlaps(date(2026, 6, 1), date(2026, 6, 3), date(2026, 6, 3), date(2026, 6, 5))
        )

    def test_ranges_a_day_apart_do_not_overlap(self) -> None:
        self.assertFalse(
            bookings.overlaps(date(2026, 6, 1), date(2026, 6, 3), date(2026, 6, 4), date(2026, 6, 5))
        )


class CreateBookingTest(unittest.TestCase):
    def test_a_free_berth_is_booked_and_audited(self) -> None:
        conn = fresh_db()
        booking = bookings.create_booking(conn, 1, "B12", date(2026, 6, 1), date(2026, 6, 3))
        self.assertEqual(booking.status, "confirmed")
        actions = [r["action"] for r in conn.execute("SELECT action FROM audit")]
        self.assertEqual(actions, ["create"])

    def test_a_taken_berth_is_refused(self) -> None:
        conn = fresh_db()
        bookings.create_booking(conn, 1, "B12", date(2026, 6, 1), date(2026, 6, 3))
        with self.assertRaises(bookings.BookingError):
            bookings.create_booking(conn, 1, "B12", date(2026, 6, 3), date(2026, 6, 4))


if __name__ == "__main__":
    unittest.main()
