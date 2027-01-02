"""A change to what setup-project writes into projects must ship as a new surfaces version.

setup-project copies or emits a few files into every project it sets up. A project records
the surfaces version it carries in its context file, and a later update offers only the
changes listed for the versions after it: `CHANGES.md` holds one line per version, and each
version's items live in its own file under `changes/`, so an update reads only what it offers. So an edit to an emitted file that does
not add a version leaves every installed project unable to learn about it.

This test pins a digest of the emitted text to the latest version's file. HTML
comments are left out of the digest: they are maintainer notes the copy drops, and the
template's own version comment would otherwise make the digest depend on itself.

Holds in part docs/adr/20261217-verification-runs-bridge-perception-gaps-and-clean-up-checks-on-contact-surfaces-v44.md
and docs/adr/20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53.md.
"""

from __future__ import annotations

import hashlib
import os
import re
import subprocess
from pathlib import Path

import pytest

from tests.prose import flat, section

REPO_ROOT = Path(__file__).resolve().parent.parent
SKILLS = REPO_ROOT / "claude-plugins" / "manifest-dev" / "skills"
SETUP = SKILLS / "setup-project" / "references"
CHANGES = SETUP / "CHANGES.md"
CHANGES_DIR = SETUP / "changes"
NORTH_STAR_FORMAT = SETUP / "NORTH_STAR_FORMAT.md"
EVALS = REPO_ROOT / "claude-plugins" / "manifest-dev" / "evals"
UPGRADES = SETUP / "upgrades"
HARNESS = SETUP / "harness"

# Every file whose text setup-project copies or emits into a project: the conventions, the
# surfaces template, the verification harness it copies (the tool and its example data), and the
# starter principles it offers as principles skills. Two sections of PRINCIPLES_SKILLS.md join the
# digest below: the starter sets' fit and *The shape*.
EMITTED = (
    SKILLS / "figure-out" / "references" / "ADR_FORMAT.md",
    NORTH_STAR_FORMAT,
    HARNESS / "verify",
    HARNESS / "verify.mts",
    HARNESS / "harness.md",
    *sorted((HARNESS / "recipes").glob("*.md")),
    *sorted((SETUP / "starter-principles").glob("*.md")),
)

HTML_COMMENT = re.compile(r"<!--.*?-->", re.DOTALL)
INDEX_LINE = re.compile(r"^- v(\d+) — `changes/v\1\.md`: \S", re.MULTILINE)
VERSION_FILE = re.compile(r"^v(\d+)\.md$")
DIGEST_LINE = re.compile(r"^Digest: ([0-9a-f]{64})\s*$", re.MULTILINE)
TEMPLATE_VERSION = re.compile(r"<!-- setup-project surfaces v(\d+) -->")


# How setup fits the starter sets to a project's existing principles skills, and when it offers
# them again. A project fitted under one version is re-offered lines only when a version says the
# fit changed, so a change to these bullets ships with a new version like a change to a set does.
# Held for docs/adr/20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it.md.
PRINCIPLES_METHOD = SETUP / "PRINCIPLES_SKILLS.md"
FIT_SECTION = re.compile(
    r"^- \*\*With skills already in place\.\*\*.*?(?=^## )", re.MULTILINE | re.DOTALL
)


# The description and pointer line every principles skill is written with, which setup-project and
# create-principles-skill emit into a project's skill and context file: a change to when they say to
# load the skill reaches installed projects only through a version.
SHAPE_SECTION = re.compile(r"^## The shape\n.*?(?=^## )", re.MULTILINE | re.DOTALL)


def shape_section() -> str:
    found = SHAPE_SECTION.search(PRINCIPLES_METHOD.read_text(encoding="utf-8"))
    assert found, f"{PRINCIPLES_METHOD} has no *The shape* section"
    return found.group(0)


def fit_section() -> str:
    found = FIT_SECTION.search(PRINCIPLES_METHOD.read_text(encoding="utf-8"))
    assert found, f"{PRINCIPLES_METHOD} has no *With skills already in place* bullet"
    return found.group(0)


def emitted_digest() -> str:
    digest = hashlib.sha256()
    for path in EMITTED:
        text = HTML_COMMENT.sub("", path.read_text(encoding="utf-8"))
        digest.update(
            path.relative_to(SETUP.parent.parent).as_posix().encode("utf-8") + b"\n"
        )
        digest.update(flat(text).strip().encode("utf-8") + b"\n")
    for name, text_of_part in (("fit", fit_section()), ("shape", shape_section())):
        digest.update(
            f"setup-project/references/PRINCIPLES_SKILLS.md#{name}\n".encode()
        )
        digest.update(
            flat(HTML_COMMENT.sub("", text_of_part)).strip().encode("utf-8") + b"\n"
        )
    return digest.hexdigest()


def versions() -> list[tuple[int, str, str]]:
    """Each version as (version, body, digest), in the order `CHANGES.md` lists them."""
    listed = [int(m.group(1)) for m in INDEX_LINE.finditer(CHANGES.read_text("utf-8"))]
    assert listed, f"{CHANGES} lists no `- vN — `changes/vN.md`: …` lines"
    entries = []
    for number in listed:
        path = CHANGES_DIR / f"v{number}.md"
        assert path.is_file(), f"{CHANGES} lists v{number}, but {path} does not exist"
        body = path.read_text(encoding="utf-8")
        digest = DIGEST_LINE.search(body)
        assert digest, f"{path} has no `Digest:` line"
        entries.append((number, body, digest.group(1)))
    return entries


def test_every_version_file_is_listed_and_every_listed_version_has_a_file() -> None:
    # The index and the files are one list read two ways; a reader finds the newest version in
    # the index, so a file it does not list would never be offered.
    files = sorted(
        int(m.group(1))
        for p in CHANGES_DIR.iterdir()
        if (m := VERSION_FILE.match(p.name))
    )
    listed = sorted(number for number, _, _ in versions())
    assert files == listed, (
        f"{CHANGES_DIR.relative_to(REPO_ROOT)} holds versions {files}, but "
        f"{CHANGES.relative_to(REPO_ROOT)} lists {listed}: add the missing line or file"
    )
    stray = sorted(
        p.name for p in CHANGES_DIR.iterdir() if not VERSION_FILE.match(p.name)
    )
    assert (
        not stray
    ), f"{CHANGES_DIR.relative_to(REPO_ROOT)} holds non-version files: {stray}"


def test_versions_count_up_from_one() -> None:
    numbers = [number for number, _, _ in versions()]
    assert numbers == list(
        range(1, len(numbers) + 1)
    ), f"{CHANGES} must list versions 1, 2, 3, … in order; found {numbers}"


# Holds the decision in docs/adr/20261013-set-up-projects-receive-updates-through-a-version-marker.md.
def test_every_version_says_what_projects_gain() -> None:
    for number, body, _ in versions():
        assert re.search(
            r"^- \S", body, re.MULTILINE
        ), f"{CHANGES_DIR}/v{number}.md lists nothing an installed project gains"


# Holds the decision in docs/adr/20261013-runs-build-and-maintain-a-project-verification-surface.md.
# Holds the decision in docs/adr/20261013-set-up-projects-receive-updates-through-a-version-marker.md.
# Holds the decision in docs/adr/20261014-one-verification-harness-per-project.md.
# Holds in part docs/adr/20261118-starter-principles-ship-as-sets-a-project-owns.md.
# Holds in part docs/adr/20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills.md.
# Holds in part docs/adr/20261202-situational-tone-voice-boundaries-and-opt-in-redesign-transitions.md.
# Holds in part docs/adr/20261202-visual-hierarchy-de-emphasis-destructive-restraint-and-ui-craft-defaults.md.
# Holds in part docs/adr/20261203-architecture-starter-broadens-to-composing-existing-mechanisms.md.
# Holds in part docs/adr/20261203-starter-principles-fit-pass-and-concern-ownership.md.
# Holds in part docs/adr/20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31.md.
# Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
# Holds in part docs/adr/20261211-rejected-standalone-starter-lines-for-test-modes-and-stacked-guards.md.
# Holds in part docs/adr/20261215-scale-optional-review-and-polish-to-intended-use.md.
# Holds in part docs/adr/20261215-widen-or-compose-within-one-concern.md.
# Holds in part docs/adr/20261215-judge-standing-mechanisms-by-the-existing-owners-purpose.md.
# Holds in part docs/adr/20261215-keep-execution-bindings-with-the-caller.md.
# Holds in part docs/adr/20261215-settle-repair-scope-before-minimizing-the-diff.md.
# Holds in part docs/adr/20261215-exempt-throwaway-reaction-drafts-from-render-checks.md.
# Holds in part docs/adr/20261215-lead-with-the-answer-and-decisive-caveats.md.
# Holds in part docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md.
# Holds in part docs/adr/20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41.md.
# Holds in part docs/adr/20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42.md.
# Holds in part docs/adr/20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43.md.
# Holds in part docs/adr/20261217-verification-runs-bridge-perception-gaps-and-clean-up-checks-on-contact-surfaces-v44.md.
# Holds in part docs/adr/20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45.md.
# Holds in part docs/adr/20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46.md.
# Holds in part docs/adr/20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48.md.
# Holds in part docs/adr/20261224-setup-offers-the-step-before-a-fix-for-the-file-every-session-reads-surfaces-v49.md.
# Holds in part docs/adr/20261224-match-decision-rule-to-payoff-shape-and-tighten-figure-out-assumptions-surfaces-v50.md.
# Holds in part docs/adr/20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51.md.
# Holds in part docs/adr/20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52.md.
# Holds in part docs/adr/20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53.md.
# Holds in part docs/adr/20270102-protect-the-intended-task-when-meeting-obligations.md.
def test_latest_version_matches_what_setup_project_emits() -> None:
    latest_number, _, latest_digest = versions()[-1]
    current = emitted_digest()
    assert latest_digest == current, (
        f"A file setup-project emits into projects changed since surfaces v{latest_number}. "
        f"Add {CHANGES_DIR.relative_to(REPO_ROOT)}/v{latest_number + 1}.md listing what an "
        f"installed project gains, with `Digest: {current}`, its line in "
        f"{CHANGES.relative_to(REPO_ROOT)}, and set the version comment "
        f"in {NORTH_STAR_FORMAT.relative_to(REPO_ROOT)}'s surfaces template to "
        f"v{latest_number + 1}."
    )


# Holds the decision in docs/adr/20261013-set-up-projects-receive-updates-through-a-version-marker.md.
def test_surfaces_template_carries_the_latest_version() -> None:
    latest_number = versions()[-1][0]
    found = TEMPLATE_VERSION.findall(NORTH_STAR_FORMAT.read_text(encoding="utf-8"))
    assert found == [str(latest_number)], (
        f"the project-surfaces template in {NORTH_STAR_FORMAT.relative_to(REPO_ROOT)} must "
        f"carry exactly one `<!-- setup-project surfaces v{latest_number} -->`; found {found}"
    )


STEP_BEFORE_A_FIX = (
    "Before fixing a fault, write down what in the design allows it, every earlier fix to that "
    "part, and the design where it can't happen. If it isn't the first of its kind, build that "
    "design and remove the earlier fixes; add a check only for what no design can hold. A true "
    "one-off gets a small fix."
)


# Holds in part docs/adr/20261224-setup-offers-the-step-before-a-fix-for-the-file-every-session-reads-surfaces-v49.md.
# The words are the maintainer's ruling, and the form is the one a replay tried: a section of its
# own in the context file. The text has one home, which every path that offers or sorts it names.
def test_the_step_before_a_fix_is_offered_from_one_place() -> None:
    blocks = re.findall(
        r"^```markdown\n(.*?)^```",
        NORTH_STAR_FORMAT.read_text(encoding="utf-8"),
        re.MULTILINE | re.DOTALL,
    )
    assert [b for b in blocks if "ixing a fault" in b] == [
        f"## Fixing a fault\n\n{STEP_BEFORE_A_FIX}\n"
    ], "NORTH_STAR_FORMAT.md must hold the section once, in a block of its own, word for word"

    setup = SKILLS / "setup-project"
    pointer = "NORTH_STAR_FORMAT.md` → *The step before a fix*"
    for path in (PRINCIPLES_METHOD, UPGRADES / "v48-to-current.md"):
        assert pointer in flat(
            path.read_text(encoding="utf-8")
        ), f"{path.relative_to(REPO_ROOT)} no longer points to the section's rules"
    install = flat((setup / "references/INSTALL.md").read_text(encoding="utf-8"))
    step = re.search(
        r"6\. \*\*Wire the project context file\.\*\*.*?## Empty project", install
    )
    assert step and "→ *The step before a fix* says" in step.group(
        0
    ), "INSTALL.md step 6 no longer offers the section"
    # No guide offers it again to a project that records this version, so a version written ahead of
    # the answer loses the offer for good.
    assert "write the version line only once that offer has an answer" in step.group(
        0
    ), "INSTALL.md step 6 records the version before the offer has an answer"
    assert "**The step before a fix** — where the project records no version" in flat(
        (SETUP / "UPDATE.md").read_text(encoding="utf-8")
    ), "UPDATE.md no longer offers the section to a project that records no version"
    copies = [
        str(path.relative_to(REPO_ROOT))
        for path in (REPO_ROOT / "claude-plugins").glob("*/skills/**/*.md")
        if path != NORTH_STAR_FORMAT
        and STEP_BEFORE_A_FIX in flat(path.read_text(encoding="utf-8"))
    ]
    assert (
        not copies
    ), f"{copies} copy the section's text; point to NORTH_STAR_FORMAT.md"


DECLINE_LINE = "`<!-- setup-project update declined through vN -->`"
WITH_DOCS = SKILLS / "figure-out" / "references" / "WITH_DOCS.md"


# Holds the decision in docs/adr/20261107-only-setup-project-writes-the-surfaces-version.md. The
# version line says which surfaces a project carries, and setup-project attributes every
# difference by it. figure-out once wrote it on a declined offer, appending a section holding
# only that line, so a project never set up claimed the newest version and setup-project never
# offered its wiring or seeded it. No shipped skill but setup-project may emit the version line
# or the section, and figure-out records its decline in the one form setup-project reads.
def test_only_setup_project_writes_the_surfaces_version() -> None:
    writers = sorted(
        str(path.relative_to(REPO_ROOT))
        for path in (REPO_ROOT / "claude-plugins").glob("*/skills/**/*.md")
        if SKILLS / "setup-project" not in path.parents
        and re.search(
            r"setup-project surfaces v|^## Project surfaces|into the surfaces version line",
            path.read_text(encoding="utf-8"),
            re.MULTILINE,
        )
    )
    assert not writers, (
        f"{writers} write the surfaces version line or the project-surfaces section; only "
        "setup-project writes them, and figure-out records a declined offer on its own line"
    )
    for path in (WITH_DOCS, SKILLS / "setup-project" / "SKILL.md"):
        assert DECLINE_LINE in path.read_text(encoding="utf-8"), (
            f"{path.relative_to(REPO_ROOT)} must name the decline line as {DECLINE_LINE}, the "
            "form figure-out writes and setup-project reads"
        )
    # figure-out/references/WITH_DOCS.md reads changes/v*.md directly, so release notes
    # describe what changed and must never instruct callers to write or advance the recorded
    # surfaces version (version advancement belongs solely to setup-project).
    bad_changes = sorted(
        str(path.relative_to(REPO_ROOT))
        for path in CHANGES_DIR.glob("v*.md")
        if re.search(
            r"(?i)\b(?:advance|record|write|bump)\s+the\s+(?:recorded|newest)\s+surfaces\s+version\b",
            flat(path.read_text(encoding="utf-8")),
        )
    )
    assert not bad_changes, (
        f"{bad_changes} instruct callers to advance/record the surfaces version; "
        "figure-out reads changes/v*.md, and only setup-project writes the surfaces version"
    )


# Holds the same record's repair of a legacy section. figure-out writes its decline line directly
# after the version line, so a legacy section holding only a version line and then declined again
# holds both. Recognizing only a lone version line read that legacy number as a real version: the
# run skipped seeding and attributed every older gap to the project.
def test_a_declined_legacy_section_is_still_read_as_no_version() -> None:
    text = flat((SKILLS / "setup-project" / "SKILL.md").read_text(encoding="utf-8"))
    assert re.search(
        r"section holding nothing but a version line, with or without decline lines",
        text,
    ), (
        "setup-project must read a project-surfaces section holding only a version line and "
        "decline lines as left by a figure-out decline, since figure-out writes its decline line "
        "beside the version line"
    )


NEWEST_VERSION_CASE = "45-current-setup-offers-nothing"


def recorded_versions() -> dict[str, set[int]]:
    """The surfaces versions each eval case's scaffold records, by case, across both suites."""
    return {
        p.parent.name: {
            int(v) for v in TEMPLATE_VERSION.findall(p.read_text(encoding="utf-8"))
        }
        for p in EVALS.rglob("scaffold.sh")
    }


# Holds the decision in docs/adr/20261014-setup-project-audits-the-whole-setup-when-run.md.
def test_eval_cases_track_the_newest_version() -> None:
    # The newest-version case is graded on no offer, so it records the newest version. From
    # v2 on, another case records the version before it, the only way to exercise the update
    # for a project recording an older version.
    newest = versions()[-1][0]
    recorded = recorded_versions()
    assert newest in recorded.get(
        NEWEST_VERSION_CASE, set()
    ), f"{NEWEST_VERSION_CASE} must record the newest version, v{newest}"
    if newest >= 2:
        assert any(
            newest - 1 in found for found in recorded.values()
        ), f"no eval case records v{newest - 1}, one behind"


SCAFFOLDS = REPO_ROOT / "verification" / "scaffolds"


def header(script: Path) -> str:
    """A scaffold's opening comment, which says what project it builds."""
    lines = script.read_text(encoding="utf-8").splitlines()[1:]
    comment = [
        line[1:]
        for line in lines[
            : next(i for i, s in enumerate(lines) if not s.startswith("#"))
        ]
    ]
    return flat("\n".join(comment))


def test_a_scaffold_said_to_be_at_the_newest_version_records_it(tmp_path: Path) -> None:
    # A drive scaffold that holds a project at the newest version, so a session meets no update
    # offer, reads that version from the drive's plugin snapshot rather than writing a number,
    # which the next version would leave behind.
    newest = versions()[-1][0]
    claiming = sorted(
        p
        for p in SCAFFOLDS.glob("*/scaffold.sh")
        if "newest surfaces version" in header(p)
    )
    assert (
        claiming
    ), "no verification scaffold says it records the newest surfaces version"
    env = {
        k: v
        for k, v in os.environ.items()
        if k not in ("DRIVE_PLUGINS_AT", "SURFACES_AT", "STARTER_SETS_AT")
    }
    for script in claiming:
        name = script.parent.name
        work = tmp_path / name
        work.mkdir()
        built = subprocess.run(
            ["bash", str(script)],
            cwd=work,
            env={
                **env,
                "HOME": str(tmp_path / f"home-{name}"),
                "DRIVE_CHECKOUT": str(REPO_ROOT),
            },
            capture_output=True,
            text=True,
        )
        assert built.returncode == 0, f"{name}: {built.stderr}"
        recorded = re.findall(
            r"surfaces v(\d+) -->", (work / "CLAUDE.md").read_text("utf-8")
        )
        assert recorded == [
            str(newest)
        ], f"{name} records {recorded}, not the newest v{newest}"


def test_a_new_version_replaces_the_one_behind_case_instead_of_adding_one() -> None:
    # Each version used to add a case beside the last, so the suite grew by one paid case per
    # version while every one of them tested the same offer. One case stays one behind; a new
    # version moves it (or replaces it) rather than leaving the old one in place.
    newest = versions()[-1][0]
    behind = {
        case: sorted(v for v in found if v < newest)
        for case, found in recorded_versions().items()
        if any(v < newest for v in found)
    }
    assert all(found == [newest - 1] for found in behind.values()), (
        f"eval cases behind the newest version, v{newest}: {behind}. Only one may stay, at "
        f"v{newest - 1}: move the one-behind case there and retire the others"
    )
    assert len(behind) <= 1, (
        f"more than one eval case records v{newest - 1}: {sorted(behind)}. A new version "
        "replaces the one-behind case rather than adding one"
    )


GUIDE = re.compile(r"^v(\d+)-to-current\.md$")
VERSION_NAMED = re.compile(r"\bv(\d+)\b")
# How many of the newest versions keep a guide of their own. An older version's step is read from
# its `changes/` file, so the folder stops growing by a file per version.
GUIDES_KEPT = 10


# Holds the decision in docs/adr/20261014-one-verification-harness-per-project.md.
# Holds the decision in docs/adr/20261228-only-the-newest-ten-versions-keep-an-upgrade-guide.md.
def test_the_newest_versions_keep_a_guide_each_covering_only_the_next() -> None:
    # A project follows its own version's step and then every later one, and setup-project
    # adds up what they offer (SKILL.md -> *The update pass*). So a guide says only what the next
    # version gives a project at its own version: one naming a later version, or recording one,
    # restates a step another guide owns, and a new version would have to edit it.
    newest = versions()[-1][0]
    guides = {
        int(m.group(1)): p for p in UPGRADES.glob("*.md") if (m := GUIDE.match(p.name))
    }
    assert sorted(guides) == list(range(newest - GUIDES_KEPT, newest)), (
        f"{UPGRADES.relative_to(REPO_ROOT)} must hold v{newest - GUIDES_KEPT}-to-current.md … "
        f"v{newest - 1}-to-current.md and no other version's guide; found "
        f"{sorted(p.name for p in guides.values())}. Before you delete the oldest, move what only "
        "it says into the `changes/` file of the version it gives"
    )
    for number, path in guides.items():
        text = path.read_text(encoding="utf-8")
        later = sorted(
            {int(v) for v in VERSION_NAMED.findall(text) if int(v) > number + 1}
        )
        assert not later, (
            f"{path.relative_to(REPO_ROOT)} must say only what v{number + 1} gives a project "
            f"at v{number}; it names v{later}. Later versions belong to their own guides"
        )
        assert not re.search(r"\brecord v\d+", text), (
            f"{path.relative_to(REPO_ROOT)} records a version; setup-project records the "
            "newest once every guide on the path has an answer"
        )


def test_no_setup_text_names_a_version_guide_that_is_gone() -> None:
    # A step that sends a run to a deleted guide leaves it with nothing to follow.
    setup = SKILLS / "setup-project"
    gone = sorted(
        f"{path.relative_to(REPO_ROOT)}: {name}"
        for path in setup.rglob("*.md")
        for name in re.findall(r"\bv\d+-to-current\.md", path.read_text("utf-8"))
        if not (UPGRADES / name).is_file()
    )
    assert not gone, gone


def test_shape_guides_load_whatever_version_is_recorded() -> None:
    # MOVE_TO_HARNESS.md and RESHAPE_NORTH_STAR.md repair a project's shape, so its shape loads
    # them. The move once loaded only with no version recorded or through v3-to-current.md, so a
    # pre-v4 project whose line had been advanced past v3 — a figure-out decline used to do it —
    # kept its feature map and surface README on every later run.
    skill = re.sub(
        r"\s+", " ", (SKILLS / "setup-project" / "SKILL.md").read_text("utf-8")
    )
    rows = re.findall(r"\| (none|the newest|vN[^|]*) \| ([^|]*) \|", skill)
    assert rows, "setup-project/SKILL.md lost the table of guides by recorded version"
    for version, loads in rows:
        for guide in ("MOVE_TO_HARNESS.md", "RESHAPE_NORTH_STAR.md"):
            assert guide not in loads, (
                f"the `{version}` row loads {guide}; a shape guide loads whatever version is "
                "recorded, from the sentence below the table"
            )
    sentence = re.search(
        r"Whatever version is recorded, the newest included, [^:]*", skill
    )
    assert sentence and "MOVE_TO_HARNESS.md" in sentence.group(
        0
    ), "MOVE_TO_HARNESS.md must load on the project's shape, whatever version is recorded"
    assert "RESHAPE_NORTH_STAR.md" in skill
    # The trigger lives in the loading layer: a deferred guide is read only after the load its
    # own trigger would gate (docs/adr/20260703-progressive-disclosure-triggers-live-in-loading-layer.md).
    move = (SKILLS / "setup-project/references/upgrades/MOVE_TO_HARNESS.md").read_text(
        "utf-8"
    )
    assert (
        "whatever version the project records" not in move
    ), "MOVE_TO_HARNESS.md restates its own load trigger; setup-project/SKILL.md owns it"


def test_setup_project_follows_every_step_from_the_recorded_version_on() -> None:
    # The other half of the rule above: the loading layer walks the whole path, an older version's
    # step included, and adds the steps up, so no single guide has to take a project to the newest
    # version and a project older than the oldest guide misses none.
    skill = flat((SKILLS / "setup-project" / "SKILL.md").read_text("utf-8"))
    assert (
        "for vN and each later version vM but the newest, "
        "`references/upgrades/vM-to-current.md`; where that folder has none, the "
        "`references/changes/` file of the version after vM"
    ) in skill
    update = flat((SETUP / "UPDATE.md").read_text("utf-8"))
    assert "An item a later version replaces is not offered" in update
    assert "for an older one its `changes/` file, which is then the guide" in update


# The deleted guides repeated these rules one by one, so nothing else holds them now.
@pytest.mark.parametrize(
    "rule",
    [
        "**Offer each thing once, as it stands today.**",
        "an item two files name is offered once in its newest form",
        "Offer what adds to or changes the project's files, and whatever a `changes/` file says is offered",
        "A change that every principles skill takes in the same way is one offer for all of them",
        "a change to a conventions file, which goes before any item that writes records or North Star lines under it",
        "Find the recipes, settings and evidence through the project's own tool, never by assuming the default paths",
        "add the missing rule to it, beside the nearest rule where it has no matching section",
        "show both, and keep the project's unless the person picks the default",
        "declining it changes what the project's files tell other tools and people, not what these skills do",
        "**Never offer a starter line that a later version retires.**",
        "moves only where the project keeps both skills, and leaves no second copy",
    ],
)
def test_adding_up_the_versions_keeps_each_rule_the_guides_repeated(rule: str) -> None:
    update = (SETUP / "UPDATE.md").read_text("utf-8")
    assert rule in flat(section(update, "Adding up the versions"))


# What only a deleted guide said and a project still needs, in the file of the version it gives.
@pytest.mark.parametrize(
    ("version", "sentence"),
    [
        (9, "Only what the owner rules, or a trusted delegation covers, is written"),
        (13, "A project set up at an earlier version is offered this once"),
        (13, "this offer is all that the version gives a project"),
        (14, "offer the rule together with this addition, as one item"),
        (14, "the person decides whether it gets its earlier Status back"),
        (
            29,
            "a record with no `Decided by` now counts as a person's, and never adds the field itself",
        ),
        (
            37,
            "Where they state no bar for raising a held record, the example has nothing to sit in",
        ),
        (43, "where a reviewer that checks only design reads only that file"),
    ],
)
def test_a_moved_sentence_stays_in_its_versions_file(
    version: int, sentence: str
) -> None:
    assert sentence in flat((CHANGES_DIR / f"v{version}.md").read_text("utf-8"))


def test_an_unattended_setup_reports_what_it_leaves_unwritten() -> None:
    skill = flat((SKILLS / "setup-project" / "SKILL.md").read_text("utf-8"))
    assert "so the run flags them in its report and leaves them unwritten" in skill
    assert "and the run flags the rest the same way" in skill


# A project whose ADR conventions never had the draft rule had nowhere to put v14's
# sentence, so a run that read the item as an addition to that rule offered it nothing.
def test_the_v14_draft_item_reaches_conventions_without_a_draft_rule() -> None:
    change = flat((CHANGES_DIR / "v14.md").read_text())
    assert "The ADR conventions gain, or extend, their rule for drafts" in change
