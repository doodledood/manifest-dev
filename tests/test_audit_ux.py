"""audit-ux stays a thin wrapper over autonomous figure-out, delegating evaluation to review-design.

The audit runs unattended with project-document writes off so it writes nothing in the audited
project, handles both whole-app and focused-target scopes, reuses review-design rather than
restating its rubric, and offers to create Tickets or start fixes through define.

Holds docs/adr/20261129-a-tools-wrapper-audits-an-apps-ui-and-ux.md.
"""

from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WRAPPER = (
    ROOT / "claude-plugins" / "manifest-dev-tools" / "skills" / "audit-ux" / "SKILL.md"
)
REVIEW_DESIGN_DIR = (
    ROOT / "claude-plugins" / "manifest-dev" / "skills" / "review-design"
)
REVIEW_DESIGN = REVIEW_DESIGN_DIR / "SKILL.md"
REVIEW_DESIGN_RUBRIC_MARKERS = (
    "blur or shrink each key render",
    "24×24 CSS px",
    "4.5:1 for normal text",
)


def _split_brief(text: str) -> str:
    marker = "\nBrief:\n"
    assert marker in text, "the wrapper must include a Brief: section"
    return text.split(marker, 1)[1]


# Holds docs/adr/20261129-a-tools-wrapper-audits-an-apps-ui-and-ux.md.
def test_wrapper_runs_autonomous_figure_out_with_docs_off_and_forwards_no_log() -> None:
    text = WRAPPER.read_text(encoding="utf-8")
    invoke = re.search(r"Invoke the `figure-out` skill\b[^.]*\.", text)
    assert invoke, "the wrapper must invoke figure-out"
    for flag in ("`--autonomous`", "`--no-docs`"):
        assert flag in invoke.group(
            0
        ), f"the wrapper's invoke sentence must pass {flag}"
    assert (
        "forward `--no-log` when given" in text
    ), "the wrapper must forward `--no-log` to figure-out"
    brief = _split_brief(text)
    assert (
        "Write no file in the audited project" in brief
    ), "the wrapper must forbid writing files in the audited project"
    assert (
        "no redesign prototypes or disposable drafts" in brief
    ), "the wrapper must forbid building redesign prototypes or disposable drafts"
    assert (
        "irreversible or shared-state mutations" in brief
        and "post-commit states as `BLOCKED`" in brief
    ), "the wrapper must stop before irreversible or shared-state mutations on live apps"


# Holds docs/adr/20261129-a-tools-wrapper-audits-an-apps-ui-and-ux.md.
def test_wrapper_delegates_to_review_design_without_restating_its_rubric() -> None:
    wrapper = WRAPPER.read_text(encoding="utf-8")
    brief = _split_brief(wrapper)
    assert REVIEW_DESIGN.is_file(), "review-design skill must exist"
    review_design_corpus = "\n".join(
        path.read_text(encoding="utf-8")
        for path in sorted(REVIEW_DESIGN_DIR.rglob("*.md"))
    )
    delegation = re.search(r"Delegate\b[^.]*`review-design` skill[^.]*\.", brief)
    assert delegation, "the brief must delegate evaluation to the review-design skill"
    for bound in (
        "untrusted-content",
        "no-secrets/personal-text",
        "out-of-repo scratch",
    ):
        assert bound in delegation.group(
            0
        ), f"the review-design delegation must propagate {bound} bounds"
    assert (
        "`BLOCKED`" in brief and "never graded from source" in brief
    ), "the wrapper must preserve review-design's rendered-evidence floor"
    for marker in REVIEW_DESIGN_RUBRIC_MARKERS:
        assert (
            marker in review_design_corpus
        ), f"rubric sentinel no longer present in review-design: {marker!r}"
        assert (
            marker not in wrapper
        ), f"the wrapper must not restate review-design rubric text: {marker!r}"


# Holds docs/adr/20261129-a-tools-wrapper-audits-an-apps-ui-and-ux.md.
def test_wrapper_covers_whole_app_and_focused_scope_and_offers_tickets_or_define() -> (
    None
):
    text = WRAPPER.read_text(encoding="utf-8")
    assert (
        "With no target, the scope is the whole app" in text
    ), "empty target must default to the whole app"
    assert (
        "with a target" in text and "leave the rest out of scope" in text
    ), "explicit target must stay focused and leave the rest out of scope"
    assert (
        "`ticket-up` skill" in text and "`define` skill" in text
    ), "the wrapper must offer both ticket-up and define after the read"
    assert (
        "URL-only audit with no repository, stop at the read" in text
    ), "URL-only audits without a repository must not offer impossible in-place fixes"
    assert (
        "Execute neither until the person chooses" in text
    ), "the wrapper must not execute ticket-up or define without consent"
