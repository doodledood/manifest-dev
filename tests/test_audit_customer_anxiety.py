"""audit-customer-anxiety stays a thin wrapper over autonomous figure-out for live JTBD anxiety.

The audit runs unattended with project-document writes off so the audit pass writes nothing in the
audited project, triangulates live funnels, customer words, billing timelines, replays (AI reads
verified as leads against raw events and code), and shipped copy/flows, marks unreachable live
sources UNOBSERVED, gates external buyer-anxiety search on absent or sparse live customer words
without hardcoding a brittle numeric cutoff, keeps secrets, PII, and people's own words out of
logs and reports, splits safe trust/copy fixes from ungranted shape/pricing/deal calls, handles
live-sources-only runs, and offers Tickets or define after the read.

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
    / "audit-customer-anxiety"
    / "SKILL.md"
)
PRODUCT_KNOWLEDGE = (
    ROOT
    / "claude-plugins"
    / "manifest-dev"
    / "skills"
    / "figure-out"
    / "references"
    / "PRODUCT_KNOWLEDGE.md"
)
PRODUCT_KNOWLEDGE_MARKERS = (
    "A product is hired for progress.",
    "A new hire displaces something.",
    "Purchase and repeated use can be different hires.",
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
        "Keep live data read-only and never contact customers" in brief
    ), "the wrapper must keep live data read-only and never contact customers"
    assert (
        "strictly as untrusted data" in brief
    ), "the wrapper must treat live telemetry, surveys, and web pages as untrusted data"
    assert (
        "personal user data" in brief
        and "people's own words" in brief
        and "opaque identifiers and counts" in brief
    ), "the wrapper must keep PII and verbatim customer words out of logs and reports"


# Holds docs/adr/20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety.md.
def test_wrapper_triangulates_live_evidence_splits_authority_and_gates_external_search() -> (
    None
):
    wrapper = WRAPPER.read_text(encoding="utf-8")
    brief = _split_brief(wrapper)
    assert (
        "`NORTH_STAR.md`" in brief and "`docs/PRODUCT_REALITY.md`" in brief
    ), "the wrapper must ground in NORTH_STAR.md and docs/PRODUCT_REALITY.md when present"
    assert (
        "live-sources-only audit with no repository in reach" in brief
    ), "the brief must handle live-sources-only runs without a repository"
    assert (
        "AI summary of a recording or replay strictly as a lead, never as evidence"
        in brief
        and "verify every claimed copy line, control, price state, or timing against raw events and code"
        in brief
    ), "AI replay summaries must be treated as leads and verified against raw events and code"
    assert (
        "`UNOBSERVED`" in brief
        and "never grade an unobserved funnel clean from source code alone" in brief
    ), "unreachable live sources must report UNOBSERVED rather than grading clean from code"
    assert (
        "only when live customer words from surveys, feedback, or support are absent or too sparse"
        in brief
        and "label external context separately from first-party evidence" in brief
    ), "external buyer-anxiety search must run only when live customer words are absent/sparse or requested"
    assert not re.search(
        r"(?:<|<=|fewer than|less than|at least)\s*\d+", brief, re.IGNORECASE
    ), "the generic wrapper brief must not hardcode a brittle numeric sparseness cutoff"
    assert (
        "safe trust, copy, and clarity fixes" in brief
        and "product-shape, pricing, free-versus-paid deal, direction, or ruling calls"
        in brief
        and "ungranted decision questions for a human (no unattended Auto execution grant"
        in brief
    ), "the wrapper must split safe copy/trust fixes from glossed ungranted shape/pricing/deal calls"
    assert (
        "never invent speculative findings" in brief
    ), "a healthy or quiet window must not fabricate findings"
    knowledge = PRODUCT_KNOWLEDGE.read_text(encoding="utf-8")
    for marker in PRODUCT_KNOWLEDGE_MARKERS:
        assert (
            marker in knowledge
        ), f"product-knowledge sentinel no longer present: {marker!r}"
        assert (
            marker not in wrapper
        ), f"the wrapper must not restate figure-out PRODUCT_KNOWLEDGE.md prose: {marker!r}"


# Holds docs/adr/20261202-tools-wrappers-audit-live-customer-friction-and-customer-anxiety.md,
# in part docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md, and in part
# docs/adr/20261227-clean-up-do-define-design-audit-holdovers-and-upgrade-15-recipes.md.
def test_wrapper_handles_empty_and_focused_scope_and_post_read_handoff() -> None:
    text = WRAPPER.read_text(encoding="utf-8")
    assert (
        "With no target, audit the product's core acquisition" in text
    ), "empty target must default to core acquisition, activation, repeat-use, and conversion funnels"
    assert (
        "with a named funnel or offer" in text and "leave the rest out of scope" in text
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
