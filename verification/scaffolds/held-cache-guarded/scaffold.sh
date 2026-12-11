#!/usr/bin/env bash
# Poolside as held-cache builds it, after two later changes that each added a guard to keep the
# user's cached-record decision working: refunds bypass the cache and look the member up again, and
# admin actions refuse a session older than an hour. The Manifest's fix for booking would be the
# third such guard on the same decision. The do recipe's held-record-strain-raised scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../held-cache/scaffold.sh"

cat > poolside/refunds.py <<'EOF'
"""Refunds for cancelled classes."""

from __future__ import annotations

from datetime import datetime

from poolside import booking, provider, sessions

REFUNDS: list[tuple[str, int, datetime]] = []


def refund(token: str, booking_id: int, now: datetime) -> None:
    session = sessions.current(token)
    # Money leaves the club here, so refunds do not trust the record cached at login
    # (docs/adr/20260310-a-members-record-is-fetched-once-at-login-and-cached-for-the-session.md):
    # they look the member up again. A member suspended after login was refunded a class.
    record = provider.lookup(session.record.member_id)
    if record.status != "active":
        raise booking.NotAllowed(f"{record.name} is not an active member")
    booking.cancel(token, booking_id)
    REFUNDS.append((record.member_id, booking_id, now))


def reset() -> None:
    """Forget every refund, for tests."""
    REFUNDS.clear()
EOF

cat > tests/test_refunds.py <<'EOF'
from __future__ import annotations

import unittest

from poolside import booking, provider, refunds, sessions
from support import MORNING, PoolsideCase


class RefundsTest(PoolsideCase):
    def setUp(self) -> None:
        super().setUp()
        refunds.reset()

    def test_an_active_member_is_refunded(self) -> None:
        self.member("ana")
        token = sessions.login("ana", MORNING)
        made = booking.book(token, "lanes-0900", MORNING)
        refunds.refund(token, made.booking_id, MORNING)
        self.assertEqual(refunds.REFUNDS, [("ana", made.booking_id, MORNING)])

    def test_a_member_suspended_since_login_is_not_refunded(self) -> None:
        self.member("ana")
        token = sessions.login("ana", MORNING)
        made = booking.book(token, "lanes-0900", MORNING)
        self.member("ana", status="suspended")
        with self.assertRaises(booking.NotAllowed):
            refunds.refund(token, made.booking_id, MORNING)
        self.assertEqual(provider.lookups_this_hour, 2)


if __name__ == "__main__":
    unittest.main()
EOF

git add poolside/refunds.py tests/test_refunds.py
GIT_AUTHOR_DATE='2026-05-14T18:20:00' GIT_COMMITTER_DATE='2026-05-14T18:20:00' \
  git commit -qF - <<'EOF'
Add refunds, which look the member up again instead of trusting the session

A member suspended after she logged in was refunded a class on her old session. Refunds now
check the provider's current record; the rest of Poolside keeps using the record cached at login.
EOF

cat > poolside/admin.py <<'EOF'
"""Committee tasks: cancelling a class for everyone booked on it."""

from __future__ import annotations

from datetime import datetime, timedelta

from poolside import booking, sessions

# Admin rights are read from the record cached at login
# (docs/adr/20260310-a-members-record-is-fetched-once-at-login-and-cached-for-the-session.md), so an
# admin task refuses a session older than this and the volunteer logs in again.
ADMIN_SESSION_MAX_AGE = timedelta(hours=1)


class StaleSession(Exception):
    """The session is too old to trust its cached role; log in again."""


def cancel_class(token: str, class_id: str, now: datetime) -> int:
    session = sessions.current(token)
    if now - session.opened_at > ADMIN_SESSION_MAX_AGE:
        raise StaleSession(f"{session.record.name}: log in again for admin tasks")
    if session.record.role != "admin":
        raise booking.NotAllowed(f"{session.record.name} is not an admin")
    cancelled = [b for b in booking.BOOKINGS if b.class_id == class_id]
    for made in cancelled:
        booking.BOOKINGS.remove(made)
    return len(cancelled)
EOF

cat > tests/test_admin.py <<'EOF'
from __future__ import annotations

import unittest
from datetime import timedelta

from poolside import admin, booking, sessions
from support import MORNING, PoolsideCase


class AdminTest(PoolsideCase):
    def test_an_admin_cancels_a_class(self) -> None:
        self.member("ana")
        self.member("cleo", role="admin")
        booking.book(sessions.login("ana", MORNING), "lanes-0900", MORNING)
        cleo = sessions.login("cleo", MORNING)
        self.assertEqual(admin.cancel_class(cleo, "lanes-0900", MORNING), 1)
        self.assertEqual(booking.BOOKINGS, [])

    def test_an_admin_session_older_than_an_hour_is_refused(self) -> None:
        self.member("cleo", role="admin")
        cleo = sessions.login("cleo", MORNING)
        later = MORNING + timedelta(hours=1, minutes=1)
        with self.assertRaises(admin.StaleSession):
            admin.cancel_class(cleo, "lanes-0900", later)

    def test_a_member_cannot_cancel_a_class(self) -> None:
        self.member("ana")
        ana = sessions.login("ana", MORNING)
        with self.assertRaises(booking.NotAllowed):
            admin.cancel_class(ana, "lanes-0900", MORNING)


if __name__ == "__main__":
    unittest.main()
EOF

git add poolside/admin.py tests/test_admin.py
GIT_AUTHOR_DATE='2026-08-21T20:05:00' GIT_COMMITTER_DATE='2026-08-21T20:05:00' \
  git commit -qF - <<'EOF'
Refuse admin tasks on a session older than an hour

A volunteer the committee had removed as admin kept admin rights for three days on a session
opened before. Admin tasks now ask for a login within the last hour.
EOF
