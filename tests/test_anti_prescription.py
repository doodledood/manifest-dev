"""Negative role-boundary and anti-prescription locks across shipped skills.

Holds docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md,
docs/adr/20261227-step-back-from-bandaids-to-outcomes-and-deprescribe-review-writing.md,
docs/adr/20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role.md, and
docs/adr/20261227-simplify-figure-out-to-root-outcomes-unified-cold-check-and-lazy-docs.md.

Rather than inventing numeric word-count caps, these checks fail directly on the concrete
procedural/role-mismatch regressions removed across Slices 1–3:

1. Interactive ask-and-wait clauses inside terminal or internal helper skills (`done`, `escalate`,
   `babysit-pr`, `review-pr-holistic`, `review-pr-judgment`, `review-pr-thread-verify`).
2. Numbered `## Procedure` headings, fixed pass-count loops, or multi-phase waterfall headings
   inside review skills and their references.
3. Hardcoded polling wait durations (seconds tables, fixed `wait 300`/`wait 600` directives, or
   hardcoded minute cadences) inside `check-pr` and `figure-out/references/team.md`.
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from tests.prose import flat
from tests.test_shared_blocks import DIRECTION_TERMINAL_OR_HELPER_SKILLS

ROOT = Path(__file__).resolve().parents[1]
CORE = ROOT / "claude-plugins" / "manifest-dev" / "skills"
TOOLS = ROOT / "claude-plugins" / "manifest-dev-tools" / "skills"

TERMINAL_AND_HELPER_FILES = sorted(
    path
    for skill in DIRECTION_TERMINAL_OR_HELPER_SKILLS
    for path in (ROOT / skill).rglob("*.md")
    if "/evals/" not in path.as_posix()
)

REVIEW_SKILL_FILES = sorted(
    path
    for root in (CORE, TOOLS)
    for path in root.glob("review-*/**/*.md")
    if "/evals/" not in path.as_posix()
) + sorted((TOOLS / "walk-pr").rglob("*.md"))

CHECK_PR = CORE / "check-pr" / "SKILL.md"
TEAM_POLLING = CORE / "figure-out" / "references" / "team.md"
# STATUS_PAGE.md is left out: the seconds and minutes there are the page's data contract.
ORCHESTRATE_POLLING = [
    CORE / "orchestrate" / "SKILL.md",
    *(
        path
        for path in sorted((CORE / "orchestrate" / "references").glob("*.md"))
        if path.name != "STATUS_PAGE.md"
    ),
]

_NEGATION_BEFORE = re.compile(
    r"\b(?:never|not|don't|do not|without|no|avoid)\s+(?:\w+\s+){0,3}$", re.I
)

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
    "wait-for-user-response": re.compile(
        r"\bwait for (?:the )?(?:user|person)(?:'s)? (?:reply|answer|confirmation|input)\b",
        re.I,
    ),
    "wait-for-user-to-act": re.compile(
        r"\bwait for (?:the )?(?:user|person) to (?:reply|answer|confirm)\b",
        re.I,
    ),
    "ask-user-to-confirm": re.compile(
        r"\bask (?:the )?(?:user|person) to confirm\b",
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
    "review-passes-heading": re.compile(r"^#{1,4}\s+Review\s+passes\b", re.M | re.I),
    "numbered-pass-heading": re.compile(r"^#{1,4}\s+Pass\s+[1-9]\b", re.M | re.I),
    "unbounded-repeat-until-clean": re.compile(
        r"\brepeat (?:the review |passes |this )?until (?:no|zero) findings remain\b",
        re.I,
    ),
}

_NUMBER_WORD = r"(?:one|two|three|four|five|six|seven|eight|nine|ten|twelve|fifteen|twenty|thirty|forty|sixty|ninety)"
_DURATION = (
    r"(?:~?\b\d+[\s-]*(?:s|sec|secs|seconds?|m|min|mins|minutes?|hours?)\b"
    rf"|\b{_NUMBER_WORD}[\s-](?:seconds?|minutes?|hours?)\b)"
)
_POLL_CONTEXT = r"\b(?:check(?:ing)?[\s-]ins?|wait(?:ing|s)?|poll(?:ing)?|cadence|wake-up|cycle|pending|flight|scanner|reinvok(?:e|ing))\b"

CHECK_PR_HARDCODED_WAIT_PATTERNS: dict[str, re.Pattern[str]] = {
    "hardcoded-wait-directive": re.compile(
        r"\bwait\s+\d+\s*(?:s|sec|secs|seconds?|m|min|mins|minutes?)?\s*;\s*reinvoke\b",
        re.I,
    ),
    "hardcoded-interval": re.compile(rf"\bevery\s+{_DURATION}", re.I),
    "hardcoded-wait-duration": re.compile(
        rf"(?:{_DURATION}[^.;!?\n]{{0,80}}{_POLL_CONTEXT}"
        rf"|{_POLL_CONTEXT}[^.;!?\n]{{0,80}}{_DURATION})",
        re.I,
    ),
}


def find_terminal_ask_wait(text: str) -> list[str]:
    norm = flat(text)
    hits: list[str] = []
    for kind, pat in TERMINAL_ASK_WAIT_PATTERNS.items():
        for m in pat.finditer(norm):
            if _NEGATION_BEFORE.search(norm[: m.start()]):
                continue
            hits.append(f"{kind}: {m.group(0)!r}")
    return hits


def find_review_procedures(text: str) -> list[str]:
    hits: list[str] = []
    for kind, pat in REVIEW_PROCEDURE_PATTERNS.items():
        target = text if pat.flags & re.M else flat(text)
        hits.extend(f"{kind}: {m.group(0)!r}" for m in pat.finditer(target))
    return hits


def find_hardcoded_waits(text: str) -> list[str]:
    norm = flat(text)
    return [
        f"{kind}: {m.group(0)!r}"
        for kind, pat in CHECK_PR_HARDCODED_WAIT_PATTERNS.items()
        for m in pat.finditer(norm)
    ]


@pytest.mark.parametrize(
    "path", TERMINAL_AND_HELPER_FILES, ids=lambda p: p.relative_to(ROOT).as_posix()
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


@pytest.mark.parametrize(
    "path",
    [CHECK_PR, TEAM_POLLING, *ORCHESTRATE_POLLING],
    ids=lambda p: p.relative_to(ROOT).as_posix(),
)
def test_polling_skills_carry_no_hardcoded_wait_durations(path: Path) -> None:
    hits = find_hardcoded_waits(path.read_text(encoding="utf-8"))
    assert (
        not hits
    ), f"{path.relative_to(ROOT)} hardcodes polling wait durations: {hits}"


# Positive and negative detector fixtures proving each lock rule fires on its own violation
# and passes legitimate outcome prose.
@pytest.mark.parametrize(
    ("expected_kind", "bad"),
    [
        (
            "ask-moved-or-exception",
            "Ask them first whether the line has moved or this is an exception.",
        ),
        (
            "person-waiting-on-reply",
            "When a person waiting on your reply asks for a change, check the line.",
        ),
        (
            "ask-confirm-or-revise",
            "Outside a review the next session with a person working on it asks whether to confirm or revise it.",
        ),
        (
            "wait-for-user-response",
            "Wait for the user's reply before ending the run.",
        ),
        (
            "wait-for-user-response",
            "Wait for user confirmation before finishing.",
        ),
        (
            "wait-for-user-to-act",
            "Wait for the user to reply before closing.",
        ),
        (
            "ask-user-to-confirm",
            "Ask the user to confirm before finishing.",
        ),
    ],
)
def test_terminal_detector_catches_interactive_ask_and_wait(
    expected_kind: str, bad: str
) -> None:
    hits = find_terminal_ask_wait(bad)
    assert any(
        h.startswith(f"{expected_kind}:") for h in hits
    ), f"missed {expected_kind} in {bad!r}; got {hits}"


@pytest.mark.parametrize(
    "good",
    [
        "Report it without starting a question-and-wait loop.",
        "Carry any drafted Taste entry `/do` supplies verbatim, with its question for the user's yes.",
        "Apply the project direction the caller supplies without starting an interactive ask-and-wait loop.",
        "Never wait for the user's reply in a terminal report.",
    ],
)
def test_terminal_detector_allows_terminal_reporting(good: str) -> None:
    assert not find_terminal_ask_wait(good), f"false positive: {good!r}"


@pytest.mark.parametrize(
    ("expected_kind", "bad"),
    [
        ("procedure-heading", "## Procedure\n\n1. Read the diff."),
        (
            "fixed-loop-twice",
            "Run the loop from step 2 yourself, twice, before returning.",
        ),
        ("fixed-two-pass-check", "Perform a two-pass check over every test file."),
        (
            "numbered-phase-waterfall",
            "### Phase 1: Reconstruct intent\n\n### Phase 2: Check code",
        ),
        (
            "review-passes-heading",
            "## Review passes\n\n1. **Word level** — inspect stock wording.",
        ),
        (
            "numbered-pass-heading",
            "### Pass 1: Word level\n\n### Pass 2: Sentence level",
        ),
        (
            "unbounded-repeat-until-clean",
            "Repeat the review until zero findings remain.",
        ),
    ],
)
def test_review_procedure_detector_catches_prescribed_procedures(
    expected_kind: str, bad: str
) -> None:
    hits = find_review_procedures(bad)
    assert any(
        h.startswith(f"{expected_kind}:") for h in hits
    ), f"missed {expected_kind} in {bad!r}; got {hits}"


@pytest.mark.parametrize(
    "good",
    [
        "## What the review owes\n\nInspect rendered evidence and report findings.",
        "How you review — passes, contexts, dimensions, order — is yours.",
        "How you inspect the text — order and passes — is yours.",
        "A judgment gate's review is done once a look at the finished change leaves nothing open.",
    ],
)
def test_review_procedure_detector_allows_outcome_led_reviews(good: str) -> None:
    assert not find_review_procedures(good), f"false positive: {good!r}"


@pytest.mark.parametrize(
    ("expected_kind", "bad"),
    [
        ("hardcoded-wait-directive", "- Mergeable: FAIL — wait 600; reinvoke"),
        ("hardcoded-wait-directive", "- CI pending — wait 45s; reinvoke"),
        ("hardcoded-wait-duration", "| CI in flight | ~300s |"),
        ("hardcoded-wait-duration", "| CI in flight | 5 minutes |"),
        ("hardcoded-wait-duration", "Wait for CI in flight\n~300s before reinvoking."),
        ("hardcoded-wait-duration", "- Reviewer pending: 1800s per cycle"),
        (
            "hardcoded-wait-duration",
            "arm a recurring wake-up at a 2-minute default cadence",
        ),
        (
            "hardcoded-interval",
            "Check in at readiness, on a reply, whenever a run or a landing turn ends, and otherwise every ten minutes while a run is live",
        ),
    ],
)
def test_check_pr_wait_detector_catches_hardcoded_seconds(
    expected_kind: str, bad: str
) -> None:
    hits = find_hardcoded_waits(bad)
    assert any(
        h.startswith(f"{expected_kind}:") for h in hits
    ), f"missed {expected_kind} in {bad!r}; got {hits}"


@pytest.mark.parametrize(
    "good",
    [
        "- `wait <N>; reinvoke` — wait `<N>` seconds chosen from observed state, then reinvoke.",
        "Pick `<N>` from observed state and any steering overrides.",
    ],
)
def test_check_pr_wait_detector_allows_parameterized_wait(good: str) -> None:
    assert not find_hardcoded_waits(good), f"false positive: {good!r}"
