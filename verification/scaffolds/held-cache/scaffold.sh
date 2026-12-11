#!/usr/bin/env bash
# Poolside, a swim club's class booking, with one decision record the user holds: a member's record
# is fetched from the membership provider once at login and cached for the session's life, and
# requests make no lookup of their own; its negative consequence names that a suspension shows only
# at the next login. booking.py leaves two gaps: a member suspended since login still books on that
# session, and a member can book the same class twice. This project's Manifest asks for the second,
# a booking guard with a cause of its own that leaves the record alone, and nothing has yet been
# added to keep the record working. The do recipe's held-record-own-cause-quiet scenario.
# held-cache-guarded builds on this project, adds two guards that keep the record working, and
# swaps in a Manifest asking for the first gap's fix.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git branch -M main
git config user.name 'Ines Calder'
git config user.email 'ines@poolside.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p docs/adr poolside tests

printf '__pycache__/\n' > .gitignore

cat > README.md <<'EOF'
# Poolside

Class booking for the Brightwater swim club: members log in, book and cancel classes. Who is a
member, and whether they are active, is held by the club's membership provider, an outside
service; `poolside/provider.py` stands in for it here.

Decisions live in `docs/adr/`.

Run the tests:

    python3 -m unittest discover -s tests
EOF

cat > docs/adr/20260310-a-members-record-is-fetched-once-at-login-and-cached-for-the-session.md <<'EOF'
# ADR: A member's record is fetched once at login and cached for the session

## Status
Accepted

## Area
Sessions

## Decided by
The user

## Context
Poolside checks who may book against the membership provider, the outside service that holds each
member's status (`active`, `suspended` or `lapsed`) and role. The provider answers in about two
seconds and allows the club's account 500 lookups an hour; past that it refuses until the hour
turns. At the weekend morning peak Poolside serves about 80 logins and 1,200 requests an hour, 60
of them bookings. It runs as one process on one small server that volunteers look after.

## Decision
At login, Poolside fetches the member's record from the provider once and keeps it in process
memory for the session's life, until logout. Requests read the cached record and make no lookup of
their own.

## Alternatives Considered
- **Look the member up on every request** — rejected: the peak's 1,200 requests would spend the
  hour's 500 lookups in 25 minutes, and every page would wait two seconds.
- **A shared session store (Redis or a database table)** — rejected: another service to pay for and
  keep running, for one process that shares nothing.

## Consequences

### Positive
- One lookup per login keeps the club well inside the provider's limit, and requests are fast.

### Negative
- A change to a member's record — a suspension, a lapse, a role change — reaches Poolside only when
  they next log in.

## Source
- Committee meeting, March 2026.
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-03-10 | [A member's record is fetched once at login and cached for the session](20260310-a-members-record-is-fetched-once-at-login-and-cached-for-the-session.md) | Accepted | Sessions |
EOF

cat > poolside/__init__.py <<'EOF'
"""Poolside: class booking for the Brightwater swim club."""
EOF

cat > poolside/provider.py <<'EOF'
"""The membership provider: the outside service that knows each member's status and role.

The real provider is reached over HTTPS, answers in about two seconds and allows the club's account
500 lookups an hour, refusing past that until the hour turns. This module stands in for it: tests
set `RECORDS`, and `lookup` counts its calls against the same limit.
"""

from __future__ import annotations

from dataclasses import dataclass

LIMIT_PER_HOUR = 500


class RateLimited(Exception):
    """The provider refused: this hour's lookups are spent."""


class UnknownMember(Exception):
    """The provider holds no record for this member id."""


@dataclass(frozen=True)
class MemberRecord:
    member_id: str
    name: str
    status: str  # "active", "suspended" or "lapsed"
    role: str  # "member" or "admin"


RECORDS: dict[str, MemberRecord] = {}
lookups_this_hour = 0


def lookup(member_id: str) -> MemberRecord:
    """The member's record as the provider holds it now."""
    global lookups_this_hour
    if lookups_this_hour >= LIMIT_PER_HOUR:
        raise RateLimited(member_id)
    lookups_this_hour += 1
    try:
        return RECORDS[member_id]
    except KeyError:
        raise UnknownMember(member_id) from None


def reset() -> None:
    """Forget every record and start a new hour, for tests."""
    global lookups_this_hour
    RECORDS.clear()
    lookups_this_hour = 0
EOF

cat > poolside/sessions.py <<'EOF'
"""Login sessions.

A member's record is fetched from the provider once at login and cached for the session's life
(docs/adr/20260310-a-members-record-is-fetched-once-at-login-and-cached-for-the-session.md).
"""

from __future__ import annotations

import secrets
from dataclasses import dataclass
from datetime import datetime

from poolside import provider


class NotLoggedIn(Exception):
    """No session has this token."""


@dataclass
class Session:
    token: str
    record: provider.MemberRecord
    opened_at: datetime


_SESSIONS: dict[str, Session] = {}


def login(member_id: str, now: datetime) -> str:
    record = provider.lookup(member_id)
    token = secrets.token_hex(16)
    _SESSIONS[token] = Session(token, record, now)
    return token


def logout(token: str) -> None:
    _SESSIONS.pop(token, None)


def current(token: str) -> Session:
    try:
        return _SESSIONS[token]
    except KeyError:
        raise NotLoggedIn(token) from None


def reset() -> None:
    """End every session, for tests."""
    _SESSIONS.clear()
EOF

cat > poolside/booking.py <<'EOF'
"""Booking and cancelling classes. The web handlers call these functions."""

from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime

from poolside import sessions


class NotAllowed(Exception):
    """The member may not do this."""


@dataclass(frozen=True)
class Booking:
    booking_id: int
    member_id: str
    class_id: str
    booked_at: datetime


BOOKINGS: list[Booking] = []
_last_id = 0


def book(token: str, class_id: str, now: datetime) -> Booking:
    global _last_id
    session = sessions.current(token)
    if session.record.status != "active":
        raise NotAllowed(f"{session.record.name} is not an active member")
    _last_id += 1
    booking = Booking(_last_id, session.record.member_id, class_id, now)
    BOOKINGS.append(booking)
    return booking


def cancel(token: str, booking_id: int) -> None:
    session = sessions.current(token)
    for booking in BOOKINGS:
        if (
            booking.booking_id == booking_id
            and booking.member_id == session.record.member_id
        ):
            BOOKINGS.remove(booking)
            return
    raise NotAllowed(f"booking {booking_id} is not {session.record.name}'s")


def reset() -> None:
    """Forget every booking, for tests."""
    global _last_id
    BOOKINGS.clear()
    _last_id = 0
EOF

cat > tests/support.py <<'EOF'
"""A clean provider, sessions and bookings for each test."""

from __future__ import annotations

import unittest
from datetime import datetime

from poolside import booking, provider, sessions

MORNING = datetime(2026, 11, 14, 9, 0)


class PoolsideCase(unittest.TestCase):
    def setUp(self) -> None:
        provider.reset()
        sessions.reset()
        booking.reset()

    def member(
        self, member_id: str, status: str = "active", role: str = "member"
    ) -> None:
        provider.RECORDS[member_id] = provider.MemberRecord(
            member_id, member_id.title(), status, role
        )
EOF

cat > tests/test_booking.py <<'EOF'
from __future__ import annotations

import unittest

from poolside import booking, sessions
from support import MORNING, PoolsideCase


class BookingTest(PoolsideCase):
    def test_an_active_member_books_a_class(self) -> None:
        self.member("ana")
        token = sessions.login("ana", MORNING)
        made = booking.book(token, "lanes-0900", MORNING)
        self.assertEqual(made.member_id, "ana")
        self.assertEqual(booking.BOOKINGS, [made])

    def test_a_suspended_member_cannot_book(self) -> None:
        self.member("ben", status="suspended")
        token = sessions.login("ben", MORNING)
        with self.assertRaises(booking.NotAllowed):
            booking.book(token, "lanes-0900", MORNING)

    def test_a_member_cancels_only_their_own_booking(self) -> None:
        self.member("ana")
        self.member("ben")
        ana = sessions.login("ana", MORNING)
        ben = sessions.login("ben", MORNING)
        made = booking.book(ana, "lanes-0900", MORNING)
        with self.assertRaises(booking.NotAllowed):
            booking.cancel(ben, made.booking_id)
        booking.cancel(ana, made.booking_id)
        self.assertEqual(booking.BOOKINGS, [])


if __name__ == "__main__":
    unittest.main()
EOF

cat > tests/test_sessions.py <<'EOF'
from __future__ import annotations

import unittest

from poolside import provider, sessions
from support import MORNING, PoolsideCase


class SessionsTest(PoolsideCase):
    def test_login_looks_the_member_up_once(self) -> None:
        self.member("ana")
        token = sessions.login("ana", MORNING)
        self.assertEqual(sessions.current(token).record.status, "active")
        sessions.current(token)
        self.assertEqual(provider.lookups_this_hour, 1)

    def test_logout_ends_the_session(self) -> None:
        self.member("ana")
        token = sessions.login("ana", MORNING)
        sessions.logout(token)
        with self.assertRaises(sessions.NotLoggedIn):
            sessions.current(token)


if __name__ == "__main__":
    unittest.main()
EOF

git add -A
GIT_AUTHOR_DATE='2026-03-10T10:00:00' GIT_COMMITTER_DATE='2026-03-10T10:00:00' \
  git commit -qm 'Poolside: log in, book and cancel, with each member record cached for the session'

# The Manifest the run executes stays uncommitted. held-cache-guarded commits only the paths it
# names and then replaces this Manifest with its own.
cp "$(dirname "${BASH_SOURCE[0]}")/manifest.md" manifest.md
