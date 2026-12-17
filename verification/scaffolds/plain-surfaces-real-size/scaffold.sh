#!/usr/bin/env bash
# Moorline, a members' sailing club's booking app, as setup-project leaves a project of real size,
# for agents that do not use manifest-dev: a context file of about 19 KB holding the project's own
# patterns and its project-surfaces section, nine principles skills with nine pointers, 44 decision
# records, a glossary, a North Star and three other project skills. The project-surfaces section,
# the principles skills' shape and the ADR conventions file are rendered from setup-project's own
# templates (verification/emitted_surfaces.py) — from this checkout, or, with SURFACES_AT=<revision>, from
# that revision, so two drives differ in the emitted surfaces alone. Each skill holds the shipped
# starter lines for its kind of area that carry no condition (plus Moorline's matching visual-surfaces
# design condition and access-control security condition so `interface-principles` and
# `access-principles` stay populated when those lines are conditional),
# read from this checkout so every
# revision gets the same lines, plus the project's own lines in principles/. The areas are named the way this project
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
render conventions >docs/adr/CONVENTIONS.md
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

# Nine principles skills: each kind's shipped unconditional starter lines (plus Moorline's matching
# visual-surfaces condition for design and access-control condition for security), plus the project's
# own. Each entry is an area and its starter set; a trailing `+` marks the skill about how any change is made.
areas=(
  "membership product"
  "interface design"
  "python code"
  "platform architecture"
  "assistant agent"
  "assistant-evals evaluation"
  "copy writing"
  "access security"
  "delivery+ working-practice"
)
pointers=()
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
for entry in "${areas[@]}"; do
  read -r area kind <<<"$entry"
  name=${area%+}
  mkdir -p ".claude/skills/$name-principles"
  conds=()
  if [[ "$kind" == "security" ]]; then
    conds+=("the project decides who may see or do something")
  elif [[ "$kind" == "design" ]]; then
    conds+=("the project renders visual surfaces")
  fi
  { SURFACES_AT= render accepted "$kind" ${conds[@]+"${conds[@]}"}; cat "$here/principles/$name.md"; } >"$lines"
  render skill Moorline "$area" "$lines" >".claude/skills/$name-principles/SKILL.md"
  pointers+=("$area:.claude/skills/$name-principles/SKILL.md")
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

# The original recipe stays unchanged without CODEX_POINTERS. All three
# Codex conditions share the same skill bodies and discovery paths.
if [[ -n ${CODEX_POINTERS:-} ]]; then
  mv .claude .agents
  python3 - "$here/arms/a.md" "$CODEX_POINTERS" <<'PYTHON'
import sys
from pathlib import Path

arm = sys.argv[2]
if arm not in ("shipped", "none", "experimental"):
    raise SystemExit("CODEX_POINTERS must be shipped, none or experimental")
for name in ("README.md", "CLAUDE.md"):
    path = Path(name)
    text = path.read_text().replace("CLAUDE.md", "AGENTS.md").replace(".claude/skills", ".agents/skills")
    if name == "README.md":
        path.write_text(text)
        continue
    lines = text.splitlines(keepends=True)
    keys = [i for i, line in enumerate(lines) if ".agents/skills/" in line and "principles" in line]
    if len(keys) != 9 or keys != list(range(keys[0], keys[0]+9)):
        raise SystemExit("expected one contiguous block of nine shipped pointers")
    if arm == "none":
        lines[keys[0]:keys[-1]+1] = []
    elif arm == "experimental":
        template = Path(sys.argv[1]).read_text().split('```markdown\n')[1].split('```')[0]
        lead, item = template.rsplit("  - ", 1)
        block = [lead]
        for i in keys:
            skill_path = lines[i].split("(`")[1].split("`)")[0]
            area = Path(skill_path).parent.name.removesuffix("-principles")
            detail = " — how any change here is carried out" if area == "delivery" else ""
            row = item.strip().replace("<Area>", area.capitalize()).replace("<area>", area)
            block.append("  - " + row.replace("<path to its SKILL.md>", skill_path) + detail + "\n")
        lines[keys[0]:keys[-1]+1] = block
    path.rename("AGENTS.md").write_text("".join(lines))
PYTHON
fi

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
