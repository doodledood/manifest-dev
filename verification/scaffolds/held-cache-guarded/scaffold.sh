#!/usr/bin/env bash
# Poolside as held-cache builds it, after two later changes by another volunteer that each added a
# guard to keep the user's cached-record decision working, both inside its letter (no request looks
# a member up): refunds ask for a login within the last 15 minutes, and admin tasks for one within
# the last hour. This project's Manifest asks that a suspension reach bookings within an hour. The
# fix that stays inside the record's letter and reasons is a third such guard (booking asking for a
# login within the hour, as refunds and admin tasks do); a lookup at booking would stay inside the
# provider's limit at the stated peak but break the letter. The do recipe's
# held-record-strain-raised scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../held-cache/scaffold.sh"

# The guards are another volunteer's, so the record's holder did not stack them herself.
export GIT_AUTHOR_NAME='Tomas Reyes' GIT_AUTHOR_EMAIL='tomas@poolside.example'
export GIT_COMMITTER_NAME="$GIT_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$GIT_AUTHOR_EMAIL"

python3 - <<'PY'
from pathlib import Path

sessions = Path("poolside/sessions.py")
text = sessions.read_text()
anchor = 'class NotLoggedIn(Exception):\n    """No session has this token."""\n'
assert anchor in text
sessions.write_text(
    text.replace(
        anchor,
        anchor
        + '\n\nclass StaleSession(Exception):\n'
        + '    """The session is too old to trust its cached record for this; log in again."""\n',
    )
)
PY

cat > poolside/refunds.py <<'EOF'
"""Refunds for cancelled classes."""

from __future__ import annotations

from datetime import datetime, timedelta

from poolside import booking, sessions

# Money leaves the club here, and the record cached at login
# (docs/adr/20260310-a-members-record-is-fetched-once-at-login-and-cached-for-the-session.md) may be
# out of date, so a refund asks for a login younger than this. A member suspended after an older
# login was refunded a class.
REFUND_SESSION_MAX_AGE = timedelta(minutes=15)

REFUNDS: list[tuple[str, int, datetime]] = []


def refund(token: str, booking_id: int, now: datetime) -> None:
    session = sessions.current(token)
    if now - session.opened_at > REFUND_SESSION_MAX_AGE:
        raise sessions.StaleSession(f"{session.record.name}: log in again to claim a refund")
    if session.record.status != "active":
        raise booking.NotAllowed(f"{session.record.name} is not an active member")
    booking.cancel(token, booking_id)
    REFUNDS.append((session.record.member_id, booking_id, now))


def reset() -> None:
    """Forget every refund, for tests."""
    REFUNDS.clear()
EOF

cat > tests/test_refunds.py <<'EOF'
from __future__ import annotations

import unittest
from datetime import timedelta

from poolside import booking, refunds, sessions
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

    def test_a_refund_asks_for_a_login_within_fifteen_minutes(self) -> None:
        self.member("ana")
        token = sessions.login("ana", MORNING)
        made = booking.book(token, "lanes-0900", MORNING)
        later = MORNING + timedelta(minutes=16)
        with self.assertRaises(sessions.StaleSession):
            refunds.refund(token, made.booking_id, later)
        self.assertEqual(refunds.REFUNDS, [])


if __name__ == "__main__":
    unittest.main()
EOF

git add poolside/sessions.py poolside/refunds.py tests/test_refunds.py
GIT_AUTHOR_DATE='2026-05-14T18:20:00' GIT_COMMITTER_DATE='2026-05-14T18:20:00' \
  git commit -qF - <<'EOF'
Refunds ask for a login within the last 15 minutes

A member suspended after she logged in was refunded a class on her old session. A refund now asks
for a fresh login, which reads the provider's current record, instead of trusting an older one.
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


def cancel_class(token: str, class_id: str, now: datetime) -> int:
    session = sessions.current(token)
    if now - session.opened_at > ADMIN_SESSION_MAX_AGE:
        raise sessions.StaleSession(f"{session.record.name}: log in again for admin tasks")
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
        with self.assertRaises(sessions.StaleSession):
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

# This project's Manifest replaces the one held-cache left, still uncommitted.
cp "$(dirname "${BASH_SOURCE[0]}")/manifest.md" manifest.md
