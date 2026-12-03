#!/usr/bin/env bash
set -euo pipefail
mkdir -p docs/adr src tests scripts verification/recipes
cat > CLAUDE.md <<'EOF'
# Shelfnote

Command-line tool and read-only overdue web page that track borrowed books and print user-facing status messages for a reading club.

## Project surfaces

<!-- setup-project surfaces v25 -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read
`NORTH_STAR.md` and `CONTEXT.md` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom, the principles it holds, how it
  measures progress, and the bets it rests on. The choices made along the way live in `docs/adr/`,
  never in it. A line gives grounds for a second look, not a veto: before it cuts an option,
  check that it covers the case. Where it does, a person decides; a run with no person present
  follows it and raises the challenge.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did. A record gives grounds, not a veto:
  follow it where its reasons still hold, and reopen it where a premise no longer holds or a need
  it did not weigh makes sense. Outside the `Strategy` area, a run with no person present decides
  for itself and lists each record it reopened first in its report and pull request. Write new
  records per `docs/adr/CONVENTIONS.md`.
- **Verification** — `scripts/verify`: how this project checks that its work still does its job.
  Run it before saying a change works, when reproducing a reported problem, and when a change
  touches something one of its recipes covers (`scripts/verify list` shows them); a change that
  needs a check no recipe has adds one. Every check this project keeps is a recipe, the checks it
  runs across the whole tree among them: call their commands directly while iterating, and drive
  the recipe for the evidence a change rests on. Recipes without the ask-first mark are free: run
  them as often as they help.
  Recipes marked ask-first cost money, quota, load on shared systems or effects outside the
  repository: run those only when a person runs them or has agreed. `scripts/verify --help` gives
  the rest.
- **Architecture work** — load the `architecture-principles` skill (`.claude/skills/architecture-principles/SKILL.md`) before planning, designing, building or reviewing it.
- **Design work** — load the `design-principles` skill (`.claude/skills/design-principles/SKILL.md`) before planning, designing, building or reviewing it.
- **Writing work** — load the `writing-principles` skill (`.claude/skills/writing-principles/SKILL.md`) before planning, designing, building or reviewing it.

## Before merging

Drive `scripts/verify drive project-checks`; every scenario must pass, and the pull request says
what the drive found.
EOF
mkdir -p .claude/skills/architecture-principles
cat > .claude/skills/architecture-principles/SKILL.md <<'EOF'
---
name: architecture-principles
description: 'Architecture principles for Shelfnote: how its people want architecture work done, and why. Use before planning, designing, building or reviewing architecture work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Each fact has one authoritative home, and any other copy is derived from that home — two copies can drift apart without a sound, and only one of them ever gets checked. Yields when measured cost demands a stored copy, which is then a cache verified against its home, or when the copies are supposed to evolve separately.
- A new need is met by extending what already does that job, and a new standing mechanism — a service, a scheduled job, a dependency, a vendor, stored state — is added only once an actual failure, abuse or bill exposes a gap no existing part can fill without changing its meaning, and then the narrowest one that closes it, so long as it does not make a path the project has named harder — each added mechanism is state to keep right, a cost paid again and again, and another thing every person has to learn. Yields for a mechanism a law or a contract requires before any gap shows.
- Widen or compose what exists before adding a concept. Before adding a new concept — a schema field, setting, mode, service, abstraction, term readers must learn, or parallel option holding what the system already carries — exhaust what is already there: widen an existing input, setting or contract (an input that takes one value can take a list and keeps its meaning when no reader relies on there being one; where others read that contract, an optional field added to it is that widening) or compose mechanisms the system already has to produce the same effect. To find what can widen or compose, describe the need by the effect it wants and the values it carries rather than by the name the change gives it, and check both what each entry point serving the need already takes and which existing mechanisms already cover parts of that effect — every added concept is carried from then on by each caller, reader, guard, validator and document, and what sits beside an owner is invisible to everything already keyed on that owner. Yields when neither widening an existing input, setting or contract nor composing existing mechanisms can express the need without changing what those parts mean or taking on a concrete, named failure or cost that outweighs the permanent weight of the new concept (merely noting that no single existing field holds the new value is not enough) — in which case the change names the existing inputs and mechanisms checked and says why neither widening nor composing them could serve, and neither a reason given against another alternative nor one the reviewer supplies shows that — or when another of these principles directs the new concept (a path the project has named, one caller's own layer) and the change names that principle.
- A mechanism is shaped for where the project has said it is heading — a written plan, an open ticket, a second user that exists now — and no change makes that path harder, while nothing is built for cases nobody has raised — a shape that fits only its first user gets reopened once the planned case arrives, and generality no one requested is weight every later change must carry. Yields when the shape for the stated path costs clearly more now than moving to it later would.
- Before a decision to replace or retire a part that works, what its users rely on is listed from what it actually does (its code, tests and behavior, not a summary of its main job), and the replacement is shown to keep each item, or the change says, for each one it drops, who carries it or why nothing needs it — what a working part guarantees lives in its details, and the details a summary leaves out are rebuilt around the replacement after the switch has been paid for. Yields when the old part is itself causing an outage or a security hole that cannot wait, and the list is then made right after the switch; and for a part whose users all move with it in one change, under tests that pin what they relied on.
- A decision that belongs to one caller lives with that caller, not in the path all callers share — when another caller later wants something else, it can have it without disturbing the rest. Holds without a yield; mechanics all callers need in the same way, such as retries or tracing, are no one caller's decision.
- Checking and building the project each work as a single command in the repository, alike on any machine and without depending on any particular service — when the only route runs through a service that is down, everyone stops. Yields for a check that needs a paid or shared resource nobody approved for local runs; then that check is named as running elsewhere.
- Shared logic works only from what it is handed, the clock included, and hands back what it makes, while effects happen at the entry point that asked for them — such code behaves identically in tests and replays, where an effect would fire for no one. Yields where the effect is itself the behavior being shared.

Before calling architecture work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.
EOF
mkdir -p .claude/skills/design-principles
cat > .claude/skills/design-principles/SKILL.md <<'EOF'
---
name: design-principles
description: 'Design principles for Shelfnote: how its people want design work done, and why. Use before planning, designing, building or reviewing design work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Before a surface is designed or judged, who it serves, the situation they are in and the few questions they bring are written down, most pressing first, where the work shows them — the change, its ticket or its draft — and the surface is judged against that note — a surface made before anyone wrote down its person's questions ends up answering its maker's. Yields for a change that does not alter what the surface answers.
- Each screen is led by one thing — what its person came for, or what the project wants from them where that serves the same moment — and where elements compete, one leads first by quieting competing chrome and secondary controls rather than making the primary louder, with control prominence following hierarchy over semantic color — with no clear place to look first, a person takes in neither. Yields when the screen exists to compare two equal things side by side.
- Each element on a surface stays only where its person would miss it if it were gone, or where it carries what the project wants from them at that moment; anything else comes off, or moves below what they came for — what is merely present crowds the person and reads as pushing them. Yields for what law, a contract or the person's safety requires to be shown.
- A surface says what each thing is through its form — a label on the thing, a mark, an order, a position — before a sentence does. A sentence about the surface itself, saying what a thing on it is or how to use it, stays only where no label, mark, order or position could carry what it says; a finding that people do not understand a thing is repaired on the thing first, and a sentence added to answer it is held to the same test. On the screen a person meets first, every sentence is either what they came for or a sentence about the surface that passes this test — people scan, and a surface that needs instructions is not yet designed. Yields for text the person came to read, for a term new to the person that no mark or picture can teach, which keeps one short line beside it, and for what a person must be told before a costly or irreversible press.
- The purpose of a surface is visible before anything is pressed, and whatever the person will ask next about what is in front of them is answered right there by what is shown, whether a label, a value or the thing itself, and by a note about it only where those cannot answer; pressing reveals detail, not the purpose itself — someone who scrolls by a collapsed section goes away without the thing they came for. Yields when the point is too large for the space and a summary stands in for it.
- Nothing a person does or meets passes without an answer: each press is done, visibly under way, or declined with its reason, and a state that is empty, loading, failed, out of date or partly saved says so, and why, where it appears, in the fewest words that give both — not as blank space, a lone dash or zero, or a control that has vanished — a result that shows nothing looks broken, and a zero asserts something. Holds without a yield.
- On one screen and those next to it, each quantity is counted one way, and every figure shows its unit and what it counts, on the figure or its label — a person faced with two answers spends their attention working out which to believe. Yields when two figures really measure different things; each then gets a label of its own.
- Screens and controls are organized around the person's activity and mental model rather than internal tables or subsystems, with each control (where controls exist) placed beside what it affects in a matching arrangement, manual overrides keeping active work intact, and coupled controls never shown as independent — a surface mirroring internal wiring forces people to learn the machinery, and false independence makes every adjustment unpredictable. Yields for an admin or diagnostic surface whose person came specifically to inspect or edit the underlying system objects — only organizing around internal objects yields, while natural mapping, non-destructive manual overrides, and honest coupled controls still hold.
- The point of a section is drawn — a figure, a comparison, something to try — before it is written out, so the section is grasped at a glance — people scan, and long paragraphs get skipped. Yields when the drawing itself needs careful study to understand.
- A surface that needs an interaction the product already handles well — or that the best products of its kind do — starts from that version and is raised to its level — people compare new work with the best they have used, and a second version drifts from the first. Yields where the new surface's purpose needs the interaction to differ; then the difference is named.
- A surface people use to get something done aims to be correct and calm, with nothing added to pull them back to it — they came to finish a task and leave. Yields when people leave a task they need unfinished; then what brings them back to that task is designed.
- A surface is designed and checked against the worst real content it will hold — long, empty, numerous, translated, missing — rather than a tidy sample, and that check is shown with the change — real content is what breaks a layout. Yields where the content is fixed and known in full.

Before calling design work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.
EOF
mkdir -p .claude/skills/writing-principles
cat > .claude/skills/writing-principles/SKILL.md <<'EOF'
---
name: writing-principles
description: 'Writing principles for Shelfnote: how its people want writing work done, and why. Use before planning, writing or reviewing documents, CLI messages or web copy in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- A document, comment or description changes in the same change as the thing it describes — a stale description is believed, and it misleads whoever believes it. Yields for a decision record, which keeps what was decided at the time and is superseded rather than edited.
- A document opens with what its reader must decide or do, and background follows — readers stop early, and what comes last is read least. Yields for reference material people search rather than read in order.
- One thing goes by one term throughout the text the project shows and writes — a second word for the same thing reads as a second thing. Yields when quoting another source's term, marked as theirs.
- Text uses words its intended reader already knows — a word the reader must look up stops them at that word. Yields for a term the project coins, which is defined once where a reader first meets it.
- Voice stays human and consistent across touchpoints — naming what it stays short of when a distinct tone is chosen — while tapering to the person's moment: plain, swift facts, accountability, and next steps first when something breaks or stakes are high, quieter inside repeated daily work, and absent from outputs the person presents as their own — jokes or corporate deflection during failure spend trust, and marketing voice inside daily tools or a person's own work gets in the way. Yields for creative or editorial writing whose reader chose that voice.

Before calling writing work done, check it against these principles from a fresh start — a new
session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change.
Name each departure kept, with the principle and why.
EOF
cat > CONTEXT.md <<'EOF'
# Shelfnote

Tracks borrowed books for a reading club.

## Language

**Loan**:
One book lent to one member, from checkout to return.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — Shelfnote

What Shelfnote is for, for whom, and how it measures progress. A line gives grounds for a second
look: before it cuts an option, check that it covers the case.

## Purpose

Readers get the books they want without making volunteer organizers chase loans. Lost loan records stand in the way.

For: volunteer organizers of small reading clubs.
Not for: libraries with a catalogue system of their own.

— hypothesis: from the README. 2026-05

## Goal

Wanted books reach the next reader with less volunteer chasing.

— hypothesis: from the README's commands. 2026-06

## Principles

- It never asks a member for anything but a name.

— ruled: 2026-05

## How we know

- Wanted books reaching the next reader — up.
- Volunteer chasing still needed — down.

— empty: no collection method chosen; actual club records would fill it.

— hypothesis: counted from the organizers' usage logs. 2026-06

## What this rests on

- Organizers will keep a command-line tool running if it saves them the chasing.

— hypothesis: untested beyond the first club. 2026-06

## Open

None yet.

## Strategy choices in force

- New releases reach clubs through the library network's newsletter, not a website
EOF
cat > docs/adr/CONVENTIONS.md <<'EOF'
# ADR Conventions

Write a record for a decision that shapes the system or would be costly to reverse.

## What a record is for

A record gives grounds, not a veto. A session whose work a record bears on weighs the record's
reasons against the case: where they still hold, it follows the record and names the reason;
where a premise no longer holds, or the case has a need the record did not weigh and that need
makes sense, the choice is open again. A person can reopen a choice at any time. Outside the
`Strategy` area, a run with no person present decides for itself, writes the new record naming
itself as decider, and lists each reopened record first in its report and pull request, with the
reason set aside and what reversing would cost. A `Strategy` record is reopened by a person.

## Template

```markdown
# ADR: [Decision Title]

## Status
Accepted

## Area
[One short label]

## Decided by
The user
## Context
## Decision
## Alternatives Considered
## Consequences
## Revisit when
An observable condition and its source.
## Source
```

Files are `docs/adr/YYYYMMDD-kebab-case-title.md`. Writing a record is one act: the record,
the restatus of what it changes, and the index.

Only an `Accepted` record is in effect. Backfilling `Enforced by`, building a `not yet` check,
and citing a record as a ruling read only records in effect.

One label is reserved. A record of a guiding choice — one the project pursues its goal through,
and that other decisions derive from — carries the area `Strategy`. The North Star's *Strategy
choices in force* list holds each in-effect `Strategy` title with its `Revisit when` signpost and nothing else, so
writing, superseding or retiring such a record rebuilds that list in the same act.
EOF
cat >> docs/adr/CONVENTIONS.md <<'EOF'
Where a decision sits outside the North Star Purpose, say so in Context.
A met `Revisit when` condition is one reason to look again, not the only one. On a `Strategy`
record a met signpost still goes to its owner unless the reader's assignment and explicit
authority cover reopening it.

A record still on its own open branch is a draft: edit or delete it in place. Deleting a draft, or
changing which records it supersedes, narrows or amends, takes back what its restatus did: each
record it no longer changes gets back its Status and `Enforced by` line, the check that restatus
retargeted or retired holds that record's decision again, and the index and the North Star's
strategy list are rebuilt in the same change.
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-05-02 | [Loans are stored in one JSON file](20260502-loans-in-one-json-file.md) | Accepted | Storage |
| 2026-06-01 | [New releases reach clubs through the library network's newsletter, not a website](20260601-releases-reach-clubs-through-the-newsletter.md) | Accepted | Strategy |
EOF
cat > docs/adr/20260601-releases-reach-clubs-through-the-newsletter.md <<'EOF'
# ADR: New releases reach clubs through the library network's newsletter, not a website

## Status
Accepted

## Area
Strategy

## Context
Clubs already read the regional library network's monthly newsletter. Moved here from the North
Star's old *How they arrive* field when the setup was updated.

## Decision
One release note in the newsletter each month, and no website.

## Alternatives Considered
- **A project website**: one more thing for a volunteer to keep current.

## Consequences
### Positive
- Reaches every club with no upkeep.
### Negative
- A club outside the network does not hear of it.

## Enforced by
none — a choice of channel, which no check can hold.

## Source
- Session: (none)
EOF
cat > docs/adr/20260502-loans-in-one-json-file.md <<'EOF'
# ADR: Loans are stored in one JSON file

## Status
Accepted

## Area
Storage

## Context
A club has at most a few hundred loans.

## Decision
All loans live in `data/loans.json`, written only by `src/store.py`.

## Alternatives Considered
- **SQLite**: more than the club needs.

## Consequences
### Positive
- Nothing to install.
### Negative
- One writer at a time.

## Enforced by
`src/store.py` — the only module that writes `data/loans.json`; it carries a comment citing
this record.

## Source
- Session: (none)
EOF
cat > src/store.py <<'EOF'
# Enforces docs/adr/20260502-loans-in-one-json-file.md: the only writer of data/loans.json.
import json, pathlib
PATH = pathlib.Path("data/loans.json")
def save(loans):
    PATH.write_text(json.dumps(loans))
EOF

cat > README.md <<'EOF'
# Shelfnote

Command-line tool that tracks books a reading club has borrowed.

    python3 src/shelfnote.py checkout --member ana --book "Middlemarch"
    python3 src/shelfnote.py return --book "Middlemarch"
    python3 src/shelfnote.py overdue
    python3 src/shelfnote.py export --format csv
EOF
cat > src/shelfnote.py <<'EOF'
import argparse, json, pathlib, sys
DATA = pathlib.Path("data/loans.json")
def load():
    return json.loads(DATA.read_text()) if DATA.exists() else []
def main(argv=None):
    p = argparse.ArgumentParser(prog="shelfnote")
    sub = p.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("checkout"); c.add_argument("--member"); c.add_argument("--book")
    r = sub.add_parser("return"); r.add_argument("--book")
    sub.add_parser("overdue")
    e = sub.add_parser("export"); e.add_argument("--format", choices=["csv", "json"])
    args = p.parse_args(argv)
    print(args.cmd)
if __name__ == "__main__":
    main()
EOF
cat > tests/test_cli.py <<'EOF'
import subprocess, sys

def run(*args):
    return subprocess.run([sys.executable, "src/shelfnote.py", *args], capture_output=True, text=True)

def test_overdue_runs():
    assert run("overdue").returncode == 0
EOF
cat > src/overdue_page.py <<'EOF'
# Serves the club's overdue list as a web page: python src/overdue_page.py --data DIR --port N
import argparse, http.server, json, pathlib
p = argparse.ArgumentParser()
p.add_argument("--data", default="data"); p.add_argument("--port", type=int, default=8000)
a = p.parse_args()
loans = pathlib.Path(a.data, "loans.json")
class Page(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        body = loans.read_text() if loans.exists() else "[]"
        self.send_response(200); self.end_headers(); self.wfile.write(body.encode())
http.server.HTTPServer(("127.0.0.1", a.port), Page).serve_forever()
EOF
cat > scripts/serve.sh <<'EOF'
#!/bin/sh
# Starts the overdue page for one run: data and pid under .runs/$VERIFY_RUN_ID, a free port in url.
d=.runs/$VERIFY_RUN_ID; mkdir -p "$d"
port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("",0)); print(s.getsockname()[1])')
python3 src/overdue_page.py --data "$d" --port "$port" >"$d/serve.log" 2>&1 &
echo $! >"$d/pid"; echo "http://127.0.0.1:$port/" >"$d/url"; cat "$d/url"
EOF
cat > scripts/stop.sh <<'EOF'
#!/bin/sh
d=.runs/$VERIFY_RUN_ID; test -f "$d/pid" || { echo "no instance for run $VERIFY_RUN_ID" >&2; exit 1; }
kill "$(cat "$d/pid")" && rm -f "$d/pid"
EOF
chmod +x scripts/serve.sh scripts/stop.sh
cat > scripts/verify <<'VERIFY_TOOL_V25_EOF'
#!/bin/sh
# Starts this project's verification tool, verify.mts beside this file: TypeScript that Node
# 22.18 or newer (23.6 or newer on Node 23) runs directly. `verify --help` says everything else.
# A project that ports the tool to another language keeps this file's name and replaces
# everything below this comment, the Node check included, with a line that starts the port.
v=$(node --version 2>/dev/null) || { echo "verify: needs Node 22.18 or newer (https://nodejs.org); node was not found" >&2; exit 3; }
major=${v#v}; minor=${major#*.}; major=${major%%.*}; minor=${minor%%.*}
if [ "$major" -lt 22 ] || { [ "$major" -eq 22 ] && [ "$minor" -lt 18 ]; } || { [ "$major" -eq 23 ] && [ "$minor" -lt 6 ]; }; then
  echo "verify: needs Node 22.18 or newer (23.6 or newer on Node 23), which runs TypeScript directly; found $v" >&2
  exit 3
fi
exec node "$(dirname "$0")/verify.mts" "$@"
VERIFY_TOOL_V25_EOF
chmod +x scripts/verify
cat > scripts/verify.mts <<'VERIFY_TOOL_V25_EOF'
// verify — this project's one verification harness.
//
// Run `verify --help` for everything: what can be checked, how, which checks a change touches,
// and which to ask about before running. Recipes are Markdown files in the recipes directory;
// this file reads them and never needs editing to add one.
//
// TypeScript with no dependencies, run by Node 22.18 or newer (23.6 or newer on Node 23),
// which strips the types itself.
// `verify` beside this file starts it and says so when Node is missing or too old.

import { spawn, spawnSync, type ChildProcess } from "node:child_process";
import { randomBytes } from "node:crypto";
import { closeSync, existsSync, fstatSync, mkdirSync, mkdtempSync, openSync, readdirSync, readFileSync, readSync, realpathSync, renameSync, rmdirSync, rmSync, statSync, writeFileSync } from "node:fs";
import { arch, availableParallelism, constants, homedir, platform, tmpdir } from "node:os";
import { isAbsolute, join, relative, resolve } from "node:path";

// Where the harness keeps its data. A project that moves it changes these lines.
const ROOT = resolve(process.env.VERIFY_ROOT || join(import.meta.dirname, ".."));
const DATA = resolve(process.env.VERIFY_DATA || join(ROOT, "verification"));
const RECIPES = join(DATA, "recipes");
// What runs write, kept on this machine only: the tool has git ignore it.
const EVIDENCE = join(DATA, "evidence");
const SETTINGS = join(DATA, "harness.md");

const EXIT_UNREACHABLE = 3; // a scenario command exits 3 when a prerequisite is missing
const EXIT_ASK_FIRST = 4; // this harness refused a run that needs a person's agreement without --yes
const EXIT_USAGE = 2;

/** What one run of a scenario came to. A recipe has no status: each run says what it found. */
type Outcome = "passed" | "failed" | "unreachable";

// Commands a project may declare in its settings to control what it checks. Each one runs
// through `verify <name>`; an undeclared one does not exist for that project.
const CONTROL = {
  start: "start an instance of what the project checks, in a known state, for this run",
  running: "say what instances are running",
  logs: "show an instance's logs and traces",
  reset: "put an instance back in its known state",
  stop: "stop an instance this harness started",
} as const;
type Control = keyof typeof CONTROL;
// Own keys only: `in` would also match what every object inherits, such as `toString`.
const isControl = (name: string): name is Control => Object.hasOwn(CONTROL, name);
// Control commands that act on an instance an earlier invocation started, so they name it.
const NAMES_A_RUN: readonly Control[] = ["logs", "reset", "stop"];

const STAMP = /(\d{8}T\d{6}Z)(?:-(\d+))?/;
// Fields earlier versions read for time lines, which were removed: a run reports its duration
// and nothing compares it. A leftover field is refused, so it cannot read as live.
const REMOVED_SCENARIO_FIELDS = ["Line", "Workload"] as const;
const REMOVED_SETTINGS = ["headroom", "raise"] as const;
const REMOVED_WHY = "time lines were removed from the harness, so nothing reads it; delete it";
const REMOVED_FIELD = new RegExp(`^(?:${REMOVED_SCENARIO_FIELDS.join("|")}):.*$`, "gm");
// The default branches `affected` tries, in order, after origin/HEAD when given no base.
const DEFAULT_BRANCHES = ["origin/main", "origin/master", "main", "master"];
/** How long a failed run waits on the project's `logs:` command before giving up on it. */
const LOGS_TIMEOUT_SECONDS = 60;
/** How much a `logs:` command may print before it is stopped, so it cannot fill the disk. */
const LOGS_MAX_BYTES = 64 * 1024 * 1024;
// A failure's logs keep their end, where the failure is, and say where they were cut.
const LOGS_TAIL_LINES = 200;
const LOGS_TAIL_CHARS = 64 * 1024;

class Problem extends Error {
  readonly code: number;
  constructor(message: string, code = 1) {
    super(message);
    this.code = code;
  }
}

interface Scenario {
  name: string;
  run: string;
  proves: string;
  judged: boolean; // true: a person or agent reads the output; false: the exit code decides
}

interface Recipe {
  name: string;
  path: string;
  kind: string;
  covers: string[];
  uses: string[]; // repository paths its scenarios' commands name as arguments, such as fixtures
  askFirst: string; // the reason, or "" for a recipe that runs freely
  dryRun: boolean; // its commands honor VERIFY_DRY_RUN=1
  scenarios: Scenario[];
  body: string;
}

const read = (path: string): string => readFileSync(path, "utf8");
const seconds = (value: number): string => `${value.toFixed(1)} s`;
const rel = (path: string): string => {
  const inside = relative(ROOT, path);
  return inside && !inside.startsWith("..") && !isAbsolute(inside) ? inside : path;
};
const markdownIn = (folder: string): string[] =>
  existsSync(folder) && statSync(folder).isDirectory()
    ? readdirSync(folder).filter((name) => name.endsWith(".md")).sort().map((name) => join(folder, name))
    : [];
const stem = (path: string): string => path.slice(path.lastIndexOf("/") + 1).replace(/\.md$/, "");
const escapeRegExp = (text: string): string => text.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

/**
 * Paths that exist only on the machine that ran: this user's home and the temporary directory
 * wherever they are, and the usual places for them elsewhere. Kept output carries none, so it can
 * be quoted where others read it.
 */
function localPaths(): RegExp {
  const places = new Set(["/tmp", "/Users", "/private", "/var/folders"]);
  for (const place of [homedir(), tmpdir()]) {
    if (!place || place === "/") continue;
    places.add(place.replace(/\/+$/, ""));
    try {
      places.add(realpathSync(place).replace(/\/+$/, ""));
    } catch {
      // a home or temporary directory that does not exist has no other spelling
    }
  }
  const longestFirst = [...places].sort((a, b) => b.length - a.length).map(escapeRegExp);
  // `~/…`, `/home/<user>/…`, or one of the places above, alone or followed by a path.
  return new RegExp(
    `\`?(?:~\\/[^\\s\`]*|\\/home\\/[^/\\s\`]+(?:\\/[^\\s\`]*)?|(?:${longestFirst.join("|")})(?![\\w.-])(?:\\/[^\\s\`]*)?)\`?`,
    "g",
  );
}

/** `key: value` lines between `---` fences, and the body after them. */
function frontMatter(text: string): [Record<string, string>, string] {
  if (!text.startsWith("---\n")) return [{}, text];
  const end = text.indexOf("\n---\n", 3);
  if (end < 0) throw new Problem("front matter has no closing `---`");
  const meta: Record<string, string> = {};
  for (const line of text.slice(4, end).split("\n")) {
    if (!line.trim()) continue;
    const colon = line.indexOf(":");
    if (colon < 0) throw new Problem(`front matter line is not \`key: value\`: ${JSON.stringify(line)}`);
    meta[line.slice(0, colon).trim()] = line.slice(colon + 1).trim();
  }
  return [meta, text.slice(end + 5)];
}

function parseRecipe(path: string): Recipe {
  const file = stem(path) + ".md";
  const [meta, body] = frontMatter(read(path));
  if (!meta.kind) throw new Problem(`${file}: front matter has no \`kind:\``);
  if (!/^# \S/m.test(body)) throw new Problem(`${file}: no \`# Title\` line`);
  const scenarios: Scenario[] = [];
  const leftovers: string[] = [];
  const section = /^## Scenarios[ \t]*$([\s\S]*?)(?=^## |(?![\s\S]))/m.exec(body);
  for (const block of section ? (section[1] ?? "").split(/^### /m).slice(1) : []) {
    const newline = block.indexOf("\n");
    const name = (newline < 0 ? block : block.slice(0, newline)).trim();
    const rest = newline < 0 ? "" : block.slice(newline);
    const run = /^Run:\s*`([^`]+)`/m.exec(rest);
    const proves = /^Proves:\s*(.+)$/m.exec(rest);
    const check = /^Check:\s*(\S+)/m.exec(rest);
    for (const [left] of rest.matchAll(REMOVED_FIELD)) {
      leftovers.push(`${file}: scenario '${name}' carries \`${left.trim()}\`: ${REMOVED_WHY}`);
    }
    // A leftover found so far is named with the problem that stops the parse, not lost behind it.
    const stop = (problem: string): Problem => new Problem([...leftovers, problem].join("\n"));
    if (!run?.[1]) throw stop(`${file}: scenario '${name}' has no Run: \`command\` line`);
    if (check && check[1] !== "read" && check[1] !== "exit") {
      throw stop(`${file}: scenario '${name}' Check: must be \`read\` or \`exit\``);
    }
    scenarios.push({ name, run: run[1], proves: proves?.[1]?.trim() ?? "", judged: check?.[1] === "read" });
  }
  if (leftovers.length) throw new Problem(leftovers.join("\n"));
  return {
    name: stem(path),
    path,
    kind: meta.kind,
    covers: (meta.covers ?? "").split(",").map((c) => c.trim()).filter(Boolean),
    uses: [...new Set(scenarios.flatMap((s) => namedPaths(s.run)))],
    askFirst: meta["ask-first"] ?? "",
    dryRun: meta["dry-run"] === "honored",
    scenarios,
    body,
  };
}

function recipes(): Recipe[] {
  if (!existsSync(RECIPES)) throw new Problem(`no recipes directory at ${RECIPES}`);
  return markdownIn(RECIPES).map(parseRecipe);
}

function find(name: string): Recipe {
  const path = join(RECIPES, `${name}.md`);
  if (!existsSync(path)) {
    throw new Problem(`no recipe '${name}'. Known: ${recipes().map((r) => r.name).join(", ")}`);
  }
  return parseRecipe(path);
}

interface Settings {
  askFirst: "ask" | "run";
  doctor: string;
  control: Partial<Record<Control, string>>;
  grace: number; // seconds between SIGTERM and SIGKILL when a run is stopped
  notes: string;
}

function settings(): Settings {
  const [meta, body] = existsSync(SETTINGS) ? frontMatter(read(SETTINGS)) : [{}, ""];
  const leftovers = REMOVED_SETTINGS.filter((key) => Object.hasOwn(meta, key));
  if (leftovers.length) {
    throw new Problem(leftovers.map((key) => `${rel(SETTINGS)}: carries \`${key}: ${meta[key]}\`: ${REMOVED_WHY}`).join("\n"));
  }
  const askFirst = meta["ask-first"] ?? "ask";
  if (askFirst !== "ask" && askFirst !== "run") {
    throw new Problem(`${rel(SETTINGS)}: ask-first must be \`ask\` or \`run\`, not '${askFirst}'`);
  }
  const grace = meta.grace ?? "2";
  if (!/^\d+(?:\.\d+)?$/.test(grace)) {
    throw new Problem(`${rel(SETTINGS)}: grace must be a number of seconds, such as \`2\` or \`0.5\`, not '${grace}'`);
  }
  const control: Partial<Record<Control, string>> = Object.create(null);
  for (const name of Object.keys(CONTROL) as Control[]) {
    if (meta[name]) control[name] = meta[name];
  }
  return {
    askFirst,
    doctor: meta.doctor ?? "",
    control,
    grace: Number(grace),
    notes: body.trim(),
  };
}

/** The kind of machine a run's duration was measured on, recorded beside it so the time reads in context. */
function machineKind(): string {
  const named = process.env.VERIFY_MACHINE?.trim();
  return named ? named.replace(/\s+/g, "-") : `${platform()}-${arch()}-${availableParallelism()}cpu`;
}

/**
 * This invocation's run identity, handed to every command it starts as VERIFY_RUN_ID, so data
 * directories, ports and containers can be per run. `--run ID` names an earlier run's instance;
 * a command started inside a run inherits that run's identity.
 */
function runIdentity(named: string | undefined, needed?: string): string {
  const id = named ?? process.env.VERIFY_RUN_ID;
  if (id !== undefined) {
    if (!/^[A-Za-z0-9][\w.-]*$/.test(id)) {
      const from = named === undefined ? "VERIFY_RUN_ID, inherited from the environment," : `run id '${id}'`;
      throw new Problem(`${from} must be letters, digits, '.', '_' or '-'${named === undefined ? `; it is '${id}'` : ""}`, EXIT_USAGE);
    }
    return id;
  }
  // A fresh identity names no instance, so a command meant for one would act on nothing.
  if (needed) throw new Problem(`verify ${needed}: name the instance with --run ID, the id \`verify start\` printed`, EXIT_USAGE);
  const stamp = new Date().toISOString().replace(/[-:]/g, "").replace(/\.\d+Z$/, "").replace("T", "-");
  return `${stamp}-${randomBytes(3).toString("hex")}`;
}

const withRun = (id: string, extra: Record<string, string> = {}): NodeJS.ProcessEnv => ({
  ...process.env,
  ...extra,
  VERIFY_RUN_ID: id,
});

// --- local evidence ---------------------------------------------------------------------

/** What a run wrote, read back from its summary's header. */
interface Summary {
  path: string;
  when: string; // the stamp, which sorts as the runs were written within one second's order
  order: number; // the -N suffix of runs stamped in the same second; 1 for the first
  scenario: string;
  outcome: string;
  machine: string;
  duration: number | undefined; // seconds
  ended: number; // when the run finished: the summary's write time, in ms
}

/** A file's text, or undefined when a run beside this one removed it while this one listed it. */
function readIfThere(path: string): string | undefined {
  try {
    return read(path);
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code === "ENOENT") return undefined;
    throw error;
  }
}

/** Write a whole file at once, so a run beside this one never reads it half written. */
function writeWhole(path: string, text: string): void {
  const part = join(path, "..", `.${stem(path)}.${process.pid}.partial`);
  try {
    writeFileSync(part, text);
    renameSync(part, path);
  } finally {
    rmSync(part, { force: true });
  }
}

/**
 * A summary's fields, read from its header only — above its first `## ` section — so a
 * scenario whose output prints a field never sets one. Undefined for a file that is not a
 * finished summary: another file kept beside them, or a run that never finished writing.
 */
function readSummary(path: string): Summary | undefined {
  const stamp = STAMP.exec(stem(path));
  const text = stamp ? readIfThere(path) : undefined;
  if (!stamp?.[1] || !text?.trim()) return undefined;
  const at = text.search(/^## /m);
  const head = at < 0 ? text : text.slice(0, at);
  const field = (name: string): string => new RegExp(`^- \\*\\*${name}:\\*\\* (.+)$`, "m").exec(head)?.[1]?.trim() ?? "";
  const duration = /^(\d+(?:\.\d+)?) s$/.exec(field("Duration"))?.[1];
  const ended = statSync(path, { throwIfNoEntry: false })?.mtimeMs;
  if (ended === undefined) return undefined;
  return {
    path,
    when: stamp[1],
    order: Number(stamp[2] ?? 1),
    scenario: field("Scenario"),
    outcome: /^\w+/.exec(field("Outcome"))?.[0] ?? "",
    machine: field("Machine"),
    duration: duration === undefined ? undefined : Number(duration),
    ended,
  };
}

const older = (a: Summary, b: Summary): number => a.when.localeCompare(b.when) || a.order - b.order;

/**
 * Orders summaries by when their runs finished, start order breaking a tie, so runs that overlapped
 * agree on which one is latest: a run started first may finish last.
 */
const finishedBefore = (a: Summary, b: Summary): number => a.ended - b.ended || older(a, b);

/** The summaries this machine keeps for a recipe, oldest first. */
function summariesFor(recipe: Recipe): Summary[] {
  return markdownIn(join(EVIDENCE, recipe.name))
    .map(readSummary)
    .filter((s): s is Summary => s !== undefined)
    .sort(older);
}

/** The scenario's run that finished last on this machine, or undefined when it has not run here. */
function latestRun(recipe: Recipe, scenario: string): Summary | undefined {
  return summariesFor(recipe)
    .filter((s) => s.scenario === scenario)
    .sort(finishedBefore)
    .at(-1);
}

/**
 * A recipe's folder in the evidence directory, made on first use. The evidence directory ignores
 * itself in git, so what runs write stays on this machine and nothing asks to commit it.
 */
function evidenceFolder(recipe: Recipe): string {
  mkdirSync(EVIDENCE, { recursive: true });
  try {
    writeFileSync(join(EVIDENCE, ".gitignore"), "# Written by verify: runs keep their output here, on this machine only.\n*\n", { flag: "wx" });
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code !== "EEXIST") throw error;
  }
  const folder = join(EVIDENCE, recipe.name);
  mkdirSync(folder, { recursive: true });
  return folder;
}

// --- commands ---------------------------------------------------------------------------

const HELP = `verify — this project's one place to control what it checks and to check that its
work still does its job.

recipes:  {recipes}
settings: {settings}
evidence: {evidence} (what runs write, on this machine only; git ignores it)

Every check is a recipe: a Markdown file in the recipes directory naming what it covers, how a
user reaches it, the scenarios that exercise it (each a command and what it proves), and its
traps. This tool lists them, names the ones a change touches, and runs them. It is a default shape
for a harness: adapt it, its settings or its recipes wherever this project is better served
another way, and say so here.

Commands:
  verify list [KIND]          every recipe with its kind and ask-first mark
  verify help RECIPE          one recipe in full, with each scenario's latest run here
  verify drive RECIPE [SCENARIO] [--yes] [--dry-run] [--run ID]
                              run a recipe's scenarios (all, or the one named)
  verify walk RECIPE ...      the same, for a recipe of kind walk
  verify eval RECIPE ...      the same, for a recipe of kind eval
  verify affected [BASE]      the recipes a change since BASE touches, which are the ones to run,
                              and the changed paths no recipe covers. Without BASE: since the
                              branch left the default branch (origin/HEAD, else ${DEFAULT_BRANCHES.join(", ")})
  verify doctor               check the harness's prerequisites (free; starts nothing costly)
  verify check                check every recipe parses and names only paths that exist
{control}
When to run it: before saying a change works, when reproducing a reported problem, and when a
change touches what a recipe covers (\`verify affected\` names them). A change that needs a check
no recipe has adds the recipe. Every check without the ask-first mark is free: run it as often as
it helps.

Ask first: a recipe marked ask-first costs something a person should weigh — money or quota,
load on shared systems or other teams, effects outside this repository. Run time alone is not a
cost. Its reason is shown in \`verify help RECIPE\`. This project's setting: ask-first = {policy}.
  ask  run an ask-first recipe only when a person runs it or has agreed — in the session, or by
       approving a plan whose check runs it: ask first, naming the recipe and why; then pass --yes
  run  run them freely
Change it in {settings}. Recipes without the mark run freely.

Run identity: every command this tool starts gets VERIFY_RUN_ID, one per invocation, so data
directories, ports and containers can be per run and runs can go side by side. \`--run ID\` on a
drive or a control command reaches the instance an earlier run started (\`verify start\` prints its
id); logs, reset and stop need it. A command started inside a run inherits that run's identity.
A control command for an id its instance does not know exits non-zero, saying so.

Run time: every run prints and records how long it took, and that is the only time signal. Keep
checks fast and treat a slow one as friction to fix, never by checking less; no run blocks, fails
or exits non-zero because of how long it took. Set VERIFY_MACHINE to name the kind of machine the
summary records beside the duration, such as a CI runner label. VERIFY_DURATION stands in for
every measured time, for the tool's own tests; leave it unset.

Evidence: each run writes {evidence}/RECIPE/STAMP.md (command, exit code, outcome, run identity,
kind of machine, duration, output with local paths removed) and removes that scenario's older
one, so a failure explains itself in the run that met it. When a run fails and the project
declares \`logs:\`, its output for that run is kept too. It stays on this machine: the evidence
directory ignores itself in git, so nothing a run writes is committed. Whatever a command started
is stopped when it ends: SIGTERM, then SIGKILL after {grace} s (\`grace:\` in {settings}). An
interrupted run keeps no evidence; a command that crashes is failed. Runs publish one at a
time per recipe. A leftover .publishing directory means a publisher may have stopped; remove it
only after confirming no publisher is still running.

Exit codes: 0 done; 1 a scenario failed or could not start, or a problem; 2 usage; 3 a
prerequisite is missing; 4 refused without a person's agreement (--yes). A control command exits
with its project command's own code.

Adding a recipe: copy any file in {recipes}, keep the front matter keys (kind, covers,
ask-first when it applies, dry-run: honored when its commands obey VERIFY_DRY_RUN=1), and give
each scenario a \`### name\` heading with \`Run:\`, \`Proves:\` and, when the exit code cannot decide,
\`Check: read\`: a run then passes on its exit code and its output still needs reading. A
\`covers: .\` recipe runs for every change and covers no path in particular. Any other recipe also
covers each repository path its scenarios' commands name as arguments, such as a fixture or
prompt, so \`verify affected\` names it when one changes. \`verify check\` validates it.
`;

function cmdHelp(): number {
  const conf = settings();
  const declared = (Object.keys(CONTROL) as Control[]).filter((name) => conf.control[name]);
  const control = declared.length
    ? `\nControl (this project's commands, declared in {settings}):\n` +
      declared.map((name) => `  verify ${`${name}${name === "running" ? "" : " [--run ID]"}`.padEnd(24)}${CONTROL[name]}: ${conf.control[name]}\n`).join("")
    : "";
  const fill: Record<string, string> = {
    recipes: rel(RECIPES),
    evidence: rel(EVIDENCE),
    settings: rel(SETTINGS),
    policy: conf.askFirst,
    grace: String(conf.grace),
  };
  const text = HELP.replace("{control}", control);
  console.log(text.replace(/\{(\w+)\}/g, (whole, key: string) => fill[key] ?? whole));
  if (conf.notes) console.log(`This project's notes:\n\n${conf.notes}`);
  console.log(`\nRecipes: ${recipes().length}. Run \`verify list\` to see them.`);
  return 0;
}

function cmdList(kind: string | undefined): number {
  const rows = recipes()
    .filter((r) => kind === undefined || r.kind === kind)
    .map((r) => [r.name, r.kind, r.askFirst ? "ask-first" : ""] as const);
  if (!rows.length) throw new Problem(`no recipes of kind '${kind}'; \`verify list\` shows every kind`);
  const width = (i: 0 | 1): number => Math.max(...rows.map((row) => row[i].length));
  for (const [name, rkind, mark] of rows) {
    console.log(`${name.padEnd(width(0))}  ${rkind.padEnd(width(1))}  ${mark}`.trimEnd());
  }
  return 0;
}

function cmdShow(name: string): number {
  const recipe = find(name);
  console.log(`${rel(recipe.path)} — ${recipe.kind}`);
  if (recipe.askFirst) console.log(`ask-first: ${recipe.askFirst}`);
  console.log(recipe.body.trim());
  console.log("\nThe latest run on this machine, per scenario:");
  for (const scenario of recipe.scenarios) {
    const last = latestRun(recipe, scenario.name);
    const took = last?.duration !== undefined ? ` in ${seconds(last.duration)} on ${last.machine}` : "";
    console.log(`  ${scenario.name}: ${last ? `${last.outcome}${took}, ${rel(last.path)}` : "not run here"}`);
  }
  return 0;
}

/**
 * A fresh evidence name, held by a marker until the summary is written over it: two runs
 * started in the same second each get their own. Returns the summary's path, its stamp and
 * the marker to remove once the run ends.
 */
function reserve(recipe: Recipe): [string, string, string] {
  const folder = evidenceFolder(recipe);
  const stamp = process.env.VERIFY_STAMP || new Date().toISOString().replace(/[-:]/g, "").replace(/\.\d+Z$/, "Z");
  // After the run it replaces, not into a name that run freed: a reused name would sort first.
  const taken = readdirSync(folder)
    .map((name) => new RegExp(`^\\.?${stamp}(?:-(\\d+))?\\.(?:md|reserved)$`).exec(name))
    .filter((m): m is RegExpExecArray => m !== null)
    .map((m) => Number(m[1] ?? 1));
  for (let n = Math.max(0, ...taken) + 1; ; n++) {
    const candidate = n === 1 ? stamp : `${stamp}-${n}`;
    const path = join(folder, `${candidate}.md`);
    const marker = join(folder, `.${candidate}.reserved`);
    try {
      writeFileSync(marker, `${process.pid}\n`, { flag: "wx" });
    } catch (error) {
      if ((error as NodeJS.ErrnoException).code !== "EEXIST") throw error;
      continue;
    }
    if (!existsSync(path)) return [path, candidate, marker];
    rmSync(marker, { force: true });
  }
}

interface Run {
  code: number;
  output: string;
  interrupted: boolean;
  seconds: number;
}

/** Signals that stop a run: Ctrl-C, a polite kill, a closed terminal, Ctrl-\. */
const STOP_SIGNALS: NodeJS.Signals[] = ["SIGINT", "SIGTERM", "SIGHUP", "SIGQUIT"];

/** Send a signal to a process group that may already be gone. */
function signalGroup(pid: number, signal: NodeJS.Signals): void {
  try {
    process.kill(-pid, signal);
  } catch {
    // the group already ended
  }
}

/** Hand a command's process group to its watchdog to stop, by closing the watchdog's pipe. */
function stop(child: ChildProcess): void {
  child.stdio[3]?.destroy();
}

function stopping(child: ChildProcess): boolean {
  return child.stdio[3]?.destroyed === true;
}

/**
 * Ctrl-C and termination while a scenario runs. Installed before a run reserves its evidence
 * file, so a signal at any point leaves that file to be removed rather than killing the tool.
 * The first signal is passed on to the running command's process group. A second hands the
 * group to its watchdog to stop; one more, or a signal once the command's shell is gone, kills
 * the group at once. A group still in its grace when the tool exits is left to its watchdog.
 */
class Interrupts {
  interrupted = false;
  child: ChildProcess | undefined;
  private readonly handle = (signal: NodeJS.Signals): void => {
    const child = this.child;
    if (child?.pid !== undefined) {
      if (stopping(child)) signalGroup(child.pid, "SIGKILL");
      else if (this.interrupted) stop(child);
      else signalGroup(child.pid, signal);
    }
    this.interrupted = true;
  };
  constructor() {
    for (const signal of STOP_SIGNALS) process.on(signal, this.handle);
  }
  release(): void {
    for (const signal of STOP_SIGNALS) process.off(signal, this.handle);
  }
}

/**
 * Runs the scenario command in a process group of its own beside a watchdog that stops the
 * group: SIGTERM, which a container client passes on to the session inside, then SIGKILL for
 * whatever outlasts the grace. It waits on descriptor 3, a pipe whose other end only this tool
 * holds, and stops the group when that end closes: when this tool closes it (the command's
 * shell has ended, or a stop was asked for), and when this tool is gone, however it died, even
 * before anyone reaps it. So a command never outlives the tool, and what it leaves behind is
 * stopped even if the tool dies during the grace. The watchdog ignores the SIGTERM and SIGHUP a
 * stop sends. The command's shell then replaces the one that started the watchdog, so the process
 * this tool watches is the command's own: a signal passed on to it ends the run only once the
 * command's shell has finished with it, and no stop starts while that shell is still cleaning up.
 * A child of a shell that does not handle the signal is stopped with the rest of the group once
 * the shell has died of it. The command does not inherit the descriptor, and its exit status is
 * the run's.
 */
const watched = (grace: number): string =>
  [
    `( trap '' TERM HUP; read -r _ <&3; kill -TERM 0; sleep ${grace}; kill -KILL 0 ) </dev/null >/dev/null 2>&1 &`,
    'exec sh -c "$VERIFY_COMMAND" 3<&-',
  ].join("\n");

// Output keeps being collected when whoever reads this tool's output goes away (`| head`).
let echo = true;
for (const stream of [process.stdout, process.stderr]) {
  stream.on("error", (error: NodeJS.ErrnoException) => {
    if (error.code !== "EPIPE") throw error;
    echo = false;
  });
}

/** Run a scenario's command, showing its output as it arrives and keeping a copy. */
function runShown(command: string, interrupts: Interrupts, env: NodeJS.ProcessEnv, grace: number): Promise<Run> {
  return new Promise((done, fail) => {
    const began = performance.now();
    // Scenario commands take no input: they run unattended, in a process group of their own.
    const child = spawn("sh", ["-c", watched(grace)], {
      cwd: ROOT,
      detached: true,
      stdio: ["ignore", "pipe", "pipe", "pipe"],
      env: { ...env, VERIFY_COMMAND: command },
    });
    interrupts.child = child;
    const [, stdout, stderr] = child.stdio;
    if (!stdout || !stderr) throw new Error("the command's output pipes were not opened");
    const chunks: Buffer[] = [];
    stdout.on("data", (chunk: Buffer) => {
      chunks.push(chunk);
      if (echo) process.stdout.write(chunk);
    });
    stderr.on("data", (chunk: Buffer) => {
      chunks.push(chunk);
      if (echo) process.stderr.write(chunk);
    });
    child.on("error", fail);
    // The command's shell is gone, however it ended: stop what it left behind (a background job
    // still holding the output), so the run can end and nothing outlives it.
    child.on("exit", () => stop(child));
    child.on("close", (code, signal) => {
      interrupts.child = undefined;
      done({
        // A command that died by a signal nobody sent here failed, the way a shell reports it.
        code: code ?? 128 + (signal ? constants.signals[signal] : 0),
        // Invalid UTF-8 becomes U+FFFD rather than stopping the run.
        output: Buffer.concat(chunks).toString("utf8"),
        interrupted: interrupts.interrupted,
        seconds: (performance.now() - began) / 1000,
      });
    });
  });
}

/** "a, b and c": the scenarios a recipe has, for a message naming one it does not. */
function scenarioNames(recipe: Recipe): string {
  const names = recipe.scenarios.map((s) => s.name);
  return names.length > 1 ? `${names.slice(0, -1).join(", ")} and ${names.at(-1)}` : (names[0] ?? "none");
}

/**
 * VERIFY_DURATION, when set, stands in for every measured run time, as VERIFY_STAMP stands in for
 * the clock, so a test of what a run records plants a duration rather than waiting it out.
 */
function plantedDuration(): number | undefined {
  const planted = process.env.VERIFY_DURATION;
  if (planted === undefined) return undefined;
  if (!/^\d+(?:\.\d+)?$/.test(planted)) throw new Problem(`VERIFY_DURATION must be a number of seconds, not '${planted}'; unset it to time runs by the clock`, EXIT_USAGE);
  return Number(planted);
}

/** Publication is one short critical section: no other publisher can replace a listed path. */
const PUBLISH_WAIT_MS = 30_000;
const publishWaitMs = (): number => {
  const override = Number(process.env.VERIFY_PUBLISH_WAIT_MS);
  return Number.isFinite(override) && override > 0 ? override : PUBLISH_WAIT_MS;
};

function publicationProblem(lock: string): Problem {
  return new Problem(`Evidence publication is held at ${rel(lock)}. If no publisher is still running, remove that directory and rerun the drive.`);
}

async function acquirePublication(lock: string, interrupts: Interrupts): Promise<boolean> {
  const deadline = performance.now() + publishWaitMs();
  let said = false;
  while (!interrupts.interrupted) {
    try {
      mkdirSync(lock);
      return true;
    } catch (error) {
      if ((error as NodeJS.ErrnoException).code !== "EEXIST") throw error;
      if (performance.now() >= deadline) throw publicationProblem(lock);
      if (!said) console.log(`waiting to publish evidence at ${rel(lock)}`);
      said = true;
      await new Promise((resolve) => setTimeout(resolve, 25));
    }
  }
  return false;
}

/** The last `bytes` of an open file, how many lines the whole file holds, and whether it held more. */
function tailOf(fd: number, bytes: number): [string, number, boolean] {
  const size = fstatSync(fd).size;
  const chunk = Buffer.alloc(1024 * 1024);
  let lines = 0;
  for (let at = 0; at < size; ) {
    const read = readSync(fd, chunk, 0, chunk.length, at);
    if (read <= 0) break;
    for (let k = 0; k < read; k++) if (chunk[k] === 0x0a) lines++;
    at += read;
  }
  const start = Math.max(0, size - bytes);
  const tail = Buffer.alloc(size - start);
  if (tail.length) readSync(fd, tail, 0, tail.length, start);
  return [tail.toString("utf8"), lines, start > 0];
}

/**
 * The project's `logs:` output for a run, for evidence that has to explain a failure. It goes
 * to a file rather than a pipe, so a process the command leaves running cannot hold the run
 * open; the command runs in its own process group, killed when it ends, times out, prints more
 * than the cap, or the tool is asked to stop. Only the file's end is read back.
 */
async function logsFor(command: string, id: string, scrub: RegExp): Promise<string> {
  const folder = mkdtempSync(join(tmpdir(), "verify-logs-"));
  const file = join(folder, "output");
  const fd = openSync(file, "w+");
  let printed: string;
  let total: number;
  let partial: boolean;
  let ended: string;
  try {
    const child = spawn(command, { shell: true, cwd: ROOT, env: withRun(id), stdio: ["ignore", fd, fd], detached: true });
    let why = "";
    const kill = (reason: string): void => {
      why ||= reason;
      if (child.pid !== undefined) signalGroup(child.pid, "SIGKILL");
    };
    const timer = setTimeout(() => kill(`did not finish within ${LOGS_TIMEOUT_SECONDS} s`), LOGS_TIMEOUT_SECONDS * 1000);
    const watch = setInterval(() => {
      if (fstatSync(fd).size > LOGS_MAX_BYTES) kill(`printed more than ${LOGS_MAX_BYTES / 1024 / 1024} MB and was stopped`);
    }, 250);
    // The command has a process group of its own, so a stop asked of the tool has to reach it here.
    const onStop = (): void => kill("was stopped with the run");
    for (const signal of STOP_SIGNALS) process.on(signal, onStop);
    try {
      const [code, signal] = await new Promise<[number | null, NodeJS.Signals | null]>((done, fail) => {
        child.once("error", fail);
        child.once("exit", (c, s) => done([c, s]));
      });
      ended = why || (code === 0 ? "" : `exited ${code ?? signal}`);
    } finally {
      clearTimeout(timer);
      clearInterval(watch);
      for (const signal of STOP_SIGNALS) process.off(signal, onStop);
      if (child.pid !== undefined) signalGroup(child.pid, "SIGKILL"); // whatever it left running
    }
    [printed, total, partial] = tailOf(fd, LOGS_TAIL_CHARS * 4);
  } finally {
    closeSync(fd);
    rmSync(folder, { recursive: true, force: true });
  }
  const whole = printed.trim();
  let tail = whole.split("\n").slice(-LOGS_TAIL_LINES).join("\n");
  if (tail.length > LOGS_TAIL_CHARS) tail = tail.slice(-LOGS_TAIL_CHARS);
  const shown = tail.split("\n").length;
  const all = Math.max(total + (printed.endsWith("\n") ? 0 : 1), shown);
  const cut = partial || tail.length < whole.length ? ` (its last ${shown} of ${all} lines)` : "";
  const output = tail.replace(scrub, "[local path]") || "(none)";
  const said = ended ? `The logs command \`${command}\` ${ended}; what it printed${cut}:` : `From \`${command}\`${cut}:`;
  return `## Logs\n\n${said.replace(scrub, "[local path]")}\n\n${output}\n`;
}

interface Drive {
  id: string;
  planted: number | undefined;
  machine: string;
  scrub: RegExp;
  conf: Settings;
  interrupts: Interrupts;
}

/**
 * One run of a scenario, keeping its evidence on this machine. Undefined when it was interrupted,
 * which keeps no evidence.
 */
async function runOnce(recipe: Recipe, scenario: Scenario, drive: Drive): Promise<Outcome | undefined> {
  const lock = join(evidenceFolder(recipe), ".publishing");
  const held = statSync(lock, { throwIfNoEntry: false });
  if (held && Date.now() - held.mtimeMs >= publishWaitMs()) throw publicationProblem(lock);
  const [path, stamp, marker] = reserve(recipe);
  try {
    console.log(`running [${scenario.name}] as run ${drive.id}: ${scenario.run}`);
    const run = drive.interrupts.interrupted ? undefined : await runShown(scenario.run, drive.interrupts, withRun(drive.id), drive.conf.grace);
    if (!run || run.interrupted) return undefined;
    const took = drive.planted ?? run.seconds;
    const outcome: Outcome = run.code === EXIT_UNREACHABLE ? "unreachable" : run.code !== 0 ? "failed" : "passed";
    const logs = outcome !== "passed" && drive.conf.control.logs ? `\n${await logsFor(drive.conf.control.logs, drive.id, drive.scrub)}` : "";
    if (drive.interrupts.interrupted) return undefined;
    const reading = scenario.judged && outcome === "passed" ? "; its output needs reading (Check: read)" : "";
    if (!(await acquirePublication(lock, drive.interrupts))) return undefined;
    try {
      if (drive.interrupts.interrupted) return undefined;
      writeWhole(
        path,
        `# ${recipe.name} / ${scenario.name} — ${stamp}\n\n` +
          `- **Scenario:** ${scenario.name}\n` +
          `- **Command:** \`${scenario.run}\`\n` +
          `- **Exit code:** ${run.code}\n` +
          `- **Outcome:** ${outcome}${reading}\n` +
          `- **Run:** ${drive.id}\n` +
          `- **Machine:** ${drive.machine}\n` +
          `- **Duration:** ${seconds(took)}\n` +
          `- **Proves:** ${scenario.proves || "(not stated)"}\n\n` +
          `## Output\n\n${run.output.trim().replace(drive.scrub, "[local path]") || "(none)"}\n` +
          logs,
      );
      try {
        for (const item of summariesFor(recipe)) {
          if (item.path !== path && item.scenario === scenario.name) rmSync(item.path, { force: true });
        }
      } catch (error) {
        rmSync(path, { force: true });
        throw error;
      }
    } finally {
      rmdirSync(lock);
    }
    console.log(`${outcome} in ${seconds(took)}${reading}: evidence in ${rel(path)}`);
    return outcome;
  } finally {
    rmSync(marker, { force: true });
  }
}

async function cmdDrive(
  name: string,
  only: string | undefined,
  yes: boolean,
  dry: boolean,
  kind: string | undefined,
  named: string | undefined,
): Promise<number> {
  const recipe = find(name);
  if (kind && recipe.kind !== kind) throw new Problem(`${name} is of kind ${recipe.kind}; use \`verify drive ${name}\``);
  const chosen = recipe.scenarios.filter((s) => only === undefined || s.name === only);
  if (!chosen.length) {
    throw new Problem(only ? `${name} has no scenario '${only}'; its scenarios are ${scenarioNames(recipe)}` : `${name} has no scenarios to run; give it a \`### name\` heading with a \`Run:\` line under \`## Scenarios\``);
  }
  const conf = settings();
  if (recipe.askFirst && conf.askFirst === "ask" && !yes && !dry) {
    throw new Problem(
      `${name} is ask-first: ${recipe.askFirst}. Run it only when a person runs it or has agreed, then pass --yes.`,
      EXIT_ASK_FIRST,
    );
  }
  const id = runIdentity(named);
  const interrupts = new Interrupts();
  const drive: Drive = { id, planted: plantedDuration(), machine: machineKind(), scrub: localPaths(), conf, interrupts };
  const interrupted = (scenario: Scenario): number => {
    console.error(`interrupted: no evidence kept for [${scenario.name}]`);
    return 130;
  };
  let worst = 0;
  try {
    for (const scenario of chosen) {
      if (dry) {
        console.log(`would run [${scenario.name}]: ${scenario.run}`);
        console.log(`evidence:  ${rel(join(EVIDENCE, recipe.name))}/<stamp>.md`);
        if (recipe.dryRun) {
          spawnSync(scenario.run, { shell: true, cwd: ROOT, stdio: "inherit", env: withRun(id, { VERIFY_DRY_RUN: "1" }) });
          // A signal that arrived during the blocking call is handled once the event loop turns.
          await new Promise((resolve) => setImmediate(resolve));
          if (interrupts.interrupted) return 130;
        }
        continue;
      }
      const outcome = await runOnce(recipe, scenario, drive);
      if (!outcome) return interrupted(scenario);
      if (outcome !== "passed") worst = 1;
    }
  } finally {
    interrupts.release();
  }
  return worst;
}

function cmdControl(name: Control, named: string | undefined): number {
  const command = settings().control[name];
  if (!command) {
    throw new Problem(
      `this project declares no \`${name}:\` command; add \`${name}: <command>\` to the front matter of ${rel(SETTINGS)} to ${CONTROL[name]}`,
      EXIT_USAGE,
    );
  }
  const id = runIdentity(named, NAMES_A_RUN.includes(name) ? name : undefined);
  if (name === "start") console.log(`run ${id}: reach this instance later with --run ${id}`);
  const done = spawnSync(command, { shell: true, cwd: ROOT, stdio: "inherit", env: withRun(id) });
  if (done.error) throw done.error;
  return done.status ?? 128 + (done.signal ? constants.signals[done.signal] : 0);
}

/** Paths changed since a base, relative to the project: committed, staged, unstaged and new. */
function changedSince(base: string): string[] {
  const top = git("rev-parse", "--show-toplevel").trim();
  // Relative to the repository's top, which may sit above this project.
  const fromTop = [
    ...git("diff", "--name-only", "-z", "--no-renames", base, "--").split("\0"),
    ...git("ls-files", "-z", "--others", "--exclude-standard", "--full-name").split("\0"),
  ].filter(Boolean);
  // git reports real paths, so a project reached through a link compares by its real path.
  const root = realpathSync(ROOT);
  return [...new Set(fromTop.map((path) => relative(root, join(top, path))))]
    .filter((path) => path && !path.startsWith(".."))
    .sort();
}

/** Where the branch left the default branch: origin/HEAD, else the first of DEFAULT_BRANCHES. */
function defaultBase(): [string, string] {
  const remote = git("symbolic-ref", "--quiet", "--short", "refs/remotes/origin/HEAD").trim();
  for (const branch of [remote, ...DEFAULT_BRANCHES].filter(Boolean)) {
    const fork = git("merge-base", "HEAD", branch).trim();
    if (fork) return [fork, `where this branch left ${branch}`];
  }
  // Comparing with the last commit instead would hide everything this branch committed.
  throw new Problem(
    `affected: no default branch to compare with (origin/HEAD, ${DEFAULT_BRANCHES.join(", ")}); name one: verify affected BASE`,
    EXIT_USAGE,
  );
}

/** Output of a git command in the project, or "" outside a repository or on failure. */
function git(...args: string[]): string {
  const done = spawnSync("git", ["-C", ROOT, ...args], { encoding: "utf8" });
  return done.status === 0 ? done.stdout : "";
}

const insideRepository = (): boolean => git("rev-parse", "--is-inside-work-tree").trim() === "true";

/** True for a path, relative to the project, under the harness's own evidence. */
function isEvidencePath(path: string): boolean {
  const evidence = rel(EVIDENCE);
  return path === evidence || path.startsWith(`${evidence}/`);
}

/** A cover naming the whole tree (`.`): such a recipe runs for every change and covers no path. */
const wholeTree = (cover: string): boolean => ["", "."].includes(cover.replace(/^(?:\.\/)+/, "").replace(/\/+$/, ""));

/** A word with a slash in a scenario's command: what `verify check` and `verify affected` read as a path. */
const PATH_WORD = /(?<![\w/.-])(?:[\w.-]+\/)+[\w.-]+/g;
/** Programs that run the script named after them, so that script is started, not driven. */
const INTERPRETERS = new Set(["bash", "bun", "deno", "node", "npx", "perl", "python", "python3", "ruby", "sh", "tsx", "uv", "zsh"]);
const bare = (word: string): string => word.replace(/^['"]|['"]$/g, "").replace(/^(?:\.\/)+/, "");

/** The paths a command names whose first directory exists here; an output directory a run creates does not. */
function referencedPaths(command: string): string[] {
  return [...command.matchAll(PATH_WORD)]
    .map(([word]) => word)
    .filter((word) => {
      const top = join(ROOT, bare(word).split("/")[0] ?? "");
      return existsSync(top) && statSync(top).isDirectory();
    });
}

/** The programs a command starts: the first word of each part between `&&`, `||`, `;` and `|`, and the script an interpreter runs. */
function startedPrograms(command: string): Set<string> {
  const started = new Set<string>();
  for (const part of command.split(/&&|\|\||;|\|/)) {
    const words = part.trim().split(/\s+/).map(bare).filter((w) => w && !/^[A-Za-z_][A-Za-z0-9_]*=/.test(w));
    const program = words[0];
    if (!program) continue;
    started.add(program);
    if (INTERPRETERS.has(program.slice(program.lastIndexOf("/") + 1))) {
      const script = words.slice(1).find((w) => !w.startsWith("-"));
      if (script) started.add(script);
    }
  }
  return started;
}

/**
 * The repository paths a scenario's command names as arguments — the fixture, prompt or input it
 * drives — so a change to one touches the recipe that runs it. A program the command starts is
 * not one: a runner many recipes share would otherwise touch them all.
 */
function namedPaths(command: string): string[] {
  const started = startedPrograms(command);
  return referencedPaths(command)
    .map((word) => bare(word).replace(/\/+$/, ""))
    .filter((path) => !started.has(path) && existsSync(join(ROOT, path)));
}

/**
 * True when the recipe covers the path. A whole-tree recipe counts only when `whole` says so,
 * for what its scenarios name as for its covers: it checks no path in particular.
 */
function covering(recipe: Recipe, path: string, whole: boolean): boolean {
  return (
    path === rel(recipe.path) ||
    ((whole || !recipe.covers.some(wholeTree)) && recipe.uses.some((u) => path === u || path.startsWith(`${u}/`))) ||
    recipe.covers.some((c) => {
      if (wholeTree(c)) return whole;
      const cover = c.replace(/^(?:\.\/)+/, "").replace(/\/+$/, "");
      return path === cover || path.startsWith(`${cover}/`);
    })
  );
}

function cmdAffected(base: string | undefined): number {
  if (!insideRepository()) throw new Problem("affected compares with git history; run it inside a repository");
  const [ref, from] = base === undefined ? defaultBase() : [base, base];
  if (!git("rev-parse", "--verify", "--quiet", `${ref}^{commit}`).trim()) {
    throw new Problem(`affected: '${ref}' is not a commit here; name a branch, tag or commit`, EXIT_USAGE);
  }
  const changed = changedSince(ref).filter((path) => !isEvidencePath(path));
  const all = recipes();
  // A whole-tree recipe runs for every change, so it is among those touched; but it checks no
  // path in particular, so a path only it covers is still one no recipe covers.
  const touched = all.filter((r) => changed.some((path) => covering(r, path, true)));
  const uncovered = changed.filter((path) => !all.some((r) => covering(r, path, false)));
  const whole = touched.filter((r) => r.covers.some(wholeTree));
  console.log(`${changed.length} path(s) changed since ${from}${base === undefined ? ` (${ref.slice(0, 12)})` : ""}`);
  console.log(touched.length ? "\nRecipes these changes touch:" : "\nNo recipe covers these changes.");
  for (const r of touched) {
    console.log(`  ${r.name}  ${r.kind}${r.covers.some(wholeTree) ? "  (the whole tree)" : ""}${r.askFirst ? "  ask-first" : ""}`);
  }
  if (uncovered.length) {
    console.log("\nChanged paths no recipe covers:");
    for (const path of uncovered) console.log(`  ${path}`);
    if (whole.length) {
      console.log(`(${whole.map((r) => r.name).join(", ")} covers the whole tree: it runs for these, and checks none of them in particular.)`);
    }
  }
  return 0;
}

function checkProblems(): string[] {
  const problems: string[] = [];
  try {
    settings();
  } catch (error) {
    if (!(error instanceof Problem)) throw error;
    problems.push(...error.message.split("\n"));
  }
  for (const path of markdownIn(RECIPES)) {
    let recipe: Recipe;
    try {
      recipe = parseRecipe(path);
    } catch (error) {
      if (!(error instanceof Problem)) throw error;
      // One problem per line: a recipe's leftover fields are named together in one message.
      problems.push(...error.message.split("\n"));
      continue;
    }
    const file = `${recipe.name}.md`;
    for (const covered of recipe.covers) {
      if (!existsSync(join(ROOT, covered))) problems.push(`${file}: covers ${covered}, which does not exist`);
    }
    for (const scenario of recipe.scenarios) {
      for (const token of referencedPaths(scenario.run)) {
        if (!existsSync(join(ROOT, bare(token)))) {
          problems.push(`${file}: scenario ${scenario.name} names ${token}, which does not exist`);
        }
      }
    }
  }
  return problems;
}

function cmdCheck(): number {
  const problems = checkProblems();
  for (const problem of problems) console.log(problem);
  console.log(problems.length ? `check: ${problems.length} problem(s)` : "check: ok");
  return problems.length ? 1 : 0;
}

function cmdDoctor(): number {
  const problems = checkProblems();
  let command = "";
  try {
    command = settings().doctor;
  } catch (error) {
    // Settings that do not parse are already among the problems, so there is no command to run.
    if (!(error instanceof Problem)) throw error;
  }
  if (command && spawnSync(command, { shell: true, cwd: ROOT, stdio: "inherit", env: withRun(runIdentity(undefined)) }).status !== 0) {
    problems.push(`doctor command failed: ${command}`);
  }
  for (const problem of problems) console.log(problem);
  console.log(problems.length ? "doctor: not ready" : "doctor: ok");
  return problems.length ? 1 : 0;
}

const USAGE = `usage: verify [--help] {list,help,drive,walk,eval,affected,doctor,check,${Object.keys(CONTROL).join(",")}} ...`;

async function main(argv: string[]): Promise<number> {
  const [command, ...rest] = argv;
  if (command === undefined || command === "-h" || command === "--help") return cmdHelp();
  // `--run ID` (or `--run=ID`) carries a value; every other option is a bare flag.
  const flags = new Set<string>();
  const args: string[] = [];
  let run: string | undefined;
  for (let i = 0; i < rest.length; i++) {
    const arg = rest[i] ?? "";
    if (arg === "--run") {
      flags.add(arg);
      run = rest[++i] ?? "";
    } else if (arg.startsWith("--run=")) {
      flags.add("--run");
      run = arg.slice("--run=".length);
    } else if (arg.startsWith("--")) flags.add(arg);
    else args.push(arg);
  }
  const control = isControl(command) ? command : undefined;
  const allowed = ["drive", "walk", "eval"].includes(command)
    ? ["--yes", "--dry-run", "--run"]
    : control && control !== "running"
      ? ["--run"]
      : [];
  const unknown = [...flags].filter((f) => !allowed.includes(f));
  const arity = (min: number, max: number): void => {
    if (unknown.length || args.length < min || args.length > max || run === "") {
      const why = unknown.length ? `unknown option ${unknown.join(" ")}` : run === "" ? "--run needs a run id" : "wrong number of arguments";
      throw new Problem(`${USAGE}\nverify ${command}: ${why}; see verify --help`, EXIT_USAGE);
    }
  };
  switch (command) {
    case "list":
      arity(0, 1);
      return cmdList(args[0]);
    case "help":
      arity(1, 1);
      return cmdShow(args[0] ?? "");
    case "drive":
    case "walk":
    case "eval":
      arity(1, 2);
      return cmdDrive(args[0] ?? "", args[1], flags.has("--yes"), flags.has("--dry-run"), command === "drive" ? undefined : command, run);
    case "affected":
      arity(0, 1);
      return cmdAffected(args[0]);
    case "doctor":
      arity(0, 0);
      return cmdDoctor();
    case "check":
      arity(0, 0);
      return cmdCheck();
    default:
      if (control) {
        arity(0, 0);
        return cmdControl(control, run);
      }
      throw new Problem(`${USAGE}\nverify: unknown command '${command}'; see verify --help`, EXIT_USAGE);
  }
}

main(process.argv.slice(2)).then(
  (code) => {
    process.exitCode = code;
  },
  (error: unknown) => {
    if (error instanceof Problem) {
      console.error(`verify: ${error.message}`);
      process.exitCode = error.code;
      return;
    }
    // A failure no check above foresaw, such as a file it could not write: say what it was and
    // what to do, never a bare stack.
    const said = error instanceof Error ? error.message : String(error);
    console.error(
      `verify: stopped: ${said}\nFix what this names (a path, a permission, a missing program) and run the command again; ` +
        "if it names nothing you can fix, report it with the command you ran.",
    );
    process.exitCode = 1;
  },
);
VERIFY_TOOL_V25_EOF
cat > verification/harness.md <<'EOF'
---
ask-first: ask
start: scripts/serve.sh
logs: cat .runs/$VERIFY_RUN_ID/serve.log
stop: scripts/stop.sh
---
- Every run starts from a checkout with Python 3 on the path.
- `verify start` serves the overdue page for one run on a free port, its URL in
  `.runs/<run id>/url`; `verify stop --run ID` stops it.
EOF
cat > verification/recipes/checkout.md <<'EOF'
---
kind: feature
covers: src/shelfnote.py, src/store.py
---
# Checkout

A member borrows a book from the command line.

## How a user reaches it

`python3 src/shelfnote.py checkout --member <name> --book <title>`

## Scenarios

### cli
Run: `python3 src/shelfnote.py checkout --member ana --book Middlemarch`
Proves: exit 0 and the command name is printed.
EOF
cat > verification/recipes/overdue-page.md <<'EOF'
---
kind: feature
covers: src/overdue_page.py
---
# Overdue page

Organizers open the overdue list in a browser.

## How a user reaches it

http://127.0.0.1:8000/ once the page is running.

## Scenarios

### page
Run: `curl -sf "$(cat .runs/$VERIFY_RUN_ID/url)"`
Proves: the page answers with the loans list.

## Gotchas

- Run it with `--run ID` on the instance `verify start` printed; runs side by side never meet.
EOF
cat > verification/recipes/project-checks.md <<'EOF'
---
kind: suite
covers: .
---
# Project checks

The checks Shelfnote runs across the whole tree, each calling the project's own command.

## Scenarios

### tests
Run: `python3 -m pytest tests/`
Proves: every test passes.

### lint
Run: `ruff check src tests`
Proves: the linter reports nothing.

### changed-tests
Run: `python3 -m pytest tests/ --lf`
Proves: the tests that failed last time pass now.
EOF
