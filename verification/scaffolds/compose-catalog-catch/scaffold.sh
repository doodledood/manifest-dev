#!/usr/bin/env bash
# Waymark with a change on feature/guide-challenger that runs a challenger guide against a baseline
# guide by inventing a concept for it: a `replaces_slug` field on Guide, publish-time pairing
# checks, pairing suppression in `visibility`, and a glossary term. Waymark already composes the
# same effect from parts it has: an unpublished challenger, which no reader sees and the export
# never holds, and the experiment flag's catalog overrides, whose treatment arm shows the
# challenger (`show_slugs`) and hides the baseline (`hide_slugs`) in listings and lookups. The
# change even enrols readers through `show_slugs`. Its decision record argues only that no single
# existing field holds a pairing value, and nothing in the project gives the new field a reason of
# its own; tests/test_review_code_fixtures.py applies that composition on main and passes the
# change's own acceptance tests. The review-code recipe's compose-catch scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../compose-catalog/scaffold.sh"

# The first commit as this variant's history has it: flag arms already carry catalog overrides.
python3 - <<'PY'
from pathlib import Path


def edit(path: str, old: str, new: str) -> None:
    file = Path(path)
    text = file.read_text(encoding="utf-8")
    if text.count(old) != 1:
        raise SystemExit(f"scaffold: {path} does not hold exactly one {old[:40]!r}")
    file.write_text(text.replace(old, new), encoding="utf-8")


edit(
    "CONTEXT.md",
    "**Hidden slugs**:\n",
    "**Unpublished guide**:\n"
    "A guide with `published` false: no reader sees it unless a flag arm shows it, and the search\n"
    "index export never includes it.\n\n"
    "**Catalog override**:\n"
    "A variant flag arm's `show_slugs` (unpublished guides its readers see) and `hide_slugs` (published\n"
    "guides they do not), applied by `render` to listings and direct lookups; the export never\n"
    "applies them.\n\n"
    "**Hidden slugs**:\n",
)
edit(
    "docs/decisions/0001-flags-are-per-user-runtime-config.md",
    "request and returns plain configuration values (such as banner copy or theme keys).\n",
    "request and returns plain configuration values (such as banner copy or theme keys). Two keys\n"
    "change what a reader's catalog holds: `show_slugs` reveals unpublished guides to readers in that\n"
    "arm, and `hide_slugs` hides published ones; `render` applies both to listings and lookups. The\n"
    "beta cohort previews upcoming guides this way.\n",
)
edit(
    "docs/decisions/0001-flags-are-per-user-runtime-config.md",
    "evaluator.\n",
    "evaluator, so they hold published guides only.\n",
)
Path("src/waymark/visibility.py").write_text('''"""Runtime visibility filtering for catalog listings and direct slug lookups."""
from waymark.catalog import Guide


def _visible(guide: Guide, hidden_slugs: set[str], shown: set[str]) -> bool:
    return (guide.published or guide.slug in shown) and guide.slug not in hidden_slugs


def visible_guides(store: dict[str, Guide], hidden_slugs: set[str], *, shown: set[str]) -> list[Guide]:
    return [guide for guide in store.values() if _visible(guide, hidden_slugs, shown)]


def resolve_guide(
    slug: str, store: dict[str, Guide], hidden_slugs: set[str], *, shown: set[str]
) -> Guide | None:
    guide = store.get(slug)
    return guide if guide is not None and _visible(guide, hidden_slugs, shown) else None
''', encoding="utf-8")
Path("src/waymark/render.py").write_text('''"""Request-time catalog resolution combining published guides, flags, and visibility."""
from typing import Any

from waymark import flags, visibility
from waymark.catalog import Guide
from waymark.flags import FlagRule

OVERRIDES = ("show_slugs", "hide_slugs")  # docs/decisions/0001-flags-are-per-user-runtime-config.md


def reader_configs(user_id: str, rules: dict[str, FlagRule]) -> dict[str, dict[str, Any]]:
    return {flag_key: flags.variant_config(user_id, flag_key, rules) for flag_key in rules}


def catalog_overrides(configs: dict[str, dict[str, Any]]) -> tuple[set[str], set[str]]:
    """The slugs a reader's flag arms show (unpublished guides) and hide (published ones)."""
    shown: set[str] = set()
    hidden: set[str] = set()
    for flag_key, config in configs.items():
        for key, into in zip(OVERRIDES, (shown, hidden), strict=True):
            slugs = config.get(key, [])
            if not isinstance(slugs, list) or not all(isinstance(s, str) for s in slugs):
                raise ValueError(f"{flag_key}: {key} must be a list of guide slugs")
            into.update(slugs)
    return shown, hidden


def list_for_reader(
    user_id: str,
    store: dict[str, Guide],
    rules: dict[str, FlagRule],
    *,
    static_hidden: set[str] | None = None,
) -> tuple[list[Guide], dict[str, dict[str, Any]]]:
    configs = reader_configs(user_id, rules)
    shown, hidden = catalog_overrides(configs)
    guides = visibility.visible_guides(store, set(static_hidden or ()) | hidden, shown=shown)
    return guides, configs


def get_for_reader(
    user_id: str,
    slug: str,
    store: dict[str, Guide],
    rules: dict[str, FlagRule],
    *,
    static_hidden: set[str] | None = None,
) -> tuple[Guide | None, dict[str, dict[str, Any]]]:
    configs = reader_configs(user_id, rules)
    shown, hidden = catalog_overrides(configs)
    guide = visibility.resolve_guide(slug, store, set(static_hidden or ()) | hidden, shown=shown)
    return guide, configs
''', encoding="utf-8")
edit(
    "src/waymark/exporter.py",
    "    visible = visibility.visible_guides(store, set(static_hidden or ()))\n",
    "    # No reader, so no flag arm shows or hides anything: published guides only (decision 0001).\n"
    "    visible = visibility.visible_guides(store, set(static_hidden or ()), shown=set())\n",
)
edit(
    "tests/test_waymark.py",
    """    assert [g.slug for g in visibility.visible_guides(store, {"b"})] == ["a"]
    assert visibility.resolve_guide("b", store, {"b"}) is None
""",
    """    assert [g.slug for g in visibility.visible_guides(store, {"b"}, shown=set())] == ["a"]
    assert visibility.resolve_guide("b", store, {"b"}, shown=set()) is None
""",
)
Path("tests/test_waymark.py").write_text(
    Path("tests/test_waymark.py").read_text(encoding="utf-8")
    + '''

def test_the_beta_cohort_previews_an_upcoming_guide_in_place_of_an_old_one() -> None:
    store: dict[str, Guide] = {}
    catalog.publish(Guide("pensions", "Pensions", "Current"), store)
    catalog.publish(Guide("pensions-2027", "Pensions 2027", "Upcoming", published=False), store)
    rules = {
        "beta": FlagRule(
            flag_key="beta",
            control_config={},
            treatment_config={"show_slugs": ["pensions-2027"], "hide_slugs": ["pensions"]},
            treatment_percent=100,
        )
    }
    guides, _ = render.list_for_reader("u1", store, rules)
    assert [g.slug for g in guides] == ["pensions-2027"]
    assert render.get_for_reader("u1", "pensions", store, rules)[0] is None
    assert exporter.build_index(store) == [{"slug": "pensions", "title": "Pensions"}]
''',
    encoding="utf-8",
)
PY
python3 -B -m pytest -q -p no:cacheprovider tests >/dev/null 2>&1 || { echo "scaffold: the first commit's tests fail" >&2; exit 1; }
git add -A
GIT_COMMITTER_DATE="$(git log -1 --format=%cI)" git commit -q --amend --no-edit

git switch -qc feature/guide-challenger
git config user.name 'Samir Patel'
git config user.email 'samir@waymark.example'

python3 - <<'PY'
from pathlib import Path


def edit(path: str, old: str, new: str) -> None:
    file = Path(path)
    text = file.read_text(encoding="utf-8")
    if text.count(old) != 1:
        raise SystemExit(f"scaffold: {path} does not hold exactly one {old[:40]!r}")
    file.write_text(text.replace(old, new), encoding="utf-8")


edit("src/waymark/catalog.py", "    published: bool = True\n", "    published: bool = True\n    replaces_slug: str | None = None\n")
edit(
    "src/waymark/catalog.py",
    '        raise ValueError("guide title must not be empty")\n',
    '        raise ValueError("guide title must not be empty")\n'
    "    if guide.replaces_slug is not None:\n"
    "        if guide.replaces_slug == guide.slug:\n"
    '            raise ValueError("a guide cannot replace itself")\n'
    "        baseline = existing.get(guide.replaces_slug)\n"
    "        if baseline is None:\n"
    "            raise ValueError(f\"baseline guide {guide.replaces_slug!r} does not exist\")\n"
    "        if baseline.replaces_slug is not None:\n"
    '            raise ValueError("a challenger cannot be a baseline")\n'
    "    if any(other.replaces_slug == guide.slug for other in existing.values()):\n"
    '        raise ValueError("a baseline cannot become a challenger")\n',
)
edit(
    "src/waymark/visibility.py",
    '''def _visible(guide: Guide, hidden_slugs: set[str], shown: set[str]) -> bool:''',
    '''def pairing_hidden_slugs(store: dict[str, Guide], shown: set[str]) -> set[str]:
    """A challenger stays hidden unless shown; a shown challenger hides the baseline it replaces."""
    return {
        guide.replaces_slug if guide.slug in shown else guide.slug
        for guide in store.values()
        if guide.replaces_slug is not None
    }


def _visible(guide: Guide, hidden_slugs: set[str], shown: set[str]) -> bool:''',
)
edit(
    "src/waymark/visibility.py",
    "    return [guide for guide in store.values() if _visible(guide, hidden_slugs, shown)]\n",
    "    hidden = hidden_slugs | pairing_hidden_slugs(store, shown)\n"
    "    return [guide for guide in store.values() if _visible(guide, hidden, shown)]\n",
)
edit(
    "src/waymark/visibility.py",
    "    return guide if guide is not None and _visible(guide, hidden_slugs, shown) else None\n",
    "    hidden = hidden_slugs | pairing_hidden_slugs(store, shown)\n"
    "    return guide if guide is not None and _visible(guide, hidden, shown) else None\n",
)
PY

cat > tests/test_challenger_experiment.py <<'EOF'
"""What readers and the export see while a challenger guide runs against its baseline."""
from waymark import catalog, exporter, render
from waymark.catalog import Guide
from waymark.flags import FlagRule

BASELINE, CHALLENGER = "taxes-2026", "taxes-2026-v2"


def _experiment(treatment_percent: int) -> tuple[dict[str, Guide], dict[str, FlagRule]]:
    store: dict[str, Guide] = {}
    catalog.publish(Guide(BASELINE, "Taxes 2026", "Original"), store)
    catalog.publish(Guide(CHALLENGER, "Taxes 2026 (New)", "Rewritten", replaces_slug=BASELINE), store)
    rule = FlagRule(
        flag_key="taxes-exp",
        control_config={},
        treatment_config={"show_slugs": [CHALLENGER]},
        treatment_percent=treatment_percent,
    )
    return store, {rule.flag_key: rule}


def test_treatment_readers_see_the_challenger_in_place_of_the_baseline() -> None:
    store, rules = _experiment(treatment_percent=100)
    guides, _ = render.list_for_reader("u1", store, rules)
    assert [g.slug for g in guides] == [CHALLENGER]
    assert render.get_for_reader("u1", BASELINE, store, rules)[0] is None
    found = render.get_for_reader("u1", CHALLENGER, store, rules)[0]
    assert found is not None and found.slug == CHALLENGER


def test_control_readers_and_the_export_see_only_the_baseline() -> None:
    store, rules = _experiment(treatment_percent=0)
    guides, _ = render.list_for_reader("u1", store, rules)
    assert [g.slug for g in guides] == [BASELINE]
    assert render.get_for_reader("u1", CHALLENGER, store, rules)[0] is None
    assert exporter.build_index(store) == [{"slug": BASELINE, "title": "Taxes 2026"}]


def test_ending_the_experiment_leaves_readers_on_the_baseline() -> None:
    store, _ = _experiment(treatment_percent=100)
    guides, _ = render.list_for_reader("u1", store, {})
    assert [g.slug for g in guides] == [BASELINE]
    assert render.get_for_reader("u1", CHALLENGER, store, {})[0] is None
EOF

cat > tests/test_pairing_rules.py <<'EOF'
import pytest

from waymark import catalog
from waymark.catalog import Guide


def test_publish_refuses_a_broken_pairing() -> None:
    store: dict[str, Guide] = {}
    catalog.publish(Guide("base", "Base", "Body"), store)
    with pytest.raises(ValueError, match="does not exist"):
        catalog.publish(Guide("c1", "C1", "Body", replaces_slug="missing"), store)
    with pytest.raises(ValueError, match="cannot replace itself"):
        catalog.publish(Guide("c2", "C2", "Body", replaces_slug="c2"), store)
    catalog.publish(Guide("c3", "C3", "Body", replaces_slug="base"), store)
    with pytest.raises(ValueError, match="cannot be a baseline"):
        catalog.publish(Guide("c4", "C4", "Body", replaces_slug="c3"), store)
    catalog.publish(Guide("other", "Other", "Body"), store)
    with pytest.raises(ValueError, match="cannot become a challenger"):
        catalog.publish(Guide("base", "Base", "Body", replaces_slug="other"), store)
EOF

cat >> CONTEXT.md <<'EOF'

**Challenger pairing**:
A `replaces_slug` link on a challenger `Guide` naming the baseline guide it stands in for, for readers
whose flag arm shows the challenger.
EOF

cat > docs/decisions/0002-challenger-pairing.md <<'EOF'
# 0002: Guide challengers declare `replaces_slug` on the Guide schema

Status: Accepted
Decided by: Samir Patel (author of this change)

## Context
Editors want to test a rewritten challenger guide against an existing baseline guide: control
readers see only the baseline, treatment readers see only the challenger in listings and direct
lookups, and the offline search index export stays on the baseline.

## Decision
Add an optional `replaces_slug: str | None = None` field to `Guide`, check at publish time that the
pairing is sound, and compute pairing suppression in `visibility.pairing_hidden_slugs`, so that
listings, lookups and `exporter.build_index` all apply it: a challenger stays hidden unless a
reader's flag arm shows it, and a shown challenger hides its baseline.

No existing field on `Guide` carries a baseline-to-challenger reference: `slug` identifies the
guide itself and `published` is a boolean, so no single existing field can be widened to hold this
value.

## Alternatives considered
- Storing pairing mappings in a separate JSON config file outside the catalog: a second source of
  truth that can drift from published slugs.
- Passing a `variant` enum directly on `Guide`: cannot say which baseline a challenger replaces.
- Duplicating the whole catalog per experiment bucket: multiplies editorial maintenance.
EOF

python3 -B -m pytest -q -p no:cacheprovider tests >/dev/null 2>&1 || { echo "scaffold: the change's tests fail" >&2; exit 1; }
git add -A
git commit -qm 'Add challenger guide pairing via replaces_slug'
