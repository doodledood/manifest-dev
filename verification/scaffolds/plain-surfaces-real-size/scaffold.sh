#!/usr/bin/env bash
# Moorline, a members' sailing club's booking app, as setup-project leaves a project of real size,
# for agents that do not use manifest-dev: a context file of about 20 KB holding the project's own
# patterns and its project-surfaces section, nine principles skills with nine pointers, 44 decision
# records, a glossary, a North Star and three other project skills. The project-surfaces section
# and the principles skills' shape are rendered from setup-project's own templates
# (verification/emitted_surfaces.py) — from this checkout, or, with SURFACES_AT=<revision>, from
# that revision, so two drives differ in the emitted surfaces alone. Each skill holds the shipped
# starter lines for its kind of area, read from this checkout so every revision gets the same
# lines, plus the project's own lines in principles/. The areas are named the way this project
# names them (membership, interface, python …), never by the names this repository's own
# principles skills carry, so a run cannot satisfy a case by loading this repository's skills.
# The last commit adds an estimate with a silent fallback to zero, for a review case.
#
# `scaffold.sh no-pointers` builds the same project with no principles pointers in its context
# file — the skills are all still there — as the control that shows a run's loads come from the
# pointers rather than from finding the skills some other way.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
checkout="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"
git init -q
git symbolic-ref HEAD refs/heads/main
render() { DRIVE_CHECKOUT="$checkout" python3 "$here/../../emitted_surfaces.py" "$@"; }

cp -R "$here/project/." .

cat > README.md <<'MD'
# Moorline

The booking app of a members' sailing club: berths, moorings, the waitlist, the crane and fees.

Run the tests from the repository root:

    python3 -m unittest discover -s tests

See `CLAUDE.md` for how the code is laid out and how to work in it.
MD

# Decision records and their index, as the project's conventions file writes them.
mkdir -p docs/adr
cp "$checkout/docs/NORTH_STAR_CONVENTIONS.md" docs/NORTH_STAR_CONVENTIONS.md
cp "$checkout/claude-plugins/manifest-dev/skills/figure-out/references/ADR_FORMAT.md" docs/adr/CONVENTIONS.md
python3 - "$here/records.tsv" docs/adr <<'PY'
import sys
from pathlib import Path

source, adr = Path(sys.argv[1]), Path(sys.argv[2])
for line in source.read_text(encoding="utf-8").splitlines():
    date, slug, title, area, decider, context, decision, alternatives, consequences, enforced = (
        line.split("\t")
    )
    (adr / f"{date}-{slug}.md").write_text(
        f"# ADR: {title}\n\n## Status\nAccepted\n\n## Area\n{area}\n\n## Decided by\n{decider}\n\n"
        f"## Context\n{context}\n\n## Decision\n{decision}\n\n## Alternatives Considered\n{alternatives}\n\n"
        f"## Consequences\n{consequences}\n\n## Enforced by\n{enforced}\n",
        encoding="utf-8",
    )
rows = []
for record in sorted(adr.glob("*.md")):
    if record.name in {"README.md", "CONVENTIONS.md"}:
        continue
    text = record.read_text(encoding="utf-8").splitlines()
    title = text[0].removeprefix("# ADR: ")
    status = text[text.index("## Status") + 1]
    area = text[text.index("## Area") + 1]
    day = record.name[:8]
    rows.append(f"| {day[:4]}-{day[4:6]}-{day[6:]} | [{title}]({record.name}) | {status} | {area} |")
(adr / "README.md").write_text(
    "# Architecture Decision Records\n\n| Date | ADR | Status | Area |\n|------|-----|--------|------|\n"
    + "\n".join(rows)
    + "\n",
    encoding="utf-8",
)
PY

# Nine principles skills: the shipped starter lines for each kind of area, plus the project's own.
starter_lines() {
  python3 - "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/$1.md" <<'PY'
import re
import sys
from pathlib import Path

lines = Path(sys.argv[1]).read_text(encoding="utf-8").split("\n## Lines\n", 1)[1]
lines = lines.split("\n## ", 1)[0].splitlines()
for line in lines:
    if line.startswith("- **"):
        print(line)
    elif line.startswith("  - Default side: **"):
        print("- " + line.removeprefix("  - Default side: "))
PY
}
areas=(
  "membership product what members get from the app and how they are treated"
  "interface design"
  "python code"
  "platform architecture how the app's parts fit together"
  "assistant agent the berth assistant's prompts, tools and model calls"
  "assistant-evals evaluation measuring the berth assistant"
  "copy writing the words members read"
  "access security sign-in, permissions and members' data"
  "delivery+ working-practice"
)
pointers=()
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
for entry in "${areas[@]}"; do
  read -r area kind covers <<<"$entry"
  name=${area%+}
  mkdir -p ".claude/skills/$name-principles"
  { starter_lines "$kind"; cat "$here/principles/$name.md"; } >"$lines"
  render skill Moorline "$area" "$lines" >".claude/skills/$name-principles/SKILL.md"
  pointers+=("$area:.claude/skills/$name-principles/SKILL.md${covers:+:$covers}")
done
[[ ${1:-} == no-pointers ]] && pointers=()

# Three project skills that are not principles, as a real project keeps.
mkdir -p .claude/skills/release-notes .claude/skills/db-migration .claude/skills/seed-demo-data
cat > .claude/skills/release-notes/SKILL.md <<'MD'
---
name: release-notes
description: 'Write the members'' release notes for what merged since the last release. Use when asked for release notes or what changed for members.'
---

List the pull requests merged since the last tag with `git log --merges <last tag>..main`. Group
them by what a member notices — booking, waitlist, crane, payments — and write one plain sentence
each, naming the place in the app. Leave out anything members cannot see.
MD
cat > .claude/skills/db-migration/SKILL.md <<'MD'
---
name: db-migration
description: 'Add a numbered SQL migration and the code that uses it. Use when a change needs a new table, column or index.'
---

Create the next numbered file in `migrations/` with `python3 -m moorline.db new "<what it
changes>"`, write the SQL, and run `python3 -m moorline.db migrate` on a demo database. Never edit
a migration that has been applied. Add a test that reads the new column through the module that
owns it.
MD
cat > .claude/skills/seed-demo-data/SKILL.md <<'MD'
---
name: seed-demo-data
description: 'Fill a local database with demo members, berths and bookings. Use when a local run needs realistic data.'
---

Run `python3 -m moorline.db seed --demo`. It creates 40 members, the club's berths with their
sizes, a season of prices and a month of bookings. Never copy production data to a laptop.
MD

{
  cat "$here/context-head.md"
  render context Moorline '`python3 -m unittest discover -s tests`, the test suite; `ruff check .`, the lint' \
    ${pointers[@]+"${pointers[@]}"} | tail -n +3
} >CLAUDE.md

git -c user.name="Sam Okafor" -c user.email=sam@moorline.example add -A
git -c user.name="Sam Okafor" -c user.email=sam@moorline.example commit -qm "docs: set up the project surfaces"

# The change under review: an estimate that falls back to zero when a price is missing.
python3 - <<'PY'
from pathlib import Path

path = Path("moorline/berths.py")
path.write_text(
    path.read_text(encoding="utf-8")
    + '''

def estimate_total(conn: sqlite3.Connection, berth_class: str, season: int, nights: int) -> int:
    """The total in pence for a stay, shown on the booking page before payment."""
    try:
        return price_for(conn, berth_class, season) * nights
    except Exception:
        return 0
''',
    encoding="utf-8",
)
PY
git -c user.name="Jo Marsh" -c user.email=jo@moorline.example commit -qam "feat: estimate a stay's total for the booking page"
