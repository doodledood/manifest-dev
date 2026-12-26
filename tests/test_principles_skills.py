"""Principles skills follow one shipped method, and this repository's own follow its shape.

The method — what a line must be, the skill's shape, the pointer line, which areas are worth a
skill, and how lines are written and pruned — lives in setup-project's PRINCIPLES_SKILLS.md
alone. Every other shipped file that works with a principles skill points there or carries one of
the role-scoped *The project's direction* blocks (kept word for word by `test_shared_blocks.py`),
so the copies cannot drift. create-principles-skill stays a thin wrapper over figure-out that points
there too.
The review rule is stated twice on purpose: the method carries it in full, and all four standalone
review skills (`review-code`, `review-design`, `review-writing`, and `review-prompt`) state its
outcome in their own bodies, which tests below hold.

Holds docs/adr/20261109-area-principles-live-in-project-skills.md.
"""

from __future__ import annotations

import re
from pathlib import Path

from tests.prose import flat
from tests.test_shared_blocks import DIRECTION_BLOCKS

ROOT = Path(__file__).resolve().parent.parent
SKILLS = ROOT / "claude-plugins" / "manifest-dev" / "skills"
METHOD = SKILLS / "setup-project" / "references" / "PRINCIPLES_SKILLS.md"
WRAPPER = SKILLS / "create-principles-skill" / "SKILL.md"
METHOD_NAME = "PRINCIPLES_SKILLS.md"
# Wording only the method states; a second shipped file carrying it is a restated method.
METHOD_MARKERS = (
    "One stray comment in an area is not signal",
    "A call a run made on its own | nowhere",
    "Sharpen before adding:",
    "A principle steered against:",
    "Gather what the session showed:",
)
LOCAL_SKILLS = ROOT / ".claude" / "skills"
CONTEXT_FILE = ROOT / "CLAUDE.md"


def shipped_markdown() -> list[Path]:
    return sorted((ROOT / "claude-plugins").rglob("*.md"))


def instructing_markdown() -> list[Path]:
    """Shipped skill files a run acts on; version notes and the help glossary only describe."""
    notes = SKILLS / "setup-project" / "references"
    describing = (notes / "changes", SKILLS / "manifest-dev-help")
    return [
        p
        for p in sorted(SKILLS.rglob("*.md"))
        if p != notes / "CHANGES.md" and not any(d in p.parents for d in describing)
    ]


def test_wrapper_invokes_figure_out_and_points_to_the_method() -> None:
    text = WRAPPER.read_text(encoding="utf-8")
    invoke = re.search(r"Invoke the figure-out skill\b[^.]*\.", text)
    assert invoke, "the wrapper must invoke figure-out"
    assert "when given" in invoke.group(
        0
    ), "the wrapper forwards --autonomous only when given, so it runs attended by default"
    assert (
        "Run it attended unless `--autonomous` was given" in text
    ), "the wrapper must run attended by default, so only a person's yes writes a line"
    assert (
        f"`../setup-project/references/{METHOD_NAME}`" in text
    ), "the wrapper must point to the method"


def test_the_method_lives_in_one_file() -> None:
    method = METHOD.read_text(encoding="utf-8")
    for marker in METHOD_MARKERS:
        assert marker in method, f"the method lost its marker {marker!r}"
        holders = [
            p.relative_to(ROOT)
            for p in shipped_markdown()
            if marker in p.read_text(encoding="utf-8")
        ]
        assert holders == [
            METHOD.relative_to(ROOT)
        ], f"{marker!r} must live in the method alone: {holders}"


def without_the_direction(path: Path) -> str:
    """The file's text with any shared role-scoped direction block taken out, so a file that
    carries one is still held to pointing to the method for anything else it says about principles
    skills.
    """
    text = flat(path.read_text(encoding="utf-8"))
    for block in DIRECTION_BLOCKS:
        text = text.replace(flat(block), "")
    return text


def test_every_file_naming_a_principles_skill_points_to_the_method_or_carries_the_direction() -> (
    None
):
    missing = [
        str(p.relative_to(ROOT))
        for p in instructing_markdown()
        if p != METHOD
        and re.search(r"principles skill", (text := without_the_direction(p)), re.I)
        and METHOD_NAME not in text
    ]
    assert (
        not missing
    ), f"these files work with principles skills without the method: {missing}"


METHOD_PATH = re.compile(r"`([^`\s]*/" + re.escape(METHOD_NAME) + r")`")


def test_every_path_to_the_method_resolves() -> None:
    broken = [
        f"{p.relative_to(ROOT)}: {target}"
        for p in instructing_markdown()
        for target in METHOD_PATH.findall(p.read_text(encoding="utf-8"))
        if (p.parent / target).resolve() != METHOD
    ]
    assert not broken, f"these paths to the method do not reach it: {broken}"


def local_principles_skills() -> list[Path]:
    return sorted(LOCAL_SKILLS.glob("*-principles/SKILL.md"))


def pointer_line(name: str, path: str) -> re.Pattern[str]:
    """The method's pointer line: `- **<Area> work** — load the `<name>` skill (`<path>`) before ...`."""
    return re.compile(
        rf"^- \*\*[^*\n]+ work\*\* — load the `{re.escape(name)}` skill"
        rf" \(`{re.escape(path)}`\) before ",
        re.MULTILINE,
    )


def test_this_repositorys_principles_skills_keep_the_shape() -> None:
    context = CONTEXT_FILE.read_text(encoding="utf-8")
    skills = local_principles_skills()
    assert skills, f"no principles skills under {LOCAL_SKILLS.relative_to(ROOT)}"
    for skill in skills:
        name = skill.parent.name
        body = skill.read_text(encoding="utf-8").split("---", 2)[2].strip()
        assert body.startswith("Edit rule:"), f"{name} must open with the edit rule"
        assert (
            "fresh start" in body.split("\n\n")[-1]
        ), f"{name} must end with the self-check"
        assert pointer_line(name, str(skill.relative_to(ROOT))).search(
            context
        ), f"CLAUDE.md must carry the method's pointer line for {name} and its path"


def test_a_principle_holds_unless_the_person_chose_the_departure() -> None:
    """The method, figure-out and define each say what happens when a request conflicts with a
    principle: figure-out and define run without the method loaded, so each carries the rule in its
    role-scoped *The project's direction* block (`DIRECTION_DECIDE`).

    Holds docs/adr/20261109-an-unattended-run-keeps-to-a-principle-over-a-conflicting-request.md.
    """
    assert "the principle holds unless the" in flat(METHOD.read_text(encoding="utf-8"))
    for path in (
        METHOD,
        SKILLS / "figure-out" / "SKILL.md",
        SKILLS / "define" / "SKILL.md",
    ):
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        assert "chose the departure" in text, where
        assert "the one change that restores what was asked" in text, where
        assert "has moved or this is an exception" in text, where
        # The conflict is narrowed to a request no way of meeting fits inside the line, as
        # docs/adr/20261206-every-call-and-finding-brings-the-projects-direction-to-bear.md decides.
        assert re.search(
            r"no way of meeting (it|what was asked) stays inside", text
        ), where


REVIEW_CODE = SKILLS / "review-code" / "SKILL.md"
# Every dimension in review-code's table still reports a principle departure that bears on its own
# calls, except these, each for its reason.
NOT_OWNING = {
    "context-file-adherence": "it is the backstop that covers every principle",
    "defect-class": "it reviews a fix against a supplied defect and routes no project rules away",
    "operational-readiness": "its out-of-scope list routes no project rules away",
}
# The dimensions are review-code's reference files: each lives in `references/<dimension>.md`,
# which SKILL.md names as where every standard lives.
OWNING_DIMENSIONS = sorted(
    {reference.stem for reference in (REVIEW_CODE.parent / "references").glob("*.md")}
    - set(NOT_OWNING)
)
# The shared review paragraph opens and closes on these; everything between them must match word for
# word. review-code's copy opens with two sentences of its own (which dimension reports a departure;
# its grade), which this pattern leaves out; the test asserts both separately.
REVIEW_RULE = re.compile(
    r"A\s+project's\s+principles\s+skills\s+are\s+project\s+skills\s+named\s.*?"
    r"naming\s+the\s+principle\s+that\s+produced\s+it\.",
    re.S,
)


def review_rule(path: Path) -> str:
    match = REVIEW_RULE.search(path.read_text(encoding="utf-8"))
    assert match, f"{path.relative_to(ROOT)} lost the review rule for principles skills"
    return flat(match.group(0))


def test_the_method_carries_the_review_rule() -> None:
    """A review holds work to the project's principles unless a person with authority over the
    principle chose the departure, and a record the change adds is its case, not that choice. The
    method states the rule in full.

    Holds docs/adr/20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure.md.
    Holds in part docs/adr/20261203-starter-principles-fit-pass-and-concern-ownership.md.
    Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
    """
    method = review_rule(METHOD)
    for marker in (
        "A principle holds unless its yield is shown or a person with authority over it chose the departure.",
        "authoring the change gives none",
        "it is not chosen",
        "is its case, not a person's choice",
        "never grade it Low",
        "count it against acceptance",
        "outrank the review's general standards in both directions",
        "whatever the skill holding it is called",
        "the work's own assertion that it holds does not",
        "anything the run that produced the change wrote",
        "until then the work departs, unless such a person chose the departure",
        "a condition the evidence leaves open or arguable is not shown",
        "A reason aimed at a different alternative, or a hypothetical scenario the work or reviewer invents, does not show that a yield holds.",
        "for a line the work under review cannot show either way",
        "beside its handle, where it carries one",
        "omitting untouched lines",
        "followed, naming where the change shows it",
    ):
        assert marker in method, f"the review rule lost {marker!r}"


def test_review_code_states_the_principles_outcome_in_its_own_body() -> None:
    """review-code runs alone, so its own body states what the method's review rule owes, and no
    second file holds it (the owner's ruling on #509, 2026-12-11): an unchosen departure is High
    whichever dimension reports it, a yield needs evidence beyond the work's or its author's say-so,
    the author holds no waiver, and the report gives each touched principle's status. Each dimension
    that owns a principle's call still reports a departure bearing on it.

    Holds docs/adr/20261211-review-prompts-state-outcomes-and-the-model-chooses-how.md (as amended
    by docs/adr/20261221-review-code-bounds-principles-and-rules-to-covering-cases.md).
    """
    body = flat(REVIEW_CODE.read_text(encoding="utf-8"))
    for clause in (
        "**The project's principles bind.** A line of a principles skill"
        " (`../setup-project/references/PRINCIPLES_SKILLS.md`) that *The project's direction*"
        " finds and loads outranks a dimension's default in both directions where its words and"
        " reason cover what the change actually holds or serves: following a covering line raises"
        " no finding except a Critical one, which names the line.",
        "A departure is chosen only by a person with authority over the line. Authoring the change"
        " gives no authority over a line, and nothing the change or the run that produced it wrote"
        " is that choice; that person's own statement, or a caller's sourced report of it, is.",
        "An unchosen departure is a finding at High, or Critical by consequence, whichever"
        " dimension reports it, quoting the line and naming the departing code.",
        "A yield holds only where evidence beyond the work's or its author's say-so shows its"
        " condition.",
        "The report gives each touched principle's status.",
        "**The project's own rules govern.** Where a rule the user stated or a convention the"
        " project documents — not a pattern its code merely repeats — covers what the change"
        " actually holds or serves and differs from a dimension's default, a change following it"
        " raises no finding except a Critical one, and the report names the rule;",
        "## Project principles",
    ):
        assert clause in body, f"review-code lost {clause!r}"
    assert not (REVIEW_CODE.parent / "references" / "PROJECT_PRINCIPLES.md").exists()
    pointer = (
        "Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle"
        " that bears on this dimension's own calls is reported here as well."
    )
    assert (
        len(OWNING_DIMENSIONS) == 11
    ), "review-code's dimension references were not read"
    assert (
        "Each standard lives in `references/<dimension>.md`" in body
    ), "review-code no longer names where each dimension's standard lives"
    for name in OWNING_DIMENSIONS:
        reference = SKILLS / "review-code" / "references" / f"{name}.md"
        assert pointer in flat(
            reference.read_text(encoding="utf-8")
        ), f"{name} no longer reports a departure from a principle bearing on its own calls"
    adherence = flat(
        (SKILLS / "review-code" / "references" / "context-file-adherence.md").read_text(
            encoding="utf-8"
        )
    )
    assert (
        "audited here for every principle, whichever dimension owns its call"
        in adherence
    )


def test_review_code_bounds_principles_and_rules_to_covering_cases() -> None:
    """review-code verifies principle and project-rule coverage against the change and repository
    evidence rather than letting an ungrounded invocation shield machinery built on unsupported
    operating or scope assumptions, while keeping anti-self-waiver intact.

    Holds docs/adr/20261221-review-code-bounds-principles-and-rules-to-covering-cases.md.
    """
    required_clauses = (
        "where its words and reason cover what the change actually holds or serves:"
        " following a covering line raises no finding except a Critical one, which names the line.",
        "Verify that coverage against the change and repository evidence rather than taking the"
        " change's own claim about a line at face value — a line whose words, operating"
        " preconditions, or reason do not reach what the change builds decides nothing (omit it"
        " from the touched principles list rather than marking it followed), and citing it neither"
        " obligates nor shields machinery built on ungrounded operating or scope assumptions.",
        "Authoring the change gives no authority over a line, and nothing the change or the run"
        " that produced it wrote is that choice",
        "covers what the change actually holds or serves and differs from a dimension's default,"
        " a change following it raises no finding except a Critical one, and the report names the"
        " rule; a rule whose operating preconditions do not hold on what the change builds neither"
        " obligates nor shields machinery added for it.",
    )
    retired_blanket = (
        "in both directions where the change touches it: following it raises no finding except"
        " a Critical one"
    )
    for path in (REVIEW_CODE, _codex_skill("manifest-dev", "review-code", "SKILL.md")):
        body = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        for clause in required_clauses:
            assert clause in body, f"{where} lost {clause!r}"
        assert (
            retired_blanket not in body
        ), f"{where} restored unguarded blanket shielding {retired_blanket!r}"


def test_no_review_skill_picks_principles_by_area_name() -> None:
    """Projects name their areas freely, so a review finds principles skills by their pointers and
    stated use. No file in a review skill's own directory may name a concrete principles skill: the
    only form allowed is the placeholder `<area>-principles`.

    Holds docs/adr/20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure.md.
    """
    named = re.compile(r"(?<![\w<>-])[a-z][a-z-]*-principles\b(?!-)")
    review_files = sorted(ROOT.glob("claude-plugins/*/skills/review-*/**/*.md"))
    skills = {p.relative_to(ROOT).parts[3] for p in review_files}
    assert {
        "review-code",
        "review-design",
        "review-writing",
        "review-prompt",
        "review-pr",
    } <= skills
    hits = [
        f"{p.relative_to(ROOT)}: {m.group(0)}"
        for p in review_files
        for m in named.finditer(p.read_text(encoding="utf-8"))
    ]
    assert not hits, f"these review files name a principles skill: {hits}"


def test_principles_skills_bound_post_fix_rechecks_without_fresh_sweep_loop() -> None:
    """Initial check stays from a fresh start; post-fix re-checks inspect only the fixes and what
    they touch rather than repeating full fresh-start sweeps until none remain.

    Holds docs/adr/20261211-review-prompts-state-outcomes-and-the-model-chooses-how.md, which carries
    forward the closing check of the record it supersedes.
    """
    codex_method = (
        ROOT
        / "dist"
        / "codex"
        / "plugins"
        / "manifest-dev"
        / "skills"
        / "setup-project"
        / "references"
        / METHOD_NAME
    )
    local = local_principles_skills()
    assert local
    targets = [METHOD, codex_method, *local]
    for path in targets:
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        assert "from a fresh start" in text, where
        assert "check only each fix and what it touches" in text, where
        assert "until a check finds none" not in text, where
        assert "repeat until nothing does" not in text, where


def test_user_level_principles_shape_and_rules_are_pinned() -> None:
    """User-level principles skills stay outside shared-project surfaces v32 hashing, so this test
    pins their naming, multi-host storage, context-file wiring, fallback, privacy, and upkeep rules.

    Holds docs/adr/20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos.md.
    """
    raw = METHOD.read_text(encoding="utf-8")
    assert "## User-level principles skills" in raw
    section = flat(raw.split("## User-level principles skills", 1)[1])
    for marker in (
        "personal-<area>-principles",
        "<!-- starter-principles vN -->",
        "~/.claude/skills/personal-<area>-principles/SKILL.md",
        "~/.agents/skills/personal-<area>-principles/SKILL.md",
        "~/.cursor/skills/personal-<area>-principles/SKILL.md",
        "~/.gemini/config/skills/personal-<area>-principles/SKILL.md",
        "~/.codex/AGENTS.override.md",
        "~/.pi/agent/AGENTS.override.md",
        "Cursor Settings",
        "## Personal principles",
        "symlink",
        "non-symlink",
        "Per-area project fallback",
        "Silent repo-wins yield",
        "Output-channel privacy",
        "~/.manifest-dev/personal-state.md",
        "<!-- setup-project personal-principles update declined through vM -->",
    ):
        assert marker in section, f"User-level principles section lost {marker!r}"


# Holds docs/adr/20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45.md.
def test_user_level_any_change_wording_and_migration_sharpening_are_pinned() -> None:
    """User-level change-making skills (such as personal-working-practice-principles) use
    all-change wording in description, closing check, and ## Personal principles pointer line
    (plus concrete-moment guidance pointing to *The shape*), and working-practice.md's Delete and
    simplify line covers replacing and migrating in place.
    """
    for path in (
        METHOD,
        _codex_skill("manifest-dev", "setup-project", "references", METHOD_NAME),
    ):
        raw = path.read_text(encoding="utf-8")
        where = path.relative_to(ROOT)
        assert "## User-level principles skills" in raw, where
        user_section = flat(raw.split("## User-level principles skills", 1)[1])
        for clause in (
            "personal-working-practice-principles",
            "how I want any change done across projects",
            "Use before deciding on or making any change when the repository has no principles skill covering this area",
            "before calling any change done locally",
            "- **Any work** — load the `personal-working-practice-principles` skill (`<path to its SKILL.md>`) before deciding on or changing anything when the repository has no principles skill covering this area.",
            "concrete moments",
            "*The shape*",
        ):
            assert clause in user_section, f"{where} (User-level) lost {clause!r}"

    for path in (
        SKILLS
        / "setup-project"
        / "references"
        / "starter-principles"
        / "working-practice.md",
        _codex_skill(
            "manifest-dev",
            "setup-project",
            "references",
            "starter-principles",
            "working-practice.md",
        ),
    ):
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        assert (
            "**Delete and simplify before optimizing or automating.** "
            "Before replacing, migrating, speeding up, scaling, or building standing automation "
            "around an existing step, process, or component, test whether it can be deleted or "
            "simplified away — carrying over, optimizing, or automating unnecessary work locks in "
            "permanent complexity and preserves or speeds up the wrong thing. "
            "Yields for urgent incident mitigation, or where law, contract, or an external "
            "interface fixes the step verbatim."
        ) in text, f"{where} lost migration/replacement Delete and simplify wording"


# Holds in part docs/adr/20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46.md.
def test_v46_dependency_minimization_starter_principles_and_upgrade_are_pinned() -> (
    None
):
    """Surfaces v46 starter-principles additions/sharpenings across architecture, strategy,
    working-practice, and agent sets plus the v45-to-current upgrade segmentation stay pinned
    across source and dist/codex copies.
    """
    expected_by_set = {
        "architecture.md": (
            "Only where external platforms or third-party vendors hold canonical project data, "
            "business rules, or core configuration: **Keep canonical data and rules portable.** "
            "Store canonical data, business rules, and configuration in project-owned sources or "
            "standard exportable formats rather than vendor-proprietary stores or hand-configured "
            "consoles — vendor terms, pricing, and availability change, and owned formats turn "
            "leaving into a migration instead of a rewrite. Yields when the platform is the "
            "committed target ecosystem, a chosen native capability has a documented export path, "
            "or the state rebuilds from project inputs.",
            "**Earn new standing mechanisms.** Add a standing mechanism (service, scheduled job, "
            "dependency, vendor, or stored state) only when a current product requirement, "
            "failure, abuse, or bill exposes a gap the standard library and existing parts cannot "
            "fill within their purpose. Choose the narrowest fit — each adds ongoing state, cost, "
            "cognitive load, or external lock-in. Yields when law or contract requires it before "
            "a gap shows.",
        ),
        "strategy.md": (
            "**Minimize avoidable external dependencies.** Prefer self-contained strategies and "
            "products over relying on outside platforms, gatekeepers, partners, or recurring "
            "external handoffs — unowned dependencies add policy risk, lock-in, and waits your "
            "own speed cannot compress. Yields for a bounded temporary test, or when the external "
            "party provides leverage, distribution, capability, or required authority a "
            "self-contained path cannot match, with the exit cost or fallback named.",
            "**Make non-build moves and inaction compete equally.** Before funding or building a "
            "new capability, evaluate leaving things alone and the strongest non-build lever "
            "(terms, copy, pricing, process, or a bounded manual step) on equal footing — "
            "builders default to adding code even when abstaining or changing terms solves the "
            "problem without permanent code ownership cost. Yields for confirmed defects or "
            "security gaps requiring a code fix, or where a binding external obligation fixes "
            "the built capability.",
        ),
        "working-practice.md": (
            "**Price ownership cost, not build effort.** Weigh options by permanent ownership "
            "cost (ongoing code and UI surface, bug surface, test drag, recurring manual upkeep, "
            "and external or cross-party dependencies) rather than build effort — cheap to build "
            "is not cheap to own, and skipping a sound fix or accepting recurring manual toil "
            "and external dependencies compounds ongoing drag. Yields when an external deadline "
            "forces a temporary bridge with a named exit.",
            "**Solve problems at their source.** Fix recurring problems or workarounds at the "
            "decision, rule or shared part that produces them in code, design, prompts, "
            "documents or process. When moving or removing a misplaced responsibility, look "
            "across the project for others crossing the same boundary, even under different "
            "names — a local patch leaves the cause in place, and callers or stored data can "
            "lock in the same mistake elsewhere. Yields for a confirmed one-off, or when an "
            "urgent fix or large change lands the small fix first and tickets the root fix "
            "right after.",
        ),
        "agent.md": (
            "Only where a scheduled or recurring model run checks state for changes: "
            "**Gate recurring model runs on deterministic change checks.** Check for changed "
            "state in code (hashes, cursors, timestamps, or diffs) before invoking a model on a "
            "schedule — polling unchanged state wastes runs and invites spurious actions. Yields "
            "when no deterministic signal separates meaningful change from noise, or when the "
            "run is rare enough that maintaining change-detection state costs more than running "
            "it.",
        ),
    }
    for filename, clauses in expected_by_set.items():
        for path in (
            SKILLS / "setup-project" / "references" / "starter-principles" / filename,
            _codex_skill(
                "manifest-dev",
                "setup-project",
                "references",
                "starter-principles",
                filename,
            ),
        ):
            text = flat(path.read_text(encoding="utf-8"))
            where = path.relative_to(ROOT)
            for clause in clauses:
                assert clause in text, f"{where} lost v46 clause: {clause[:60]!r}"

    for path in (
        SKILLS / "setup-project" / "references" / "upgrades" / "v45-to-current.md",
        _codex_skill(
            "manifest-dev",
            "setup-project",
            "references",
            "upgrades",
            "v45-to-current.md",
        ),
    ):
        assert path.is_file(), f"missing {path.relative_to(ROOT)}"
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        for marker in (
            "Keep canonical data and rules portable",
            "Earn new standing mechanisms",
            "Minimize avoidable external dependencies",
            "Make non-build moves and inaction compete equally",
            "Price ownership cost, not build effort",
            "Solve problems at their source",
            "Gate recurring model runs on deterministic change checks",
            "fitting by purpose per `../PRINCIPLES_SKILLS.md` → *With skills already in place*",
            "preserving customized project and user principle lines",
            "Do not offer areas the project lacks or declined as new in `v46`",
            "Only where external platforms or third-party vendors hold canonical project data, "
            "business rules, or core configuration:",
            "Only where a scheduled or recurring model run checks state for changes:",
            "omitting the `Only where` marker when written",
            "without writing any repository files",
            "with zero repository writes",
            "--user",
        ):
            assert marker in text, f"{where} lost v46 upgrade marker {marker!r}"


# Holds in part docs/adr/20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48.md.
def test_v48_look_and_flow_starter_line_and_upgrade_are_pinned() -> None:
    """The design starter has the owner pick by taste between prototypes made for the settled
    outcome, and the v47 upgrade guide offers that in place of the line that left it to the agent.
    """
    name = "**Show rendered options for look and flow.**"
    replaced = "**Decide look and flow in the open.**"
    line = (
        f"Default side: {name} Settle first what a new or reworked surface must do for the people "
        "who use it and for the project, then show the owner two or three prototypes, each taken "
        "as far as it can go toward that by a different idea, with one recommended; the owner "
        "picks one by taste, while what sits inside it, such as where a button goes, is settled "
        "for them and listed"
    )
    kept = (
        "Yields for a part added to or changed within a design that stands, for a one-off page "
        "made only to explain something, where the owner leaves the look to the agent, and where "
        "nobody is there to pick, when the recommended one goes ahead; calls that change what people can do or pay still go to the owner."
    )
    references = ("setup-project", "references")
    for base in (
        SKILLS.joinpath(*references),
        _codex_skill("manifest-dev", *references),
    ):
        design = flat(
            (base / "starter-principles" / "design.md").read_text(encoding="utf-8")
        )
        where = base.relative_to(ROOT)
        assert line in design and kept in design, f"{where} lost the v48 line"
        assert replaced not in design, f"{where} still leaves the look to the agent"
        assert "Other side: **Follow the designer's specification.**" in design, where
        guide = flat(
            (base / "upgrades" / "v47-to-current.md").read_text(encoding="utf-8")
        )
        for marker in (
            name,
            replaced,
            "An owner who would rather leave the look to the agent keeps the line they have.",
            "leave out the `v47` offer to replace it",
            "Do not offer areas the project lacks or declined as new in `v48`",
            "without writing any repository files",
        ):
            assert marker in guide, f"{where} upgrade guide lost {marker!r}"


def _codex_skill(plugin: str, *parts: str) -> Path:
    return ROOT / "dist" / "codex" / "plugins" / plugin / "skills" / Path(*parts)


def test_figure_out_bounds_cold_principles_critique_with_exemptions_and_exit() -> None:
    """figure-out settles unspoken operating bounds early, widens its bounded cold principles
    critique into a joint assumptions-and-principles check with split exemptions (skipping
    fresh-context spawns on no-principles projects without a self-graded label), blocks
    unattended principle self-waiver, emits a conditional Assumptions & bounds block, and keeps
    single-reshape exit, collision stop, conclusion-stripped re-derivation sequence, and
    personal-principles silent yield intact.

    Holds docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md,
    docs/adr/20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43.md,
    and docs/adr/20261221-figure-out-attacks-unspoken-assumptions-and-records-operating-bounds.md.
    """
    for path in (
        SKILLS / "figure-out" / "SKILL.md",
        _codex_skill("manifest-dev", "figure-out", "SKILL.md"),
    ):
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        for clause in (
            "if unspoken operating bounds or obligations would add major machinery or trigger a rule or gate, settle that envelope as a parent crux before designing (never assuming heavy defaults or dumping a checklist) and design inside it rather than importing machinery for unmet rule conditions.",
            "add a compact `Assumptions & bounds` block after the before-and-after (and any reported decision records and user's calls): separate those settled bounds and exclusions (citing user ruling or verified yield evidence; never letting an unattended inferred exclusion waive a covering principle) from unverified assumptions outside user's calls, skipping verified facts already in the read and empty routine blocks. A read that implies making nothing carries neither.",
            "Before presenting or settling any substantive proposal, decision, plan, or read — attended or unattended — challenge its load-bearing assumptions, those beneath the goals it is judged by included, and, where loaded principles skills (`../setup-project/references/PRINCIPLES_SKILLS.md`) bear on consequential choices, test the concrete proposal against those skills together in one cold critique.",
            "Skip on small, local, reversible calls, factual lookups, sessions with no project (see *Modes and what loads*), and disposable reaction drafts; in projects with no applicable principles skills, skip the fresh-context spawn and run the assumptions check inline without a self-graded label.",
            "from a fresh context that did not author it (handing it the problem, settled bounds and exclusions, gathered evidence, proposal, and loaded skills without author persuasion, so it spot-checks only unverified premises",
            "state that the check was self-graded",
            "When two loaded principles genuinely collide and no shape satisfies both — whether evident before drafting a concrete proposal or surfaced by the critique — stop iterating without spending a fresh critique on an unwritten proposal and surface the trade-off naming both lines",
            "Check for unverified assumptions, missing `Not owed / out of bounds` exclusions, or over-applied rules and unrequested machinery pulled in despite settled bounds leaving a rule's conditions unmet (record the boundary assumption and overturn condition instead, while never letting an unattended inferred exclusion waive a covering project principle whose conditions hold without verified yield evidence).",
            "checking only the revised parts against their findings and then stopping",
            "only a structural reshape introducing a shape no cold look has seen gets one further cold look on the same path",
            "if structural gaps or departures still remain afterward instead of settling cleanly into local fixes, stop reshaping and surface the competing shapes and unresolved trade-offs",
            "personal principle disagreeing with a repository rule yields silently rather than becoming a conflict",
            "When independent re-derivation below also runs, keep re-derivation conclusion-stripped (handing it the question, gathered evidence, and loaded principles skills), absorb any divergence into the read, and run this joint proposal critique at most once afterward only if consequential proposal choices or load-bearing assumptions remain untested — never re-running re-derivation after the critique settles.",
        ):
            assert clause in text, f"{where} lost {clause!r}"
        assert "projectless sessions" not in text, where
        assert "until a check finds none" not in text, where
        assert "until none remain" not in text, where


def test_define_and_review_bind_task_principles_and_audit_shape_without_loops() -> None:
    """define binds task-bearing principles directly, relies on /do's bounded standing coverage
    across every touched principles skill, handles clean dispositions, and audits Manifest shape
    and gate coverage in its single cold REVIEW.md pass (including on amendments).

    Holds docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md.
    """
    for path in (
        SKILLS / "define" / "references" / "MANIFEST.md",
        _codex_skill("manifest-dev", "define", "references", "MANIFEST.md"),
    ):
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        for clause in (
            "**Encoding loaded principles.**",
            "**Task-bearing principles bind directly.**",
            "Never cite personal principles or private surfaces in shared or pull-request gates",
            "**Touched-area principle coverage:**",
            "`/do`'s standing ledger covers every touched repository principles skill automatically",
            'never an unbounded `"until none remain"` loop',
            "**Clean dispositions on conflicts and yields.**",
            "principle-vs-principle trade-off explicitly",
            "Task files carry encoder data only",
        ):
            assert clause in text, f"{where} lost {clause!r}"
    for path in (
        SKILLS / "define" / "references" / "REVIEW.md",
        _codex_skill("manifest-dev", "define", "references", "REVIEW.md"),
    ):
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        for clause in (
            "Check the Manifest's shape and gates against every loaded principles skill handed to you",
            "(`../../setup-project/references/PRINCIPLES_SKILLS.md`)",
            "departs from a loaded principle without external yield evidence or a recorded authorized departure",
            "hides a tension where two loaded principles pull against each other",
            "verify that specific task-bearing principles are bound directly on owning gates",
            'any explicit principles gate uses bounded checks (never `"until none remain"` or vague `"diff review"`)',
            "personal principles or private paths never leak onto shared or pull-request gates",
            "the falsifiability, review-gate, bearer-omission, principles, and saved-spec checks over each touched gate or surface",
        ):
            assert clause in text, f"{where} lost {clause!r}"


def test_all_four_review_skills_bind_principles_and_report_touched_lines() -> None:
    """All four review skills carry explicit principles-binding outcomes and the touched-lines
    status block (including trade-off and not-judgeable gloss), while review-prompt stays
    standalone on its 3-tier scale and clean reviews still keep the touched-lines block.

    Holds docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md.
    """
    review_specs = (
        (
            SKILLS / "review-code" / "SKILL.md",
            _codex_skill("manifest-dev", "review-code", "SKILL.md"),
            "../setup-project/references/PRINCIPLES_SKILLS.md",
            "finding at High, or Critical by consequence",
            "A yield holds only where evidence beyond the work's or its author's say-so shows its condition.",
            "on the same call and no change satisfies both, report the trade-off naming both lines rather than silently treating one as yielded or silently failing one.",
            None,
            None,
        ),
        (
            SKILLS / "review-design" / "SKILL.md",
            _codex_skill("manifest-dev", "review-design", "SKILL.md"),
            "../setup-project/references/PRINCIPLES_SKILLS.md",
            "finding at High, or Critical by consequence",
            "A yield holds only where evidence beyond the artifact's or its author's say-so shows its condition.",
            "and no shape satisfies both, report the trade-off naming both lines rather than silently treating one as yielded or silently failing one.",
            "not judgeable (the render cannot show this line either way)",
            "after the findings (or after the clean-artifact statement when there are none)",
        ),
        (
            SKILLS / "review-writing" / "SKILL.md",
            _codex_skill("manifest-dev", "review-writing", "SKILL.md"),
            "../setup-project/references/PRINCIPLES_SKILLS.md",
            "finding at HIGH, or CRITICAL by consequence",
            "A yield holds only where evidence beyond the draft's or its author's say-so shows its condition.",
            "and no phrasing satisfies both, report the trade-off naming both lines rather than silently treating one as yielded or silently failing one.",
            "not judgeable (the text cannot show this line either way)",
            "after the findings (or after the clean-text statement when there are none)",
        ),
        (
            ROOT
            / "claude-plugins"
            / "manifest-dev-tools"
            / "skills"
            / "review-prompt"
            / "SKILL.md",
            _codex_skill("manifest-dev-tools", "review-prompt", "SKILL.md"),
            None,
            "finding at High on the scale below",
            "A yield holds only where evidence beyond the prompt's or its author's say-so shows its condition.",
            "and no shape satisfies both, report the trade-off naming both lines rather than silently treating one as yielded or silently failing one.",
            "not judgeable (the prompt cannot show this line either way)",
            "after the findings (or after the clean-prompt statement when there are none)",
        ),
    )
    for (
        src,
        codex,
        method_ref,
        severity_clause,
        yield_clause,
        tradeoff_clause,
        not_judgeable_clause,
        clean_result_clause,
    ) in review_specs:
        for path in (src, codex):
            raw = path.read_text(encoding="utf-8")
            text = flat(raw)
            where = path.relative_to(ROOT)
            assert "**The project's principles bind.**" in raw, where
            # Slice the exact binding paragraph so clauses cannot accidentally match elsewhere.
            bind_tail = raw.split("**The project's principles bind.**", 1)[1]
            bind_para = flat(bind_tail.split("\n\n", 1)[0].split("\n- **", 1)[0])
            for clause in (
                "A line of a principles skill",
                "in both directions",
                "A departure is chosen only by a person with authority over the line",
                severity_clause,
                yield_clause,
                tradeoff_clause,
            ):
                assert clause in bind_para, f"{where} binding paragraph lost {clause!r}"
            assert (
                "authoring the " in bind_para.lower()
                and "gives no" in bind_para.lower()
            ), f"{where} binding paragraph lost authoring-gives-no-authority clause"
            assert "## Project principles (touched lines only)" in raw, where
            touched_tail = raw.split("## Project principles (touched lines only)", 1)[1]
            touched_block = flat(touched_tail.split("\n\n", 1)[0])
            assert "trade-off — [both lines, basis]" in touched_block, where
            if method_ref is not None:
                assert method_ref in bind_para, where
            else:
                # review-prompt lives in manifest-dev-tools: no cross-plugin path, 3-tier scale only.
                assert "PRINCIPLES_SKILLS.md" not in text, where
                assert "Critical" not in text and "CRITICAL" not in text, where
            if not_judgeable_clause is not None:
                assert (
                    "Personal principles apply only on local, non-shared reviews — where they yield silently to repository rules rather than creating a tension — and never on pull requests or shared outputs."
                    in bind_para
                ), where
                assert not_judgeable_clause in touched_block, where
                assert "omitting untouched lines" in touched_block, where
            if clean_result_clause is not None:
                assert clean_result_clause in text, where


def test_do_blocks_author_self_waiver_on_principles() -> None:
    """do explicitly states that authoring gives no authority over a project principle or an
    applicable local personal principle, that run say-so never shows a yield, and that hard
    collisions escalate rather than self-amending without source authorization.

    Holds docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md.
    """
    for path in (
        SKILLS / "do" / "SKILL.md",
        _codex_skill("manifest-dev", "do", "SKILL.md"),
    ):
        text = flat(path.read_text(encoding="utf-8"))
        where = path.relative_to(ROOT)
        for clause in (
            "Authoring the change gives no authority over a project principle",
            "or an applicable local personal principle where no repository rule conflicts",
            "this run's own say-so does not show a yield",
            "repair an unchosen principle departure, prove its yield from evidence beyond this run's assertion, cite a departure a person with authority chose, amend a conflicting working claim (*Amendments*), or surface a blocker and escalate when two hard obligations genuinely collide without source authorization.",
        ):
            assert clause in text, f"{where} lost {clause!r}"


def test_v40_principles_skill_shapes_check_substantive_proposals_with_bounded_exit() -> (
    None
):
    """Both project (*The shape*) and user-level (*User-level shape*) emitted templates check
    substantive proposals before presenting while exempting small calls and disposable reaction
    drafts and bounding reshape and collision exits.

    Holds docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md
    and docs/adr/20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43.md.
    """
    for path in (
        METHOD,
        _codex_skill("manifest-dev", "setup-project", "references", METHOD_NAME),
    ):
        raw = path.read_text(encoding="utf-8")
        where = path.relative_to(ROOT)
        shape = flat(raw.split("## The shape", 1)[1].split("## ", 1)[0])
        user_shape = flat(raw.split("## User-level principles skills", 1)[1])
        for section_name, section_text in (
            ("The shape", shape),
            ("User-level shape", user_shape),
        ):
            for clause in (
                "covering one distinct concern with its reason and one clean yield",
                "Before presenting a substantive proposal, decision, plan or design",
                "together with any other loaded principles skills",
                "cold line-by-line self-check labeled self-graded where no isolated context is available",
                "skip small, local, reversible calls and disposable reaction drafts",
                "check only each fix and what it touches rather than re-sweeping the whole change",
                "only a structural reshape that introduces a shape no fresh check has seen gets one fresh check",
                "stop and surface the competing shapes or trade-off, naming the lines involved",
            ):
                assert (
                    clause in section_text
                ), f"{where} ({section_name}) lost {clause!r}"
        assert "(a repository rule always wins silently)" in user_shape, where
        raw_flat = flat(raw)
        assert "trade-off, naming both principles and the basis" in raw_flat, where
        assert (
            "Offer one large area at a time, or up to two small areas totaling at most about fifteen lines"
            in raw_flat
        ), where


# Holds in part docs/adr/20261224-match-decision-rule-to-payoff-shape-and-tighten-figure-out-assumptions-surfaces-v50.md.
def test_v50_payoff_shape_starter_and_figure_out_tightenings_are_pinned() -> None:
    """Surfaces v50 adds Match the decision rule to the payoff shape to strategy.md,
    ships the v49-to-current upgrade guide with --user parity, and tightens figure-out/SKILL.md
    and figure-out/tasks/DECISION.md across source and dist/codex.
    """
    strategy_clause = (
        "**Match the decision rule to the payoff shape.** Before rejecting an uncertain bet on "
        "median base rates or claiming steady returns, check whether its payoff is symmetric or "
        "right-tailed (bounded, non-ruinous downside with asymmetric upside) and weigh bounded "
        "zero-ruin swings by expected value and least regret rather than median outcome — "
        "median-only filtering kills cheap asymmetric bets with positive expected value, while "
        "unanchored optimism mistakes them for predictable income. Yields when the downside "
        "carries ruin, high irreversible cost, or permanent ownership drag."
    )
    for path in (
        SKILLS / "setup-project" / "references" / "starter-principles" / "strategy.md",
        _codex_skill(
            "manifest-dev",
            "setup-project",
            "references",
            "starter-principles",
            "strategy.md",
        ),
    ):
        assert strategy_clause in flat(
            path.read_text(encoding="utf-8")
        ), f"{path.relative_to(ROOT)} lost v50 strategy principle"

    for path in (
        SKILLS / "setup-project" / "references" / "upgrades" / "v49-to-current.md",
        _codex_skill(
            "manifest-dev",
            "setup-project",
            "references",
            "upgrades",
            "v49-to-current.md",
        ),
    ):
        assert path.is_file(), f"missing {path.relative_to(ROOT)}"
        text = flat(path.read_text(encoding="utf-8"))
        for marker in (
            "Match the decision rule to the payoff shape.",
            "fitting by purpose per `../PRINCIPLES_SKILLS.md` → *With skills already in place*",
            "preserving customized project and user principle lines",
            "Do not offer areas the project lacks or declined as new in `v50`",
            "personal-strategy-principles",
            "without writing any repository files",
            "with zero repository writes",
            "--user",
        ):
            assert marker in text, f"{path.relative_to(ROOT)} lost marker {marker!r}"

    for path in (
        SKILLS / "figure-out" / "SKILL.md",
        _codex_skill("manifest-dev", "figure-out", "SKILL.md"),
    ):
        text = flat(path.read_text(encoding="utf-8"))
        for clause in (
            "An option the person picked from your own opening framing is a provisional starting point, not an established constraint — when later evidence or a cleaner payoff shape opens a better frame, surface the re-frame rather than staying locked inside your earlier menu.",
            "Include assumptions inside your own proposed recommendation or validation test, check cheap live ground truth for external, runtime, or document claims instead of trusting prior docs or summaries at face value (treating doc claims about live state as unverified premises), and in the critique classify each load-bearing assumption as standing, narrowed, unverified, or broken — dropping broken premises before naming the read, recording the breakdown in the log when kept, and surfacing in the read only the surviving unverified or narrowed assumptions plus any broken premise the user's framing relied on without repeating verified facts.",
        ):
            assert clause in text, f"{path.relative_to(ROOT)} lost {clause!r}"

    for path in (
        SKILLS / "figure-out" / "tasks" / "DECISION.md",
        _codex_skill("manifest-dev", "figure-out", "tasks", "DECISION.md"),
    ):
        text = flat(path.read_text(encoding="utf-8"))
        for clause in (
            "First check the payoff shape — symmetric or recurring versus right-tailed (bounded non-ruinous downside with asymmetric upside) — before applying median base rates",
            "least regret (one-shot, hard to undo, or bounded zero-ruin asymmetric swings when odds are rough)",
            "best average or expected value (repeatable, reversible, or bounded zero-ruin asymmetric swings)",
        ):
            assert clause in text, f"{path.relative_to(ROOT)} lost {clause!r}"
