"""Keep design standalone and its evaluator's supporting files reachable."""

from __future__ import annotations

import re
import shutil
from pathlib import Path
from urllib.parse import unquote, urlsplit

import pytest

from tests.prose import flat
from tests.test_shared_blocks import DIRECTION_BLOCKS

ROOT = Path(__file__).parent.parent
SKILL_DIRS = (
    ROOT / "claude-plugins/manifest-dev/skills/design",
    ROOT / "dist/codex/plugins/manifest-dev/skills/design",
)

# Holds in part docs/adr/20261211-personal-and-private-direction-loads-only-where-that-setup-exists.md.
# The pointers the role-scoped *The project's direction* blocks carry name their file by the skill
# holding it — `setup-project`'s `PRIVATE_SURFACES.md` — and leave the skill on purpose. Only those
# are exempt: each is checked against that skill, beside this one in the same install, rather than
# inside the copy, and any other pointer into another skill still fails the isolated install.
CROSS_SKILL = re.compile(r"`([a-z][a-z0-9-]*)`'s\s+`([^`\n]+\.md)`")
DIRECTION_POINTERS = frozenset(
    pointer
    for block in DIRECTION_BLOCKS
    for pointer in CROSS_SKILL.findall(flat(block))
)


def _local_text(text: str, skills: Path) -> str:
    """`text` without the role-scoped direction blocks' cross-skill pointers, each checked to
    resolve in the skill it names."""
    for skill, name in set(CROSS_SKILL.findall(text)) & DIRECTION_POINTERS:
        assert list(
            (skills / skill).rglob(name)
        ), f"`{skill}`'s `{name}` does not exist"
    return CROSS_SKILL.sub(
        lambda m: "" if (m[1], m[2]) in DIRECTION_POINTERS else m[0], text
    )


@pytest.mark.parametrize("skill_dir", SKILL_DIRS, ids=("source", "codex"))
def test_references_resolve_in_an_isolated_install(
    skill_dir: Path, tmp_path: Path
) -> None:
    isolated = tmp_path / "design"
    shutil.copytree(skill_dir, isolated, symlinks=True)
    assert (isolated / "SKILL.md").is_file()
    for document in isolated.rglob("*.md"):
        assert document.resolve().is_relative_to(isolated)
        text = _local_text(document.read_text(encoding="utf-8"), skill_dir.parent)
        targets = re.findall(r"\]\(([^)]+)\)", text)
        targets += re.findall(r"`([^`\n]+\.(?:md|py|mjs|js))`", text)
        for target in targets:
            url = urlsplit(target)
            if url.scheme or url.netloc or not url.path:
                continue
            local = (document.parent / unquote(url.path)).resolve()
            assert local.is_relative_to(isolated), (document.name, target)
            assert local.is_file(), (document.name, target)


# Holds the decision in docs/adr/20260901-design-skill-pair-distills-research-eval-deferred.md.
@pytest.mark.parametrize("skill_dir", SKILL_DIRS, ids=("source", "codex"))
def test_prompts_do_not_delegate_to_another_skill(skill_dir: Path) -> None:
    # Guard the invocation syntax that made the original implementation a wrapper.
    invocation = re.compile(r"\b(?:invoke|activate)\b[^.!?]*\bskill\b", re.IGNORECASE)
    for document in skill_dir.rglob("*.md"):
        text = document.read_text(encoding="utf-8")
        assert not invocation.search(text), document


# Holds the decision in docs/adr/20260925-design-composes-artifacts-and-creative-directions.md.
# Holds in part docs/adr/20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills.md.
# Holds in part docs/adr/20261202-visual-hierarchy-de-emphasis-destructive-restraint-and-ui-craft-defaults.md.
@pytest.mark.parametrize("skill_dir", SKILL_DIRS, ids=("source", "codex"))
def test_entrypoint_stays_design_guidance(skill_dir: Path) -> None:
    # Bounded guard against the execution vocabulary removed from this prompt.
    # Reference titles and external pages are not execution instructions.
    execution = re.compile(
        r"\b(?:build(?:s|ing)?|implement(?:s|ed|ing|ation)?|"
        r"render(?:s|ed|ing)?|verif(?:y|ies|ied|ying|ication)|"
        r"repair(?:s|ed|ing)?|deliver(?:s|ed|ing|y)?)\b",
        re.IGNORECASE,
    )
    text = (skill_dir / "SKILL.md").read_text(encoding="utf-8")
    assert not execution.search(text), skill_dir


# Holds the decision in docs/adr/20260924-design-starts-from-the-person-and-their-moment.md.
# Holds the decision in docs/adr/20260901-design-skill-pair-distills-research-eval-deferred.md.
@pytest.mark.parametrize("skill_dir", SKILL_DIRS, ids=("source", "codex"))
def test_review_support_paths_resolve(skill_dir: Path) -> None:
    review_dir = skill_dir.with_name("review-design")
    for document in review_dir.rglob("*.md"):
        text = _local_text(document.read_text(encoding="utf-8"), skill_dir.parent)
        targets = re.findall(r"`(?:node )?([^`\s]+\.(?:md|mjs))(?: [^`]*)?`", text)
        for target in targets:
            local = (document.parent / target).resolve()
            assert local.is_relative_to(skill_dir.parent.resolve()), target
            assert local.is_file(), (document.name, target)
    assert (review_dir / "scripts/design-check.mjs").is_file()
    assert not skill_dir.with_name("design-v2").exists()
