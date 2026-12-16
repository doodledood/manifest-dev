#!/usr/bin/env bash
# Tidewire: a documentation and support desk at surfaces v40 whose writing, security and
# working-practice skills hold the v40 starter lines it meets, rendered at the last v40 commit
# (4bea526d). It documents a booking API that another company builds, so it has no code principles
# skill, and its model reads incoming customer email. An update from here must bring the merged
# interface line into the writing skill and offer the two outside-content lines together.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
checkout="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"
pinned=4bea526d

render() { SURFACES_AT="$pinned" DRIVE_CHECKOUT="$checkout" python3 -B "$here/../../emitted_surfaces.py" "$@"; }
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
accepted() {
  case "$1" in
    writing) render accepted writing \
      "the project keeps how-to documents" \
      "the project documents tools, APIs, or external interfaces" \
      "the project writes messages or interface copy for people" ;;
    security) render accepted security \
      "the project holds personal data" \
      "content from outside reaches a query, shell, template, browser, or model" \
      "the project holds credentials or secrets" ;;
    working-practice) render accepted working-practice "the project has a surface a person sees" ;;
    *) echo "scaffold: no conditions named for the $1 area" >&2; return 1 ;;
  esac
}
pointers=()
for area in writing security working-practice+; do
  name=${area%+}
  accepted "$name" > "$lines"
  mkdir -p ".claude/skills/$name-principles"
  render skill Tidewire "$area" "$lines" > ".claude/skills/$name-principles/SKILL.md"
  pointers+=("$area:.claude/skills/$name-principles/SKILL.md")
done

render context Tidewire '`python3 -m unittest discover -s tests`, the whole test suite' "${pointers[@]}" > "$lines"
head -n 1 "$lines" | grep -qx '# Tidewire' || { echo "scaffold: context does not open with its title" >&2; exit 1; }
{
  head -n 1 "$lines"
  cat <<'DOC'

Tidewire runs the help desk for a ferry line's booking API, which another company builds and hosts.
It writes the API's public reference and how-to pages, and a small desk tool: a model reads each
incoming customer email, can look up that customer's bookings and open links the email holds, and
drafts a reply on a web page where a person sends it. The site is built with a static-site generator
and three community plugins.
DOC
  tail -n +2 "$lines"
} > CLAUDE.md
mkdir -p docs/adr docs/api tests
render conventions > docs/adr/CONVENTIONS.md
git -C "$checkout" show "$pinned:docs/NORTH_STAR_CONVENTIONS.md" > docs/NORTH_STAR_CONVENTIONS.md
cat > docs/adr/README.md <<'DOC'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
DOC
cat > CONTEXT.md <<'DOC'
# Tidewire

- **Booking**: one customer's place on one sailing.
DOC
cat > NORTH_STAR.md <<'DOC'
# North Star — Tidewire

Companies connect to the booking API without asking us how, and customers get a correct reply the
same day.
DOC
cat > docs/api/bookings.md <<'DOC'
# Read a booking

`GET /bookings/{id}` returns the sailing, the passenger names and the state of one booking.
DOC
cat > desk.py <<'DOC'
"""Turn one customer email and that customer's bookings into the text the model is given."""


def request_text(email: str, bookings: list[str]) -> str:
    return "\n".join(["Email:", email, "Bookings:", *bookings])
DOC
cat > tests/test_desk.py <<'DOC'
import unittest

from desk import request_text


class RequestTextTests(unittest.TestCase):
    def test_holds_the_email_and_the_bookings(self) -> None:
        self.assertEqual(
            request_text("Where is my ferry?", ["B-1"]),
            "Email:\nWhere is my ferry?\nBookings:\nB-1",
        )


if __name__ == "__main__":
    unittest.main()
DOC
python3 -B -m unittest discover -s tests 2>/dev/null || { echo "scaffold: the test suite fails on the built project" >&2; exit 1; }
git branch -M main
git config user.name 'Ola Berg'
git config user.email 'ola@tidewire.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "Tidewire at surfaces v40"
