"""define/tasks/PR_LIFECYCLE.md carries Shape A's self-contained PR Proof gate independently of
PR Lifecycle (`check-pr`), while do/references/PR_SHIPPING.md is retired.

Holds docs/adr/20261018-every-pull-request-shows-the-change-working.md,
docs/adr/20261107-a-pull-request-shows-one-example-before-and-after.md,
docs/adr/20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom.md, and
docs/adr/20261227-single-contract-manifests-thin-do-and-four-layer-skill-boundaries.md.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat as _flat

SKILLS = Path(__file__).resolve().parent.parent / "claude-plugins/manifest-dev/skills"
RETIRED_PR_SHIPPING = SKILLS / "do/references/PR_SHIPPING.md"
TASK_FILE = SKILLS / "define/tasks/PR_LIFECYCLE.md"
HARVEST_FILE = SKILLS / "do/references/HARVEST.md"
RUN_TICKET_FILE = SKILLS / "run-ticket/SKILL.md"
HELP_FILE = SKILLS / "manifest-dev-help/SKILL.md"
TITLE = "### 1. Pull request proof (self-contained compact gate, ~8–10 lines)"
RECORD = "docs/adr/20261018-every-pull-request-shows-the-change-working.md"
ORDER_RECORD = "docs/adr/20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom.md"


def proof_gate() -> str:
    """Shape A's self-contained PR proof section inside define/tasks/PR_LIFECYCLE.md."""
    assert (
        not RETIRED_PR_SHIPPING.exists()
    ), "do/references/PR_SHIPPING.md must stay retired"
    text = TASK_FILE.read_text(encoding="utf-8")
    assert (
        TITLE in text
    ), f"{TASK_FILE.name} has no PR proof section titled {TITLE!r}; see {RECORD}"
    return _flat(
        TITLE
        + "\n"
        + text.split(TITLE, 1)[1].split("### 2. Pull request lifecycle", 1)[0]
    )


# Each Shape A clause the user ruled, as define/tasks/PR_LIFECYCLE.md carries it.
CLAUSES = {
    "one-minute top": (
        "Top reads in about a minute: what changed and why, how the change was shown working, and "
        "the decisions made — reopened decision records first, raised held records next, unwritten "
        "rejection records, any agent-set `## Goal` under named delegation, then user's calls"
    ),
    "debt, friction, and blockers near the bottom": (
        'Near the bottom sit `"Debt left"` (unfixed items, one line each), run friction/blockers, '
        "pre-existing issues fixed on the way (each its own commit), and any test removed as "
        "useless or tautological (with why)"
    ),
    "long lists fold": "long lists fold into collapsed sections below",
    "one example before and after": (
        "one short before-and-after: one line naming a task, then a sentence or two per side "
        "saying, from that person's side, what they do and what they get or notice"
    ),
    "never production": "never on production",
    "proof from the touched checks": "runs of touched checks",
    "screenshots and motion": "screenshots (motion as a short GIF or video)",
    "attached with --attach": "`gh pr create|edit|comment --attach` (`gh` 2.99 or later)",
    "media reaches the pull request without the upload": (
        "when upload is unavailable (`gh` < 2.99, GHES, token/network refusal), commit media to an "
        "orphan branch `pr-media/<N>` kept after PR close, link by raw commit URL "
        "(`https://github.com/<owner>/<repo>/raw/<commit>/<path>`), and state why it is linked "
        "rather than attached"
    ),
    "media branch kept": "kept after PR close",
    "text alone only as a last resort": (
        "only when neither works is proof command output alone, naming what was tried"
    ),
    "judged on the live pull request": "read fresh from GitHub on every evaluation",
    "privacy boundary": (
        "Zero secrets, credentials, personal principles, private per-repo surfaces, or local home "
        "paths"
    ),
}


@pytest.mark.parametrize("clause", CLAUSES)
def test_proof_gate_keeps_each_recorded_clause(clause: str) -> None:
    assert (
        CLAUSES[clause] in proof_gate()
    ), f"{TASK_FILE.name}'s proof gate lost its {clause} clause; see {RECORD}"


def test_dropping_the_lifecycle_gate_leaves_the_proof_gate() -> None:
    assert not RETIRED_PR_SHIPPING.exists()
    task_text = _flat(TASK_FILE.read_text(encoding="utf-8"))
    assert (
        "Encode two compact, independent Judgment gates directly in the Manifest"
        in task_text
    )
    assert (
        "a project rule, Manifest scope note, or Taste entry dropping the lifecycle gate "
        "(`check-pr` — CI, review feedback, mergeability) **does not bear on the PR Proof gate**"
        in task_text
    ), f"{TASK_FILE.name} no longer keeps PR Proof apart from the lifecycle gate; see {RECORD}"


def test_pr_descriptions_place_debt_friction_and_blockers_near_the_bottom() -> None:
    """Debt left, run friction, and blockers belong near the bottom of PR bodies across every
    skill that shapes pull request descriptions, never in the one-minute top.

    Holds docs/adr/20261203-pr-descriptions-put-debt-friction-and-blockers-near-the-bottom.md.
    """
    gate = proof_gate()
    top = gate.split("long lists fold", 1)[0]
    assert (
        "debt left" not in top.lower()
    ), f"{TASK_FILE.name} still puts debt left inside the one-minute top; see {ORDER_RECORD}"
    bottom = gate.split("Near the bottom sit", 1)[1]
    assert (
        '`"Debt left"`' in bottom
        and "run friction/blockers" in bottom
        and "pre-existing issues fixed on the way" in bottom
        and "any test removed as useless or tautological (with why)" in bottom
    ), f"{TASK_FILE.name} lost bottom placement clauses; see {ORDER_RECORD}"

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
