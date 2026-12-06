"""define's pull-request task file carries the gate that a pull request shows the change working.

Holds the decision in docs/adr/20261018-every-pull-request-shows-the-change-working.md: the
proof gate's templated Acceptance Criterion keeps the one-minute top of the description, one
example before and after (docs/adr/20261107-a-pull-request-shows-one-example-before-and-after.md), the rule
that proof never comes from production, media attached with `--attach`, media that still reaches
the pull request through a kept `pr-media/<number>` branch where the upload is unavailable, and
text alone only when neither works — and a rule that drops the `check-pr` lifecycle gate does not
drop it.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat as _flat

SKILLS = Path(__file__).resolve().parent.parent / "claude-plugins/manifest-dev/skills"
TASK_FILE = SKILLS / "define/tasks/PR_LIFECYCLE.md"
HARVEST_FILE = SKILLS / "do/references/HARVEST.md"
RUN_TICKET_FILE = SKILLS / "run-ticket/SKILL.md"
HELP_FILE = SKILLS / "manifest-dev-help/SKILL.md"
TITLE = "#### AC-N.M — The pull request shows the change working"
RECORD = "docs/adr/20261018-every-pull-request-shows-the-change-working.md"
ORDER_RECORD = "docs/adr/20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom.md"


def proof_gate() -> str:
    """The templated proof AC: from its title to the fence that closes the template."""
    text = TASK_FILE.read_text(encoding="utf-8")
    assert (
        TITLE in text
    ), f"{TASK_FILE.name} has no templated proof AC titled {TITLE!r}; see {RECORD}"
    return _flat(text.split(TITLE, 1)[1].split("````", 1)[0])


# Each clause the record decides, as the gate text carries it.
CLAUSES = {
    "one-minute top": (
        "Its top reads in about a minute: what changed and why, how the change was shown "
        "working, and the decisions made with any reopened decision record first, any record a "
        "person holds that the run raised to them next, then any rejection record the run could "
        "not write, and the user's calls after."
    ),
    "debt, friction, and blockers near the bottom": (
        "Near the bottom of the description — after what changed, the before-and-after, the "
        'proof, and the decisions — sit "Debt left", any run friction or blockers encountered, '
        "pre-existing issues fixed on the way, and any test removed as useless or tautological "
        "(with why)."
    ),
    "long lists fold": "Long lists fold",
    "one example before and after": (
        "one short before-and-after gives a reader a quick feel for what the change means to the "
        "person who uses it, so they can tell whether the after is what they want: one line naming "
        "a task, then a sentence or two for each side saying, from that person's side, what they do "
        "and what they get or notice"
    ),
    "never production": "never on production",
    "proof from the touched checks": "runs of the checks the change touches",
    "screenshots and motion": "screenshots, and motion as a short GIF or video",
    "attached with --attach": (
        "attached to the pull request with `--attach` on `gh pr create`, `gh pr edit` or "
        "`gh pr comment` (`gh` 2.99 or later)"
    ),
    "media reaches the pull request without the upload": (
        "Where that upload is unavailable — `gh` older than 2.99, GitHub Enterprise Server, a "
        "token the upload refuses, or a network that blocks it — the media still reaches the "
        "pull request. It is committed to a branch named `pr-media/<pull request number>` that "
        "shares no history with the code and is never merged, and each file is linked by that "
        "commit"
    ),
    "media branch kept": "The branch stays after the pull request closes",
    "text alone only as a last resort": (
        "Only when neither way works is the proof command output alone, and the description "
        "names what was tried."
    ),
    "judged on the live pull request": "read fresh from GitHub on every evaluation",
    "declared kind": "Judgment gate.",
}


@pytest.mark.parametrize("clause", CLAUSES)
def test_proof_gate_keeps_each_recorded_clause(clause: str) -> None:
    assert (
        CLAUSES[clause] in proof_gate()
    ), f"{TASK_FILE.name}'s proof gate lost its {clause} clause; see {RECORD}"


def test_dropping_the_lifecycle_gate_leaves_the_proof_gate() -> None:
    text = TASK_FILE.read_text(encoding="utf-8")
    quality_gates = _flat(text.split("## Quality Gates", 1)[1].split("###", 1)[0])
    assert (
        "A rule or Taste entry about the lifecycle gate — CI, review feedback, mergeability — "
        "does not bear on the proof gate" in quality_gates
    ), f"{TASK_FILE.name} no longer keeps the proof gate apart from the lifecycle gate; see {RECORD}"


def test_pr_descriptions_place_debt_friction_and_blockers_near_the_bottom() -> None:
    """Debt left, run friction, and blockers belong near the bottom of PR bodies across every
    skill that shapes pull request descriptions, never in the one-minute top.

    Holds docs/adr/20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom.md.
    """
    gate = proof_gate()
    top = gate.split("Long lists fold", 1)[0]
    assert (
        "debt left" not in top.lower()
    ), f"{TASK_FILE.name} still puts debt left inside the one-minute top; see {ORDER_RECORD}"

    defaults_text = TASK_FILE.read_text(encoding="utf-8").split("## Defaults", 1)[1]
    debt_default_marker = "**Debt left, friction, and blockers near the bottom**"
    assert (
        debt_default_marker in defaults_text
    ), f"{TASK_FILE.name} Defaults lost its bottom-placement bullet; see {ORDER_RECORD}"
    debt_default = _flat(
        defaults_text.split(debt_default_marker, 1)[1].split("\n- **", 1)[0]
    )
    assert (
        "Near the bottom of the pull request description — after what changed, the "
        'before-and-after, the proof, and the decisions — sits a "Debt left" section'
        in debt_default
    ), f"{TASK_FILE.name} Defaults no longer bind Debt left to bottom placement; see {ORDER_RECORD}"
    assert "run friction or blockers" in debt_default, (
        f"{TASK_FILE.name} Defaults no longer place run friction or blockers near the bottom; "
        f"see {ORDER_RECORD}"
    )

    harvest_lines = HARVEST_FILE.read_text(encoding="utf-8")
    harvest_marker = "- Near the bottom of every pull request description"
    assert (
        harvest_marker in harvest_lines
    ), f"{HARVEST_FILE.name} no longer carries the PR-description bottom-placement bullet; see {ORDER_RECORD}"
    harvest_bullet = _flat(
        harvest_lines.split(harvest_marker, 1)[1].split("\n- ", 1)[0]
    )
    assert (
        'sits a "Debt left" section' in harvest_bullet
    ), f"{HARVEST_FILE.name} no longer binds Debt left to bottom placement; see {ORDER_RECORD}"
    assert "run friction or blockers" in harvest_bullet, (
        f"{HARVEST_FILE.name} no longer places run friction or blockers near the bottom; "
        f"see {ORDER_RECORD}"
    )

    run_ticket = _flat(RUN_TICKET_FILE.read_text(encoding="utf-8"))
    rt_marker = (
        "Its description leads with what changed, its before-and-after, its proof,"
    )
    assert (
        rt_marker in run_ticket
    ), f"run-ticket/SKILL.md no longer specifies PR-description ordering; see {ORDER_RECORD}"
    rt_sentence = run_ticket.split(rt_marker, 1)[1].split("Activate the `check-pr`", 1)[
        0
    ]
    assert (
        "near the bottom sit" in rt_sentence
    ), f"run-ticket/SKILL.md no longer places debt/friction/blockers near the bottom; see {ORDER_RECORD}"
    rt_top, rt_bottom = rt_sentence.split("near the bottom sit", 1)
    assert (
        "debt left" not in rt_top.lower()
    ), f"run-ticket/SKILL.md puts Debt left ahead of bottom placement; see {ORDER_RECORD}"
    assert (
        'a "Debt left" section' in rt_bottom and "run friction or blockers" in rt_bottom
    ), f"run-ticket/SKILL.md must bind both Debt left and run friction or blockers to bottom placement; see {ORDER_RECORD}"

    help_text = _flat(HELP_FILE.read_text(encoding="utf-8"))
    help_marker = "When the work goes into a pull request, its description shows the change working."
    assert (
        help_marker in help_text
    ), f"manifest-dev-help/SKILL.md lost its PR paragraph; see {ORDER_RECORD}"
    help_pr = help_text.split(help_marker, 1)[1].split("## ", 1)[0]
    help_top, help_bottom = help_pr.split("Near the bottom sit", 1)
    assert (
        "debt left" not in help_top.lower()
    ), f"manifest-dev-help/SKILL.md still puts Debt left in the PR top; see {ORDER_RECORD}"
    assert (
        "Debt left" in help_bottom and "run friction or blockers" in help_bottom
    ), f"manifest-dev-help/SKILL.md must place Debt left and run friction or blockers near the bottom; see {ORDER_RECORD}"
