"""Hold the impact-based review boundary and its repair-history handoffs.

Behavior drives exercise decisions; these locks prevent contradictory prompt owners.
ADR: 20261105-review-severity-follows-consequence
Also holds 20261105-repairs-track-the-accepted-promise,
20261106-review-evidence-serves-substantive-acceptance,
20261117-a-review-gate-states-how-it-ends,
20261201-look-again-convergence-uses-bounded-endings-scratch-modeling-and-cascade-step-backs, and
20261201-principles-checks-follow-bounded-review-endings.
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
    review = skill(plugins, "review-code")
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
        text = skill(plugins, "define", f"tasks/{name}.md")
        assert "no LOW+" not in text
        assert "no MEDIUM+" not in text
        assert "## Quality Gates" in text
        if name == "BUG":
            assert "CODING.md's **Encoding** and **Kind**" in text
        else:
            assert "Evidence" in text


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


# Holds docs/adr/20261211-review-code-takes-a-coherent-bundle-of-dimensions.md: one invocation
# takes a bundle sized to the diff, and every dimension it was given keeps its own result.
def test_review_code_takes_a_bundle_and_reports_each_dimension(plugins: Path) -> None:
    review = flat(skill(plugins, "review-code"))
    for clause in (
        "Review a change along one quality dimension or a coherent bundle of them",
        "The caller sizes a bundle to the diff",
        "a finding two given dimensions own is written once and counted in the result of each",
        'Return a result for every dimension given, "no findings" included, and under a'
        " requested gate, each dimension's own verdict",
        "Separate invocations on one change stay independent until the caller pools their"
        " findings",
        "end with one verdict for each dimension given",
    ):
        assert clause in review, f"review-code lost: {clause!r}"
    for retired in (
        "do not cut corners or skip areas",
        "one invocation, one dimension",
        "Loads exactly one dimension reference",
        "One dimension reference only",
    ):
        assert retired not in review, f"review-code still says {retired!r}"
    coding = flat(skill(plugins, "define", "tasks/CODING.md"))
    assert (
        "in grouped passes sized to the diff rather than one pass per dimension"
        in coding
    )


def test_caller_owns_gate_and_handling_without_changing_severity(plugins: Path) -> None:
    reviewer = flat(skill(plugins, "review-code"))
    assert "Choosing to address a Low does not raise its severity" in reviewer
    assert (
        "Report classifications without a verdict when no gate is requested" in reviewer
    )
    assert "If a verdict is requested without an acceptance policy" in reviewer
    assert "Every dimension uses the same threshold" not in reviewer
    builder = flat(skill(plugins, "define"))
    assert "The skill owns classification; the Manifest owns what fails" in builder
    coding = skill(plugins, "define", "tasks/CODING.md")
    assert "Preserve a deliberately required review policy with its source" in coding
    assert "Coverage stays broad even when" in coding
    assert "thresholds in the table above orient the author, not the gate" not in coding
    for task in ("PROMPTING", "DOCUMENT", "WRITING", "UI"):
        guidance = skill(plugins, "define", f"tasks/{task}.md")
        assert "deliberately required policy" in guidance
        assert "rather than being copied into the gate" not in flat(guidance)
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
    assert "relaunches the existing Ticket's run" in landing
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


# 20261117-a-review-gate-states-how-it-ends: each string is one load-bearing clause of the rule that
# record's Decision states, in the words each file uses; rewording a file without changing the rule
# updates its string here.
REVIEW_GATE_ENDS = {
    "define/SKILL.md": (
        "A review gate states how it ends.",
        "Place it by what is owed; split a gate whose concerns fall on both sides.",
        "The claim stays about the artifact.",
        "**Look again** — product behavior",
        "Where the Manifest names no later review",
        "never its tests, fixtures, scripts or tooling",
        "After each repair batch it takes a continued look.",
        "A later review is a gate that sends defect findings back before merge",
        "one fresh full look by its defect-finding dimensions at the finished change, once its"
        " continued looks report nothing outstanding",
        "A person's read before merging that no gate names is not one.",
        "no further fresh look",
        "**Look once** — advisory qualities, uncovered project principles checks, and every dimension on supporting code",
        "and on docs",
        "each finding fixed or rejected with a reason",
        "by a test or reproduction that fails without it where the finding names a behavior",
        "once every Deliverable it covers is done",
        "with no further review run owed",
        "gets a full look of its own",
        "is seen by the look-again gates whose subject it changes",
        "Operational readiness looks once, and looks again where the work is high-stakes",
    ),
    "define/tasks/UI.md": (
        "A review gate states how it ends",
        "(experience fit apart from how the moment feels, task fit, functional states, viewport"
        " behavior) looks again, and composition, hierarchy, craft, copy, register fit and how the"
        " moment feels look once",
    ),
    "define/references/SCHEMA.md": (
        "for a review gate, also how it re-verifies after repairs",
    ),
    "define/tasks/CODING.md": (
        "defect-finding dimensions on shipped code look again",
        "every dimension on tests, fixtures and scripts, look once",
        "operational readiness looks again on high-stakes work",
    ),
    "define/tasks/PROMPTING.md": (
        "intent on a shipped prompt looks again; prompt quality looks once",
    ),
    "do/SKILL.md": (
        "Where a gate's Evidence states how it re-verifies, that statement governs.",
        "A look-once gate takes no review run after its full look of record",
        "A look-again gate keeps its continued looks",
        "those are its fresh evidence for the finished change",
        "takes any fresh look its Evidence names once, after repairs settle",
        "A gate that states no form re-verifies as this section says.",
        "a below-bar finding of that fresh look is left",
        "A look-once gate checks each repair instead.",
    ),
}


def test_a_review_gate_states_how_it_ends(plugins: Path) -> None:
    for name, clauses in REVIEW_GATE_ENDS.items():
        skill_name, _, file = name.partition("/")
        text = flat(skill(plugins, skill_name, file))
        for clause in clauses:
            assert clause in text, f"{plugins}/{name} lost: {clause!r}"


# Holds docs/adr/20261201-look-again-convergence-uses-bounded-endings-scratch-modeling-and-cascade-step-backs.md
# and docs/adr/20261201-principles-checks-follow-bounded-review-endings.md across source and Codex copies.
REVIEW_CONVERGENCE_CLASS: dict[tuple[str, str], tuple[str, ...]] = {
    ("manifest-dev", "define/SKILL.md"): (
        "Every review gate — whether its Evidence activates a review skill, runs a custom"
        " reviewer, or checks uncovered project principles",
        "once look-once and principles repairs touching its subject settle",
        "that fresh look plus those repair checks are this gate's fresh evidence for the finished"
        " change, with no continued look and no further fresh look following",
        "Write that ending in full rather than paraphrasing it away.",
        "a pre-fresh-look repair that introduces a new rule, state or mechanism not present in"
        " the prior look (beyond tightening an existing branch) also gets a full look of its own"
        " strictly before any covering look-again gate's single fresh full look",
        "repairs (including post-fresh-look repairs and repair-check tests) never re-open a"
        " look-again gate whose single fresh look has already run under current criteria",
        "changes operational or runtime surfaces",
        "gets a look-once check rather than repeating from a fresh start until nothing departs",
    ),
    ("manifest-dev", "define/references/REVIEW.md"): (
        "uncovered area-principles check, writing style or PR proof gate",
        "full stop and fresh-evidence clause",
        "no advisory dimension other than high-stakes `operational-readiness` on changed"
        " operational or runtime surfaces sits in look-again",
        "no gate requires repeating fresh-start principles checks until nothing departs",
        "rather than convenience waivers (reused status fields, out-of-scope model files, or"
        " absent checker tools)",
        "the review-gate ending and omitted-Default check above",
    ),
    ("manifest-dev", "define/tasks/CODING.md"): (
        "operational readiness looks again on high-stakes work that changes operational or runtime"
        " surfaces.",
    ),
    ("manifest-dev", "define/tasks/DOCUMENT.md"): (
        "It looks once, as `SKILL.md` → *A review gate states how it ends* says.",
    ),
    ("manifest-dev", "define/tasks/WRITING.md"): (
        "It looks once, as `SKILL.md` → *A review gate states how it ends* says.",
    ),
    ("manifest-dev", "define/tasks/PR_LIFECYCLE.md"): (
        "that look and those checks are this gate's fresh evidence, with no further review run owed"
        " unless later work changes the tested change or its proof.",
        "It looks once, as `SKILL.md` → *A review gate states how it ends* says.",
    ),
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
        "a pre-fresh-look repair that introduces a new rule, state or mechanism not present in"
        " the prior look (beyond tightening an existing branch) also gets that full look strictly"
        " before any covering look-again gate's single fresh full look",
        "other repairs and post-fresh-look repairs (including repair-check tests) never re-open a"
        " settled look-once gate, and no repair re-opens a covering look-again gate whose single"
        " fresh look has already run",
        "strictly after covered Deliverables, continued looks, and look-once and principles"
        " repairs touching its subject settle",
        "Check the execution log when kept (or checkpoint notes / durable attempt record under"
        " `--no-log` or cross-runner execution) before launching any fresh full look.",
        "Track the 3-state latch per required fresh-look evaluation (per dimension on a"
        " multi-dimension gate, or per gate for a single reviewer)",
        "only a completed fresh full look (`PASS` or `FAIL`) spends that evaluation's latch (a"
        " `BLOCKED` or aborted evaluation leaves only its own latch `not yet taken`",
        "after a `FAIL` return and before starting any repair edit or commit",
        "settle the gate on head `<SHA>` only once every required evaluation has completed and"
        " all open fresh-look findings are repaired and repair-checked",
        "resetting its latch to `not yet taken` in the execution log's closed amendment or"
        " external-change entry, checkpoint notes, or durable attempt record",
        "even if stated concisely or paraphrased",
        "that fresh look plus those repair checks are that gate's fresh evidence on the resulting"
        " head (recorded as settled on head `<SHA>`), with no continued look, no second fresh full"
        " look, and no re-opening of sibling look-again or settled look-once gates",
        "ignore any reviewer note suggesting another review round",
    ),
    ("manifest-dev", "do/references/LOG.md"): (
        "per required fresh-look evaluation (per dimension on a multi-dimension gate, or per gate"
        " for a single reviewer) — not yet taken, fresh look taken with repairs open, or fresh"
        " look and repair checks settled on head",
        "Only a completed fresh full look (`PASS` or `FAIL`) spends that evaluation's latch",
        "after `FAIL` and before starting any repair edit or commit",
        "only once every required evaluation has completed and all open fresh-look findings are"
        " repaired and repair-checked",
        "whether repairs are open or settled",
        "resetting their fresh-look latch to `not yet taken` for the new work",
        "Record the same latch reset when an external Manifest edit adds work extending a"
        " look-again gate's subject.",
    ),
    ("manifest-dev", "ticket-up/references/AUTOMATED_EXECUTION.md"): (
        "per required fresh-look evaluation (per dimension on a multi-dimension gate, or per gate"
        " for a single reviewer: not yet taken, fresh look taken with repairs open — recorded"
        " after FAIL and before repair edits — or fresh look and repair checks settled on head"
        " `<SHA>`, with BLOCKED or aborted runs leaving only that evaluation not yet taken",
        "the latch resetting to not yet taken when a work-adding amendment, Landing steps 3–4"
        " new work, a trusted revision request under Waiting and acceptance, or a Ticket reopen"
        " extends the gate's subject",
    ),
    ("manifest-dev-tools", "babysit-pr/SKILL.md"): (
        "unless the change is only a repair covered by a completed look-once or single-fresh-look"
        " ending in the gate's Evidence (not work added afterward)",
    ),
    ("manifest-dev", "review-code/SKILL.md"): (
        "never advise, instruct or remind the caller to launch another review round or fresh full"
        " look",
    ),
    ("manifest-dev", "review-code/references/code-bugs.md"): (
        "bounded, when an accepted contract is supplied, by what that contract and its operating"
        " model owe (Actionability Filter #5)",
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
