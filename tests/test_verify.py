"""This repository's verification harness stays sound.

`scripts/verify` reads one recipe per thing a user reaches or a reader relies on, and one for
the checks run across the whole tree, from `verification/recipes/`. A recipe that no longer parses, or names a path that moved, sends the
next run to nothing; a skill with no recipe cannot place a report about it; a walk pointing at a
renamed section cannot run. The tool itself is the one setup-project ships, so the two must not
drift apart.
"""

from __future__ import annotations

import json
import os
import re
import shutil
import signal
import subprocess
import sys
import time
from pathlib import Path

import pytest

from tests.node import real_node

REPO_ROOT = Path(__file__).resolve().parent.parent
VERIFY = REPO_ROOT / "scripts" / "verify"
SHIPPED_HARNESS = (
    (REPO_ROOT / "claude-plugins" / "manifest-dev" / "skills" / "setup-project")
    / "references"
    / "harness"
)
# The tool is TypeScript that Node runs directly; `verify` is the shell entry that starts it.
TOOL_FILES = ("verify", "verify.mts")
NODE = real_node()
RECIPES = REPO_ROOT / "verification" / "recipes"

INVOCABLE_FALSE = re.compile(r"^user-invocable:\s*false\s*$", re.MULTILINE)
SECTION = r"\*([^*\n]+)\*"
POINTER = re.compile(rf"`([\w./-]+\.(?:md|html))` → ({SECTION}(?: and {SECTION})*)")


def outer_env() -> dict[str, str]:
    """This process's environment without the tool's own variables.

    A caller's VERIFY_ROOT, VERIFY_DATA or VERIFY_RUN_ID — set when the property suite itself
    runs under `scripts/verify drive` — would point the tool at another harness or another run.
    """
    return {k: v for k, v in os.environ.items() if not k.startswith("VERIFY_")}


def run_verify(
    *args: str, env: dict[str, str] | None = None
) -> subprocess.CompletedProcess[str]:
    if NODE is None:
        pytest.fail(
            "node is not on PATH; the verification tool needs Node 22.18 or newer"
        )
    return subprocess.run(
        [str(VERIFY), *args],
        capture_output=True,
        text=True,
        cwd=REPO_ROOT,
        env=env or outer_env(),
    )


def front_matter(path: Path) -> dict[str, str]:
    text = path.read_text(encoding="utf-8")
    block = text.split("---\n", 2)[1]
    return {
        key.strip(): value.strip()
        for key, _, value in (line.partition(":") for line in block.splitlines())
        if key.strip()
    }


def recipes_of_kind(kind: str) -> list[Path]:
    return [p for p in sorted(RECIPES.glob("*.md")) if front_matter(p)["kind"] == kind]


def user_invocable_skills() -> set[str]:
    marketplace = json.loads(
        (REPO_ROOT / ".claude-plugin" / "marketplace.json").read_text(encoding="utf-8")
    )
    found = set()
    for plugin in marketplace["plugins"]:
        for skill in (REPO_ROOT / plugin["source"] / "skills").glob("*/SKILL.md"):
            frontmatter = skill.read_text(encoding="utf-8").split("---", 2)[1]
            if not INVOCABLE_FALSE.search(frontmatter):
                found.add(skill.parent.name)
    return found


# Holds the decision in docs/adr/20261013-runs-build-and-maintain-a-project-verification-surface.md.
def test_every_recipe_parses_and_names_only_existing_paths() -> None:
    result = run_verify("check")
    assert result.returncode == 0, result.stdout + result.stderr


# Holds the decision in docs/adr/20261014-one-verification-harness-per-project.md.
def test_every_user_invocable_skill_has_a_recipe() -> None:
    recipes = {p.stem for p in recipes_of_kind("skill")}
    skills = user_invocable_skills()
    assert not skills - recipes, (
        f"{sorted(skills - recipes)} can be invoked but have no `kind: skill` recipe in "
        f"{RECIPES.relative_to(REPO_ROOT)}"
    )
    assert (
        not recipes - skills
    ), f"{sorted(recipes - skills)} are `kind: skill` recipes naming no user-invocable skill"


# Holds the decision in docs/adr/20261014-one-verification-harness-per-project.md.
@pytest.mark.parametrize("name", TOOL_FILES)
def test_this_repositorys_tool_is_the_shipped_one(name: str) -> None:
    assert (REPO_ROOT / "scripts" / name).read_bytes() == (
        SHIPPED_HARNESS / name
    ).read_bytes(), (
        f"scripts/{name} differs from the tool setup-project ships; change the shipped copy "
        "(with a new surfaces version) and copy it here"
    )


EVALS = REPO_ROOT / "claude-plugins" / "manifest-dev" / "evals"
EMBEDDED = re.compile(
    r"cat > scripts/(verify(?:\.mts)?) <<'VERIFY_TOOL_EOF'\n(.*?\n)VERIFY_TOOL_EOF\n",
    re.S,
)


# Holds the decision in docs/adr/20261014-one-verification-harness-per-project.md: an eval case
# that seeds a harness seeds the tool a project would get, so a grade measures the shipped one.
@pytest.mark.parametrize(
    "scaffold",
    sorted(
        p
        for p in EVALS.rglob("scaffold.sh")
        if "VERIFY_TOOL_EOF" in p.read_text(encoding="utf-8")
    ),
    ids=lambda p: str(p.parent.relative_to(EVALS)),
)
def test_eval_scaffolds_seed_the_shipped_tool(scaffold: Path) -> None:
    embedded = dict(EMBEDDED.findall(scaffold.read_text(encoding="utf-8")))
    assert set(embedded) == set(TOOL_FILES), f"{scaffold} must write {TOOL_FILES}"
    for name, text in embedded.items():
        assert text == (SHIPPED_HARNESS / name).read_text(
            encoding="utf-8"
        ), f"{scaffold.relative_to(REPO_ROOT)} writes a {name} that differs from the shipped one"


ANY_EMBEDDED = re.compile(r"cat > scripts/verify(?:\.mts)? <<'(\w+)'\n")
CHANGES = SHIPPED_HARNESS.parent / "CHANGES.md"


# The one-behind setup case seeds the tool its version shipped, so the update has a tool to offer;
# no other scaffold may hold a copy that `sync_dist.py` leaves behind.
def test_only_the_one_behind_case_seeds_an_older_tool() -> None:
    newest = max(
        int(n) for n in re.findall(r"^- v(\d+) — ", CHANGES.read_text("utf-8"), re.M)
    )
    behind = f"VERIFY_TOOL_V{newest - 1}_EOF"
    frozen = {
        p.parent.name: set(ANY_EMBEDDED.findall(p.read_text(encoding="utf-8")))
        - {"VERIFY_TOOL_EOF"}
        for p in EVALS.rglob("scaffold.sh")
    }
    frozen = {name: markers for name, markers in frozen.items() if markers}
    assert frozen == {
        f"53-update-offer-from-v{newest - 1}": {behind}
    }, f"only the one-behind case may seed an older tool, under {behind}: {frozen}"


def _path_with_node_version(tmp_path: Path, version: str | None) -> str:
    bin_dir = tmp_path / "bin"
    bin_dir.mkdir()
    if version:
        stub = bin_dir / "node"
        stub.write_text(f"#!/bin/sh\necho {version}\n")
        stub.chmod(0o755)
    return str(bin_dir)


@pytest.mark.parametrize("version", ["v22.18.0", "v23.6.0", "v24.0.0"])
def test_the_entry_starts_the_tool_on_a_node_that_runs_it(
    tmp_path: Path, version: str
) -> None:
    # The stub reports the version, then hands the tool to it, standing in for that Node.
    bin_dir = tmp_path / "bin"
    bin_dir.mkdir()
    stub = bin_dir / "node"
    stub.write_text(
        f'#!/bin/sh\n[ "$1" = --version ] && {{ echo {version}; exit 0; }}\necho "started $*"\n'
    )
    stub.chmod(0o755)
    result = subprocess.run(
        ["sh", str(VERIFY), "list"],
        capture_output=True,
        text=True,
        env={"PATH": f"{bin_dir}:/usr/bin:/bin"},
    )
    assert result.returncode == 0 and result.stdout.startswith(
        "started "
    ), result.stderr


@pytest.mark.parametrize("version", [None, "v20.11.0", "v22.17.1", "v23.5.0"])
def test_the_entry_names_the_node_it_needs(tmp_path: Path, version: str | None) -> None:
    # Without a Node that runs TypeScript, the entry stops as unreachable and says what to
    # install, rather than failing on the first line of TypeScript.
    result = subprocess.run(
        [str(VERIFY), "list"],
        capture_output=True,
        text=True,
        env={"PATH": _path_with_node_version(tmp_path, version)},
    )
    assert result.returncode == 3, result.stderr
    assert "Node 22.18 or newer" in result.stderr


def _has_section(path: Path, title: str) -> bool:
    text = path.read_text(encoding="utf-8")
    if path.suffix == ".html":
        return f'data-name="{title}"' in text
    return bool(re.search(rf"^#+ {re.escape(title)}\s*$", text, re.MULTILINE))


# Holds the decision in docs/adr/20261013-runs-build-and-maintain-a-project-verification-surface.md.
@pytest.mark.parametrize("recipe", recipes_of_kind("walk"), ids=lambda p: p.stem)
def test_walk_points_at_sections_that_exist(recipe: Path) -> None:
    # A walk's *How a user reaches it* names its documents as `FILE` → *Section*, joined by
    # "; ", with further sections of one file as *A* and *B*; a site section is a `data-name`.
    text = recipe.read_text(encoding="utf-8")
    where = text.split("## How a user reaches it", 1)[1].split("\n## ", 1)[0].strip()
    broken = []
    for part in where.split("; "):
        pointer = POINTER.fullmatch(part)
        if not pointer:
            broken.append(f"not written `FILE` → *Section*: {part}")
            continue
        path = REPO_ROOT / pointer.group(1)
        if not path.is_file():
            broken.append(f"{pointer.group(1)} does not exist")
            continue
        for name in re.findall(SECTION, pointer.group(2)):
            if not _has_section(path, name):
                broken.append(f"{pointer.group(1)} has no section *{name}*")
    assert not broken, "\n".join(broken)


# Holds the decision in docs/adr/20261014-one-verification-harness-per-project.md, and in part
# docs/adr/20261015-ask-first-marks-cost-not-slowness.md.
def test_ask_first_recipe_is_refused_without_yes() -> None:
    marked = [
        p for p in sorted(RECIPES.glob("*.md")) if front_matter(p).get("ask-first")
    ]
    assert marked, "no ask-first recipe to test against"
    result = run_verify("drive", marked[0].stem)
    assert result.returncode == 4 and "ask-first" in result.stderr, result.stderr


def _harness(
    tmp_path: Path,
    history: str,
    scenarios: str = "### once\nRun: `true`\nProves: it runs.\n",
) -> dict[str, str]:
    data = tmp_path / "verification"
    (data / "recipes").mkdir(parents=True)
    (data / "recipes" / "thing.md").write_text(
        "---\nkind: feature\n---\n# Thing\n\nDoes a thing.\n\n## Scenarios\n\n"
        + scenarios,
        encoding="utf-8",
    )
    if history:
        _evidence(tmp_path, "20260101T000000Z", history)
    return {**outer_env(), "VERIFY_ROOT": str(tmp_path), "VERIFY_DATA": str(data)}


def _evidence(tmp_path: Path, stamp: str, text: str) -> Path:
    folder = tmp_path / "verification" / "evidence" / "thing"
    folder.mkdir(parents=True, exist_ok=True)
    path = folder / f"{stamp}.md"
    path.write_text(text, encoding="utf-8")
    return path


TWO_SCENARIOS = "### one\nRun: `true`\n\n### two\nRun: `true`\n"
ONCE = "### once\nRun: `true`\n"


def _git(repo: Path, *args: str, when: str = "2026-01-02T00:00:00Z") -> None:
    # Commit times have one-second resolution; pinning them keeps two commits in one test
    # from sharing a second.
    subprocess.run(
        [
            "git",
            "-C",
            str(repo),
            "-c",
            "user.email=t@t",
            "-c",
            "user.name=t",
            "-c",
            "tag.gpgSign=false",
            *args,
        ],
        check=True,
        capture_output=True,
        env={**os.environ, "GIT_COMMITTER_DATE": when, "GIT_AUTHOR_DATE": when},
    )


# Holds the decision in
# docs/adr/20261018-the-harness-commits-no-evidence-and-time-lines-live-in-recipes.md: a run says
# what it found, in its output and in the summary it keeps here; nothing reads a status back.
@pytest.mark.parametrize(
    ("scenario", "outcome", "code"),
    [
        ("Run: `true`\n", "passed", 0),
        ("Run: `exit 1`\n", "failed", 1),
        ("Run: `exit 3`\n", "unreachable", 1),
        ("Run: `true`\nCheck: read\n", "passed; its output needs reading", 0),
    ],
)
def test_a_drive_says_what_it_found_and_keeps_it_here(
    tmp_path: Path, scenario: str, outcome: str, code: int
) -> None:
    env = {
        **_harness(tmp_path, "", f"### once\n{scenario}"),
        "VERIFY_STAMP": "20260101T000000Z",
    }
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == code, result.stdout + result.stderr
    assert f"\n{outcome.split(';')[0]} in " in result.stdout, result.stdout
    assert outcome.partition("; ")[2] in result.stdout, result.stdout
    kept = (
        tmp_path / "verification" / "evidence" / "thing" / "20260101T000000Z.md"
    ).read_text(encoding="utf-8")
    assert f"- **Outcome:** {outcome}" in kept and "- **Scenario:** once\n" in kept
    assert run_verify("list", env=env).stdout == "thing  feature\n"


# Recipes wrap a long Proves: onto the lines below it, and whoever judges a run reads it from
# the evidence, so the evidence holds all of it, up to the blank line, field or heading that
# ends it.
def test_evidence_keeps_a_wrapped_proves_whole(tmp_path: Path) -> None:
    scenarios = (
        "### once\nRun: `true`\nProves: the first half of what it proves\n"
        "  and the second half.\nCheck: read\n\n"
        "### two\nRun: `true`\nProves: one line.\n\n"
        "A note under the scenario, not part of what it proves.\n\n"
        "#### Aside\nNor is this.\n"
    )
    env = {**_harness(tmp_path, "", scenarios), "VERIFY_STAMP": "20260101T000000Z"}
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 0, result.stdout + result.stderr
    folder = tmp_path / "verification" / "evidence" / "thing"
    kept = {
        p.read_text(encoding="utf-8").split("- **Scenario:** ")[1].split("\n")[0]: p
        for p in folder.glob("*.md")
    }
    once = kept["once"].read_text(encoding="utf-8")
    assert (
        "- **Proves:** the first half of what it proves and the second half.\n" in once
    ), once
    assert "- **Outcome:** passed; its output needs reading" in once, once
    two = kept["two"].read_text(encoding="utf-8")
    assert "- **Proves:** one line.\n" in two, two


def test_kept_output_carries_no_local_paths(tmp_path: Path) -> None:
    env = _harness(
        tmp_path, "", "### once\nRun: `echo /Users/someone/secret ~/x /tmp/y`\n"
    )
    assert run_verify("drive", "thing", env=env).returncode == 0
    (kept,) = (tmp_path / "verification" / "evidence" / "thing").iterdir()
    text = kept.read_text(encoding="utf-8").split("## Output", 1)[1]
    assert "/Users" not in text and "~/x" not in text and "/tmp/y" not in text, text
    assert text.count("[local path]") == 3


def test_runs_in_one_second_get_their_own_evidence(tmp_path: Path) -> None:
    env = {
        **_harness(tmp_path, "", "### once\nRun: `true`\n"),
        "VERIFY_STAMP": "20260101T000000Z",
    }
    first = run_verify("drive", "thing", env=env)
    assert first.returncode == 0 and "20260101T000000Z.md" in first.stdout
    # The second run takes a name of its own, then replaces the first as the scenario's one
    # summary.
    second = run_verify("drive", "thing", env=env)
    assert second.returncode == 0 and "20260101T000000Z-2.md" in second.stdout
    made = sorted(
        p.name for p in (tmp_path / "verification" / "evidence" / "thing").iterdir()
    )
    assert made == ["20260101T000000Z-2.md"], made


@pytest.mark.parametrize(
    ("recipe", "evidence", "problem"),
    [
        (
            "---\nkind: feature\ncovers: missing.txt\n---\n# T\n",
            "",
            "covers missing.txt",
        ),
        (
            "---\nkind: feature\n---\n# T\n\n## Scenarios\n\n### a\nRun: `src/nope.sh`\n",
            "",
            "names src/nope.sh",
        ),
        ("---\ncovers: src\n---\n# T\n", "", "no `kind:`"),
    ],
)
def test_check_reports_what_would_send_a_run_to_nothing(
    tmp_path: Path, recipe: str, evidence: str, problem: str
) -> None:
    env = _harness(tmp_path, "")
    (tmp_path / "src").mkdir()
    (tmp_path / "verification" / "recipes" / "thing.md").write_text(
        recipe, encoding="utf-8"
    )
    if evidence:
        _evidence(tmp_path, "20260101T000000Z", evidence)
    result = run_verify("check", env=env)
    assert result.returncode == 1 and problem in result.stdout, result.stdout


def test_check_leaves_a_directory_a_run_creates_alone(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", "### a\nRun: `mkdir -p out && touch out/new.txt`\n")
    result = run_verify("check", env=env)
    assert result.returncode == 0, result.stdout


def test_an_interrupted_run_keeps_no_evidence(tmp_path: Path) -> None:
    ready = tmp_path / "ready"
    env = _harness(tmp_path, "", f"### slow\nRun: `touch {ready}; sleep 5`\n")
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        start_new_session=True,
    )
    folder = tmp_path / "verification" / "evidence" / "thing"
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [slow]")
    _when_ready(ready)
    os.killpg(drive.pid, signal.SIGINT)  # Ctrl-C reaches the whole foreground group
    _, err = drive.communicate(timeout=10)
    assert drive.returncode == 130, err
    assert not list(folder.iterdir()), "an interrupted run left evidence behind"


@pytest.mark.parametrize("when", ["before the command", "while it runs"])
def test_a_signal_at_any_point_keeps_no_evidence(tmp_path: Path, when: str) -> None:
    # A large covered tree keeps the run busy hashing before the command starts.
    ready = tmp_path / "ready"
    env = _harness(tmp_path, "", f"### slow\nRun: `touch {ready}; sleep 5`\n")
    recipe = tmp_path / "verification" / "recipes" / "thing.md"
    recipe.write_text(
        recipe.read_text(encoding="utf-8").replace(
            "kind: feature\n", "kind: feature\ncovers: big\n"
        ),
        encoding="utf-8",
    )
    (tmp_path / "big").mkdir()
    for i in range(400):
        (tmp_path / "big" / f"{i}.txt").write_bytes(b"x" * 50_000)
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    folder = tmp_path / "verification" / "evidence" / "thing"
    if when == "before the command":
        deadline = time.monotonic() + 10
        while (
            not (folder.is_dir() and any(folder.iterdir()))
            and time.monotonic() < deadline
        ):
            time.sleep(0.005)
    else:
        assert drive.stdout is not None and drive.stdout.readline().startswith(
            b"running"
        )
        _when_ready(ready)
    drive.send_signal(signal.SIGTERM)  # to the tool alone, as a process manager would
    started = time.monotonic()
    drive.communicate(timeout=10)
    assert drive.returncode == 130
    assert time.monotonic() - started < 4, "the signal did not reach the command"
    assert not list(folder.iterdir()), "an interrupted run left evidence behind"


def test_a_second_signal_stops_what_the_command_started(tmp_path: Path) -> None:
    ready = tmp_path / "ready"
    env = _harness(
        tmp_path,
        "",
        f"### stubborn\nRun: `trap '' INT TERM; touch {ready}; sleep 8; echo finished`\n",
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    assert drive.stdout is not None and drive.stdout.readline().startswith(b"running")
    _when_ready(ready)
    drive.send_signal(signal.SIGINT)
    time.sleep(0.3)
    drive.send_signal(signal.SIGINT)
    started = time.monotonic()
    out, _ = drive.communicate(timeout=10)
    assert drive.returncode == 130 and b"finished" not in out
    assert time.monotonic() - started < 4


def test_a_command_that_dies_by_its_own_signal_failed(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", "### crash\nRun: `kill -ABRT $$`\n")
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 1, result.stdout + result.stderr
    (kept,) = (tmp_path / "verification" / "evidence" / "thing").iterdir()
    text = kept.read_text(encoding="utf-8")
    assert "- **Outcome:** failed\n" in text and "- **Exit code:** 134\n" in text, text


def test_a_reader_that_goes_away_still_leaves_whole_evidence(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", "### loud\nRun: `seq 1 20000`\n")
    piped = subprocess.run(
        f"'{VERIFY}' drive thing | head -n1",
        shell=True,
        env=env,
        capture_output=True,
        text=True,
    )
    assert piped.stdout.startswith("running"), piped.stderr
    (kept,) = (tmp_path / "verification" / "evidence" / "thing").iterdir()
    text = kept.read_text(encoding="utf-8")
    assert "- **Outcome:** passed\n" in text and "\n20000\n" in text


@pytest.mark.parametrize(
    ("setting", "args", "code"),
    [("ask", ("--yes",), 0), ("run", (), 0), ("maybe", (), 1)],
)
def test_an_ask_first_recipe_runs_when_agreed_or_allowed(
    tmp_path: Path, setting: str, args: tuple[str, ...], code: int
) -> None:
    env = _harness(tmp_path, "", "### once\nRun: `true`\n")
    recipe = tmp_path / "verification" / "recipes" / "thing.md"
    recipe.write_text(
        recipe.read_text(encoding="utf-8").replace(
            "kind: feature\n", "kind: feature\nask-first: costs money\n"
        ),
        encoding="utf-8",
    )
    (tmp_path / "verification" / "harness.md").write_text(
        f"---\nask-first: {setting}\n---\n", encoding="utf-8"
    )
    result = run_verify("drive", "thing", *args, env=env)
    assert result.returncode == code, result.stdout + result.stderr
    if code == 0:
        assert "passed in" in result.stdout, result.stdout
    else:
        assert "must be `ask` or `run`" in result.stderr


@pytest.mark.parametrize(
    "args",
    [
        ("list", "a", "b"),
        ("drive", "thing", "--bogus"),
        ("line", "thing"),
        ("raise", "thing", "once"),
        ("freeze", "thing", "once", "--yes", "T-1"),
    ],
)
def test_usage_errors_exit_2(tmp_path: Path, args: tuple[str, ...]) -> None:
    env = _harness(tmp_path, "")
    assert run_verify(*args, env=env).returncode == 2


def test_output_that_is_not_utf8_is_still_kept(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", "### bytes\nRun: `printf 'a\\377b'`\n")
    # The command's own output passes through as bytes; only the kept copy is decoded.
    result = subprocess.run(
        [str(VERIFY), "drive", "thing"], capture_output=True, env=env
    )
    assert result.returncode == 0, result.stderr
    assert b"a\xffb" in result.stdout
    assert "- **Outcome:** passed\n" in _only_summary(tmp_path)


# A home with nothing in it, so a dry run reads no settings of yours. Node stays reachable for
# the tool itself.
DRY_ENV = {
    "PATH": ":".join(([str(Path(NODE).parent)] if NODE else []) + ["/usr/bin", "/bin"]),
    "HOME": "/nonexistent-home",
}


@pytest.mark.parametrize(
    ("kind", "recipe"),
    [("skill", "figure-out"), ("walk", recipes_of_kind("walk")[0].stem)],
)
def test_verify_dry_run_reaches_the_runner_and_writes_no_evidence(
    kind: str, recipe: str
) -> None:
    evidence = REPO_ROOT / "verification" / "evidence" / recipe
    before = sorted(evidence.glob("*.md")) if evidence.is_dir() else []
    command = "drive" if kind == "skill" else "walk"
    result = run_verify(
        command, recipe, "--dry-run", env={**DRY_ENV, "ANTHROPIC_API_KEY": "k"}
    )
    assert result.returncode == 0, result.stderr
    assert (
        "would run" in result.stdout and "fresh general agent" in result.stdout
    ), result.stdout
    assert "claude -p" not in result.stdout
    assert "no CLI or provider selection" in result.stdout
    after = sorted(evidence.glob("*.md")) if evidence.is_dir() else []
    assert before == after


# Holds the decision in docs/adr/20261014-one-verification-harness-per-project.md.
@pytest.mark.parametrize(
    ("doctor", "code", "last_line"),
    [("true", 0, "doctor: ok"), ("false", 1, "doctor: not ready")],
)
def test_doctor_runs_the_settings_health_command(
    tmp_path: Path, doctor: str, code: int, last_line: str
) -> None:
    env = _harness(tmp_path, "")
    (tmp_path / "verification" / "harness.md").write_text(
        f"---\nask-first: ask\ndoctor: {doctor}\n---\n", encoding="utf-8"
    )
    result = run_verify("doctor", env=env)
    assert result.returncode == code, result.stdout + result.stderr
    assert result.stdout.strip().splitlines()[-1] == last_line


def _covering(tmp_path: Path, run: str, covers: str) -> dict[str, str]:
    env = _harness(tmp_path, "", f"### once\nRun: `{run}`\n")
    recipe = tmp_path / "verification" / "recipes" / "thing.md"
    recipe.write_text(
        recipe.read_text(encoding="utf-8").replace(
            "kind: feature\n", f"kind: feature\ncovers: {covers}\n"
        ),
        encoding="utf-8",
    )
    return env


def test_a_command_never_outlives_a_killed_tool(tmp_path: Path) -> None:
    marker = tmp_path / "finished"
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path, f"touch {ready}; sleep 2; touch {marker}", "verification/recipes"
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [once]")
    _when_ready(ready)
    drive.kill()  # SIGKILL: no handler runs, as when a timeout kills the tool
    drive.wait(timeout=10)
    time.sleep(3)
    assert not marker.exists(), "the command kept running after the tool was killed"


@pytest.mark.parametrize("sig", [signal.SIGHUP, signal.SIGQUIT])
def test_a_closed_terminal_stops_the_run_and_keeps_no_evidence(
    tmp_path: Path, sig: signal.Signals
) -> None:
    marker = tmp_path / "finished"
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path, f"touch {ready}; sleep 2; touch {marker}", "verification/recipes"
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [once]")
    _when_ready(ready)
    drive.send_signal(sig)  # to the tool alone; it passes the signal on
    _, err = drive.communicate(timeout=10)
    assert drive.returncode == 130, err
    time.sleep(3)
    assert not marker.exists()
    assert not list((tmp_path / "verification" / "evidence" / "thing").iterdir())


def test_an_interrupted_dry_run_stops(tmp_path: Path) -> None:
    marker = tmp_path / "second"
    ready = tmp_path / "ready"
    env = _harness(
        tmp_path,
        "",
        f"### one\nRun: `touch {ready}; sleep 2`\n\n### two\nRun: `touch {marker}`\n",
    )
    recipe = tmp_path / "verification" / "recipes" / "thing.md"
    recipe.write_text(
        recipe.read_text(encoding="utf-8").replace(
            "kind: feature\n", "kind: feature\ndry-run: honored\n"
        ),
        encoding="utf-8",
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing", "--dry-run"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        start_new_session=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("would run [one]")
    _when_ready(ready)
    os.killpg(drive.pid, signal.SIGINT)
    drive.communicate(timeout=10)
    assert drive.returncode == 130
    assert not marker.exists()


def test_a_command_that_kills_its_own_group_is_failed(tmp_path: Path) -> None:
    env = _covering(tmp_path, "kill -TERM 0", "verification/recipes")
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 1, result.stdout + result.stderr
    (evidence,) = (tmp_path / "verification" / "evidence" / "thing").iterdir()
    text = evidence.read_text(encoding="utf-8")
    assert "- **Exit code:** 143" in text and "- **Outcome:** failed" in text


def test_one_ctrl_c_stops_a_background_job_too(tmp_path: Path) -> None:
    marker = tmp_path / "background"
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path,
        f"(sleep 3; touch {marker}) & touch {ready}; sleep 3",
        "verification/recipes",
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        start_new_session=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [once]")
    _when_ready(ready)
    started = time.monotonic()
    os.killpg(drive.pid, signal.SIGINT)  # a background job ignores this one
    drive.communicate(timeout=10)
    assert drive.returncode == 130
    assert time.monotonic() - started < 2, "the run waited on the background job"
    time.sleep(3)
    assert not marker.exists()


def test_a_killed_tool_stops_its_command_before_anyone_reaps_it(
    tmp_path: Path,
) -> None:
    marker = tmp_path / "finished"
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path, f"touch {ready}; sleep 2; touch {marker}", "verification/recipes"
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [once]")
    _when_ready(ready)
    os.kill(drive.pid, signal.SIGKILL)  # left a zombie: not waited for until the end
    time.sleep(3)
    assert not marker.exists(), "the command ran on while its tool was a zombie"
    drive.wait(timeout=10)


@pytest.mark.parametrize(("sent", "code"), [("INT", 130), ("QUIT", 131)])
def test_a_command_that_signals_its_own_group_ends_the_run_as_failed(
    tmp_path: Path, sent: str, code: int
) -> None:
    # The watchdog ignores these two signals, so the run must clean it up itself.
    env = _covering(tmp_path, f"kill -{sent} 0", "verification/recipes")
    result = subprocess.run(
        [str(VERIFY), "drive", "thing"],
        env=env,
        capture_output=True,
        text=True,
        timeout=10,
    )
    assert result.returncode == 1, result.stdout + result.stderr
    (evidence,) = (tmp_path / "verification" / "evidence" / "thing").iterdir()
    text = evidence.read_text(encoding="utf-8")
    assert f"- **Exit code:** {code}" in text and "- **Outcome:** failed" in text


def test_a_killed_tool_lets_its_command_stop_cleanly_first(tmp_path: Path) -> None:
    # SIGTERM before SIGKILL: what a container client needs to stop the session inside.
    marker = tmp_path / "stopped-cleanly"
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path,
        f"trap 'touch {marker}; exit 0' TERM; touch {ready}; sleep 30 & wait",
        "verification/recipes",
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [once]")
    _when_ready(ready)
    drive.kill()
    drive.wait(timeout=10)
    deadline = time.monotonic() + 5
    while not marker.exists() and time.monotonic() < deadline:
        time.sleep(0.1)
    assert marker.exists()


def _start_drive(env: dict[str, str], ready: Path) -> subprocess.Popen[str]:
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [once]")
    _when_ready(ready)
    return drive


def _short_grace(tmp_path: Path) -> None:
    # The grace is a setting; half a second keeps the forced kill well ahead of a 2s job.
    (tmp_path / "verification" / "harness.md").write_text(
        "---\nask-first: ask\ngrace: 0.5\n---\n", encoding="utf-8"
    )


def _appears(path: Path, within: float) -> bool:
    deadline = time.monotonic() + within
    while not path.exists() and time.monotonic() < deadline:
        time.sleep(0.1)
    return path.exists()


def _when_ready(ready: Path) -> None:
    """Wait until the command reaches the point the test signals it at, where it touches `ready`.

    A fixed sleep only guesses. Too short on a loaded machine, and the signal lands before the
    command has set its traps (a false failure) or before it has started at all (a pass that
    proved nothing).
    """
    assert _appears(
        ready, 10
    ), "the command never reached the point the test signals it at"


def test_a_job_left_holding_the_output_does_not_hold_the_run(tmp_path: Path) -> None:
    marker = tmp_path / "outlived"
    ready = tmp_path / "ready"
    stopped = tmp_path / "stopped"
    env = _covering(
        tmp_path,
        f"(trap 'touch {stopped}; exit 0' TERM; touch {ready}; sleep 3; touch {marker}) & "
        f"while [ ! -e {ready} ]; do sleep 0.01; done; echo started",
        "verification/recipes",
    )
    # The foreground shell ends only after its background job can handle TERM.
    # Without that handshake, a newly forked shell can legitimately need the grace.
    # A grace far above the bound below keeps "no grace waited" apart from the ordinary work a
    # run does after the stop: the bound once sat at 1.9 s against the default 2 s grace, and a
    # loaded machine crossed it with no grace waited at all.
    (tmp_path / "verification" / "harness.md").write_text(
        "---\nask-first: ask\ngrace: 30\n---\n", encoding="utf-8"
    )
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [once]")
    assert drive.stdout.readline().strip() == "started"
    began = time.monotonic()
    stdout, stderr = drive.communicate(timeout=60)
    assert (
        time.monotonic() - began < 15
    )  # the job heeds the stop's SIGTERM: none of the 30 s grace waited
    assert drive.returncode == 0, stdout + stderr
    assert stopped.exists(), "the background job did not receive graceful termination"
    assert not _appears(marker, 4)


@pytest.mark.parametrize(
    ("signals", "trapped"),
    [
        (("TERM",), "TERM"),
        (("HUP",), "HUP"),
        (("QUIT",), "QUIT"),
        (("INT", "INT"), "TERM"),
    ],
)
def test_a_stopped_command_gets_the_grace_to_clean_up(
    tmp_path: Path, signals: tuple[str, ...], trapped: str
) -> None:
    # One SIGTERM, SIGHUP or SIGQUIT is passed on; a second Ctrl-C forces the stop with SIGTERM.
    # Either way the command's own cleanup runs undisturbed. The cleanup logs any second
    # delivery, so a stray signal fails the test whenever it lands.
    marker = tmp_path / "cleaned-up"
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path,
        f"trap '' INT; trap 'trap \"echo again >>{marker}\" TERM HUP QUIT; sleep 0.5; "
        f"echo $? >>{marker}; exit 0' {trapped}; touch {ready}; sleep 30 & wait",
        "verification/recipes",
    )
    drive = _start_drive(env, ready)
    for name in signals:
        drive.send_signal(getattr(signal, f"SIG{name}"))
        time.sleep(0.2)
    try:
        assert drive.wait(timeout=10) == 130
    finally:
        drive.kill()
    assert marker.read_text(encoding="utf-8").strip() == "0"


def test_a_forced_stop_kills_what_ignores_it_after_the_grace(tmp_path: Path) -> None:
    marker = tmp_path / "outlived"
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path,
        f"trap '' INT; (trap '' INT TERM; touch {ready}; sleep 2; touch {marker}) "
        ">/dev/null 2>&1 & wait",
        "verification/recipes",
    )
    _short_grace(tmp_path)
    drive = _start_drive(env, ready)
    drive.send_signal(signal.SIGINT)
    time.sleep(0.2)
    drive.send_signal(signal.SIGINT)
    try:
        assert drive.wait(timeout=10) == 130
    finally:
        drive.kill()
    assert not _appears(marker, 3)


def test_a_tool_killed_during_the_grace_still_stops_what_was_left(
    tmp_path: Path,
) -> None:
    marker = tmp_path / "outlived"
    job = tmp_path / "job"
    env = _covering(
        tmp_path,
        # Ignored before the job starts, so the stop's SIGTERM cannot beat the job's own trap.
        f"trap '' TERM; sh -c 'echo $$ > {job}; sleep 3; touch {marker}' & echo started",
        "verification/recipes",
    )
    # A grace long enough that the kill below lands inside it.
    _settings(tmp_path, grace="1.5")
    drive = _start_drive(
        env, job
    )  # the command has ended; its job ignores the stop's SIGTERM
    deadline = time.monotonic() + 5
    while not job.read_text(encoding="utf-8").strip():  # created before it is written
        assert time.monotonic() < deadline, "the job never wrote its pid"
        time.sleep(0.05)
    os.kill(
        int(job.read_text(encoding="utf-8")), 0
    )  # still in its grace, not yet killed
    drive.kill()
    drive.wait(timeout=10)
    assert not _appears(marker, 4)


def test_a_run_with_nothing_left_behind_does_not_wait_the_grace(tmp_path: Path) -> None:
    env = _covering(tmp_path, "echo done", "verification/recipes")
    # A 30 s grace keeps the bound far from both a normal run and Node's start-up on a loaded
    # machine, so only waiting out the grace can fail it.
    _settings(tmp_path, grace="30")
    began = time.monotonic()
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 0, result.stdout + result.stderr
    assert time.monotonic() - began < 10


def test_a_signal_during_a_stop_kills_at_once(tmp_path: Path) -> None:
    ready = tmp_path / "ready"
    env = _covering(
        tmp_path,
        f"trap '' INT TERM; touch {ready}; sleep 30 & wait",
        "verification/recipes",
    )
    drive = _start_drive(env, ready)
    drive.send_signal(signal.SIGINT)
    time.sleep(0.2)
    drive.send_signal(signal.SIGINT)  # the stop begins; the command ignores its SIGTERM
    time.sleep(0.2)
    began = time.monotonic()
    drive.send_signal(signal.SIGINT)
    try:
        assert drive.wait(timeout=10) == 130
    finally:
        drive.kill()
    assert time.monotonic() - began < 1.5  # not the rest of the 2s grace


def test_the_command_runs_as_the_tools_own_child(tmp_path: Path) -> None:
    # The command's shell replaces the one that started the watchdog, so no wrapper sits between
    # the tool and the command for a signal to end, or to be swallowed by, before it starts.
    marker = tmp_path / "parent"
    env = _covering(tmp_path, f"echo $PPID >{marker}", "verification/recipes")
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    assert drive.wait(timeout=10) == 0
    assert marker.read_text(encoding="utf-8").strip() == str(drive.pid)


# --- Speed, control and diagnosis -------------------------------------------------------
# Run time held against creep by lines kept in evidence, one summary per scenario, the stop
# grace, control commands with a per-run identity, failure logs, and `verify affected`.

MACHINE = "test-machine"


def _settings(tmp_path: Path, **values: str) -> None:
    lines = "".join(f"{key}: {value}\n" for key, value in values.items())
    (tmp_path / "verification" / "harness.md").write_text(
        f"---\nask-first: ask\n{lines}---\n", encoding="utf-8"
    )


def _summaries(tmp_path: Path, recipe: str = "thing") -> list[Path]:
    folder = tmp_path / "verification" / "evidence" / recipe
    return sorted(p for p in folder.glob("*.md") if re.match(r"\d{8}T", p.name))


def _only_summary(tmp_path: Path) -> str:
    (summary,) = _summaries(tmp_path)
    return summary.read_text(encoding="utf-8")


def _timed(tmp_path: Path, scenarios: str = "") -> dict[str, str]:
    """A recipe whose runs record whatever duration the test plants (0 s to begin with)."""
    env = _harness(tmp_path, "", scenarios or "### once\nRun: `true`\n")
    return {**env, "VERIFY_MACHINE": MACHINE, "VERIFY_DURATION": "0"}


# --- the stop grace --------------------------------------------------------------------


def test_the_grace_setting_sets_the_wait_before_the_kill(tmp_path: Path) -> None:
    # A job ignoring SIGTERM is killed after the configured grace, not the default 2 s.
    marker = tmp_path / "outlived"
    env = _covering(
        tmp_path,
        f"(trap '' TERM; sleep 1.5; touch {marker}) & echo started",
        "verification/recipes",
    )
    _settings(tmp_path, grace="0.2")
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 0, result.stdout + result.stderr
    # The job touches the marker 1.5 s in, before the 2 s default grace would kill it, so a missing
    # marker shows the job was stopped well before the default: the configured grace was not
    # ignored. Timing the whole run instead counted Node's start-up and failed on a loaded machine.
    time.sleep(2)
    assert not marker.exists(), "the job outlived the grace"


@pytest.mark.parametrize("value", ["soon", "-1", "2s"])
def test_a_grace_that_is_not_seconds_is_refused(tmp_path: Path, value: str) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, grace=value)
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 1 and "grace must be a number of seconds" in (
        result.stderr
    ), result.stderr


def test_help_names_the_grace_and_its_setting(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, grace="0.5")
    shown = run_verify("--help", env=env).stdout
    assert "SIGKILL after 0.5 s (`grace:`" in shown, shown


# --- kept output -----------------------------------------------------------------------


def test_kept_output_carries_no_path_from_the_home_or_temp_directory_wherever_they_are(
    tmp_path: Path,
) -> None:
    # A list of usual places always misses the next one (`/root` was missed); the paths come
    # from the machine itself. Neither directory needs to exist for its name to be private.
    home, temp = "/srv/odd-home-for-verify", "/opt/scratch-for-verify"
    env = {
        **_harness(tmp_path, "", '### once\nRun: `echo "$HOME/a" "$TMPDIR/b" $HOME`\n'),
        "HOME": home,
        "TMPDIR": temp,
    }
    assert run_verify("drive", "thing", env=env).returncode == 0
    text = _only_summary(tmp_path).split("## Output", 1)[1]
    assert home not in text and temp not in text, text
    assert text.count("[local path]") == 3, text


# --- durations and one summary per scenario -------------------------------------------


# Holds the decision in docs/adr/20261015-check-run-time-is-held-by-an-alarm-against-creep.md.
def test_evidence_records_duration_and_machine(tmp_path: Path) -> None:
    env = _timed(tmp_path)
    assert run_verify("drive", "thing", env=env).returncode == 0
    kept = _only_summary(tmp_path)
    assert re.search(r"^- \*\*Duration:\*\* \d+\.\d s$", kept, re.M), kept
    assert f"- **Machine:** {MACHINE}\n" in kept and "- **Run:** " in kept, kept
    shown = run_verify("help", "thing", env=env).stdout
    assert f" s on {MACHINE}" in shown, shown


def test_without_an_override_the_machine_names_platform_and_cores(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "")
    env.pop("VERIFY_MACHINE", None)
    assert run_verify("drive", "thing", env=env).returncode == 0
    machine = re.search(r"^- \*\*Machine:\*\* (\S+)$", _only_summary(tmp_path), re.M)
    assert machine and re.fullmatch(
        rf"{sys.platform}-\w+-\d+cpu", machine.group(1)
    ), machine


def test_a_scenario_keeps_one_summary_however_often_it_runs(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    for _ in range(4):
        assert run_verify("drive", "thing", env=env).returncode == 0
    assert len(_summaries(tmp_path)) == 1


def test_a_run_never_takes_a_name_that_sorts_before_the_one_it_replaces(
    tmp_path: Path,
) -> None:
    # The second run in a second replaces STAMP.md with STAMP-2.md; a third must not reuse the
    # freed STAMP.md, which would sort before STAMP-2.md and leave the older run as the latest.
    env = {**_harness(tmp_path, ""), "VERIFY_STAMP": "20260101T000000Z"}
    for _ in range(3):
        assert run_verify("drive", "thing", env=env).returncode == 0
    assert [p.name for p in _summaries(tmp_path)] == ["20260101T000000Z-3.md"]


def test_overlapping_drives_keep_the_run_that_finished_last(tmp_path: Path) -> None:
    ready, release = tmp_path / "ready", tmp_path / "release"
    env = _harness(
        tmp_path,
        "",
        f'### once\nRun: `if [ -n "$SLOW" ]; then touch {ready}; while [ ! -e {release} ]; do sleep .05; done; exit 1; fi`\n',
    )
    slow = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        cwd=REPO_ROOT,
        env={**env, "SLOW": "1", "VERIFY_STAMP": "20260101T000000Z"},
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    _when_ready(ready)
    env["VERIFY_STAMP"] = "20260101T000001Z"
    assert run_verify("drive", "thing", env=env).returncode == 0
    release.touch()
    slow.communicate(timeout=60)
    assert slow.returncode != 0
    (kept,) = _summaries(tmp_path)
    assert "- **Outcome:** failed" in kept.read_text(encoding="utf-8")
    shown = run_verify("help", "thing", env=env).stdout
    assert "failed" in shown and "passed" not in shown, shown


def _hold_publication(tmp_path: Path) -> Path:
    lock = tmp_path / "verification" / "evidence" / "thing" / ".publishing"
    lock.mkdir(parents=True)
    return lock


def _await_publication(log: Path, drive: subprocess.Popen[str]) -> None:
    deadline = time.monotonic() + 10
    while "waiting to publish evidence" not in log.read_text(encoding="utf-8"):
        assert drive.poll() is None and time.monotonic() < deadline, log.read_text()
        time.sleep(0.025)


def test_waiting_publisher_prunes_a_summary_written_after_it_started(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "")
    lock = _hold_publication(tmp_path)
    log = tmp_path / "stdout"
    with (
        log.open("w", encoding="utf-8") as out,
        subprocess.Popen(
            [str(VERIFY), "drive", "thing"], env=env, stdout=out, text=True
        ) as drive,
    ):
        try:
            _await_publication(log, drive)
            earlier = _evidence(
                tmp_path,
                "20260101T000000Z",
                "- **Scenario:** once\n- **Outcome:** failed\n",
            )
            lock.rmdir()
            assert drive.wait(timeout=10) == 0
            assert not earlier.exists()
            assert len(list(lock.parent.iterdir())) == 1
        finally:
            if drive.poll() is None:
                drive.kill()


def test_same_second_drives_leave_one_complete_summary(tmp_path: Path) -> None:
    release = tmp_path / "release"
    env = {
        **_harness(
            tmp_path,
            "",
            f"### once\nRun: `while [ ! -e {release} ]; do sleep .05; done; echo complete`\n",
        ),
        "VERIFY_STAMP": "20260101T000000Z",
    }
    folder = tmp_path / "verification" / "evidence" / "thing"
    drives = [
        subprocess.Popen(
            [str(VERIFY), "drive", "thing"], env=env, stdout=subprocess.DEVNULL
        )
        for _ in range(5)
    ]
    try:
        deadline = time.monotonic() + 10
        while len(list(folder.glob("*.reserved"))) != len(drives):
            assert time.monotonic() < deadline
            time.sleep(0.025)
        release.touch()
        assert [drive.wait(timeout=10) for drive in drives] == [0] * 5
        assert "complete" in _only_summary(tmp_path)
        assert len(list(folder.iterdir())) == 1
    finally:
        for drive in drives:
            if drive.poll() is None:
                drive.kill()
            drive.wait(timeout=10)


def test_failed_publication_cleans_up_its_partial_and_reservation(
    tmp_path: Path,
) -> None:
    env = {**_harness(tmp_path, ""), "VERIFY_STAMP": "20260101T000000Z"}
    lock = _hold_publication(tmp_path)
    log = tmp_path / "stdout"
    with (
        log.open("w", encoding="utf-8") as out,
        subprocess.Popen(
            [str(VERIFY), "drive", "thing"], env=env, stdout=out, text=True
        ) as drive,
    ):
        try:
            _await_publication(log, drive)
            blocked = lock.parent / "20260101T000000Z.md"
            blocked.mkdir()  # Force the final rename to fail after the partial was written.
            lock.rmdir()
            assert drive.wait(timeout=10) != 0
            assert list(lock.parent.iterdir()) == [blocked]
        finally:
            if drive.poll() is None:
                drive.kill()


def test_publication_wait_times_out_without_clearing_the_hold(tmp_path: Path) -> None:
    ready, release = tmp_path / "ready", tmp_path / "release"
    env = {
        **_harness(
            tmp_path,
            "",
            f"### once\nRun: `touch {ready}; while [ ! -e {release} ]; do sleep .05; done`\n",
        ),
        "VERIFY_PUBLISH_WAIT_MS": "100",
    }
    with subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    ) as drive:
        try:
            _when_ready(ready)
            lock = _hold_publication(tmp_path)
            release.touch()
            out, err = drive.communicate(timeout=10)
            assert drive.returncode != 0 and "remove that directory" in err, out + err
            assert list(lock.parent.iterdir()) == [lock]
        finally:
            release.touch()
            if drive.poll() is None:
                drive.kill()


def test_stale_publication_hold_refuses_to_start_the_scenario(tmp_path: Path) -> None:
    started = tmp_path / "started"
    env = _harness(tmp_path, "", f"### once\nRun: `touch {started}`\n")
    lock = _hold_publication(tmp_path)
    os.utime(lock, (1, 1))
    result = run_verify("drive", "thing", env=env)
    assert result.returncode != 0 and "remove that directory" in result.stderr
    assert not started.exists()
    assert list(lock.parent.iterdir()) == [lock]


def test_sigint_during_publication_wait_keeps_no_summary(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    lock = _hold_publication(tmp_path)
    log = tmp_path / "stdout"
    with (
        log.open("w", encoding="utf-8") as out,
        subprocess.Popen(
            [str(VERIFY), "drive", "thing"], env=env, stdout=out, text=True
        ) as drive,
    ):
        try:
            _await_publication(log, drive)
            drive.send_signal(signal.SIGINT)
            assert drive.wait(timeout=5) == 130
            assert list(lock.parent.iterdir()) == [lock]
        finally:
            if drive.poll() is None:
                drive.kill()


@pytest.mark.parametrize("tie", [False, True])
def test_help_reports_latest_by_finish_then_numeric_start_order(
    tmp_path: Path, tie: bool
) -> None:
    env = _harness(tmp_path, "")
    nine = _evidence(
        tmp_path, "20260101T000000Z-9", "- **Scenario:** once\n- **Outcome:** passed\n"
    )
    ten = _evidence(
        tmp_path, "20260101T000000Z-10", "- **Scenario:** once\n- **Outcome:** failed\n"
    )
    os.utime(nine, (1001, 1001))
    os.utime(ten, (1001 if tie else 1000, 1001 if tie else 1000))
    shown = run_verify("help", "thing", env=env).stdout
    expected = ten if tie else nine
    assert expected.name in shown, shown


def test_older_summaries_of_a_scenario_fold_into_one_on_its_next_run(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "", "### once\nRun: `true`\n\n### other\nRun: `true`\n")
    for stamp in ("20260101T000000Z", "20260102T000000Z"):  # left by a killed copy, say
        _evidence(tmp_path, stamp, "- **Scenario:** once\n- **Outcome:** passed\n")
    _evidence(
        tmp_path, "20260103T000000Z", "- **Scenario:** other\n- **Outcome:** passed\n"
    )
    detail = tmp_path / "verification" / "evidence" / "thing" / "transcript.md"
    detail.write_text("kept beside the summaries\n", encoding="utf-8")
    assert run_verify("drive", "thing", "once", env=env).returncode == 0
    scenarios = [
        re.search(r"^- \*\*Scenario:\*\* (\S+)", p.read_text(encoding="utf-8"), re.M)
        for p in _summaries(tmp_path)
    ]
    assert sorted(m.group(1) for m in scenarios if m) == ["once", "other"]
    assert detail.exists(), "detail kept beside the summaries was removed"


# --- run time ------------------------------------------------------------------------
#
# Each test here holds the decision in
# docs/adr/20261031-time-lines-are-removed-and-run-time-is-only-reported.md: a run reports how
# long it took and nothing compares it; no command reads, writes or acts on a time line, and a
# field earlier versions read for one is refused so it cannot read as live.

RECIPE_PATH = ("verification", "recipes", "thing.md")


def _recipe(tmp_path: Path) -> Path:
    return tmp_path.joinpath(*RECIPE_PATH)


def test_a_passing_drive_exits_0_however_long_it_took_and_runs_once(
    tmp_path: Path,
) -> None:
    count = tmp_path / "runs"
    env = _timed(tmp_path, f"### once\nRun: `echo x >> {count}`\n")
    env["VERIFY_DURATION"] = "9999"
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 0, result.stdout + result.stderr
    assert "passed in 9999.0 s" in result.stdout, result.stdout
    assert count.read_text(encoding="utf-8") == "x\n", "the scenario ran more than once"
    assert "- **Duration:** 9999.0 s\n" in _only_summary(tmp_path)


@pytest.mark.parametrize("command", ["line", "raise", "freeze"])
def test_the_removed_line_commands_are_unknown(tmp_path: Path, command: str) -> None:
    env = _harness(tmp_path, "")
    result = run_verify(command, "thing", "once", "why", env=env)
    assert result.returncode == 2, result.stdout + result.stderr
    assert f"unknown command '{command}'" in result.stderr, result.stderr


def test_help_names_no_time_line_and_no_exit_5(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    shown = run_verify("--help", env=env).stdout
    for gone in ("verify line", "verify raise", "verify freeze", "headroom", "Line:"):
        assert gone not in shown, gone
    codes = shown[shown.index("Exit codes:") :].split("\n\n")[0]
    assert re.search(r"\b4 refused", codes) and not re.search(r"\b5\b", codes), codes
    recipe = run_verify("help", "thing", env=env).stdout
    for gone in ("no line yet", "Line:", "line ", "its work varies"):
        assert gone not in recipe, (gone, recipe)


@pytest.mark.parametrize(
    "field",
    [
        "Line: 2.5 s on linux-x64-4cpu",
        "Line: 4.5 s on linux-x64-4cpu; raised: a fourth configuration",
        "Line: 0.6 s on linux-x64-4cpu; frozen at 0.9 s by #41",
        "Workload: varies",
        "Workload: fixed",
    ],
)
def test_a_leftover_scenario_field_fails_check_naming_it(
    tmp_path: Path, field: str
) -> None:
    env = _harness(tmp_path, "", f"### once\nRun: `true`\n{field}\n")
    result = run_verify("check", env=env)
    assert result.returncode == 1, result.stdout
    assert (
        f"thing.md: scenario 'once' carries `{field}`: time lines were removed"
        in result.stdout
    ), result.stdout
    assert "delete it" in result.stdout, result.stdout


@pytest.mark.parametrize("setting", ["headroom: 25%", "raise: ask"])
def test_a_leftover_setting_fails_check_naming_it(tmp_path: Path, setting: str) -> None:
    env = _harness(tmp_path, "")
    key, value = setting.split(": ")
    _settings(tmp_path, **{key: value})
    result = run_verify("check", env=env)
    assert result.returncode == 1, result.stdout
    assert (
        f"verification/harness.md: carries `{setting}`: time lines were removed"
        in result.stdout
    ), result.stdout


def test_both_leftover_settings_are_named_at_once(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, **{"headroom": "25%", "raise": "ask"})
    out = run_verify("check", env=env).stdout
    assert "carries `headroom: 25%`" in out and "carries `raise: ask`" in out, out


def test_a_leftover_field_is_named_beside_a_scenario_that_stops_the_parse(
    tmp_path: Path,
) -> None:
    env = _harness(
        tmp_path, "", "### a\nRun: `true`\nLine: 1.0 s on m\n\n### b\nProves: x\n"
    )
    out = run_verify("check", env=env).stdout
    assert "scenario 'a' carries `Line: 1.0 s on m`" in out, out
    assert "scenario 'b' has no Run:" in out, out


def test_doctor_names_a_leftover_setting_with_the_recipe_problems(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "", "### a\nRun: `true`\nWorkload: varies\n")
    _settings(tmp_path, headroom="25%")
    result = run_verify("doctor", env=env)
    assert result.returncode == 1, result.stdout + result.stderr
    assert "carries `headroom: 25%`" in result.stdout, result.stdout
    assert "carries `Workload: varies`" in result.stdout, result.stdout


def test_every_leftover_field_of_a_recipe_is_named_at_once(tmp_path: Path) -> None:
    env = _harness(
        tmp_path,
        "",
        "### a\nRun: `true`\nLine: 1.0 s on m\n\n### b\nRun: `true`\nWorkload: varies\n",
    )
    out = run_verify("check", env=env).stdout
    assert "scenario 'a' carries `Line: 1.0 s on m`" in out, out
    assert "scenario 'b' carries `Workload: varies`" in out, out
    assert "check: 2 problem(s)" in out, out


def test_a_scenarios_output_never_sets_a_field(tmp_path: Path) -> None:
    # `help` reads the latest run from the summary's own header, never from what it printed.
    env = _timed(tmp_path, "### once\nRun: `echo '- **Duration:** 99.0 s'`\n")
    assert run_verify("drive", "thing", env=env).returncode == 0
    shown = run_verify("help", "thing", env=env).stdout
    assert "once: passed in 0.0 s" in shown, shown


def test_no_command_writes_a_recipe_or_the_settings(tmp_path: Path) -> None:
    env = _timed(tmp_path)
    _settings(tmp_path)
    shared = [_recipe(tmp_path), tmp_path / "verification" / "harness.md"]
    before = [p.read_bytes() for p in shared]
    for _ in range(2):
        run_verify("drive", "thing", env=env)
        for args in (("list",), ("help", "thing"), ("check",), ("doctor",)):
            run_verify(*args, env=env)
    assert [p.read_bytes() for p in shared] == before


def test_the_shipped_example_harness_carries_no_removed_field(tmp_path: Path) -> None:
    data = tmp_path / "verification"
    shutil.copytree(SHIPPED_HARNESS / "recipes", data / "recipes")
    shutil.copy2(SHIPPED_HARNESS / "harness.md", data / "harness.md")
    env = {**outer_env(), "VERIFY_ROOT": str(tmp_path), "VERIFY_DATA": str(data)}
    listed = run_verify("list", env=env)
    assert listed.returncode == 0, listed.stdout + listed.stderr
    checked = run_verify("check", env=env)
    # The examples name paths of an imagined project, so only a removed-field refusal matters here.
    assert "time lines were removed" not in checked.stdout, checked.stdout


# --- evidence stays on the machine that ran ---------------------------------------------


# Holds the decision in
# docs/adr/20261018-the-harness-commits-no-evidence-and-time-lines-live-in-recipes.md: what a
# run writes goes under the evidence directory, which git ignores, so nothing asks to commit it.
def test_a_drive_writes_only_under_an_evidence_directory_git_ignores(
    tmp_path: Path,
) -> None:
    (tmp_path / "scripts").mkdir()
    for name in TOOL_FILES:
        shutil.copy2(SHIPPED_HARNESS / name, tmp_path / "scripts" / name)
    recipes = tmp_path / "verification" / "recipes"
    recipes.mkdir(parents=True)
    (recipes / "thing.md").write_text(
        "---\nkind: feature\n---\n# Thing\n\n## Scenarios\n\n### once\nRun: `exit 1`\n",
        encoding="utf-8",
    )
    _git(tmp_path, "init", "-q")
    _git(tmp_path, "add", "-A")
    _git(tmp_path, "commit", "-qm", "a project with the harness")
    tool = tmp_path / "scripts" / "verify"
    shown = subprocess.run(
        [str(tool), "--help"], capture_output=True, text=True, env=outer_env()
    )
    assert "\nevidence: verification/evidence " in shown.stdout, shown.stdout
    drove = subprocess.run(
        [str(tool), "drive", "thing"], capture_output=True, text=True, env=outer_env()
    )
    assert drove.returncode == 1, drove.stdout + drove.stderr
    (kept,) = (tmp_path / "verification" / "evidence" / "thing").glob("*.md")
    status = subprocess.run(
        ["git", "-C", str(tmp_path), "status", "--porcelain", "--untracked-files=all"],
        capture_output=True,
        text=True,
        check=True,
    )
    assert (
        status.stdout == ""
    ), f"a run left something for git to commit:\n{status.stdout}"
    ignored = subprocess.run(
        ["git", "-C", str(tmp_path), "check-ignore", "-q", str(kept)],
        capture_output=True,
    )
    assert ignored.returncode == 0, "the run's summary is not ignored"


V6_GUIDE = SHIPPED_HARNESS.parent / "upgrades" / "v6-to-current.md"


# Holds the decision in
# docs/adr/20261018-the-harness-commits-no-evidence-and-time-lines-live-in-recipes.md: the v7
# upgrade reads each line from the evidence before it removes the evidence, and finds the
# evidence directory through the project's own tool.
def test_the_upgrade_moves_lines_into_recipes_before_it_removes_evidence() -> None:
    text = V6_GUIDE.read_text(encoding="utf-8")
    items = dict(re.findall(r"^(\d+)\. \*\*([^*]+)\*\*", text, re.M))
    lines = next(
        (n for n, title in items.items() if "lines into recipes" in title), None
    )
    removed = next(
        (n for n, title in items.items() if "evidence removed" in title), None
    )
    assert lines and removed, f"{V6_GUIDE.name} must offer both items; found {items}"
    assert int(lines) < int(removed), "the lines must move before the evidence goes"
    assert (
        f"Item {lines} goes first" in text
    ), "the guide must say its line item goes first"
    assert (
        "never by\nassuming" in text or "never by assuming" in text
    ), "the guide must find the evidence directory through the project's own tool"


# Holds the decision in
# docs/adr/20261018-the-harness-commits-no-evidence-and-time-lines-live-in-recipes.md: a recipe
# has no status, so nothing reads one back from evidence and no command records a verdict.
def test_no_command_reports_or_records_a_status(tmp_path: Path) -> None:
    env = _harness(tmp_path, "- **Scenario:** once\n- **Outcome:** failed\n")
    listed = run_verify("list", env=env)
    assert listed.stdout == "thing  feature\n", listed.stdout
    shown = run_verify("help", "thing", env=env).stdout
    for word in ("verified", "unverified", "stale", "unjudged"):
        assert word not in shown and word not in listed.stdout, (word, shown)
    judged = run_verify("judge", "thing", "20260101T000000Z", "passed", env=env)
    assert judged.returncode == 2 and "unknown command 'judge'" in judged.stderr
    assert "judge" not in run_verify("--help", env=env).stdout


# --- control and run identity ----------------------------------------------------------

CONTROL = ("start", "running", "logs", "reset", "stop")


def _record(tmp_path: Path, name: str) -> str:
    return f'echo "$VERIFY_RUN_ID" >> {tmp_path / name}'


# Holds the decision in docs/adr/20261015-the-verification-harness-controls-what-it-checks.md.
def test_a_declared_control_command_runs_through_verify(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, start="echo starting; exit 7", stop=_record(tmp_path, "stops"))
    started = run_verify("start", env=env)
    assert started.returncode == 7 and "starting" in started.stdout, started
    stopped = run_verify("stop", "--run", "run-one", env=env)
    assert stopped.returncode == 0, stopped.stderr
    assert (tmp_path / "stops").read_text(encoding="utf-8") == "run-one\n"


# Holds the decision in docs/adr/20261015-the-verification-harness-controls-what-it-checks.md.
def test_an_undeclared_control_command_is_absent_from_help(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, logs="true")
    shown = run_verify("--help", env=env).stdout
    assert re.search(r"^  verify logs \[--run ID\]", shown, re.M), shown
    for name in set(CONTROL) - {"logs"}:
        assert not re.search(rf"^  verify {name}\b", shown, re.M), name
        refused = run_verify(name, env=env)
        assert refused.returncode == 2, refused.stderr
        assert f"no `{name}:` command" in refused.stderr, refused.stderr


def test_every_flag_help_shows_for_a_control_command_is_accepted(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, **dict.fromkeys(CONTROL, "true"))
    shown = run_verify("--help", env=env).stdout
    for name in CONTROL:
        line = re.search(rf"^  verify {name}\b(.*)$", shown, re.M)
        assert line, (name, shown)
        flags = ["--run", "abc"] if "[--run ID]" in line.group(1) else []
        result = run_verify(name, *flags, env=env)
        assert result.returncode == 0, (name, result.stderr)


def test_a_project_declaring_no_control_has_no_control_section(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    shown = run_verify("--help", env=env).stdout
    assert "Control (" not in shown


# Holds the decision in docs/adr/20261015-the-verification-harness-controls-what-it-checks.md.
def test_every_command_a_run_starts_receives_its_identity(tmp_path: Path) -> None:
    env = _harness(
        tmp_path,
        "",
        f"### one\nRun: `{_record(tmp_path, 'scenarios')}`\n\n"
        f"### two\nRun: `{_record(tmp_path, 'scenarios')}`\n",
    )
    recipe = tmp_path / "verification" / "recipes" / "thing.md"
    recipe.write_text(
        recipe.read_text(encoding="utf-8").replace(
            "kind: feature\n", "kind: feature\ndry-run: honored\n"
        ),
        encoding="utf-8",
    )
    _settings(
        tmp_path,
        doctor=_record(tmp_path, "doctor"),
        running=_record(tmp_path, "running"),
    )
    assert run_verify("drive", "thing", env=env).returncode == 0
    ids = (tmp_path / "scenarios").read_text(encoding="utf-8").split()
    assert len(ids) == 2 and ids[0] == ids[1] and ids[0], ids  # one run, one identity
    assert run_verify("drive", "thing", "--dry-run", env=env).returncode == 0
    dry = (tmp_path / "scenarios").read_text(encoding="utf-8").split()[2:]
    assert len(dry) == 2 and dry[0] and dry[0] != ids[0], dry
    for command, file in (("doctor", "doctor"), ("running", "running")):
        assert run_verify(command, env=env).returncode == 0
        assert (tmp_path / file).read_text(encoding="utf-8").strip(), command
    inherited = {**env, "VERIFY_RUN_ID": "outer-run"}
    assert run_verify("running", env=inherited).returncode == 0
    assert (tmp_path / "running").read_text(encoding="utf-8").split()[-1] == "outer-run"


def test_runs_started_at_once_get_different_identities(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", f"### once\nRun: `{_record(tmp_path, 'ids')}`\n")
    drives = [
        subprocess.Popen(
            [str(VERIFY), "drive", "thing"],
            env=env,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
        )
        for _ in range(4)
    ]
    outputs = [d.communicate(timeout=30)[0] for d in drives]
    assert [d.returncode for d in drives] == [0] * 4, outputs
    ids = (tmp_path / "ids").read_text(encoding="utf-8").split()
    assert len(set(ids)) == 4, ids


def test_a_run_id_that_is_not_a_plain_name_is_refused(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, stop="true")
    for bad in ("../other", "a b", ""):
        result = run_verify("stop", "--run", bad, env=env)
        assert result.returncode == 2, (bad, result.stderr)


def test_a_drive_in_progress_leaves_the_harness_check_clean(tmp_path: Path) -> None:
    # The scenario checks its own harness while its drive holds an evidence name.
    env = _harness(tmp_path, "", f"### once\nRun: `{VERIFY} check`\n")
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 0, result.stdout + result.stderr
    assert "check: ok" in _only_summary(tmp_path)
    folder = tmp_path / "verification" / "evidence" / "thing"
    assert not list(folder.glob(".*.reserved")), "the run left its reservation behind"


def test_a_drive_reaches_a_started_instance_by_its_run_id(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", '### once\nRun: `echo "$VERIFY_RUN_ID" > seen`\n')
    assert run_verify("drive", "thing", "--run", "inst-1", env=env).returncode == 0
    assert (tmp_path / "seen").read_text(encoding="utf-8").strip() == "inst-1"
    assert "- **Run:** inst-1\n" in _only_summary(tmp_path)


def test_the_run_option_takes_an_equals_sign_too(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", "### once\nRun: `true`\n")
    assert run_verify("drive", "thing", "--run=inst-2", env=env).returncode == 0
    assert "- **Run:** inst-2\n" in _only_summary(tmp_path)


def test_failed_evidence_keeps_logs_without_local_paths(tmp_path: Path) -> None:
    env = _harness(tmp_path, "", "### bad\nRun: `exit 1`\n")
    env["HOME"] = str(tmp_path / "home")
    _settings(tmp_path, logs='echo "wrote $HOME/server.log"')
    assert run_verify("drive", "thing", env=env).returncode == 1
    logs = _only_summary(tmp_path).split("## Logs", 1)[1]
    assert "wrote [local path]" in logs, logs
    assert str(tmp_path) not in logs


def test_commands_for_an_earlier_instance_need_its_run_id(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    _settings(tmp_path, stop='echo "stop $VERIFY_RUN_ID"')
    bare = run_verify("stop", env=env)
    assert bare.returncode == 2 and "--run ID" in bare.stderr, bare.stderr
    assert "stop r1" in run_verify("stop", "--run", "r1", env=env).stdout
    assert "stop r2" in run_verify("stop", env={**env, "VERIFY_RUN_ID": "r2"}).stdout
    bad = run_verify("stop", env={**env, "VERIFY_RUN_ID": "a b"})
    assert bad.returncode == 2 and "inherited from the environment" in bad.stderr


def test_a_name_every_object_inherits_is_not_a_command(tmp_path: Path) -> None:
    env = _harness(tmp_path, "")
    for name in ("toString", "constructor", "hasOwnProperty"):
        result = run_verify(name, env=env)
        assert result.returncode == 2, (name, result.stderr)
        assert "unknown command" in result.stderr, (name, result.stderr)


def test_failed_evidence_keeps_the_end_of_long_logs_and_says_where_they_were_cut(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "", "### bad\nRun: `exit 1`\n")
    _settings(tmp_path, logs="seq 1 500")
    assert run_verify("drive", "thing", env=env).returncode == 1
    logs = _only_summary(tmp_path).split("## Logs", 1)[1]
    assert "(its last 200 of 500 lines)" in logs, logs
    assert "\n301\n" in logs and logs.rstrip().endswith("500")
    assert "\n300\n" not in logs


def test_a_logs_command_that_never_stops_printing_is_cut_off(tmp_path: Path) -> None:
    # Only the end of its output is read back, and it is stopped before it fills the disk.
    env = _harness(tmp_path, "", "### bad\nRun: `exit 1`\n")
    _settings(tmp_path, logs="yes the-log-line")
    began = time.monotonic()
    result = run_verify("drive", "thing", env=env)
    assert result.returncode == 1, result.stderr
    assert time.monotonic() - began < 30
    logs = _only_summary(tmp_path).split("## Logs", 1)[1]
    assert "printed more than 64 MB and was stopped" in logs, logs[:300]
    assert re.search(r"\(its last \d+ of \d+ lines\)", logs), logs[:300]
    assert len(logs) < 70 * 1024


def test_ctrl_c_while_the_logs_command_runs_stops_the_run(tmp_path: Path) -> None:
    ready = tmp_path / "ready"
    env = _harness(tmp_path, "", "### bad\nRun: `exit 1`\n")
    _settings(tmp_path, logs=f"touch {ready}; sleep 15")
    drive = subprocess.Popen(
        [str(VERIFY), "drive", "thing"],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        start_new_session=True,
    )
    assert drive.stdout is not None
    assert drive.stdout.readline().startswith("running [bad]")
    _when_ready(ready)  # the scenario has failed and the logs command is running
    began = time.monotonic()
    os.killpg(drive.pid, signal.SIGINT)
    _, err = drive.communicate(timeout=10)
    assert drive.returncode == 130, err
    assert time.monotonic() - began < 5
    assert not _summaries(tmp_path), "an interrupted run left evidence behind"


def test_a_process_the_logs_command_leaves_running_does_not_hold_the_run(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "", "### bad\nRun: `exit 1`\n")
    # The leftover process lives 30 s, so the bound sits far from both it and a slow start-up.
    _settings(tmp_path, logs="sleep 30 & echo the log")
    began = time.monotonic()
    assert run_verify("drive", "thing", env=env).returncode == 1
    assert time.monotonic() - began < 10
    assert "the log" in _only_summary(tmp_path)


# Holds the decision in docs/adr/20261015-the-verification-harness-controls-what-it-checks.md.
def test_failed_evidence_keeps_the_instances_logs(tmp_path: Path) -> None:
    logs = tmp_path / "logs"
    logs.mkdir()
    env = _harness(
        tmp_path,
        "",
        f'### good\nRun: `echo "served $VERIFY_RUN_ID" > {logs}/"$VERIFY_RUN_ID"`\n\n'
        f'### bad\nRun: `echo "boom in $VERIFY_RUN_ID" > {logs}/"$VERIFY_RUN_ID"; exit 1`\n',
    )
    _settings(tmp_path, logs=f'cat {logs}/"$VERIFY_RUN_ID"')
    assert run_verify("drive", "thing", "good", env=env).returncode == 0
    good = _only_summary(tmp_path)
    assert "## Logs" not in good, good
    assert run_verify("drive", "thing", "bad", env=env).returncode == 1
    bad = next(
        p.read_text(encoding="utf-8")
        for p in _summaries(tmp_path)
        if "- **Scenario:** bad" in p.read_text(encoding="utf-8")
    )
    run = re.search(r"^- \*\*Run:\*\* (\S+)$", bad, re.M)
    assert run and "## Logs\n\nFrom `cat [local path]" in bad, bad
    assert f"boom in {run.group(1)}" in bad.split("## Logs", 1)[1], bad


def test_a_failing_logs_command_is_reported_and_the_run_stays_failed(
    tmp_path: Path,
) -> None:
    env = _harness(tmp_path, "", "### bad\nRun: `exit 1`\n")
    _settings(tmp_path, logs="echo no instance; exit 4")
    assert run_verify("drive", "thing", env=env).returncode == 1
    kept = _only_summary(tmp_path)
    assert "- **Outcome:** failed\n" in kept
    assert "exited 4; what it printed:\n\nno instance" in kept, kept


# --- the shipped example ---------------------------------------------------------------

# What the tool sets for the commands it starts (VERIFY_COMMAND is its own plumbing).
TOOL_SETS = {"VERIFY_RUN_ID", "VERIFY_DRY_RUN"}


def _example_texts(harness: Path) -> dict[str, str]:
    files = [harness / "harness.md", *sorted((harness / "recipes").glob("*.md"))]
    return {p.name: p.read_text(encoding="utf-8") for p in files}


def _example_problems(harness: Path) -> list[str]:
    problems = []
    for name, text in _example_texts(harness).items():
        defined = set(re.findall(r"\b([A-Z_][A-Z0-9_]*)=", text))
        for var in set(re.findall(r"\$\{?([A-Z_][A-Z0-9_]*)", text)):
            if var not in TOOL_SETS | defined:
                problems.append(f"{name} uses ${var}, which nothing sets")
        for port in re.findall(
            r"(?:\bport\s+|--port[ =]|\bPORT=|-p\s+|(?:127\.0\.0\.1|localhost|0\.0\.0\.0|\])"
            r":)(\d{2,5})\b",
            text,
            re.I,
        ):
            problems.append(f"{name} names the fixed port {port}")
    return problems


def test_the_shipped_example_uses_only_what_the_tool_provides_and_no_fixed_port() -> (
    None
):
    # The class behind `$RUN_ID`, which the example used and the tool never set, and the
    # fixed port every run shared.
    assert not _example_problems(SHIPPED_HARNESS), _example_problems(SHIPPED_HARNESS)


def test_the_example_check_catches_an_unset_variable_and_a_fixed_port(
    tmp_path: Path,
) -> None:
    (tmp_path / "recipes").mkdir()
    (tmp_path / "harness.md").write_text(
        "- Runs start from `serve --data-dir /tmp/x-$RUN_ID` at "
        "`http://127.0.0.1:4173`.\n",
        encoding="utf-8",
    )
    found = _example_problems(tmp_path)
    assert any("$RUN_ID" in p for p in found) and any("4173" in p for p in found)
    for way in (
        "serves the UI on port 4173",
        "`http://0.0.0.0:4173`",
        "`docker run -p 4173:4173 app`",
        "`PORT=4173 npm start`",
        "`http://[::1]:4173`",
        "`serve --port 4173`",
    ):
        (tmp_path / "harness.md").write_text(f"- {way}\n", encoding="utf-8")
        assert any("4173" in p for p in _example_problems(tmp_path)), way


# --- end to end: a real instance -------------------------------------------------------

SERVER = """\
import http.server, os, sys
home = sys.argv[1]
class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200 if self.path == "/ok" else 500)
        self.end_headers()
        self.wfile.write(os.path.basename(home).encode())
    def log_message(self, fmt, *args):
        with open(os.path.join(home, "log"), "a") as log:
            log.write("request %s\\n" % self.path)
server = http.server.HTTPServer(("127.0.0.1", 0), Handler)
with open(os.path.join(home, "pid"), "w") as f:
    f.write(str(os.getpid()))
with open(os.path.join(home, "port.tmp"), "w") as f:
    f.write(str(server.server_address[1]))
os.rename(os.path.join(home, "port.tmp"), os.path.join(home, "port"))
server.serve_forever()
"""

CONTROL_SCRIPT = """\
#!/bin/sh
# One instance per run: its data directory and port come from the run's identity.
home="runs/$VERIFY_RUN_ID"
case "$1" in
  start)
    mkdir -p "$home" && rm -f "$home/port"
    python3 server.py "$home" </dev/null >/dev/null 2>&1 &
    i=0; while [ ! -f "$home/port" ] && [ $i -lt 100 ]; do sleep 0.05; i=$((i+1)); done
    [ -f "$home/port" ] && echo "started $VERIFY_RUN_ID on port $(cat "$home/port")" ;;
  probe)
    python3 -c "import sys, urllib.request
port = open('$home/port').read()
try:
    body = urllib.request.urlopen('http://127.0.0.1:%s%s' % (port, sys.argv[1])).read()
    print(body.decode())
except Exception as error:
    print(error); sys.exit(1)" "$2" ;;
  logs) cat "$home/log" ;;
  stop) [ -f "$home/pid" ] && kill "$(cat "$home/pid")" && rm -f "$home/pid" ;;
esac
"""


def _instance_project(tmp_path: Path) -> dict[str, str]:
    (tmp_path / "server.py").write_text(SERVER, encoding="utf-8")
    control = tmp_path / "control"
    control.write_text(CONTROL_SCRIPT, encoding="utf-8")
    control.chmod(0o755)
    probe = "./control start >/dev/null && ./control probe {path}; s=$?; ./control stop; exit $s"
    env = _harness(
        tmp_path,
        "",
        f"### serves\nRun: `{probe.format(path='/ok')}`\n\n"
        f"### fails\nRun: `{probe.format(path='/missing')}`\n",
    )
    _settings(
        tmp_path,
        start="./control start",
        logs="./control logs",
        stop="./control stop",
    )
    return env


def _alive(pid: int) -> bool:
    try:
        os.kill(pid, 0)
    except ProcessLookupError:
        return False
    return True


def _left_running(tmp_path: Path) -> list[int]:
    pids = [int(p.read_text()) for p in (tmp_path / "runs").glob("*/pid")]
    return [pid for pid in pids if _alive(pid)]


# Holds the decision in docs/adr/20261015-the-verification-harness-controls-what-it-checks.md.
def test_a_real_instance_is_started_driven_diagnosed_and_stopped(
    tmp_path: Path,
) -> None:
    env = _instance_project(tmp_path)
    drives = [
        subprocess.Popen(
            [str(VERIFY), "drive", "thing"],
            env=env,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
        )
        for _ in range(2)
    ]
    outputs = [d.communicate(timeout=60)[0] for d in drives]
    assert [d.returncode for d in drives] == [1, 1], outputs  # `fails` fails in each
    ids = {m for out in outputs for m in re.findall(r"as run (\S+):", out)}
    assert len(ids) == 2, outputs
    # Each run reached only its own instance: the server answers with its run's directory.
    for out in outputs:
        (mine,) = set(re.findall(r"as run (\S+):", out))
        assert re.search(rf"^{re.escape(mine)}$", out, re.M), out
    summaries = {p: p.read_text(encoding="utf-8") for p in _summaries(tmp_path)}
    failed = [t for t in summaries.values() if "- **Scenario:** fails" in t]
    assert failed, summaries
    for text in failed:
        assert "request /missing" in text.split("## Logs", 1)[1], text
    assert any(
        "- **Scenario:** serves" in t and "- **Outcome:** passed" in t
        for t in summaries.values()
    )
    assert not _left_running(tmp_path)


def test_an_instance_started_by_one_invocation_is_stopped_by_another(
    tmp_path: Path,
) -> None:
    env = _instance_project(tmp_path)
    one = run_verify("start", "--run", "e2e-one", env=env)
    two = run_verify("start", "--run", "e2e-two", env=env)
    assert one.returncode == 0 and "started e2e-one on port" in one.stdout, one
    assert two.returncode == 0, two
    try:
        assert run_verify("stop", "--run", "e2e-one", env=env).returncode == 0
        pid_two = int((tmp_path / "runs" / "e2e-two" / "pid").read_text())
        assert not (tmp_path / "runs" / "e2e-one" / "pid").exists()
        assert _alive(pid_two), "stopping one instance stopped another run's"
    finally:
        run_verify("stop", "--run", "e2e-two", env=env)
    deadline = time.monotonic() + 5
    while _left_running(tmp_path) and time.monotonic() < deadline:
        time.sleep(0.1)
    assert not _left_running(tmp_path)


# --- affected --------------------------------------------------------------------------


def _affected_project(tmp_path: Path) -> dict[str, str]:
    env = _harness(tmp_path, "")
    recipes = tmp_path / "verification" / "recipes"
    for name, covers in (
        ("api", "src/api"),
        ("docs", "docs, README.md"),
        ("idle", "lib"),
    ):
        (recipes / f"{name}.md").write_text(
            f"---\nkind: feature\ncovers: {covers}\n---\n# {name}\n\n## Scenarios\n\n"
            "### once\nRun: `true`\n",
            encoding="utf-8",
        )
    for path in (
        "src/api/a.py",
        "src/api/gone.py",
        "src/api/old.py",
        "docs/guide.md",
        "lib/l.py",
        "other.txt",
    ):
        (tmp_path / path).parent.mkdir(parents=True, exist_ok=True)
        (tmp_path / path).write_text(f"{path}\n", encoding="utf-8")
    _git(tmp_path, "init", "-q", "-b", "main")
    _git(tmp_path, "add", "-A")
    _git(tmp_path, "commit", "-q", "-m", "base")
    return env


@pytest.mark.parametrize(
    ("path", "browser"),
    [
        ("docs/guide.md", False),
        ("tests/test_check_script.py", False),
        ("verification/paired-runs/example.md", False),
        ("claude-plugins/manifest-dev/skills/design/SKILL.md", True),
        (
            "claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs",
            True,
        ),
        (
            "claude-plugins/manifest-dev-tools/skills/walk-pr/assets/canvas-reference.html",
            True,
        ),
        ("verification/scaffolds/audit-ux-experience/scaffold.sh", True),
        ("tests/fixtures/cause-fixtures/measure.cjs", True),
        ("tests/render.py", True),
    ],
)
def test_repository_selects_browser_fixtures_only_when_affected(
    tmp_path: Path, path: str, browser: bool
) -> None:
    _git(tmp_path, "init", "-q", "-b", "main")
    _git(tmp_path, "commit", "-q", "--allow-empty", "-m", "base")
    changed = tmp_path / path
    changed.parent.mkdir(parents=True)
    changed.touch()
    env = {
        **outer_env(),
        "VERIFY_ROOT": str(tmp_path),
        "VERIFY_DATA": str(RECIPES.parent),
    }
    result = run_verify("affected", "HEAD", env=env)
    assert result.returncode == 0, result.stderr
    assert "property-suite  suite" in result.stdout
    assert ("browser-fixtures  suite" in result.stdout) == browser, result.stdout
    if path.startswith("verification/paired-runs/"):
        assert "model-drives  suite" in result.stdout


def test_affected_lists_the_touched_recipes_and_what_nothing_covers(
    tmp_path: Path,
) -> None:
    env = _affected_project(tmp_path)
    _git(tmp_path, "tag", "base")
    (tmp_path / "other.txt").write_text("changed and committed\n", encoding="utf-8")
    _git(tmp_path, "commit", "-qam", "edit", when="2026-01-03T00:00:00Z")
    (tmp_path / "README.md").write_text("staged\n", encoding="utf-8")
    _git(tmp_path, "add", "README.md")
    (tmp_path / "src/api/gone.py").unlink()
    _git(tmp_path, "mv", "src/api/old.py", "moved.py")
    (tmp_path / "new.txt").write_text("untracked\n", encoding="utf-8")
    _evidence(tmp_path, "20260101T000000Z", "- **Outcome:** verified\n")
    result = run_verify("affected", "base", env=env)
    assert result.returncode == 0, result.stderr
    touched = result.stdout.split("Recipes these changes touch:")[1].split("Changed")[0]
    assert re.findall(r"^  (\S+)", touched, re.M) == ["api", "docs"], result.stdout
    uncovered = result.stdout.split("Changed paths no recipe covers:")[1]
    assert re.findall(r"^  (\S+)", uncovered, re.M) == [
        "moved.py",
        "new.txt",
        "other.txt",
    ], result.stdout
    assert "verification/evidence" not in result.stdout


def test_a_changed_recipe_counts_as_touching_itself(tmp_path: Path) -> None:
    env = _affected_project(tmp_path)
    recipe = tmp_path / "verification" / "recipes" / "idle.md"
    recipe.write_text(recipe.read_text(encoding="utf-8") + "\n", encoding="utf-8")
    result = run_verify("affected", "HEAD", env=env)
    assert "  idle  feature" in result.stdout, result.stdout
    assert "no recipe covers" not in result.stdout


def test_a_path_a_scenario_command_names_touches_its_recipe(tmp_path: Path) -> None:
    # A scenario drives a fixture and a prompt that sit outside the recipe's covers: a change to
    # either must name the recipe, while the runner the command starts, shared by many recipes,
    # names none of them.
    env = _affected_project(tmp_path)
    for path in (
        "fixtures/case/data.txt",
        "prompts/case.md",
        "tools/drive.sh",
        "tools/run.mjs",
        "site/page.md",
    ):
        (tmp_path / path).parent.mkdir(parents=True, exist_ok=True)
        (tmp_path / path).write_text(f"{path}\n", encoding="utf-8")
    # `site` is a directory named only as a bare word; `tools/run.mjs` is started through an
    # interpreter after `&&`: neither is something the scenario drives.
    (tmp_path / "verification" / "recipes" / "idle.md").write_text(
        "---\nkind: feature\ncovers: lib\n---\n# idle\n\n## Scenarios\n\n"
        "### once\nRun: `MODE=x tools/drive.sh ./prompts/case.md --scaffold=fixtures/case/ --flag gone/path`\n\n"
        "### twice\nRun: `tools/drive.sh 'read the site alone' && node --quiet tools/run.mjs site`\n",
        encoding="utf-8",
    )
    _git(tmp_path, "add", "-A")
    _git(tmp_path, "commit", "-q", "-m", "fixture")
    for path in ("fixtures/case/data.txt", "prompts/case.md"):
        (tmp_path / path).write_text("edited\n", encoding="utf-8")
        result = run_verify("affected", "HEAD", env=env)
        assert "  idle  feature" in result.stdout, result.stdout
        assert "no recipe covers" not in result.stdout, result.stdout
        _git(tmp_path, "checkout", "-q", "--", path)
    for path in ("tools/drive.sh", "tools/run.mjs", "site/page.md"):
        (tmp_path / path).write_text("edited\n", encoding="utf-8")
        result = run_verify("affected", "HEAD", env=env)
        assert "  idle  feature" not in result.stdout, result.stdout
        assert f"  {path}" in result.stdout, result.stdout
        _git(tmp_path, "checkout", "-q", "--", path)
    # A whole-tree recipe checks no path in particular, so a path its scenario names stays
    # uncovered unless another recipe covers it.
    (tmp_path / "verification" / "recipes" / "idle.md").write_text(
        "---\nkind: suite\ncovers: .\n---\n# idle\n\n## Scenarios\n\n"
        "### once\nRun: `tools/drive.sh prompts/case.md`\n",
        encoding="utf-8",
    )
    _git(tmp_path, "commit", "-qam", "whole tree")
    (tmp_path / "prompts/case.md").write_text("edited\n", encoding="utf-8")
    result = run_verify("affected", "HEAD", env=env)
    assert "  idle  suite  (the whole tree)" in result.stdout, result.stdout
    assert (
        "  prompts/case.md" in result.stdout.split("no recipe covers:")[1]
    ), result.stdout


def test_affected_without_a_base_compares_with_where_the_branch_left_the_default(
    tmp_path: Path,
) -> None:
    # No origin/HEAD here, as in a fresh clone that never set it: the work this branch already
    # committed still counts, never only what is uncommitted.
    env = _affected_project(tmp_path)
    _git(tmp_path, "checkout", "-q", "-b", "feature/x")
    (tmp_path / "lib/l.py").write_text("committed on the branch\n", encoding="utf-8")
    _git(tmp_path, "commit", "-qam", "edit", when="2026-01-03T00:00:00Z")
    result = run_verify("affected", env=env)
    assert result.returncode == 0, result.stderr
    assert "since where this branch left main" in result.stdout, result.stdout
    assert "  idle  feature" in result.stdout


def test_affected_without_a_base_or_a_default_branch_asks_for_one(
    tmp_path: Path,
) -> None:
    env = _affected_project(tmp_path)
    _git(tmp_path, "branch", "-m", "main", "trunk")
    result = run_verify("affected", env=env)
    assert result.returncode == 2, result.stdout
    assert "verify affected BASE" in result.stderr, result.stderr


def test_affected_through_a_linked_project_root_sees_its_changes(
    tmp_path: Path,
) -> None:
    real = tmp_path / "real"
    real.mkdir()
    env = _affected_project(real)
    (real / "lib/l.py").write_text("edited\n", encoding="utf-8")
    link = tmp_path / "link"
    link.symlink_to(real)
    linked = {
        **env,
        "VERIFY_ROOT": str(link),
        "VERIFY_DATA": str(link / "verification"),
    }
    result = run_verify("affected", "HEAD", env=linked)
    assert "1 path(s) changed" in result.stdout, result.stdout


# Holds the decision in
# docs/adr/20261018-the-harness-commits-no-evidence-and-time-lines-live-in-recipes.md: a recipe
# covering the whole tree runs for every change, and a path only it covers is still uncovered.
def test_a_whole_tree_recipe_is_selected_yet_covers_no_path_in_particular(
    tmp_path: Path,
) -> None:
    env = _affected_project(tmp_path)
    (tmp_path / "verification" / "recipes" / "all.md").write_text(
        "---\nkind: suite\ncovers: .\n---\n# all\n\n## Scenarios\n\n"
        "### once\nRun: `true`\n",
        encoding="utf-8",
    )
    (tmp_path / "other.txt").write_text("edited\n", encoding="utf-8")
    (tmp_path / "src/api/a.py").write_text("edited\n", encoding="utf-8")
    result = run_verify("affected", "HEAD", env=env)
    assert result.returncode == 0, result.stderr
    touched = result.stdout.split("Recipes these changes touch:")[1].split("Changed")[0]
    assert re.findall(r"^  (\S+)", touched, re.M) == ["all", "api"], result.stdout
    assert "  all  suite  (the whole tree)" in touched, result.stdout
    uncovered = result.stdout.split("Changed paths no recipe covers:")[1]
    assert re.findall(r"^  (\S+)", uncovered, re.M) == ["other.txt"], result.stdout
    assert "all covers the whole tree" in uncovered, result.stdout


def test_affected_in_a_project_inside_a_larger_repository(tmp_path: Path) -> None:
    # Paths git reports from the repository's top are read relative to the project.
    project = tmp_path / "proj"
    env = _affected_project(project)
    shutil.rmtree(project / ".git")
    (tmp_path / "beside.txt").write_text("outside the project\n", encoding="utf-8")
    _git(tmp_path, "init", "-q", "-b", "main")
    _git(tmp_path, "add", "-A")
    _git(tmp_path, "commit", "-q", "-m", "base")
    (project / "src/api/a.py").write_text("changed\n", encoding="utf-8")
    (tmp_path / "beside.txt").write_text("changed outside\n", encoding="utf-8")
    result = run_verify("affected", "HEAD", env=env)
    assert result.returncode == 0, result.stderr
    assert re.search(r"^\s*api\b", result.stdout, re.M), result.stdout
    assert "beside.txt" not in result.stdout and "docs" not in result.stdout


def test_affected_refuses_a_base_that_is_not_a_commit(tmp_path: Path) -> None:
    env = _affected_project(tmp_path)
    result = run_verify("affected", "no-such-branch", env=env)
    assert result.returncode == 2 and "is not a commit here" in result.stderr


def test_this_repository_tracks_no_evidence() -> None:
    """docs/adr/20261018-the-harness-commits-no-evidence-and-time-lines-live-in-recipes.md:
    this repository's evidence directory, read from the tool's own `--help`, holds no tracked file.
    """
    help_text = run_verify("--help").stdout
    found = re.search(r"^evidence:\s+(\S+)", help_text, re.MULTILINE)
    assert found, "verify --help printed no `evidence:` line:\n" + help_text
    evidence_dir = found.group(1)
    tracked = subprocess.run(
        ["git", "ls-files", "--", evidence_dir],
        capture_output=True,
        text=True,
        cwd=REPO_ROOT,
        check=True,
    ).stdout.split()
    assert not tracked, (
        f"{evidence_dir} is git-ignored and commits nothing, yet git tracks: {tracked}. "
        f"Run `git rm --cached` on them; evidence stays on the machine that ran it."
    )
