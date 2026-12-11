"""The system-prompt reference keeps its safety block on every model and grounds its model claims.

prompt-engineering's `references/system-prompts.md` says which of its blocks a model needs. Issue
#492 retired the verification and narration rituals for models whose vendor guide says to remove
them; its review found the first rewrite left three gaps: no rule for a model the text did not
place, a confirmation block with no path for a run nobody can confirm, and a narration claim one
of its own sources contradicts. Each assertion pins the line that closes one, and the citation
check keeps every claim tied to a source the file lists.
"""

from __future__ import annotations

import re
from pathlib import Path

from tests.prose import flat, section

REFERENCE = (
    Path(__file__).resolve().parent.parent
    / "claude-plugins/manifest-dev-tools/skills/prompt-engineering/references/system-prompts.md"
)


def _text() -> str:
    return REFERENCE.read_text(encoding="utf-8")


def test_the_confirmation_holds_on_every_model_and_has_a_path_when_nobody_can_confirm() -> (
    None
):
    blocks = flat(section(_text(), "Blocks"))
    assert (
        "**A confirmation before a risky or irreversible step** — on every model"
        in blocks
    )
    assert "Name those actions in the prompt rather than a whole category" in blocks
    assert (
        "If no one can confirm during this run, leave the action undone and report it with its "
        "parameters." in blocks
    )
    assert "Hold the same confirmation in the harness too" in blocks


def test_a_model_the_text_does_not_place_gets_a_rule() -> None:
    blocks = flat(section(_text(), "Blocks"))
    assert (
        "For another provider's model, a Claude model whose guide does not say, or a prompt "
        "whose model is not yet chosen, read that model's current guide and add such a block "
        "only where a test on that model shows it needs it" in blocks
    )
    assert "when the request names no model, ask which" in blocks
    # The narration claim is scoped to the models whose guides make it.
    assert (
        "Claude Fable 5.2 can make its first tool call without saying what it is about to do"
        in (blocks)
    )
    assert "earlier models only" not in blocks


def test_every_citation_has_a_source_and_every_source_is_cited() -> None:
    text = _text()
    sources = section(text, "Sources")
    listed = {int(n) for n in re.findall(r"^(\d+)\. ", sources, re.MULTILINE)}
    cited = {int(n) for n in re.findall(r"\[(\d+)\]", text.replace(sources, ""))}
    assert listed == set(
        range(1, len(listed) + 1)
    ), f"sources are not numbered 1..n: {listed}"
    assert cited == listed, f"cited {sorted(cited)} but listed {sorted(listed)}"
