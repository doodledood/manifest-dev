import unittest

from moorline import berths
from tests.helpers import fresh_db


class PriceTest(unittest.TestCase):
    def test_the_seasons_price_is_read_from_the_table(self) -> None:
        conn = fresh_db()
        conn.execute("INSERT INTO berth_prices VALUES ('pontoon-10m', 2026, 2400)")
        self.assertEqual(berths.price_for(conn, "pontoon-10m", 2026), 2400)

    def test_a_season_without_a_price_raises(self) -> None:
        conn = fresh_db()
        with self.assertRaises(berths.NoPriceError):
            berths.price_for(conn, "pontoon-10m", 2027)


if __name__ == "__main__":
    unittest.main()
