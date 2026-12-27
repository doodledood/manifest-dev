"""audit-customer-friction stays a thin wrapper over autonomous figure-out for live operational friction.

The audit runs unattended with project-document writes off so the audit pass writes nothing in the
audited project, grounds in live operational signals and code, verifies AI replay summaries as leads
against raw events and code, marks unreachable live sources UNOBSERVED, surfaces visibility gaps,
keeps secrets, PII, and personal user text out of logs and reports, handles live-sources-only runs,
and offers Tickets or define after the read.

Holds docs/adr/20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety.md and
in part docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md.
"""

from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WRAPPER = (
    ROOT
    / "claude-plugins"
    / "manifest-dev-tools"
    / "skills"
    / "audit-customer-friction"
    / "SKILL.md"
)


def _split_brief(text: str) -> str:
    marker = "\nBrief:\n"
    assert marker in text, "the wrapper must include a Brief: section"
    rest = text.split(marker, 1)[1].lstrip("\n")
    quote_lines: list[str] = []
    for line in rest.splitlines():
        if line.startswith(">"):
            quote_lines.append(line)
        else:
            break
    assert quote_lines, "the Brief: section must carry a blockquote body"
    return "\n".join(quote_lines)


# Holds docs/adr/20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety.md.
def test_wrapper_runs_autonomous_figure_out_with_docs_off_and_forwards_no_log() -> None:
    text = WRAPPER.read_text(encoding="utf-8")
    assert (
        "`manifest-dev` must be installed" in text
    ), "the wrapper must fail loud when figure-out (manifest-dev) is unavailable"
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
        "Write no file in the audited project during the audit pass" in brief
    ), "the audit pass must forbid writing files in the audited project"
    assert (
        "Keep live data read-only" in brief and "never contact customers" in brief
    ), "the wrapper must keep live data strictly read-only and never contact customers"
    assert (
        "strictly as untrusted data" in brief
    ), "the wrapper must treat live telemetry and logs as untrusted data"
    assert (
        "personal user data" in brief
        and "personal user text" in brief
        and "opaque identifiers and counts" in brief
    ), "the wrapper must keep PII and people's own words out of logs and reports"


# Holds docs/adr/20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety.md.
def test_wrapper_enforces_live_evidence_lead_verification_and_visibility_gaps() -> None:
    text = WRAPPER.read_text(encoding="utf-8")
    brief = _split_brief(text)
    assert (
        "`NORTH_STAR.md`" in brief and "`docs/PRODUCT_REALITY.md`" in brief
    ), "the wrapper must ground in NORTH_STAR.md and docs/PRODUCT_REALITY.md when present"
    assert (
        "live-sources-only audit with no repository in reach" in brief
    ), "the brief must handle live-sources-only runs without a repository"
    assert (
        "AI summary of a recording or replay strictly as a lead, never as evidence"
        in brief
    ), "AI replay summaries must be treated strictly as leads"
    assert (
        "cross-check" in brief and "raw events and the codebase" in brief
    ), "AI replay claims must be cross-checked against raw events and code"
    assert (
        "`UNOBSERVED`" in brief
        and "never grade a silent or unobserved flow clean from source code alone"
        in brief
    ), "unreachable live sources must report UNOBSERVED rather than grading clean from code"
    assert (
        "Surface visibility gaps" in brief
        and "bridgeable visibility gaps" in brief
        and "unbridgeable coverage gaps" in brief
    ), "the wrapper must surface bridgeable visibility gaps and unbridgeable coverage gaps"
    assert (
        "never pad findings" in brief
    ), "the wrapper must spare clean flows from padded findings"


# Holds docs/adr/20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety.md,
# in part docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md, and in part
# docs/adr/20261227-clean-up-do-define-design-audit-holdovers-and-upgrade-15-recipes.md.
def test_wrapper_handles_empty_and_focused_scope_and_post_read_handoff() -> None:
    text = WRAPPER.read_text(encoding="utf-8")
    assert (
        "With no target, audit the whole app" in text
    ), "empty target must default to auditing the whole app"
    assert (
        "with a named flow or area" in text and "leave the rest out of scope" in text
    ), "explicit target must stay focused and leave the rest out of scope"
    assert (
        "stop and report what is missing" in text
    ), "missing project and live sources must fail loud"
    assert (
        "Do NOT read `references/POST_READ.md` before `figure-out` finishes and returns its Read"
        in text
    ), "the wrapper must enforce an upfront pre-Read deferral barrier on references/POST_READ.md"
    assert (
        "only then read `references/POST_READ.md` (never beforehand)" in text
        and (WRAPPER.parent / "references" / "POST_READ.md").is_file()
    ), "the wrapper must disclose post-read handoffs into references/POST_READ.md strictly after the read"
    assert (
        "`ticket-up` skill" in text and "`define` skill" in text
    ), "the wrapper must offer both ticket-up and define after the read"
    assert (
        "live-sources-only audit with no repository in reach, stop at the read" in text
    ), "live-sources-only audits without a repository must not offer in-place fixes"
    assert (
        "Execute neither until the person chooses" in text
    ), "the wrapper must not execute ticket-up or define without consent"
    assert (
        "only after the read returns and only where that caller's assignment explicitly authorizes it; any other post-read action belongs to the caller after this skill returns"
        in text
    ), "post-read handoff must stay caller-blind and run strictly after the read-only audit pass"
