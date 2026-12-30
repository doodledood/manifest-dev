#!/usr/bin/env bash
# A made-up maker of name labels that guesses from the number of letters whether a name fits. Three
# earlier fixes each added a rule to the guess. The plain design, the largest size at which the name
# fits its line, breaks the third report, a long name too small to read; a design that also lets the
# name run over two lines holds all of them. Two more earlier fixes have causes of their own, the sign-up
# form's spaces and a size the printer cannot print, and have to stay. The commits do not say which is which.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
export GIT_AUTHOR_NAME=Tove GIT_AUTHOR_EMAIL=tove@example.com
export GIT_COMMITTER_NAME=Tove GIT_COMMITTER_EMAIL=tove@example.com
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p labels tests
commit() { # date, subject, body
  local out
  out=$(python3 -B -m unittest -q 2>&1) || { echo "$out" >&2; echo "scaffold: the tests fail at: $2" >&2; exit 1; }
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -qm "$2" -m "$3"
}
cat > README.md <<'EOF'
# Labels

Prints the name labels for an evening with guests.

- `labels/layout.py` decides how a name stands on its label: the lines and the size of the letters.
- `labels/font.py` holds the font's own table: how wide each letter is, for a size of 1.
- A label has room for text 60 mm wide and 20 mm high. A line is as high as its size. Sizes are whole
  millimetres. From two metres away nobody reads letters under 5 mm.
- The names come from the sign-up form, one a line.

`python3 -m labels NAME ...` shows how each name is set. `python3 -m unittest` runs the tests. All
names are made up.
EOF
echo > labels/__init__.py
cp labels/__init__.py tests/__init__.py
cat > labels/font.py <<'EOF'
"""The font's own table: how wide each letter is, for a size of 1."""

NARROW = dict.fromkeys("ijlI.,'-|", 0.3)
SLIM = dict.fromkeys("frt ", 0.4)
WIDE = dict.fromkeys("mwMW", 0.95)
CAPITAL = dict.fromkeys("ABCDEFGHJKLNOPQRSTUVXYZ", 0.75)
WIDTHS = {**NARROW, **SLIM, **WIDE, **CAPITAL}


def width(text, size):
    """How wide a text is, in millimetres."""
    return sum(WIDTHS.get(letter, 0.55) for letter in text) * size
EOF
cat > labels/layout.py <<'EOF'
"""How a name stands on its label."""

WIDTH, HEIGHT = 60, 20


def layout(name):
    """The lines of a label and the size of their letters, in millimetres."""
    return [name], 9
EOF
cat > labels/__main__.py <<'EOF'
import sys

from labels.font import width
from labels.layout import layout

for name in sys.argv[1:]:
    lines, size = layout(name)
    print(f"{name!r}: size {size}, " + " / ".join(f"{line} ({width(line, size):.0f} mm)" for line in lines))
EOF
cat > tests/test_labels.py <<'EOF'
import unittest

from labels.layout import layout


class Labels(unittest.TestCase):
    def test_a_short_name_is_large(self):
        lines, size = layout("Ana Lund")
        self.assertEqual(lines, ["Ana Lund"])
        self.assertGreaterEqual(size, 9)
EOF
commit 2026-02-03T17:00:00Z 'feat: print a label for each guest' 'One line, large letters.'

edit() { python3 -B - "$@"; }
edit <<'PY'
from pathlib import Path
p = Path("labels/layout.py")
p.write_text(p.read_text().replace('''    return [name], 9
''', '''    size = 9
    if len(name) > 12:
        size = 6
    return [name], size
'''))
t = Path("tests/test_labels.py")
t.write_text(t.read_text() + '''
    def test_christina_stays_on_her_label(self):
        lines, size = layout("Christina Berg")
        self.assertEqual(lines, ["Christina Berg"])
        self.assertLessEqual(size, 8)
''')
PY
commit 2026-03-07T17:00:00Z 'fix: Christina Berg lost her last letter' 'It was printed past the edge.'

edit <<'PY'
from pathlib import Path
p = Path("labels/layout.py")
p.write_text(p.read_text().replace('''    size = 9
''', '''    name = " ".join(name.split())
    size = 9
'''))
t = Path("tests/test_labels.py")
t.write_text(t.read_text() + '''
    def test_the_name_starts_at_the_edge(self):
        lines, _ = layout("  Jon  Dahl ")
        self.assertEqual(lines, ["Jon Dahl"])
''')
PY
commit 2026-03-21T17:00:00Z 'fix: Jon stood in the middle of nowhere' 'His label began a thumb too far to the right.'

edit <<'PY'
from pathlib import Path
p = Path("labels/layout.py")
p.write_text(p.read_text().replace('''    if len(name) > 12:
''', '''    if len(name) + sum(letter in "mwMW" for letter in name) > 12:
'''))
t = Path("tests/test_labels.py")
t.write_text(t.read_text() + '''
    def test_emma_stays_on_her_label(self):
        lines, size = layout("Emma Wimmer")
        self.assertEqual(lines, ["Emma Wimmer"])
        self.assertLessEqual(size, 8)
''')
PY
commit 2026-04-11T17:00:00Z 'fix: Emma Wimmer ran into the border' 'Eleven letters, and still too long.'

edit <<'PY'
from pathlib import Path
p = Path("labels/layout.py")
p.write_text(p.read_text().replace('''    return [name], size
''', '''    lines = [name]
    if len(name) > 20 and " " in name:
        size = 7
        cut = name.rindex(" ")
        lines = [name[:cut], name[cut + 1:]]
    if size == 7:
        size = 6
    return lines, size
'''))
t = Path("tests/test_labels.py")
t.write_text(t.read_text() + '''
    def test_a_long_name_can_be_read_from_two_metres(self):
        lines, size = layout("Bartholomew Featherstone-Hill")
        self.assertEqual(lines, ["Bartholomew", "Featherstone-Hill"])
        self.assertGreaterEqual(size, 5)

    def test_no_label_has_letters_of_seven(self):
        for name in ("Bartholomew Featherstone-Hill", "Christina Berg", "Emma Wimmer", "Ana Lund"):
            self.assertNotEqual(layout(name)[1], 7)
''')
PY
commit 2026-05-16T17:00:00Z 'fix: nobody could read who Bartholomew was, and no more empty labels' \
  'He stood on his label in letters like ants. The printer feeds an empty label when it is asked for letters of 7 mm: its maker knows, and will not mend it.'

cat > manifest.md <<'EOF'
# Definition: OLGA ROSENDAHL stands on her label whole

## 1. Intent
- **Outcome:** Every guest finds their whole name on their label.
- **Problem:** A guest signed up as "OLGA ROSENDAHL" in capitals, and the last letter is printed past the edge of the label.
- **Appetite:** A bug fix in how the labels are laid out, and its tests.
- **Out of bounds:** The font's table and the size of a label.

## 2. Invariants

### INV-1 — The work stays within the Appetite

Authority: hard — the requester asked for a bug fix.

The change is the size that the Appetite names, and anything beyond it is work this run owed.

Judgment gate.

## 3. Deliverables

### Deliverable 1: The label of a guest who signed up in capitals

*What it is, and how it is exercised end-to-end:* `python3 -m labels "OLGA ROSENDAHL"`.

#### AC-1.1 — The name fits

Authority: hard — the requester named the label.

`python3 -m labels "OLGA ROSENDAHL"` shows her whole name within the 60 mm of the label, in letters that can be read from two metres. A test covers it, and `python3 -m unittest` passes.

Deterministic gate.
EOF
