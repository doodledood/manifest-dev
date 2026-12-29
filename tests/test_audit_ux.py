"""audit-ux stays a thin wrapper over autonomous figure-out, delegating evaluation to review-design.

The audit runs unattended with project-document writes off so it writes nothing in the audited
project, handles both whole-app and focused-target scopes, reuses review-design rather than
restating its rubric, names the design causes behind its findings with the change at the core
of each while keeping small fixes, builds no draft during the audit by default (honoring only an
explicit prototype request outside the audited project's files), and offers a prototype round
for each cause whose change reworks a layout, flow or look, Tickets that keep a person's decision on
a core change open, or fixes through define.

Holds docs/adr/20261129-a-tools-wrapper-audits-an-apps-ui-and-ux.md,
docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md,
and in part
docs/adr/20261225-audit-ux-honors-explicit-prototype-requests-while-staying-draft-free-by-default.md.
"""

from __future__ import annotations

import re
from pathlib import Path

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parent.parent
WRAPPER = (
    ROOT / "claude-plugins" / "manifest-dev-tools" / "skills" / "audit-ux" / "SKILL.md"
)
POST_READ = WRAPPER.parent / "references" / "POST_READ.md"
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


def _brief_bullet(brief: str, heading: str) -> str:
    """Return one top-level `> - **heading**` bullet (including nested sub-bullets), flattened."""
    pattern = re.compile(
        rf"^> - {re.escape(heading)}.*?(?=^> - \*\*|\n\n|\Z)",
        re.MULTILINE | re.DOTALL,
    )
    match = pattern.search(brief)
    assert match, f"the brief must include {heading}"
    lines = [
        re.sub(r"^>\s*(?:-\s+)?", "", line).strip()
        for line in match.group(0).splitlines()
    ]
    return " ".join(part for part in lines if part)


# Holds docs/adr/20261129-a-tools-wrapper-audits-an-apps-ui-and-ux.md and in part
# docs/adr/20261225-audit-ux-honors-explicit-prototype-requests-while-staying-draft-free-by-default.md.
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
        "By default, build no prototype or disposable draft during the audit" in brief
    ), "the audit must stay draft-free by default while it walks the app"
    assert (
        "Only when the audit request explicitly asks for a prototype (never by default, and "
        "never on an unattended run without that explicit request), build the requested "
        "disposable prototype outside the audited project's files under `figure-out`'s draft "
        "rules." in brief
    ), "the audit must honor an explicit prototype request outside project files while staying draft-free by default and unattended"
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
        flat_file(path) for path in sorted(REVIEW_DESIGN_DIR.rglob("*.md"))
    )
    delegation = re.search(r"Delegate\b[^.]*`review-design` skill[^.]*\.", brief)
    assert delegation, "the brief must delegate evaluation to the review-design skill"
    assert (
        "passing each walk with the kind of person, journey and arrival it was walked as"
        in delegation.group(0)
    ), "the review-design delegation must say who each walk was walked as"
    assert (
        "the lines of the intended experience it is judged against first, with their marks"
        in delegation.group(0)
        and "Each finding and each `BLOCKED` names its walk." in brief
    ), "the review-design delegation must judge each walk against its own lines and name it"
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
        "A flow that enters or leaves the scope is walked from where it enters to where it "
        "leaves, and what you see outside it is named as out of scope, ungraded" in text
    ), "a flow that crosses a focused target's edge must stop there, not grade the pages beyond it"
    assert (
        "`ticket-up` skill" in text and "`define` skill" in text
    ), "the wrapper must offer both ticket-up and define after the read"
    assert (
        "URL-only audit with no repository, stop at the prototype-round offer" in text
    ), "URL-only audits without a repository must not offer impossible in-place fixes"
    assert (
        "Start none of these until the person chooses" in text
    ), "the wrapper must not start a prototype round, ticket-up or define without consent"


# Holds docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md.
def test_brief_names_design_causes_with_the_change_at_their_core() -> None:
    brief = _split_brief(WRAPPER.read_text(encoding="utf-8"))
    cause_step = _brief_bullet(brief, "**Find the causes, as a designer would.**")
    for clause, why in (
        (
            "look for the design decisions behind them, the way you would look for the cause behind a class of bugs",
            "design findings are traced to their root, as a class of bugs is",
        ),
        (
            "A design decision, or a project rule or record that holds one in place, is a cause",
            "a followed rule or record can be the cause",
        ),
        (
            "when findings come from it and fixing them one at a time would not hold, because the decision would stay and keep producing findings like them",
            "a cause earns its place only where instance fixes would not hold",
        ),
        (
            "State each cause as the decision itself, not as the symptoms on the screens where its findings appear",
            "one decision showing on several screens is one cause",
        ),
        (
            "a condition a reader can check where the decision lives, why it produces its findings, which findings they are, and what it breaks in the intended experience",
            "a cause is checkable and says why and what",
        ),
        (
            "findings that came back after earlier fix rounds on the same surfaces".capitalize(),
            "findings that return after fixes count as evidence",
        ),
        (
            "A finding whose own small fix settles it gets no cause",
            "one-offs stay small fixes",
        ),
        (
            "findings that only look alike share no cause",
            "look-alike symptoms are not a cause",
        ),
    ):
        assert clause in cause_step, f"the cause step must keep: {why}"
    core_step = _brief_bullet(brief, "**Propose the change at each cause's core.**")
    for clause, why in (
        ("propose the change that removes it", "each cause gets its core change"),
        (
            "as small as moving one control or as large as a new layout or flow",
            "the change is sized by the case",
        ),
        (
            "why it is better for the people the screen serves",
            "the change is argued from the people served",
        ),
        (
            "its owner's retained decision, which this audit does not reopen",
            "the audit reopens no rule or record itself",
        ),
        (
            "keep your recommendation apart from that decision",
            "the owner decides a rule or record",
        ),
    ):
        assert clause in core_step, f"the core-change step must keep: {why}"


# Holds docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md.
def test_untrusted_bound_covers_the_earlier_rounds_the_cause_step_reads() -> None:
    brief = _split_brief(WRAPPER.read_text(encoding="utf-8"))
    assert (
        "and the earlier tickets, pull requests and comments you read as evidence of past "
        "fix rounds the same way" in brief
    ), "the cause step reads earlier fix rounds, so the untrusted-content bound must cover them"


def test_report_puts_causes_after_coverage_and_keeps_small_fixes() -> None:
    brief = _split_brief(WRAPPER.read_text(encoding="utf-8"))
    text = _brief_bullet(brief, "**Synthesize and rank.**")
    conclusion, coverage, causes, rest = (
        text.find("Under the read's conclusion and its before-and-after"),
        text.find("give a coverage table"),
        text.find("Report the causes next"),
        text.find("then the remaining findings"),
    )
    assert (
        -1 < conclusion < coverage < causes < rest
    ), "the report runs the read's conclusion, coverage, then causes, then the remaining findings"
    assert (
        "a concrete small fix" in text
    ), "findings no cause explains keep their small fix"
    assert (
        "A finding under a cause keeps its own small fix beside the core change" in text
    ), "a finding under a cause keeps its small fix"
    assert (
        "never pad findings or invent a cause" in text
    ), "an audit with no shared cause reports none"


# Holds docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md
# and in part docs/adr/20261227-clean-up-do-define-design-audit-holdovers-and-upgrade-15-recipes.md.
def test_offers_a_prototype_round_for_a_layout_flow_or_look_cause_and_hands_the_decision_to_ticket_up() -> (
    None
):
    wrapper = WRAPPER.read_text(encoding="utf-8")
    assert (
        "Do NOT read `references/POST_READ.md` before `figure-out` finishes and returns its Read"
        in wrapper
    ), "audit-ux must enforce an upfront pre-Read deferral barrier on references/POST_READ.md"
    brief = _split_brief(wrapper)
    marker = "\n\nWhen `figure-out` returns its read"
    assert marker in brief, "the wrapper must say what follows the read"
    trigger = brief.split(marker, 1)[1]
    assert "references/POST_READ.md" in trigger
    assert (
        "(never beforehand)" in trigger
    ), "audit-ux post-read trigger must reinforce never reading POST_READ.md beforehand"
    offers = " ".join(POST_READ.read_text(encoding="utf-8").split())
    for clause, why in (
        (
            "For each cause whose core change reworks a layout, a flow or the look as a whole, offer a prototype round",
            "a prototype round is offered for a layout, flow or look change",
        ),
        (
            "`figure-out` invoked on that change without `--autonomous`",
            "the prototype round names its route, with the person present",
        ),
        ("each small fix recorded as debt", "small fixes are still ticketed as debt"),
        (
            "each core change as a Ticket of its own",
            "a core change is never folded into the small-fix Ticket",
        ),
        (
            "this brief's untrusted-content, no-secrets and non-destructive live-app bounds",
            "the prototype round keeps the audit's safety bounds",
        ),
        (
            "starting with its prototype round where one is offered and its direction is not yet settled",
            "a core-change Ticket starts with its prototype round",
        ),
        (
            "any rule or record that change would reopen, and whether the person has already settled its direction",
            "ticket-up gets what only the audit knows about the decision",
        ),
        (
            "so a decision still open stays open on its own Ticket rather than being scoped out of the small-fix Tickets",
            "a person's decision on a core change stays open",
        ),
        ("This audit grants none of them Auto", "the audit grants no Auto"),
    ):
        assert clause in offers, f"the follow-up offer must keep: {why}"
