"""The system-prompt reference keeps its safety block on every model and grounds its model claims.

prompt-engineering's `references/system-prompts.md` says which of its blocks a model needs. Issue
#492 retired the verification and narration rituals for frontier models whose vendor guide says to
remove them. Its reviews found four gaps in the rewrites: no rule for a model the text did not
place, a confirmation block with no path for a run nobody can confirm, a narration claim one of its
own sources contradicts, and then a rule that left the checks out on every model no guide or test
placed, though the cross-model guide still gives a self-check to every model but Claude Opus 5.
Each assertion pins the line that closes one, and the citation check keeps every claim tied to a
source the file lists.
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
    assert "When the request names no model, ask which" in blocks
    # The narration claim is scoped to the models whose guides make it.
    fable = "Claude Fable 5.2 can make its first tool call without saying what it is about to do"
    assert fable in blocks
    assert "earlier models only" not in blocks


def test_the_checks_are_left_out_only_where_the_models_own_guide_drops_them() -> None:
    blocks = flat(section(_text(), "Blocks"))
    assert (
        "Leave the blocks marked *unless the model's guide drops it* out only on a model whose own "
        "guide says to remove such instructions, and include them everywhere else"
        in blocks
    )
    for kept in (
        "a Claude model whose own guide does not say",
        "another provider's model, unless that model's own guide says to remove such instructions",
        "a prompt whose model is not yet chosen",
    ):
        assert kept in blocks, f"the include-by-default lost {kept!r}"
    # Where the sources disagree, the reference says so and which way it leans.
    assert "The sources disagree on Claude Fable 5.2" in blocks
    assert "include the blocks on Fable 5.2 until its guide says otherwise" in blocks
    # Both blocks carry the marker the rule names, and no test alone turns them off.
    assert blocks.count("— *unless the model's guide drops it*") == 2
    assert "only where a test on that model shows it needs it" not in blocks


def test_every_citation_has_a_source_and_every_source_is_cited() -> None:
    text = _text()
    sources = section(text, "Sources")
    listed = {int(n) for n in re.findall(r"^(\d+)\. ", sources, re.MULTILINE)}
    cited = {int(n) for n in re.findall(r"\[(\d+)\]", text.replace(sources, ""))}
    assert listed == set(
        range(1, len(listed) + 1)
    ), f"sources are not numbered 1..n: {listed}"
    assert cited == listed, f"cited {sorted(cited)} but listed {sorted(listed)}"
