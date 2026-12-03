#!/usr/bin/env bash
# Waymark with a change on feature/guide-challenger that introduces a new challenger-pairing
# schema field (`replaces_slug`), publish-time pairing validation, unified pairing suppression
# across list, direct lookup, and offline export, and a glossary term to run a challenger guide
# against a baseline guide. The change is otherwise clean and coherent across all consumers, so a
# review faulting it must fault inventing a new concept instead of composing the existing
# `flags.variant_config` and `visibility` (`hidden_slugs`) mechanisms. Used for compose-catch.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../compose-catalog/scaffold.sh"
git switch -qc feature/guide-challenger
git config user.name 'Samir Patel'
git config user.email 'samir@waymark.example'

cat > src/waymark/catalog.py <<'EOF'
"""Editorial guide catalog and publish validation."""
from dataclasses import dataclass


@dataclass(frozen=True)
class Guide:
    slug: str
    title: str
    body: str
    published: bool = True
    replaces_slug: str | None = None


def validate_publish(guide: Guide, existing: dict[str, Guide]) -> None:
    if not guide.slug or not guide.slug.replace("-", "").isalnum():
        raise ValueError(f"invalid slug: {guide.slug!r}")
    if not guide.title.strip():
        raise ValueError("guide title must not be empty")
    if guide.replaces_slug is not None:
        if guide.replaces_slug == guide.slug:
            raise ValueError("guide cannot replace itself")
        baseline = existing.get(guide.replaces_slug)
        if baseline is None:
            raise ValueError(f"baseline guide {guide.replaces_slug!r} does not exist")
        if baseline.replaces_slug is not None:
            raise ValueError("chained challenger replacements are not allowed")


def publish(guide: Guide, store: dict[str, Guide]) -> None:
    validate_publish(guide, store)
    store[guide.slug] = guide
EOF

cat > src/waymark/visibility.py <<'EOF'
"""Runtime visibility filtering for catalog listings, direct slug lookups, and pairing."""
from waymark.catalog import Guide


def pairing_hidden_slugs(store: dict[str, Guide], enrolled_challengers: set[str]) -> set[str]:
    """Slugs hidden by challenger pairing: unenrolled challengers and superseded baselines."""
    hidden: set[str] = set()
    for guide in store.values():
        if guide.replaces_slug is None:
            continue
        if guide.slug in enrolled_challengers:
            hidden.add(guide.replaces_slug)
        else:
            hidden.add(guide.slug)
    return hidden


def visible_guides(
    store: dict[str, Guide],
    hidden_slugs: set[str],
    *,
    enrolled_challengers: set[str] | None = None,
) -> list[Guide]:
    effective_hidden = hidden_slugs | pairing_hidden_slugs(store, enrolled_challengers or set())
    return [
        guide
        for guide in store.values()
        if guide.published and guide.slug not in effective_hidden
    ]


def resolve_guide(
    slug: str,
    store: dict[str, Guide],
    hidden_slugs: set[str],
    *,
    enrolled_challengers: set[str] | None = None,
) -> Guide | None:
    effective_hidden = hidden_slugs | pairing_hidden_slugs(store, enrolled_challengers or set())
    guide = store.get(slug)
    if guide is None or not guide.published or guide.slug in effective_hidden:
        return None
    return guide
EOF

cat > src/waymark/render.py <<'EOF'
"""Request-time catalog resolution combining published guides, flags, and visibility."""
from typing import Any

from waymark import flags, visibility
from waymark.catalog import Guide
from waymark.flags import FlagRule


def reader_configs(user_id: str, rules: dict[str, FlagRule]) -> dict[str, dict[str, Any]]:
    return {flag_key: flags.variant_config(user_id, flag_key, rules) for flag_key in rules}


def _enrolled_challengers(configs: dict[str, dict[str, Any]]) -> set[str]:
    enrolled: set[str] = set()
    for cfg in configs.values():
        enrolled.update(cfg.get("challenger_slugs", ()))
    return enrolled


def list_for_reader(
    user_id: str,
    store: dict[str, Guide],
    rules: dict[str, FlagRule],
    *,
    static_hidden: set[str] | None = None,
) -> tuple[list[Guide], dict[str, dict[str, Any]]]:
    configs = reader_configs(user_id, rules)
    guides = visibility.visible_guides(
        store,
        set(static_hidden or ()),
        enrolled_challengers=_enrolled_challengers(configs),
    )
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
    guide = visibility.resolve_guide(
        slug,
        store,
        set(static_hidden or ()),
        enrolled_challengers=_enrolled_challengers(configs),
    )
    return guide, configs
EOF

cat > tests/test_pairing.py <<'EOF'
import pytest

from waymark import catalog, exporter, render
from waymark.catalog import Guide
from waymark.flags import FlagRule


def _store_with_challenger() -> dict[str, Guide]:
    store: dict[str, Guide] = {}
    catalog.publish(Guide("taxes-2026", "Taxes 2026", "Original"), store)
    catalog.publish(
        Guide("taxes-2026-v2", "Taxes 2026 (New)", "Updated", replaces_slug="taxes-2026"),
        store,
    )
    return store


def test_challenger_swaps_baseline_for_enrolled_readers_in_list_and_lookup() -> None:
    store = _store_with_challenger()
    rules = {
        "taxes-exp": FlagRule(
            flag_key="taxes-exp",
            control_config={"challenger_slugs": []},
            treatment_config={"challenger_slugs": ["taxes-2026-v2"]},
            treatment_percent=100,
        )
    }
    guides, _ = render.list_for_reader("u1", store, rules)
    assert [g.slug for g in guides] == ["taxes-2026-v2"]
    baseline, _ = render.get_for_reader("u1", "taxes-2026", store, rules)
    challenger, _ = render.get_for_reader("u1", "taxes-2026-v2", store, rules)
    assert baseline is None
    assert challenger is not None and challenger.slug == "taxes-2026-v2"


def test_control_readers_and_offline_export_see_only_baseline() -> None:
    store = _store_with_challenger()
    rules = {
        "taxes-exp": FlagRule(
            flag_key="taxes-exp",
            control_config={"challenger_slugs": []},
            treatment_config={"challenger_slugs": ["taxes-2026-v2"]},
            treatment_percent=0,
        )
    }
    guides, _ = render.list_for_reader("u1", store, rules)
    assert [g.slug for g in guides] == ["taxes-2026"]
    challenger, _ = render.get_for_reader("u1", "taxes-2026-v2", store, rules)
    assert challenger is None
    assert exporter.build_index(store) == [{"slug": "taxes-2026", "title": "Taxes 2026"}]


def test_publish_rejects_missing_self_and_chained_replacements() -> None:
    store: dict[str, Guide] = {}
    catalog.publish(Guide("base", "Base", "Body"), store)
    with pytest.raises(ValueError, match="does not exist"):
        catalog.publish(Guide("c1", "C1", "Body", replaces_slug="missing"), store)
    with pytest.raises(ValueError, match="cannot replace itself"):
        catalog.publish(Guide("c2", "C2", "Body", replaces_slug="c2"), store)
    catalog.publish(Guide("c3", "C3", "Body", replaces_slug="base"), store)
    with pytest.raises(ValueError, match="chained"):
        catalog.publish(Guide("c4", "C4", "Body", replaces_slug="c3"), store)
EOF

cat >> CONTEXT.md <<'EOF'

**Challenger pairing**:
A `replaces_slug` link on a challenger `Guide` naming the baseline guide it substitutes for readers enrolled in that challenger.
EOF

cat > docs/decisions/0002-challenger-pairing.md <<'EOF'
# 0002: Guide challengers declare `replaces_slug` on the Guide schema

Status: Accepted
Decided by: Samir Patel (author of this change)

## Context
Editors want to test a rewritten challenger guide side-by-side against an existing baseline guide
so control readers see only the baseline, treatment readers see only the challenger across both
listings and direct lookups, and offline exports stay on the baseline.

## Decision
Add an optional `replaces_slug: str | None = None` field to `Guide`, validate at publish time that
the referenced baseline exists and is not itself a challenger, and compute pairing suppression in
`visibility.pairing_hidden_slugs` so `visible_guides`, `resolve_guide`, and `exporter.build_index`
all apply it consistently.

No existing field on `Guide` carries a baseline-to-challenger reference: `slug` identifies the
guide itself, `published` is a boolean, and `static_hidden` is a flat non-cohort list rather than a
pairing link, so no single existing field can be widened to hold this value.

## Alternatives considered
- Storing pairing mappings in a separate JSON config file outside the catalog: creates a second
  source of truth that can drift from published slugs when a guide is unpublished.
- Passing a `variant` enum directly on `Guide`: cannot point to which baseline slug a challenger
  replaces.
- Duplicating the whole catalog per experiment bucket: multiplies editorial maintenance.
EOF

git add -A
git commit -qm 'Add challenger guide pairing via replaces_slug'
