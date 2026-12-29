"""Property checks for user-level principles skills, output-channel privacy, and private per-repo surfaces.

Holds docs/adr/20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos.md
and docs/adr/20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key.md.
"""

from __future__ import annotations

import re
from pathlib import Path

from tests.prose import flat, section
from tests.test_shared_blocks import (
    DIRECTION_BLOCKS,
    DIRECTION_DECIDE,
    DIRECTION_REVIEW,
)

ROOT = Path(__file__).resolve().parent.parent
CORE = ROOT / "claude-plugins" / "manifest-dev" / "skills"
TOOLS = ROOT / "claude-plugins" / "manifest-dev-tools" / "skills"


def _read(path: Path) -> str:
    return flat(path.read_text(encoding="utf-8"))


def test_direction_block_triggers_the_personal_rules_and_keeps_the_privacy_boundary() -> (
    None
):
    # Holds docs/adr/20261211-personal-and-private-direction-loads-only-where-that-setup-exists.md
    # and docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md:
    # deciding and reviewing blocks carry the load trigger on facts a run already has, while the
    # output-channel privacy sentence stays inline in all three role-scoped direction blocks.
    trigger = (
        "Where a `personal-<area>-principles` skill is available, or this run has found this "
        "repository's private surfaces — its recorded mode under `~/.manifest-dev/projects/` is "
        "`private`, or a line in the user's context file names them — read *Personal and private "
        "direction* in `setup-project`'s `PRIVATE_SURFACES.md` before using either."
    )
    for role_name, block_raw in (
        ("DIRECTION_DECIDE", DIRECTION_DECIDE),
        ("DIRECTION_REVIEW", DIRECTION_REVIEW),
    ):
        assert trigger in flat(
            block_raw
        ), f"{role_name} lost PRIVATE_SURFACES.md trigger"

    for block_raw in DIRECTION_BLOCKS:
        block = flat(block_raw)
        for clause in (
            "targeting a pull request (including the author's own)",
            "enforces only repository-committed direction",
            "never cites personal principles, private per-repo surfaces, or local home-directory paths in any form",
        ):
            assert clause in block, f"direction block lost {clause!r}"
        for moved in (
            "on local, non-shared work and reviews",
            "yields silently to any rule, convention, or record the repository commits",
        ):
            assert (
                moved not in block
            ), f"direction block still carries moved rule {moved!r}"


# Holds in part docs/adr/20261211-personal-and-private-direction-loads-only-where-that-setup-exists.md.
def test_private_surfaces_carries_the_personal_fallback_and_silent_yield() -> None:
    raw = (CORE / "setup-project" / "references" / "PRIVATE_SURFACES.md").read_text(
        encoding="utf-8"
    )
    # The carriers name the section in prose the section-pointer check cannot see, so its title is
    # read from the trigger itself: renaming the heading without the trigger fails here.
    decide_title = re.search(
        r"read \*([^*]+)\* in `setup-project`'s `PRIVATE_SURFACES\.md`",
        flat(DIRECTION_DECIDE),
    )
    review_title = re.search(
        r"read \*([^*]+)\* in `setup-project`'s `PRIVATE_SURFACES\.md`",
        flat(DIRECTION_REVIEW),
    )
    assert (
        decide_title and review_title
    ), "DIRECTION_DECIDE or DIRECTION_REVIEW no longer points to PRIVATE_SURFACES.md"
    assert decide_title[1] == review_title[1]
    title = decide_title
    body = flat(section(raw, title[1]))
    for clause in (
        "For any area the project's own principles skills do not cover, load the user's matching "
        "`personal-<area>-principles` skill on local, non-shared work and reviews",
        "when the repository is in `private` mode — its `mode.md` says so (*Canonical repository "
        "key* and *Store layout and `mode.md`* say where it is) — also read the private surfaces "
        "*Zero repo writes and mixed-repo precedence* names, filling gaps only",
        "supersedes the user's for that area",
        "yields silently to any rule, convention, or record the repository commits",
        "never flagging or asking whether a personal line moved against a repo rule",
    ):
        assert clause in body, f"*{title[1]}* lost {clause!r}"
    # Every section the moved rule names exists under that name.
    for named in re.findall(r"\*([^*]+)\*", body):
        assert re.search(
            rf"^## {re.escape(named)}(?=[ \t(]|$)", raw, re.MULTILINE
        ), f"*{title[1]}* names *{named}*, which PRIVATE_SURFACES.md lacks"


def test_context_file_adherence_splits_repo_from_personal_and_excludes_personal_on_prs() -> (
    None
):
    assert not (
        CORE / "review-code" / "references" / "context-file-adherence.md"
    ).exists()
    assert not (
        CORE / "setup-project" / "references" / "HOST_CONTEXT_FILES.md"
    ).exists()
    text = _read(CORE / "review-code" / "SKILL.md")
    rule_part = text.split("**The project's own rules and context files govern.**", 1)[
        1
    ].split("- **Core defect and proof checks.**", 1)[0]

    # Personal and local files are named by what the host loads, never by a per-host path list:
    # a list goes stale with every host added or moved, and a home-directory path in the
    # repo-committed section would put personal files under pull-request review.
    for home_ref in (
        "~/",
        "~/.claude/CLAUDE.md",
        "~/.codex/AGENTS",
        "~/.config/opencode/AGENTS.md",
        "~/.pi/agent/AGENTS",
        "CLAUDE.local.md",
    ):
        assert (
            home_ref not in rule_part
        ), f"review-code/SKILL.md context-file rule names the host path {home_ref}"

    for clause in (
        "Audit repository-committed context-file **outcome rules**",
        "ignore process rules about how a developer works",
        "Split repository-committed context files from personal and local files",
        "the user-level context file and user-level `personal-<area>-principles` skills the host "
        "loads, and any project-local file the host loads beside the repository's context file "
        "without committing it",
        "ONLY on local, non-shared reviews",
        "NEVER when reviewing any pull request, including the author's own PR",
        "yields silently to any conflicting rule, convention, or record the repository commits",
        "report BLOCKED naming that ambiguity",
    ):
        assert clause in rule_part, f"review-code/SKILL.md lost {clause!r}"

    # The 6-row active-host repository context-file table lives in PRINCIPLES_SKILLS.md.
    principles_raw = (
        CORE / "setup-project" / "references" / "PRINCIPLES_SKILLS.md"
    ).read_text(encoding="utf-8")
    host_table = flat(section(principles_raw, "Active-host repository context files"))
    for host in ("Claude Code", "Codex CLI", "OpenCode", "Pi", "Cursor", "Antigravity"):
        assert host in host_table, f"Active-host table missing {host!r}"


def test_shared_output_skills_enforce_privacy_boundary() -> None:
    review_pr = _read(TOOLS / "review-pr" / "SKILL.md")
    assert "only repository-committed project direction" in review_pr
    assert "even when reviewing the author's own PR" in review_pr

    holistic = _read(TOOLS / "review-pr-holistic" / "SKILL.md")
    assert "grounded only in user-level personal principles" in holistic
    assert (
        "stripping any citation to personal principles, private per-repo records"
        in holistic
    )

    manifest_mode = _read(TOOLS / "review-pr" / "references" / "MANIFEST_MODE.md")
    assert "Output-channel privacy still holds in manifest mode" in manifest_mode
    assert "withhold any finding grounded solely in user-level" in manifest_mode
    assert "local home-directory paths in any form" in manifest_mode

    assert not (CORE / "do" / "references" / "PR_SHIPPING.md").exists()
    do_skill = _read(CORE / "do" / "SKILL.md")
    assert "personal principles, private per-repo surfaces" in do_skill
    assert "local home-directory paths" in do_skill
    pr_lifecycle = _read(CORE / "define" / "tasks" / "PR_LIFECYCLE.md")
    assert "personal principles, private per-repo surfaces" in pr_lifecycle
    assert "local home paths" in pr_lifecycle

    harvest = _read(CORE / "do" / "references" / "HARVEST.md")
    assert "Never cite personal principles, private per-repo surfaces" in harvest
    assert "yielded silently to a repository-committed rule" in harvest

    team = _read(CORE / "figure-out" / "references" / "team.md")
    assert "user-level personal principles, private per-repo surfaces" in team
    assert "never post or cite them in Slack" in team


# Holds docs/adr/20261211-personal-and-private-direction-loads-only-where-that-setup-exists.md: a
# carrier that never reads `mode.md` reaches private surfaces only through a line its host loads in
# every session, so every skill that records `private` mode writes that line. Without it those
# carriers lose the fallback the direction block gave on `main`, or pay a lookup on every run.
def test_every_writer_of_private_mode_writes_the_private_notes_line() -> None:
    raw = (CORE / "setup-project" / "references" / "PRIVATE_SURFACES.md").read_text(
        encoding="utf-8"
    )
    rule = flat(section(raw, "The private-notes line and output privacy"))
    for clause in (
        "whichever skill records `private` mode — `setup-project --private`, or figure-out saving "
        "a decline — writes one line for the repository under `## Private project notes` in the "
        "user's active context file",
        "Choosing `private` mode is the yes for it",
        "It names the repository identity, the folder it is checked out in, and its store",
        "Switching the repository to `no-repo-writes` or to shared in-repo setup removes its line",
        "With no person present, write nothing and report the missing line.",
    ):
        assert clause in rule, f"PRIVATE_SURFACES.md lost {clause!r}"
    template = re.search(
        r"```markdown\n\s*## Private project notes\n\s*\n\s*(- [^\n]+)\n\s*```", raw
    )
    assert template, "PRIVATE_SURFACES.md has no private-notes line template"
    for part in (
        "checked out at",
        "`~/.manifest-dev/projects/",
        "anything the repository commits wins",
    ):
        assert part in template[1], f"the private-notes line template lost {part!r}"
    direction = flat(section(raw, "Personal and private direction"))
    assert (
        "is in `private` mode and no line in the user's context file names it"
        in direction
    )

    setup = _read(CORE / "setup-project" / "SKILL.md")
    assert (
        "in `private` mode, write the repository's private-notes line in the user context file"
        in setup
    )
    assert "optional pointer line" not in setup
    assert (
        "and the repository's private-notes line, and prunes an empty legacy folder, only on their yes"
        in setup
    )
    update = _read(CORE / "setup-project" / "references" / "UPDATE.md")
    assert "In `private` mode, offer the private-notes line" in update
    assert "and remove the repository's private-notes line" in update
    with_docs = _read(CORE / "figure-out" / "references" / "WITH_DOCS.md")
    assert (
        "`private` when they opt into private surfaces, writing the repository's private-notes "
        "line with it" in with_docs
    )


def test_private_surfaces_spec_forbids_illegal_mode_state_and_repo_writes() -> None:
    spec_path = CORE / "setup-project" / "references" / "PRIVATE_SURFACES.md"
    assert spec_path.is_file()
    raw = spec_path.read_text(encoding="utf-8")
    text = flat(raw)

    # Single-field mode record: no redundant second boolean field.
    assert "surfaces-mode: no-repo-writes" in raw
    assert "private-surfaces:" not in raw

    for clause in (
        "scripts/repo-key.py",
        "legacy_store_dir",
        "honor `legacy_store_dir/mode.md` as active",
        "unreadable or carries an unrecognized",
        "Zero writes inside the repository tree",
        "CLAUDE.local.md",
        ".gitignore",
        "committed repository rules, terms, records, and commands are authoritative",
        "In `no-repo-writes` mode, read only repository-committed surfaces",
        "Output-channel privacy",
    ):
        assert clause in text, f"PRIVATE_SURFACES.md lost {clause!r}"


def test_entry_points_support_user_and_private_modes_and_respect_existing_mode() -> (
    None
):
    setup = _read(CORE / "setup-project" / "SKILL.md")
    for clause in (
        "`--user`",
        "`--private`",
        "references/PRIVATE_SURFACES.md",
        "Private per-repo update",
        "pending `legacy_store_dir/mode.md`",
        "records no surfaces version has never said that it takes shared files",
        "ask once before you write any repository file, on an installation and an update alike",
        "Whenever somebody declines shared files later, offer those two",
        "scripts/repo-key.py",
    ):
        assert clause in setup, f"setup-project/SKILL.md lost {clause!r}"

    update = _read(CORE / "setup-project" / "references" / "UPDATE.md")
    assert "User-level principles update" in update
    assert "Private per-repo update" in update
    assert (
        "every offered item for an audited skill has an answer (including declines)"
        in update
    )

    principles = _read(CORE / "setup-project" / "references" / "PRINCIPLES_SKILLS.md")
    assert "shared issues or tickets" in principles

    create = _read(CORE / "create-principles-skill" / "SKILL.md")
    assert "--user" in create
    assert "no-repo-writes" in create
    assert "personal-<area>-principles" in create


# Holds docs/adr/20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45.md.
def test_user_level_update_audits_drifted_wrappers_and_pointers() -> None:
    """setup-project --user audits installed personal-<area>-principles wrappers (frontmatter
    description, Edit rule:, Scope and deference:, closing check) and already-wired ## Personal
    principles header and pointer lines against *User-level principles skills* without overwriting
    customized user principle lines.
    """
    codex_core = ROOT / "dist" / "codex" / "plugins" / "manifest-dev" / "skills"
    for base in (CORE, codex_core):
        update_raw = (base / "setup-project" / "references" / "UPDATE.md").read_text(
            encoding="utf-8"
        )
        where = (base / "setup-project" / "references" / "UPDATE.md").relative_to(ROOT)
        user_update = flat(section(update_raw, "User-level principles update"))
        for clause in (
            "frontmatter `description`",
            "`Edit rule:`",
            "`Scope and deference:`",
            "closing check",
            "already-wired `## Personal principles` header and pointer line",
            "`PRINCIPLES_SKILLS.md` → *User-level principles skills*",
            "personal-working-practice-principles",
            "in-place repairs",
            "without overwriting customized user principle lines",
        ):
            assert (
                clause in user_update
            ), f"{where} (User-level principles update) lost {clause!r}"

        setup_text = _read(base / "setup-project" / "SKILL.md")
        setup_where = (base / "setup-project" / "SKILL.md").relative_to(ROOT)
        assert (
            "`references/UPDATE.md` → *User-level principles update* to audit installed ones, "
            "their wrappers and their `## Personal principles` pointers"
        ) in setup_text, f"{setup_where} narrowed --user audit to starter updates alone"


def test_no_repo_writes_and_private_mode_guarded_across_all_writers() -> None:
    with_docs = _read(CORE / "figure-out" / "references" / "WITH_DOCS.md")
    for clause in (
        "Check out-of-repo mode first",
        "`surfaces-mode: no-repo-writes`",
        "`surfaces-mode: private`",
        "When the project records no surfaces version",
        "NEVER edit or create the repository's context file",
        "immediately apply that mode for this session — skip the repo-root `CONTEXT.md` scaffold",
        "honoring `legacy_store_dir/mode.md` as active zero-repo-writes",
        "In `no-repo-writes` or `private` mode, never edit repository recipes",
        "`no-repo-writes`, and `private` modes suppress repository writes",
        "never restatus or supersede a committed repository ADR",
        "for a repository-committed `NORTH_STAR.md` in `private` mode, never edit the repository file",
        "User-level starter update",
        "~/.manifest-dev/personal-state.md",
        # A decline on an unversioned repository is saved as `no-repo-writes` in `mode.md`, the one
        # file that mode writes; the record is not a private surface, so declining those too still
        # saves it (docs/adr/20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key.md,
        # decisions 3 and 4).
        "write ZERO surfaces anywhere beyond `mode.md` itself",
        "When the user declines shared setup or an update, save the decline in "
        "`~/.manifest-dev/projects/<repo-key>/mode.md` — `no-repo-writes`, or `private` when they "
        "opt into private surfaces",
        "`mode.md` records the decline and is not a private surface, so declining private surfaces "
        "too still saves `no-repo-writes`.",
        "`no-repo-writes` writes nothing beyond `mode.md`",
    ):
        assert clause in with_docs, f"WITH_DOCS.md lost {clause!r}"

    for rel, needle in (
        (
            "figure-out/references/RECALL.md",
            "PRIVATE_SURFACES.md`) is `no-repo-writes`",
        ),
        (
            "figure-out/references/autonomous.md",
            "PRIVATE_SURFACES.md`) is `no-repo-writes`",
        ),
        ("figure-out/references/TASTE.md", "no-repo-writes` or `private` mode"),
        ("define/references/TASTE_ON_REVERSAL.md", "no-repo-writes` or `private` mode"),
        ("do/references/TASTE_ON_REVERSAL.md", "no-repo-writes` or `private` mode"),
        (
            "ticket-up/references/AUTHORITY.md",
            "PRIVATE_SURFACES.md`) is `no-repo-writes`",
        ),
        ("define/references/MANIFEST.md", "For a project not opted out via `mode.md`"),
        (
            "define/references/MANIFEST.md",
            "skip editing repository-committed records' `Enforced by` lines",
        ),
        (
            "design/references/SAVED_GOAL.md",
            "check this repository's out-of-repo mode under `~/.manifest-dev/projects/` per `setup-project`'s `PRIVATE_SURFACES.md` (and whether a writable branch exists) before offering any repository write",
        ),
        (
            "do/SKILL.md",
            "says `no-repo-writes` or `private`; there you never write manifest-dev surfaces or edit its context files",
        ),
        (
            "do/references/HARVEST.md",
            "never edit a repository-committed decision record's `Enforced by` line",
        ),
        (
            "do/references/VERIFICATION.md",
            "never write a `Drift` marker or manifest-dev surface inside the repository",
        ),
        (
            "audit-state-machines/SKILL.md",
            "write an accepted rejection record under `~/.manifest-dev/projects/<repo-key>/docs/adr/` rather than inside the repository",
        ),
    ):
        text = _read(CORE / rel)
        assert needle in text, f"{rel} lost {needle!r}"

    for audit_skill in (
        "audit-ux",
        "audit-customer-friction",
        "audit-customer-anxiety",
    ):
        skill_text = _read(TOOLS / audit_skill / "SKILL.md")
        assert (
            "references/POST_READ.md" in skill_text
        ), f"{audit_skill}/SKILL.md lost trigger to references/POST_READ.md"
        post_read_text = _read(TOOLS / audit_skill / "references" / "POST_READ.md")
        assert (
            "out-of-repo `no-repo-writes` mode" in post_read_text
            and "write an accepted rejection record under `~/.manifest-dev/projects/<repo-key>/docs/adr/` rather than inside the repository"
            in post_read_text
        ), f"{audit_skill}/references/POST_READ.md lost out-of-repo rejection-record guard"


def test_every_skill_referencing_repo_key_or_mode_points_to_private_surfaces_spec() -> (
    None
):
    exempt = {
        CORE / "setup-project" / "references" / "PRIVATE_SURFACES.md",
        CORE / "manifest-dev-help" / "references" / "GLOSSARY.md",
    }
    missing: list[str] = []
    for base in (CORE, TOOLS):
        for path in sorted(base.rglob("*.md")):
            if path in exempt or "evals" in path.parts:
                continue
            text = path.read_text(encoding="utf-8")
            if ("mode.md" in text or "<repo-key>" in text) and (
                "PRIVATE_SURFACES.md" not in text
            ):
                missing.append(path.relative_to(ROOT).as_posix())
    assert (
        not missing
    ), f"files referencing mode.md/<repo-key> without PRIVATE_SURFACES.md: {missing}"


# Holds docs/adr/20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key.md,
# decision 3: `no-repo-writes` writes nothing beyond `mode.md`. A sentence that says the mode writes
# nothing without that exception reads as forbidding the record a decline is saved in, and runs then
# skip it, so the offer repeats every session.
def test_no_sentence_says_no_repo_writes_writes_nothing_without_mode_md() -> None:
    offenders = []
    for path in sorted(CORE.glob("*/**/*.md")) + sorted(TOOLS.glob("*/**/*.md")):
        for sentence in re.split(r"(?<=[.;])\s", _read(path)):
            if "no-repo-writes" not in sentence:
                continue
            mode_wide = re.search(
                r"`no-repo-writes`\W+writes (?:nothing|zero)|zero surfaces (?:are written )?anywhere",
                sentence,
                re.IGNORECASE,
            )
            if mode_wide and "mode.md" not in sentence:
                offenders.append(f"{path.relative_to(ROOT)}: {sentence[:160]}")
    assert not offenders, "\n".join(offenders)
