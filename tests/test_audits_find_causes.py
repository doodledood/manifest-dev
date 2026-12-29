"""Audits and the design review report the causes behind what they find, not only the symptoms.

An audit that lists symptoms with one fix each invites patching them one at a time, and the
findings come back on the next audit. Each audit skill says how it finds causes in its own domain;
this suite pins that line per skill, so a skill that loses it, or a new audit skill that names none,
fails here. review-design, which judges each artifact the UX audit walks, keeps the two clauses that
let a cause reach its report: a followed rule that harms people is reported on the rule, and
findings that share a cause in the arrangement are reported once under it.

Holds docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parent.parent
PLUGINS = ROOT / "claude-plugins"
REVIEW_DESIGN = PLUGINS / "manifest-dev" / "skills" / "review-design" / "SKILL.md"

# Each audit skill's line asking for the cause behind its symptoms, in that skill's own domain.
CAUSE_LINES = {
    "audit-customer-anxiety": "Diagnose forces of progress, not surface symptoms",
    "audit-customer-friction": "group symptoms by their root cause in code",
    "audit-state-machines": "the fix is to make the machine explicit",
    "audit-ux": "**Find the causes, as a designer would.**",
}


def _audit_skills() -> dict[str, Path]:
    return {
        path.parent.name: path for path in PLUGINS.glob("*/skills/audit-*/SKILL.md")
    }


def test_every_audit_skill_names_its_cause_line() -> None:
    found = _audit_skills()
    assert set(found) == set(CAUSE_LINES), (
        "each audit skill under claude-plugins/*/skills/audit-* needs an entry in CAUSE_LINES "
        "naming its line that asks for the cause behind its findings; "
        f"unlisted: {sorted(set(found) - set(CAUSE_LINES))}, "
        f"gone: {sorted(set(CAUSE_LINES) - set(found))}"
    )


@pytest.mark.parametrize("skill", sorted(CAUSE_LINES))
def test_audit_skill_keeps_its_cause_line(skill: str) -> None:
    text = _audit_skills()[skill].read_text(encoding="utf-8")
    assert (
        CAUSE_LINES[skill] in text
    ), f"{skill} lost its line asking for the cause behind its findings: {CAUSE_LINES[skill]!r}"


def test_review_design_reports_a_harmful_rule_on_the_rule() -> None:
    text = flat_file(REVIEW_DESIGN)
    assert (
        "following it is no defect of the artifact" in text
    ), "following a stated rule stays no defect of the artifact"
    assert (
        "Where the rendered evidence shows the rule itself harming the audience in their "
        "actual use" in text
        and "report a finding on the rule, named, for its owner to decide" in text
    ), "a rule shown harming people is reported on the rule, for its owner to decide"
    assert (
        "The report labels such a finding as one on the rule, naming the rule, so a reader "
        "can tell it from defects fixed by editing the artifact" in text
        and "*Grading* governs it like any other finding" in text
    ), "a finding on a rule is told apart from author-fixable defects, and Grading's caller policy decides whether it blocks"
    assert (
        "an artifact following it raises no finding" not in text
    ), "a followed rule must not silence a finding on the rule itself"


def test_review_design_groups_findings_by_shared_cause() -> None:
    text = flat_file(REVIEW_DESIGN)
    assert (
        "Where several findings share one cause — one design decision, or a rule that holds "
        "one in place —" in text
        and "report that cause once, with the findings it produces and the change to that "
        "decision that would remove them together" in text
    ), "findings sharing a cause are reported once under it, with the arrangement change"
    assert (
        "Findings that only look alike share no cause" in text
    ), "a shared look is not a shared cause"
