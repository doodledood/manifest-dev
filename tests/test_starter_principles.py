"""The starter principles setup-project offers keep the shape setup reads.

Setup shows each starter line word for word and writes the accepted ones into a project's
principles skill, so a line without its reason or yield, a conditional line without its
condition, or a choice without its sides would be offered and written broken. The method in
`PRINCIPLES_SKILLS.md` names the sets in a table; a set on disk the table does not name is never
offered, and a row with no set points setup at nothing. A change to a set's text reaches installed
projects only through a new surfaces version, which `test_setup_project_versions.py` holds by
digesting these files with the rest of what setup emits.

Holds in part docs/adr/20261217-verification-runs-bridge-perception-gaps-and-clean-up-checks-on-contact-surfaces-v44.md
and docs/adr/20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53.md.
"""

from __future__ import annotations

import re
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
SETUP = (
    REPO_ROOT
    / "claude-plugins"
    / "manifest-dev"
    / "skills"
    / "setup-project"
    / "references"
)
SETS = SETUP / "starter-principles"
METHOD = SETUP / "PRINCIPLES_SKILLS.md"

TITLE = re.compile(r"^# Starter principles: (?P<area>.+)$")
SKILL = re.compile(r"^- Skill: `(?P<name>[a-z]+(?:-[a-z]+)*-principles)`$")
OFFERED = re.compile(r"^- Offered when: \S")
CONDITION = re.compile(r"^Only where (?P<cond>[^:]+): (?P<line>.+)$")
CHOICE = re.compile(
    r"^Choice — (?P<what>[^.]+)\. Default side, unless (?P<signal>.+); then the other side\.$"
)
SIDE = re.compile(r"^  - (?P<side>Default side|Other side): (?P<line>.+)$")
TABLE_ROW = re.compile(
    r"^\| (?P<area>[^|]+?) \| `starter-principles/(?P<file>[a-z-]+\.md)` \|$"
)


YIELD_HEAD = re.compile(
    r"(Yields (when|for|where|while|to|inside|once)|Holds without a yield)"
)
PARTIAL_YIELD = re.compile(
    r"\bonly\b[^.]*\byields\b|\bwhile\b[^.]*\b(?:still\s+)?holds?\b",
    re.IGNORECASE,
)
HANDLE = re.compile(r"^\*\*[A-Z][^*\n—]+\.\*\* ")


def principle_errors(text: str) -> list[str]:
    """What a written principle lacks: a bold handle, its reason after a dash, and its single clean yield."""
    errors = []
    handle = HANDLE.match(text)
    if not handle:
        errors.append("no plain bold handle '**<Name>.** '")
    body = text[handle.end() :] if handle else text
    if handle and body.startswith(("Only where", "Choice —", "Choice:")):
        errors.append("bold handle placed before prefix")
    if " — " not in body:
        errors.append("no reason after ' — '")
    match = YIELD_HEAD.search(body)
    if not match:
        errors.append("no 'Yields ...' or 'Holds without a yield'")
    elif PARTIAL_YIELD.search(body[match.end() :]):
        errors.append(
            "partial yield — split into separate principles instead of yielding only one clause"
        )
    return errors


def set_errors(path: Path) -> list[str]:
    lines = path.read_text(encoding="utf-8").splitlines()
    errors: list[str] = []
    if not lines or not TITLE.match(lines[0]):
        errors.append("first line is not '# Starter principles: <Area>'")
    if not any(SKILL.match(line) for line in lines):
        errors.append("no '- Skill: `<area>-principles`' line")
    if not any(OFFERED.match(line) for line in lines):
        errors.append("no '- Offered when:' line")
    if "## Lines" not in lines:
        errors.append("no '## Lines' section")
        return errors
    body = lines[lines.index("## Lines") + 1 :]
    entries = [line for line in body if line.strip()]
    if not any(line.startswith("- ") for line in entries):
        errors.append("no lines under '## Lines'")
    i = 0
    while i < len(entries):
        entry = entries[i]
        if not entry.startswith("- "):
            errors.append(f"stray text: {entry[:60]!r}")
            i += 1
            continue
        text = entry[2:]
        conditional = CONDITION.match(text)
        if text.startswith("Only where") and not conditional:
            errors.append(
                f"conditional line without 'Only where <condition>: ': {text[:60]!r}"
            )
        if conditional:
            text = conditional["line"]
        if text.startswith("Choice"):
            if not CHOICE.match(text):
                errors.append(f"choice without its default rule: {text[:60]!r}")
            sides = []
            while i + 1 < len(entries) and entries[i + 1].startswith("  - "):
                i += 1
                side = SIDE.match(entries[i])
                if not side:
                    errors.append(f"choice side not named: {entries[i][:60]!r}")
                    continue
                sides.append(side["side"])
                errors += [
                    f"{side['side']}: {e}" for e in principle_errors(side["line"])
                ]
            if sides != ["Default side", "Other side"]:
                errors.append(
                    f"choice sides are {sides}, not a default then an other side"
                )
        else:
            errors += [f"{text[:50]!r}: {e}" for e in principle_errors(text)]
        i += 1
    return errors


def method_table() -> dict[str, str]:
    rows = {}
    for line in METHOD.read_text(encoding="utf-8").splitlines():
        row = TABLE_ROW.match(line)
        if row:
            rows[row["file"]] = row["area"]
    return rows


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
# Holds in part docs/adr/20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41.md.
# Holds in part docs/adr/20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42.md.
# Holds in part docs/adr/20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43.md.
# Holds in part docs/adr/20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45.md.
# Holds in part docs/adr/20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46.md.
# Holds in part docs/adr/20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48.md.
# Holds in part docs/adr/20261224-match-decision-rule-to-payoff-shape-and-tighten-figure-out-assumptions-surfaces-v50.md.
def test_every_starter_set_keeps_the_shape_setup_reads() -> None:
    failures = {p.name: set_errors(p) for p in sorted(SETS.glob("*.md"))}
    failures = {name: errs for name, errs in failures.items() if errs}
    assert not failures, f"starter sets out of shape: {failures}"


# Holds in part docs/adr/20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42.md.
def test_the_method_names_exactly_the_sets_on_disk() -> None:
    on_disk = {p.name for p in SETS.glob("*.md")}
    named = method_table()
    assert (
        on_disk and set(named) == on_disk
    ), f"PRINCIPLES_SKILLS.md names {sorted(named)}; on disk: {sorted(on_disk)}"
    for name, area in named.items():
        title = TITLE.match((SETS / name).read_text(encoding="utf-8").splitlines()[0])
        assert (
            title and area.split(" (")[0] == title["area"]
        ), f"{name}: the table calls it {area!r}"


def test_each_set_names_a_skill_of_its_own() -> None:
    names = []
    for path in SETS.glob("*.md"):
        names += [
            m["name"] for m in map(SKILL.match, path.read_text().splitlines()) if m
        ]
    assert len(names) == len(
        set(names)
    ), f"two sets name the same skill: {sorted(names)}"


def test_set_errors_catches_each_broken_shape() -> None:
    good = (
        "# Starter principles: X\n\n- Skill: `x-principles`\n- Offered when: always.\n\n## Lines\n\n"
        "- **Short handle.** A rule — a reason. Yields when a case.\n"
    )
    assert not set_errors_text(good)
    assert not set_errors_text(
        good.replace("Yields when a case.", "Yields while a contract holds.")
    )
    assert not set_errors_text(
        good
        + "- Only where a thing holds: **Conditional handle.** A rule — a reason. Yields when a case.\n"
        + "- Choice — a call. Default side, unless s; then the other side.\n"
        + "  - Default side: **Side A.** a — b. Yields when c.\n"
        + "  - Other side: **Side B.** d — e. Yields when f.\n"
    )
    broken = {
        "no handle": (
            good.replace("**Short handle.** ", ""),
            "no plain bold handle",
        ),
        "handle before Only where": (
            good.replace(
                "- **Short handle.** A rule",
                "- **Short handle.** Only where a thing holds: A rule",
            ),
            "bold handle placed before prefix",
        ),
        "bolded rule and reason": (
            good.replace(
                "- **Short handle.** A rule — a reason. Yields when a case.",
                "- **A rule — a reason.** Yields when a case.",
            ),
            "no plain bold handle",
        ),
        "missing period inside bold": (
            good.replace("**Short handle.** ", "**Short handle** "),
            "no plain bold handle",
        ),
        "period outside bold": (
            good.replace("**Short handle.** ", "**Short handle**. "),
            "no plain bold handle",
        ),
        "missing space after bold": (
            good.replace("**Short handle.** ", "**Short handle.**"),
            "no plain bold handle",
        ),
        "conditional line missing handle": (
            good.replace(
                "- **Short handle.** A rule",
                "- Only where a thing holds: A rule",
            ),
            "no plain bold handle",
        ),
        "no reason": (good.replace(" — a reason", ""), "no reason after ' — '"),
        "no yield": (
            good.replace(" Yields when a case.", ""),
            "no 'Yields ...' or 'Holds without a yield'",
        ),
        "condition": (
            good.replace(
                "- **Short handle.** A rule",
                "- Only where a thing holds **Short handle.** A rule",
            ),
            "conditional line without 'Only where <condition>: '",
        ),
        "choice rule": (
            good
            + "- Choice — a call.\n"
            + "  - Default side: **Side A.** a — b. Yields when c.\n"
            + "  - Other side: **Side B.** d — e. Yields when f.\n",
            "choice without its default rule",
        ),
        "choice side": (
            good
            + "- Choice — a call. Default side, unless s; then the other side.\n"
            + "  - Default side: **Side A.** a — b. Yields when c.\n",
            "choice sides are",
        ),
        "choice side no handle": (
            good
            + "- Choice — a call. Default side, unless s; then the other side.\n"
            + "  - Default side: a — b. Yields when c.\n"
            + "  - Other side: **Side B.** d — e. Yields when f.\n",
            "Default side: no plain bold handle",
        ),
        "handle before Default side": (
            good
            + "- Choice — a call. Default side, unless s; then the other side.\n"
            + "  - **Side A.** Default side: a — b. Yields when c.\n"
            + "  - Other side: **Side B.** d — e. Yields when f.\n",
            "choice side not named",
        ),
        "partial yield (only)": (
            good.replace(
                "Yields when a case.",
                "Yields when a case — only the first part yields.",
            ),
            "partial yield",
        ),
        "partial yield (while holds)": (
            good.replace(
                "Yields when a case.",
                "Yields when a case, while safety still holds.",
            ),
            "partial yield",
        ),
    }
    for what, (text, expected) in broken.items():
        errs = set_errors_text(text)
        assert any(
            expected in e for e in errs
        ), f"a set with a broken {what} did not report {expected!r}: {errs}"


def set_errors_text(text: str) -> list[str]:
    import tempfile

    with tempfile.TemporaryDirectory() as d:
        p = Path(d) / "x.md"
        p.write_text(text, encoding="utf-8")
        return set_errors(p)
