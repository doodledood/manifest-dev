"""Hold the impact-based review boundary and its repair-history handoffs.

Behavior drives exercise decisions; these locks prevent contradictory prompt owners.
ADR: 20261105-review-severity-follows-consequence
Also holds 20261105-repairs-track-the-accepted-promise,
20261106-review-evidence-serves-substantive-acceptance,
20261201-look-again-convergence-uses-bounded-endings-scratch-modeling-and-cascade-step-backs (its
scratch modeling and cascade step-back), and
20261211-review-prompts-state-outcomes-and-the-model-chooses-how.
"""

from pathlib import Path

import pytest

from tests.prose import flat

ROOT = Path(__file__).resolve().parents[1]


@pytest.fixture(params=[ROOT / "claude-plugins", ROOT / "dist/codex/plugins"])
def plugins(request: pytest.FixtureRequest) -> Path:
    return Path(request.param)


def skill(plugins: Path, name: str, file: str = "SKILL.md") -> str:
    return (plugins / "manifest-dev/skills" / name / file).read_text()


def test_severity_cannot_make_rarity_a_license_to_drop_wrong_behavior(
    plugins: Path,
) -> None:
    review = flat(skill(plugins, "review-code"))
    assert "no LOW" not in review
    assert (
        "polish or a nit of any kind: style, naming, structure, or otherwise" in review
    )
    assert "optional polish" not in review.lower()
    assert (
        "correctness or safety failure or broken binding promise received as Low"
        in review
    )
    assert "All Critical, High and Medium findings block" not in review
    assert "**Threshold**: no MEDIUM+" not in review
    assert "caller chooses the acceptance threshold and handling policy" in review
    for reference in (plugins / "manifest-dev/skills/review-code/references").glob(
        "*.md"
    ):
        text = reference.read_text()
        assert "Low for unusual" not in text, reference
        assert "**Low**: Rare scenarios" not in text, reference
        assert "**Low**: Type holes with a narrow trigger" not in text, reference
        assert "Documentation issues are capped" not in text, reference
        assert "presentation-only" not in text.lower(), reference


def test_task_files_preserve_quality_without_default_grade_vetoes(
    plugins: Path,
) -> None:
    for name in ("CODING", "BUG", "PROMPTING", "DOCUMENT", "WRITING", "UI"):
        text = flat(skill(plugins, "define", f"tasks/{name}.md"))
        assert "no LOW+" not in text
        assert "no MEDIUM+" not in text
        if name == "BUG":
            assert "`defect-class`" in text
        elif name in ("CODING", "PROMPTING"):
            assert "standing ledger" in text or "standing completion ledger" in text
        else:
            assert (
                "## Quality Gates" in text
                or "## Contract specifics and Quality Gates" in text
            )


def test_repair_history_survives_finding_and_commit_identity_changes(
    plugins: Path,
) -> None:
    executor = skill(plugins, "do")
    assert "underlying promise" in executor
    assert "across finding IDs and commits" in executor
    assert "two repairs on that promise have failed" in executor
    assert "before a third" in executor
    assert "contract, Appetite and scope" in executor
    assert "commit wording does not strengthen acceptance" in executor
    recovery = skill(plugins, "do", "references/LOG.md")
    assert "underlying promise and its accepted source" in recovery
    intent = skill(plugins, "review-code", "references/change-intent.md")
    assert "cannot strengthen that contract" in intent


def test_pr_consolidation_filters_consequences_before_severity_labels(
    plugins: Path,
) -> None:
    for name in ("review-pr", "review-pr-holistic"):
        text = (plugins / "manifest-dev-tools/skills" / name / "SKILL.md").read_text()
        assert "caller" in text.lower() and "policy" in text.lower()
        assert "optional polish" not in text.lower()
        assert (
            "correctness or safety failures and broken binding promises" in text.lower()
        )
        assert "regrad" in text.lower()
        assert "presentation-only" not in text
        assert "except defect-class" not in text
        assert "drop-Low" not in text
        assert "other than defect-class" not in text

    # Judgment has no grades to reinterpret; its callers own defect regrading.
    # See docs/adr/20261106-pr-judgment-assesses-project-consequences.md.
    judgment = (
        plugins / "manifest-dev-tools/skills/review-pr-judgment/SKILL.md"
    ).read_text()
    assert "no severity" in judgment
    assert "exempt from the caller's defect-publication" in judgment
    assert "contract verdicts" in judgment
    assert "independent defect" in judgment


def test_nit_classification_does_not_encode_caller_optionality(
    plugins: Path,
) -> None:
    for name, reference in [
        ("review-writing", "references/DOCS-STYLE-REFERENCE.md"),
        ("review-writing", "references/WRITING-REFERENCE.md"),
        ("review-writing", "SKILL.md"),
        ("review-design", "SKILL.md"),
    ]:
        text = skill(plugins, name, reference)
        normalized = flat(text.lower())
        assert "polish or a nit of any kind" in normalized
        assert "optional polish" not in normalized
        assert "style, naming, structure, or otherwise" in normalized
        assert "presentation-only" not in normalized
        assert "without cost to comprehension" not in text
    docs = skill(plugins, "review-writing", "references/DOCS-STYLE-REFERENCE.md")
    low_row = next(line for line in docs.splitlines() if line.startswith("| **LOW**"))
    assert "serial commas" in low_row
    executor = flat(skill(plugins, "do"))
    assert "Manifest's chosen severities, categories and acceptance" in executor
    assert "before applying that policy" in executor
    assert "Shared review gates pass" not in executor
    assert "optional polish" not in executor
    assert "presentation-only" not in executor
    prompt_review = (
        plugins / "manifest-dev-tools/skills/review-prompt/SKILL.md"
    ).read_text()
    assert "polish or a nit of any kind" in prompt_review
    assert "optional polish" not in prompt_review


def test_mechanical_failure_cannot_disappear_as_an_intent_mismatch(
    plugins: Path,
) -> None:
    bugs = skill(plugins, "review-code", "references/code-bugs.md")
    assert "broken bounds that omit data" in bugs
    assert "stays here even when it also violates" in bugs
    assert "implementation choice cannot waive the accepted contract" in bugs
    assert "logic errors, behavioral mismatches" not in bugs
    intent = skill(plugins, "review-code", "references/change-intent.md")
    assert "cannot waive that promise" in intent


# Holds docs/adr/20261211-review-prompts-state-outcomes-and-the-model-chooses-how.md: review-code
# states what a review owes and leaves how to run it to the model; every dimension a caller names
# keeps its own result.
def test_review_code_states_what_a_review_owes_and_leaves_the_method(
    plugins: Path,
) -> None:
    review = flat(skill(plugins, "review-code"))
    for clause in (
        "How you review — passes, contexts, dimensions, order — is yours.",
        'Each dimension the caller names gets its own result, "no findings" included, and its own'
        " verdict under a requested gate",
        "a finding two of them own is written once and counted under each",
        "An empty report is valid and expected; never invent findings to fill it.",
        "A defect finding names its **trigger**",
        "A **Medium** names its concrete cost",
        "Your verdict can fail work; it never waives a deterministic check, an explicit"
        " requirement, or a check that did not run.",
        "**Read-only.** Modify no repository file.",
    ):
        assert clause in review, f"review-code lost: {clause!r}"
    for retired in (
        "coherent bundle",
        "The caller sizes a bundle to the diff",
        "one invocation, one dimension",
        "Loads exactly one dimension reference",
        "Separate invocations on one change stay independent",
        "## Determining scope",
    ):
        assert retired not in review, f"review-code still says {retired!r}"
    coding = flat(skill(plugins, "define", "tasks/CODING.md"))
    assert "grouped passes" not in coding
    assert (
        "Coverage stays broad even when several dimensions share one claim." in coding
    )


def test_caller_owns_gate_and_handling_without_changing_severity(plugins: Path) -> None:
    reviewer = flat(skill(plugins, "review-code"))
    assert "Choosing to address a Low does not raise its severity" in reviewer
    # Without a requested gate the report classifies and gives no verdict: the template carries
    # the status and acceptance policy for requested gates only.
    assert "**Acceptance policy**: <requested gates only>" in reviewer
    assert (
        "**Status**: PASS | FAIL | BLOCKED [requested gates only; per named dimension]"
        in reviewer
    )
    assert "If a verdict is requested without an acceptance policy" in reviewer
    assert "Every dimension uses the same threshold" not in reviewer
    builder = flat(skill(plugins, "define", "references/MANIFEST.md"))
    assert "The skill owns classification; the Manifest owns what fails" in builder
    coding = skill(plugins, "define", "tasks/CODING.md")
    assert "Preserve a deliberately required review policy with its source" in coding
    assert "Coverage stays broad even when" in coding
    assert "thresholds in the table above orient the author, not the gate" not in coding
    for task in ("PROMPTING", "DOCUMENT", "WRITING", "UI"):
        guidance = flat(skill(plugins, "define", f"tasks/{task}.md"))
        assert "deliberately required policy" in guidance
        assert "rather than being copied into the gate" not in guidance
    holistic = (
        plugins / "manifest-dev-tools/skills/review-pr-holistic/SKILL.md"
    ).read_text()
    assert "Preserve Low findings retained by the caller's chosen policy" in holistic
    assert "consolidation does not impose its own severity cutoff" in holistic


def test_findings_are_adjudicated_without_losing_real_obligations(
    plugins: Path,
) -> None:
    executor = flat(skill(plugins, "do"))
    for boundary in (
        "material uncertainty and necessary missing evidence remain unresolved",
        "absence of a criterion is not a dismissal",
        "amend it before treating it as settled",
        "your disposition cannot clear it",
        "new code, changed criteria, argument or evidence can reopen them",
        "the bounded mandatory build work above is settled",
    ):
        assert boundary in executor, boundary
    proof = flat(skill(plugins, "do", "references/VERIFICATION.md"))
    assert "passing exit code cannot establish a claim" in proof
    assert "a gigantic repair does not turn missing proof into debt" in proof


def test_recovery_and_exports_keep_acceptance_meaning(plugins: Path) -> None:
    recovery = flat(skill(plugins, "ticket-up", "references/AUTOMATED_EXECUTION.md"))
    assert "new session alone does not stale evidence" in recovery
    assert "current claims and the actual subject" in recovery
    assert "bounded mandatory work must all be settled before done" in recovery
    landing = recovery.split("## Landing", 1)[1].split("## Waiting and acceptance", 1)[
        0
    ]
    assert "Apply *Recovery boundary*" in landing
    assert "even when head and base are unchanged" in landing
    assert "unsettled mandatory work prevents landing" in landing
    assert (
        "Resume on this Ticket, retaining supported dispositions and valid evidence."
        in landing
    )
    assert (
        "resumes the original run for any repair, relaunching only if it is gone"
        in landing
    )
    tools = plugins / "manifest-dev-tools/skills"
    handoff = flat((tools / "handoff/SKILL.md").read_text())
    assert "when the receiving session can access them" in handoff
    assert "essential contract and continuation state" in handoff
    review = flat((tools / "review-pr/SKILL.md").read_text())
    assert "a publication filter alone cannot clear a failure" in review
    assert "A finding omitted from publication" in review


def test_amendment_repairs_the_fault_in_claim_or_evidence(plugins: Path) -> None:
    builder = flat(skill(plugins, "define"))
    amendment = flat(skill(plugins, "define", "references/AMENDMENT.md"))
    assert "means amend: read `references/AMENDMENT.md`" in builder
    assert (
        "inadequate evidence method or an evaluation that missed evidence" in amendment
    )
    assert "add a criterion only for an uncovered result" in amendment
    for text in (builder, amendment):
        assert "An amendment that changes a decision produces a gate" not in text
    research = skill(plugins, "define", "tasks/research/RESEARCH.md")
    assert "source-specific fact may rest on one authoritative source" in research
    assert "initially sound result need not produce findings" in research
    assert "findings descended in severity across waves" not in research


# 20261211-review-prompts-state-outcomes-and-the-model-chooses-how: each string is one
# load-bearing clause of what a review owes — when it is done, that a fix gets a check rather than
# another review, at least one look by a context that did not write the work, and that a gate names
# what to review, never how — in the words each file uses; rewording a file without changing the
# outcome updates its string here.
REVIEW_OUTCOMES = {
    "do/SKILL.md": (
        "A judgment gate's review is done once a look at the finished change, by a context that"
        " did not write it or, where the host offers none, by the run saying so, leaves nothing"
        " open at the gate's bar",
        "with the fix checked against that finding — a test that fails without it where the"
        " finding names a behavior, otherwise a read — or rejected with a reason",
        "That look and those checks are the gate's fresh evidence; then stop.",
        "Re-reviewing settled work finds taste, not defects: a fix's check reopens nothing settled",
        "a reviewer's call for another round, or a working Evidence method naming one, decides"
        " nothing unless a hard claim requires it",
        "Work no look covered, such as work added afterward, gets a look of its own.",
        "How many reviewers, which dimensions together and in what order are yours.",
        "A judgment gate's review is done once a look at the finished change, by a context that"
        " did not write it or, where the host offers none, by the run saying so, leaves nothing"
        " open at the gate's bar, each finding fixed with the fix checked or rejected with a"
        " reason. Re-reviewing settled work is not owed.",
    ),
    "define/references/MANIFEST.md": (
        "`Check:`/`Evidence:` never prescribes how the review runs — reviewers, passes or contexts,"
        " calls per dimension, grouping, or re-review after repairs; when a review is done is"
        " `/do`'s rule.",
        "A source that requires a review procedure makes it a hard claim.",
        "`/do`'s standing ledger covers every touched repository principles skill automatically",
        "For a review gate, what to review, never how the review runs.",
    ),
    "define/references/REVIEW.md": (
        "its `Check:`/`Evidence:` says what to review and prescribes no reviewer count, pass,"
        " context, per-dimension call, grouping or re-review protocol a source does not require",
    ),
    "do/references/STANDING_REVIEWS.md": (
        "Every triggered standing review follows `../SKILL.md`'s review-completion rule",
        "Re-reviewing settled work is not owed.",
    ),
    "define/tasks/UI.md": ("copy, and viewport behavior; one gate holds them",),
}


def test_a_review_states_what_it_owes_and_when_it_is_done(plugins: Path) -> None:
    for name, clauses in REVIEW_OUTCOMES.items():
        skill_name, _, file = name.partition("/")
        text = flat(skill(plugins, skill_name, file))
        for clause in clauses:
            assert clause in text, f"{plugins}/{name} lost: {clause!r}"


# Holds the scratch modeling and cascade step-back of
# docs/adr/20261201-look-again-convergence-uses-bounded-endings-scratch-modeling-and-cascade-step-backs.md,
# and the settled-review state of
# docs/adr/20261211-review-prompts-state-outcomes-and-the-model-chooses-how.md, across source and
# Codex copies.
REVIEW_CONVERGENCE_CLASS: dict[tuple[str, str], tuple[str, ...]] = {
    ("manifest-dev", "define/tasks/PROMPTING.md"): (
        "a small state-explorer script such as Python",
        "Skipping that check when adding new multi-writer, cross-record or crash-recovery"
        " transitions is not justified",
    ),
    ("manifest-dev", "figure-out/tasks/PROMPTING.md"): (
        "a small state-explorer script such as Python",
        "catch broken multi-writer, cross-record or crash-recovery transitions",
    ),
    ("manifest-dev", "do/SKILL.md"): (
        "when two consecutive repair batches on the same area introduce new defects in what those"
        " repairs added or materially expand the solution beyond the Manifest's initial shape and"
        " Appetite",
        "stepping back to simplify, reshape, or model the interactions (such as state transitions"
        " with a scratch state-explorer script)",
    ),
    ("manifest-dev", "ticket-up/references/AUTOMATED_EXECUTION.md"): (
        "which judgment gates' reviews are done, on which head and under which criteria, and the"
        " work added since",
        "that no look has covered",
    ),
    ("manifest-dev", "do/references/LOG.md"): (
        "whether each judgment gate's review is done — the look at the finished change it rests"
        " on, under which criteria and on which head",
        "without reviewing settled work again",
    ),
    ("manifest-dev-tools", "babysit-pr/SKILL.md"): (
        "unless the change is only a fix checked against a finding of a judgment gate's done"
        " review (not work added afterward)",
    ),
    ("manifest-dev", "review-code/SKILL.md"): (
        "Never advise or remind the caller to launch another review round.",
    ),
    ("manifest-dev", "review-code/references/code-bugs.md"): (
        "bounded, when an accepted contract is supplied, by what that contract and its operating"
        " model owe",
        "neither a repair commit's wording nor a defensive guard beyond that contract widens what"
        " the contract owes",
    ),
    ("manifest-dev", "review-design/SKILL.md"): (
        "never advise or remind the caller to launch another review round or fresh look",
    ),
    ("manifest-dev", "review-writing/SKILL.md"): (
        "never advise or remind the caller to launch another review round or fresh look",
    ),
    ("manifest-dev-tools", "review-prompt/SKILL.md"): (
        "never advise or remind the caller to launch another review round or fresh look",
    ),
}


def test_review_convergence_class_holds_across_owners(plugins: Path) -> None:
    for (plugin_name, rel_path), clauses in REVIEW_CONVERGENCE_CLASS.items():
        text = flat(
            (plugins / plugin_name / "skills" / rel_path).read_text(encoding="utf-8")
        )
        for clause in clauses:
            assert (
                clause in text
            ), f"{plugins}/{plugin_name}/skills/{rel_path} lost: {clause!r}"
