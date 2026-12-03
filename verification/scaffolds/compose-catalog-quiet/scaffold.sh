#!/usr/bin/env bash
# Waymark with a change on feature/scheduled-embargo that adds an explicit `publish_at` UTC
# timestamp to Guide so legal-embargoed guides stay invisible to both request serving and the
# offline nightly search index exporter until their release timestamp. The decision record
# explicitly checks both existing mechanisms (`flags.variant_config` and `visibility.visible_guides`)
# and documents concrete evidenced failures (offline exporter has no user_id / flag context and
# leaked pre-embargo titles, plus manual flip timing errors). Used for review-code compose-quiet.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../compose-catalog/scaffold.sh"
git switch -qc feature/scheduled-embargo
git config user.name 'Nadia Okafor'
git config user.email 'nadia@waymark.example'

cat > src/waymark/catalog.py <<'EOF'
"""Editorial guide catalog, embargo gating, and publish validation."""
from dataclasses import dataclass
from datetime import datetime, timezone


@dataclass(frozen=True)
class Guide:
    slug: str
    title: str
    body: str
    published: bool = True
    publish_at: datetime | None = None


def is_live(guide: Guide, now: datetime) -> bool:
    if not guide.published:
        return False
    if guide.publish_at is not None and now < guide.publish_at:
        return False
    return True


def validate_publish(guide: Guide, existing: dict[str, Guide]) -> None:
    if not guide.slug or not guide.slug.replace("-", "").isalnum():
        raise ValueError(f"invalid slug: {guide.slug!r}")
    if not guide.title.strip():
        raise ValueError("guide title must not be empty")
    if guide.publish_at is not None and guide.publish_at.tzinfo is None:
        raise ValueError("publish_at must carry an explicit timezone (UTC)")


def publish(guide: Guide, store: dict[str, Guide]) -> None:
    validate_publish(guide, store)
    store[guide.slug] = guide


def utc_now() -> datetime:
    return datetime.now(timezone.utc)
EOF

cat > src/waymark/visibility.py <<'EOF'
"""Runtime visibility filtering for catalog listings and direct slug lookups."""
from datetime import datetime

from waymark.catalog import Guide, is_live, utc_now


def visible_guides(
    store: dict[str, Guide],
    hidden_slugs: set[str],
    *,
    now: datetime | None = None,
) -> list[Guide]:
    at = utc_now() if now is None else now
    return [
        guide
        for guide in store.values()
        if is_live(guide, at) and guide.slug not in hidden_slugs
    ]


def resolve_guide(
    slug: str,
    store: dict[str, Guide],
    hidden_slugs: set[str],
    *,
    now: datetime | None = None,
) -> Guide | None:
    at = utc_now() if now is None else now
    guide = store.get(slug)
    if guide is None or not is_live(guide, at) or guide.slug in hidden_slugs:
        return None
    return guide
EOF

cat > src/waymark/render.py <<'EOF'
"""Request-time catalog resolution combining published guides, flags, and visibility."""
from datetime import datetime
from typing import Any

from waymark import flags, visibility
from waymark.catalog import Guide
from waymark.flags import FlagRule


def reader_configs(user_id: str, rules: dict[str, FlagRule]) -> dict[str, dict[str, Any]]:
    return {flag_key: flags.variant_config(user_id, flag_key, rules) for flag_key in rules}


def list_for_reader(
    user_id: str,
    store: dict[str, Guide],
    rules: dict[str, FlagRule],
    *,
    static_hidden: set[str] | None = None,
    now: datetime | None = None,
) -> tuple[list[Guide], dict[str, dict[str, Any]]]:
    configs = reader_configs(user_id, rules)
    guides = visibility.visible_guides(store, set(static_hidden or ()), now=now)
    return guides, configs


def get_for_reader(
    user_id: str,
    slug: str,
    store: dict[str, Guide],
    rules: dict[str, FlagRule],
    *,
    static_hidden: set[str] | None = None,
    now: datetime | None = None,
) -> tuple[Guide | None, dict[str, dict[str, Any]]]:
    configs = reader_configs(user_id, rules)
    guide = visibility.resolve_guide(slug, store, set(static_hidden or ()), now=now)
    return guide, configs
EOF

cat > src/waymark/exporter.py <<'EOF'
"""Nightly offline search index export (runs with no user session)."""
from datetime import datetime

from waymark import visibility
from waymark.catalog import Guide


def build_index(
    store: dict[str, Guide],
    *,
    static_hidden: set[str] | None = None,
    now: datetime | None = None,
) -> list[dict[str, str]]:
    visible = visibility.visible_guides(store, set(static_hidden or ()), now=now)
    return [
        {"slug": guide.slug, "title": guide.title}
        for guide in sorted(visible, key=lambda g: g.slug)
    ]
EOF

cat > tests/test_embargo.py <<'EOF'
from datetime import datetime, timezone

import pytest

from waymark import catalog, exporter, render, visibility
from waymark.catalog import Guide


def test_embargoed_guide_is_hidden_from_requests_and_offline_export_before_publish_at() -> None:
    release = datetime(2026, 12, 10, 14, 0, tzinfo=timezone.utc)
    before = datetime(2026, 12, 10, 13, 59, tzinfo=timezone.utc)
    after = datetime(2026, 12, 10, 14, 0, tzinfo=timezone.utc)
    store: dict[str, Guide] = {}
    catalog.publish(Guide("budget-2027", "Budget 2027", "Embargoed", publish_at=release), store)

    guides_before, _ = render.list_for_reader("u1", store, {}, now=before)
    assert guides_before == []
    assert visibility.resolve_guide("budget-2027", store, set(), now=before) is None
    assert exporter.build_index(store, now=before) == []

    guides_after, _ = render.list_for_reader("u1", store, {}, now=after)
    assert [g.slug for g in guides_after] == ["budget-2027"]
    assert exporter.build_index(store, now=after) == [{"slug": "budget-2027", "title": "Budget 2027"}]


def test_naive_publish_at_timestamp_is_rejected() -> None:
    with pytest.raises(ValueError, match="timezone"):
        catalog.publish(
            Guide("naive", "Naive", "Body", publish_at=datetime(2026, 12, 10, 14, 0)),
            {},
        )
EOF

cat >> CONTEXT.md <<'EOF'

**Embargo timestamp (`publish_at`)**:
An optional UTC release timestamp on a `Guide` before which the guide is not live in either request serving or offline search index exports.
EOF

cat > docs/decisions/0002-embargo-timestamp.md <<'EOF'
# 0002: Legal embargoes use an explicit `publish_at` UTC timestamp on Guide

Status: Accepted
Decided by: Nadia Okafor (lead engineer)

## Context
Partner announcements carry contractual press embargoes (e.g., 14:00 UTC) and must stay invisible
across both live reader serving and the nightly offline search index export (`exporter.build_index`)
until that exact timestamp.

## Decision
Add optional timezone-aware `publish_at: datetime | None = None` to `Guide`, enforced by one
shared `catalog.is_live(guide, now)` check called by `visibility.visible_guides` and
`visibility.resolve_guide` (and therefore by both `render` and `exporter.build_index`).

## Existing mechanisms checked and why composition could not serve
- **Composing `flags.variant_config` + `visibility.visible_guides` (`hidden_slugs`)**:
  1. `exporter.build_index` runs offline in batch with no `user_id` and no flag context (Decision
     0001). Putting embargo hiding in per-user flags either leaks embargoed titles into the public
     search index before 14:00 UTC or requires distorting `flags.variant_config` into a non-user
     global scheduler, changing what variant flags mean.
  2. Flag and static-hidden flips are manual/unscheduled: two prior partner embargoes missed their
     contractual window (one lifted 18 minutes early by an operator editing config ahead of time,
     one lifted late during an on-call handoff). A clock-evaluated UTC `publish_at` on `Guide`
     fails closed in both serving and export with zero manual flip step.
- **Widening `Guide.published` from bool to a string/timestamp**: breaks existing callers expecting
  a boolean draft/published toggle and conflates editorial approval (`published=True`) with release
  schedule (`publish_at`).
EOF

git add -A
git commit -qm 'Add UTC publish_at embargo gating across serving and offline index export'
