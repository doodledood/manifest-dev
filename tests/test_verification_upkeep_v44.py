"""Verification observability and cleanup rules stay aligned across surfaces v44 and workflows.

Holds docs/adr/20261217-verification-runs-bridge-perception-gaps-and-clean-up-checks-on-contact-surfaces-v44.md.
"""

from __future__ import annotations

from pathlib import Path

from tests.prose import flat
from tests.test_verify import run_verify

REPO_ROOT = Path(__file__).resolve().parent.parent
SOURCE_SKILLS = REPO_ROOT / "claude-plugins" / "manifest-dev" / "skills"


def test_emitted_verification_bullets_and_working_practice_starter_hold_v44_bounds() -> (
    None
):
    ns_raw = (
        SOURCE_SKILLS / "setup-project/references/NORTH_STAR_FORMAT.md"
    ).read_text("utf-8")
    harness_bullet = flat(
        ns_raw.split("- **Verification** — `<command>`", 1)[1].split(
            "- **Verification** — how this project checks", 1
        )[0]
    )
    own_way_bullet = flat(
        ns_raw.split("- **Verification** — how this project checks", 1)[1].split(
            "```", 1
        )[0]
    )
    for bullet in (harness_bullet, own_way_bullet):
        assert "cannot directly observe what it changes" in bullet
        assert "model-readable views" in bullet
        assert "keeping generated captures uncommitted" in bullet
        assert "deletes throwaway scripts" in bullet
        assert "without weakening coverage or editing frozen scoring suites" in bullet
        assert "project of its own" in bullet
        assert "project rules" in bullet
    assert "naming what a view or summary still cannot prove" in own_way_bullet

    wp = flat(
        (
            SOURCE_SKILLS
            / "setup-project/references/starter-principles/working-practice.md"
        ).read_text("utf-8")
    )
    assert "**Leave verification able to observe what you changed.**" in wp
    assert "model-readable views" in wp
    assert "naming what any view or summary still cannot prove" in wp
    assert "keeping generated captures uncommitted" in wp
    assert "Yields for frozen scoring or grading surfaces a run must not edit" in wp
    assert "recipe" not in wp.lower()
    assert (
        "folding reusable check scripts into the project's verification tooling and deleting "
        "one-off throwaways after use" in wp
    )
    assert (
        "including redundant or obsolete checks and stray verification scripts you meet, "
        "without weakening coverage or editing frozen scoring suites" in wp
    )


def test_fit_to_trust_stays_observability_while_cleanup_lives_in_upkeep_and_do() -> (
    None
):
    vh = (SOURCE_SKILLS / "setup-project/references/VERIFICATION_HARNESS.md").read_text(
        "utf-8"
    )
    assert "## Keeping the harness clean" in vh
    fit_section = flat(vh.split("## Fit to trust", 1)[1].split("## What setup", 1)[0])
    assert "reusable, model-readable views and stats" in fit_section
    assert "keeping generated captures uncommitted" in fit_section
    assert "frozen scoring, grading, or measurement suite is not edited" in fit_section
    assert "redundant or obsolete" not in fit_section

    clean_section = flat(
        vh.split("## Keeping the harness clean", 1)[1].split("## Ask first", 1)[0]
    )
    assert "outside *Fit to trust*" in clean_section
    assert (
        "without weakening real coverage or editing frozen measurement suites"
        in clean_section
    )

    fo_coding = flat((SOURCE_SKILLS / "figure-out/tasks/CODING.md").read_text("utf-8"))
    def_coding = flat((SOURCE_SKILLS / "define/tasks/CODING.md").read_text("utf-8"))
    for text in (fo_coding, def_coding):
        assert "observed in model-readable form" in text
        assert "such as motion, 3D geometry, audio, timing, or internal state" in text
        assert "without editing frozen scoring or grading suites" in text
        assert "keeping generated captures uncommitted" in text
    assert (
        "fold reusable verification or diagnostic scripts into the project's verification tooling"
        in def_coding
    )

    define_skill = flat(
        (SOURCE_SKILLS / "define/references/MANIFEST.md").read_text("utf-8")
    )
    assert "cannot directly observe or diagnose what the work changes" in define_skill
    assert "general harness clutter stays outside Deliverable-1 gating" in define_skill
    assert (
        "never cut Deliverable 1 to edit a frozen scoring, grading, or measurement suite"
        in define_skill
    )

    do_skill = flat((SOURCE_SKILLS / "do/SKILL.md").read_text("utf-8"))
    assert "cannot directly observe or diagnose what it touches" in do_skill
    assert "redundant or obsolete harness checks or stray scripts" in do_skill

    do_ver = flat((SOURCE_SKILLS / "do/references/VERIFICATION.md").read_text("utf-8"))
    assert "VERIFICATION_HARNESS.md` → *Fit to trust*" in do_ver
    assert "VERIFICATION_HARNESS.md` → *Keeping the harness clean*" in do_ver
    assert "hill-climb's measure frozen during rounds" in do_ver
    assert "Cleanup and consolidation" in do_ver

    do_harvest = flat((SOURCE_SKILLS / "do/references/HARVEST.md").read_text("utf-8"))
    assert (
        "bridge a perception, diagnosis, or testing gap with an ad-hoc script"
        in do_harvest
    )
    assert (
        "extending the project's own checks and scripts in the same form" in do_harvest
    )
    assert "Every change also deletes one-off throwaway scripts" in do_harvest
    assert "Leave frozen scoring or grading suites untouched" in do_harvest
    assert "PRIVATE_SURFACES.md" in do_harvest


def test_verify_help_prints_standalone_plain_english_upkeep_paragraph() -> None:
    res = run_verify("--help")
    assert res.returncode == 0, res.stderr
    help_text = flat(res.stdout)
    assert "Keeping checks useful:" in help_text
    assert "reusable, model-readable views and stats" in help_text
    assert "git-ignored evidence or temp paths rather than committing them" in help_text
    assert (
        "without weakening real checks or editing frozen grading or eval suites"
        in help_text
    )
    assert "project of its own, or project rules keep unrelated edits out" in help_text
    upkeep = help_text.split("Keeping checks useful:", 1)[1].split("Ask first:", 1)[0]
    for jargon in ("gigantic", "debt", "projection", "drift"):
        assert (
            jargon not in upkeep.lower()
        ), f"manifest-dev jargon {jargon!r} leaked into --help"


def test_v44_upgrade_guide_segments_harness_own_way_and_user_scopes() -> None:
    guide = flat(
        (
            SOURCE_SKILLS / "setup-project/references/upgrades/v43-to-current.md"
        ).read_text("utf-8")
    )
    assert (
        "offer this update only to a project that keeps a verification harness" in guide
    )
    assert "preserve its configured paths and local edits" in guide
    assert "personal-working-practice-principles" in guide
    assert "writing zero repository files" in guide
    assert "Keep changes to one subject." in guide
    assert "PRINCIPLES_SKILLS.md` → *With skills already in place*" in guide
