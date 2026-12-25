"""Negative role-boundary and anti-prescription locks across shipped skills.

Holds docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md.

Rather than inventing numeric word-count caps, these checks fail directly on the three concrete
procedural/role-mismatch regressions removed in Slices 1 and 2:

1. Interactive ask-and-wait clauses inside terminal or internal helper skills (`done`, `escalate`,
   `review-pr-holistic`, `review-pr-judgment`, `review-pr-thread-verify`).
2. Numbered `## Procedure` headings, fixed pass-count loops, or multi-phase waterfall headings
   inside review skills and their references.
3. Hardcoded polling wait durations (seconds tables or fixed `wait 300`/`wait 600` directives)
   inside `check-pr`.
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from tests.prose import flat

ROOT = Path(__file__).resolve().parents[1]
CORE = ROOT / "claude-plugins" / "manifest-dev" / "skills"
TOOLS = ROOT / "claude-plugins" / "manifest-dev-tools" / "skills"

TERMINAL_AND_HELPER_SKILLS = (
    CORE / "done" / "SKILL.md",
    CORE / "escalate" / "SKILL.md",
    TOOLS / "review-pr-holistic" / "SKILL.md",
    TOOLS / "review-pr-judgment" / "SKILL.md",
    TOOLS / "review-pr-thread-verify" / "SKILL.md",
)

REVIEW_SKILL_FILES = sorted(
    path
    for root in (CORE, TOOLS)
    for path in root.glob("review-*/**/*.md")
    if "/evals/" not in path.as_posix()
) + [TOOLS / "walk-pr" / "SKILL.md"]

CHECK_PR = CORE / "check-pr" / "SKILL.md"

TERMINAL_ASK_WAIT_PATTERNS: dict[str, re.Pattern[str]] = {
    "ask-moved-or-exception": re.compile(
        r"\bask(?: them| the user| the person)? first whether the line has moved\b",
        re.I,
    ),
    "person-waiting-on-reply": re.compile(
        r"\bwhen a person waiting on your reply asks\b", re.I
    ),
    "ask-confirm-or-revise": re.compile(
        r"\basks whether to confirm or revise it\b", re.I
    ),
    "pause-and-wait-for-user": re.compile(
        r"\b(?:pause|stop) and wait for (?:the )?(?:user|person)'s (?:reply|answer|confirmation)\b",
        re.I,
    ),
}

REVIEW_PROCEDURE_PATTERNS: dict[str, re.Pattern[str]] = {
    "procedure-heading": re.compile(r"^#{1,3}\s+Procedure\b", re.M | re.I),
    "fixed-loop-twice": re.compile(
        r"\b(?:run|repeat) the (?:loop|review|pass) (?:from step \d+ )?(?:yourself,\s*)?"
        r"(?:twice|two times|three times|\d+ times)\b",
        re.I,
    ),
    "fixed-two-pass-check": re.compile(
        r"\b(?:two-pass|three-pass|\d+-pass)\s+(?:check|review|workflow)\b", re.I
    ),
    "numbered-phase-waterfall": re.compile(r"^#{1,4}\s+Phase\s+[1-9]\b", re.M | re.I),
    "unbounded-repeat-until-clean": re.compile(
        r"\brepeat (?:the review |passes |this )?until (?:no|zero) findings remain\b",
        re.I,
    ),
}

CHECK_PR_HARDCODED_WAIT_PATTERNS: dict[str, re.Pattern[str]] = {
    "hardcoded-wait-directive": re.compile(r"\bwait\s+\d+\s*;\s*reinvoke\b", re.I),
    "hardcoded-wait-seconds-table": re.compile(
        r"(?:~?\b(?:60|120|180|240|300|600|900|1200|1800)s\b.*(?:wait|cycle|pending|flight|scanner)"
        r"|(?:wait|cycle|pending|flight|scanner).*~?\b(?:60|120|180|240|300|600|900|1200|1800)s\b)",
        re.I,
    ),
}


def find_terminal_ask_wait(text: str) -> list[str]:
    norm = flat(text)
    return [
        f"{kind}: {m.group(0)!r}"
        for kind, pat in TERMINAL_ASK_WAIT_PATTERNS.items()
        for m in pat.finditer(norm)
    ]


def find_review_procedures(text: str) -> list[str]:
    hits: list[str] = []
    for kind, pat in REVIEW_PROCEDURE_PATTERNS.items():
        target = text if pat.flags & re.M else flat(text)
        hits.extend(f"{kind}: {m.group(0)!r}" for m in pat.finditer(target))
    return hits


def find_hardcoded_waits(text: str) -> list[str]:
    return [
        f"{kind}: {m.group(0)!r}"
        for kind, pat in CHECK_PR_HARDCODED_WAIT_PATTERNS.items()
        for m in pat.finditer(text)
    ]


@pytest.mark.parametrize(
    "path", TERMINAL_AND_HELPER_SKILLS, ids=lambda p: p.relative_to(ROOT).as_posix()
)
def test_terminal_and_helper_skills_forbid_interactive_ask_and_wait(path: Path) -> None:
    hits = find_terminal_ask_wait(path.read_text(encoding="utf-8"))
    assert (
        not hits
    ), f"{path.relative_to(ROOT)} carries interactive ask-and-wait prose: {hits}"


@pytest.mark.parametrize(
    "path", REVIEW_SKILL_FILES, ids=lambda p: p.relative_to(ROOT).as_posix()
)
def test_review_skills_carry_no_procedure_or_fixed_pass_loops(path: Path) -> None:
    hits = find_review_procedures(path.read_text(encoding="utf-8"))
    assert (
        not hits
    ), f"{path.relative_to(ROOT)} prescribes review procedure/passes: {hits}"


def test_check_pr_carries_no_hardcoded_polling_wait_seconds() -> None:
    hits = find_hardcoded_waits(CHECK_PR.read_text(encoding="utf-8"))
    assert (
        not hits
    ), f"{CHECK_PR.relative_to(ROOT)} hardcodes polling wait seconds: {hits}"


# Positive and negative detector fixtures proving each lock fails on real violations and passes
# legitimate outcome prose.
@pytest.mark.parametrize(
    "bad",
    [
        "When a person waiting on your reply asks for what a covering line rules out, ask them first whether the line has moved or this is an exception.",
        "Outside a review the next session with a person working on it asks whether to confirm or revise it.",
        "Pause and wait for the user's reply before ending the run.",
    ],
)
def test_terminal_detector_catches_interactive_ask_and_wait(bad: str) -> None:
    assert find_terminal_ask_wait(bad), f"missed violation: {bad!r}"


@pytest.mark.parametrize(
    "good",
    [
        "Report it without starting a question-and-wait loop.",
        "Carry any drafted Taste entry `/do` supplies verbatim, with its question for the user's yes.",
        "Apply the project direction the caller supplies without starting an interactive ask-and-wait loop.",
    ],
)
def test_terminal_detector_allows_terminal_reporting(good: str) -> None:
    assert not find_terminal_ask_wait(good), f"false positive: {good!r}"


@pytest.mark.parametrize(
    "bad",
    [
        "## Procedure\n\n1. Read the diff.",
        "Run the loop from step 2 yourself, twice, before returning.",
        "Perform a two-pass check over every test file.",
        "### Phase 1: Reconstruct intent\n\n### Phase 2: Check code",
        "Repeat the review until zero findings remain.",
    ],
)
def test_review_procedure_detector_catches_prescribed_procedures(bad: str) -> None:
    assert find_review_procedures(bad), f"missed violation: {bad!r}"


@pytest.mark.parametrize(
    "good",
    [
        "## What the review owes\n\nInspect rendered evidence and report findings.",
        "How you review — passes, contexts, dimensions, order — is yours.",
        "A judgment gate's review is done once a look at the finished change leaves nothing open.",
    ],
)
def test_review_procedure_detector_allows_outcome_led_reviews(good: str) -> None:
    assert not find_review_procedures(good), f"false positive: {good!r}"


@pytest.mark.parametrize(
    "bad",
    [
        "- Mergeable: FAIL — wait 600; reinvoke",
        "| CI in flight | ~300s |",
        "- Reviewer pending: 1800s per cycle",
    ],
)
def test_check_pr_wait_detector_catches_hardcoded_seconds(bad: str) -> None:
    assert find_hardcoded_waits(bad), f"missed violation: {bad!r}"


@pytest.mark.parametrize(
    "good",
    [
        "- `wait <N>; reinvoke` — wait `<N>` seconds chosen from observed state, then reinvoke.",
        "Pick `<N>` from observed state and any steering overrides.",
    ],
)
def test_check_pr_wait_detector_allows_parameterized_wait(good: str) -> None:
    assert not find_hardcoded_waits(good), f"false positive: {good!r}"
