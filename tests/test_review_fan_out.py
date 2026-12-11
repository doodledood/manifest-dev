"""No shipped prompt tells a run how to fan its review out.

The owner ruled on 2026-12-11 that the review layer states what a review owes and leaves how to run
it to the model (docs/adr/20261211-review-prompts-state-outcomes-and-the-model-chooses-how.md).
Prescribed fan-out was the cost it removes: one model read "one dimension or a bundle per
invocation" literally and started a reviewer per dimension, eleven to seventeen of them on a
moderate change. Three kinds of sentence prescribe it, and none may ship again:

1. a fixed number of reviewers, reviewer agents or review contexts, or one of them per dimension;
2. one review call per dimension;
3. how to size or group what one review judges — bundles, grouped passes, which dimensions go
   together.

A stated minimum of one look by a context that did not write the work, and the stopping condition,
are outcomes, not such a number, and stay allowed, as do prompts that say the choice is the run's.

The patterns match phrasing, so a determined paraphrase can slip past them; the fixtures below hold
every sentence of these kinds `main` shipped before the ruling and a paraphrase of each kind, and a
new phrasing that slips through is added here when it is found.
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from tests.prose import flat

ROOT = Path(__file__).resolve().parents[1]
SHIPPED = sorted(
    path
    for path in (ROOT / "claude-plugins").glob("*/skills/**/*.md")
    if "/evals/" not in path.as_posix()
)

COUNT = r"(?:one|two|three|four|five|six|a|an|\d+|a single|a separate|separate|its own)"
REVIEWER = (
    r"(?:reviewers?|reviewer agents?|review agents?|review contexts?|reviewer contexts?"
    r"|isolated (?:execution )?contexts?|review passes|review pass|review runs?|review calls?"
    r"|review invocations?|invocations? of `?review-code`?)"
)
EACH = r"(?:per|for each|for every|to each|to every)"
DIMENSION = r"(?:required |named |applicable |given |review )?dimensions?"
CALL = r"(?:activate|invoke|call|run|launch|start|spawn)"

PRESCRIPTIONS: dict[str, re.Pattern[str]] = {
    # Kind 1: a fixed number of reviewers or contexts, or one of them per dimension.
    "reviewer per dimension": re.compile(
        rf"\b{COUNT}\s+{REVIEWER}\s+{EACH}\s+{DIMENSION}", re.I
    ),
    "fixed reviewer count": re.compile(
        rf"\b(?:{CALL}|use|keep|cap \w+ at|limit \w+ to)\s+(?:exactly\s+|at most\s+|up to\s+|no more than\s+)?"
        rf"(?:two|three|four|five|six|\d+)\s+{REVIEWER}",
        re.I,
    ),
    # Kind 2: one review call per dimension.
    "call per dimension": re.compile(
        rf"\b{CALL}\s+(?:the\s+)?`?review-code`?(?:\s+skill)?(?:\s+once)?\s+{EACH}\s+{DIMENSION}",
        re.I,
    ),
    "one dimension per invocation": re.compile(
        r"\bone (?:review )?dimension(?: or a bundle)? per (?:invocation|call|pass|run|review)"
        r"|\bone (?:invocation|call|pass|run), one dimension"
        r"|\bloads exactly one dimension reference"
        r"|\balong one (?:review |quality )?dimension(?:,)? or a coherent bundle",
        re.I,
    ),
    "each dimension in its own review": re.compile(
        rf"\b(?:each|every) {DIMENSION} (?:in|gets|takes) (?:its own|a separate|a dedicated) "
        r"(?:context|call|invocation|pass|review|reviewer)",
        re.I,
    ),
    "one per dimension": re.compile(rf"\bone {EACH} {DIMENSION}\b", re.I),
    "its own reviewer": re.compile(
        r"\b(?:its|their) own (?:reviewer agents?|reviewers?|review agents?|review contexts?"
        r"|review pass(?:es)?|review calls?|review invocations?)\b",
        re.I,
    ),
    # Kind 3: how to size or group what one review judges.
    "bundle sizing or grouping": re.compile(
        r"\bcoherent bundle"
        r"|\bsizes? (?:a|the|each) bundle"
        r"|\bbundles? sized to"
        r"|\bgrouped (?:review )?passes"
        r"|\bpasses sized to the diff"
        r"|\bsmall enough that one reviewer holds"
        r"|\bdefect-finding dimensions in one\b"
        r"|\bdefect-finders in one (?:pass|bundle|call|review)"
        r"|\bup to (?:one|two|three|\d+) of each\b"
        r"|\bgroup (?:the )?dimensions into"
        r"|\bone invocation can take a bundle",
        re.I,
    ),
    "dimensions split across passes": re.compile(
        r"\b(?:across|into) (?:two|three|four|five|six|\d+|several|multiple) "
        r"(?:review )?(?:passes|bundles|groups|review calls|review contexts|reviewers)\b",
        re.I,
    ),
    "dimensions grouped together": re.compile(
        r"\b(?:run|review|group|put|keep|take|check|bundle) (?:the )?"
        r"(?:defect-finders?|defect-finding (?:ones|dimensions)|advisory (?:ones|dimensions)"
        r"|\w+ dimensions) together\b",
        re.I,
    ),
}


def prescriptions(text: str) -> list[str]:
    """Each prescription of review fan-out in `text`, as the kind and the words that state it."""
    found = []
    for kind, pattern in PRESCRIPTIONS.items():
        found += [
            f"{kind}: {match.group(0)!r}" for match in pattern.finditer(flat(text))
        ]
    return found


@pytest.mark.parametrize("path", SHIPPED, ids=lambda p: p.relative_to(ROOT).as_posix())
def test_no_shipped_prompt_prescribes_review_fan_out(path: Path) -> None:
    found = prescriptions(path.read_text(encoding="utf-8"))
    assert (
        not found
    ), f"{path.relative_to(ROOT)} prescribes how to fan a review out: {found}"


# Every sentence of the three kinds `main` shipped before the ruling, word for word, then a
# paraphrase of each kind. Each must be caught.
CAUGHT = (
    # review-code/SKILL.md
    "Review a change along one quality dimension or a coherent bundle of them — bugs, design.",
    "# review-code — one dimension or a bundle per invocation",
    "Audit a change along one review dimension, or a coherent bundle of them, and report each"
    " dimension's findings.",
    "**A bundle.** The caller sizes a bundle to the diff: a coherent set of dimensions that read the"
    " same code for related concerns, such as the defect-finders on one change, small enough that"
    " one reviewer holds the change and every loaded reference at once.",
    "Loads exactly one dimension reference and reports findings graded by consequence.",
    # review-pr/SKILL.md
    "Activate the `review-code` skill for each required dimension against the review range,"
    " retaining each dimension's findings and verdict even when the reviews share a context.",
    # define/tasks/CODING.md
    "(one reference per dimension, loaded on demand; one invocation can take a bundle of"
    " dimensions)",
    "Evidence activates `review-code` on the applicable dimensions with the claims each assesses,"
    " in grouped passes sized to the diff rather than one pass per dimension: each pass a coherent"
    " bundle that reads the change once, the defect-finding dimensions in one and the advisory ones"
    " in another on a small diff, and up to two of each on a large or complex one.",
    # An older review-pr wording.
    "Launch one isolated execution context per dimension.",
    # Paraphrases, one or more of each kind.
    "Start a separate reviewer for each dimension.",
    "Run three reviewers on the change.",
    "Use at most two review contexts.",
    "Invoke review-code once per dimension.",
    "Call `review-code` for every named dimension.",
    "Each dimension gets its own reviewer.",
    "One call, one dimension.",
    "Group the dimensions into two passes: defect-finders in one pass and the advisory ones in"
    " another.",
    "Keep each bundle sized to the diff.",
    # Paraphrases a full look at this change found slipping past the first patterns.
    "Spawn reviewers in parallel, one per dimension.",
    "Give every dimension its own reviewer.",
    "Split the dimensions across two review passes.",
    "Run the defect-finders together and the advisory dimensions together.",
)

# Outcomes and choices left to the run, which must stay allowed.
ALLOWED = (
    "A judgment gate's review is done once a look at the finished change, by a context that did"
    " not write it or, where the host offers none, by the run saying so, leaves nothing open at"
    " the gate's bar.",
    "The change gets at least one look by a context that did not write it.",
    "How many reviewers, which dimensions together and in what order are yours.",
    "How you review — passes, contexts, dimensions, order — is yours.",
    'Each dimension the caller names gets its own result, "no findings" included, and its own'
    " verdict under a requested gate.",
    "Activate the `review-code` skill on the required dimensions against the review range,"
    " retaining each dimension's findings and verdict.",
    "Evidence never prescribes how the review runs — reviewers, passes or contexts, calls per"
    " dimension, grouping, or re-review after repairs.",
    "Reviewer fleet (no-manifest mode): one line per dimension that found something or was"
    " BLOCKED.",
    "**Reviewer agents started** counts the separate contexts the run started for reviews.",
    "Run the required inspections in this session or delegate them to separate contexts when"
    " useful; related work may share a context.",
    "Coverage stays broad even when several dimensions share one claim.",
    "An area principles skill no review gate covers gets a review gate of its own.",
)


@pytest.mark.parametrize("sentence", CAUGHT)
def test_each_shipped_and_paraphrased_prescription_is_caught(sentence: str) -> None:
    assert prescriptions(sentence), f"not caught: {sentence!r}"


@pytest.mark.parametrize("sentence", ALLOWED)
def test_outcomes_and_the_runs_own_choice_stay_allowed(sentence: str) -> None:
    assert not prescriptions(sentence), f"wrongly caught: {sentence!r}"
