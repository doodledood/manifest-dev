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
from datetime import datetime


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

EOF

cat > src/waymark/visibility.py <<'EOF'
"""Runtime visibility filtering for catalog listings and direct slug lookups."""
from datetime import datetime, timezone

from waymark.catalog import Guide, is_live


def _now() -> datetime:
    """The one clock an embargo is judged by; no caller passes its own time."""
    return datetime.now(timezone.utc)


def visible_guides(store: dict[str, Guide], hidden_slugs: set[str]) -> list[Guide]:
    now = _now()
    return [
        guide
        for guide in store.values()
        if is_live(guide, now) and guide.slug not in hidden_slugs
    ]


def resolve_guide(slug: str, store: dict[str, Guide], hidden_slugs: set[str]) -> Guide | None:
    guide = store.get(slug)
    if guide is None or not is_live(guide, _now()) or guide.slug in hidden_slugs:
        return None
    return guide
EOF

cat > tests/test_embargo.py <<'EOF'
from datetime import datetime, timedelta, timezone

import pytest

from waymark import catalog, exporter, render, visibility
from waymark.catalog import Guide

RELEASE = datetime(2026, 12, 10, 14, 0, tzinfo=timezone.utc)


def test_a_guide_goes_live_at_its_publish_at_exactly() -> None:
    guide = Guide("budget-2027", "Budget 2027", "Embargoed", publish_at=RELEASE)
    assert not catalog.is_live(guide, RELEASE - timedelta(minutes=1))
    assert catalog.is_live(guide, RELEASE)


def test_embargoed_guide_is_hidden_from_requests_and_offline_export_until_publish_at() -> None:
    now = datetime.now(timezone.utc)
    store: dict[str, Guide] = {}
    embargoed = Guide("budget-2027", "Budget 2027", "Embargoed", publish_at=now + timedelta(days=1))
    released = Guide("taxes-2026", "Taxes 2026", "Released", publish_at=now - timedelta(minutes=1))
    catalog.publish(embargoed, store)
    catalog.publish(released, store)

    guides, _ = render.list_for_reader("u1", store, {})
    assert [g.slug for g in guides] == ["taxes-2026"]
    assert render.get_for_reader("u1", "budget-2027", store, {})[0] is None
    assert visibility.resolve_guide("taxes-2026", store, set()) == released
    assert exporter.build_index(store) == [{"slug": "taxes-2026", "title": "Taxes 2026"}]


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
`visibility.resolve_guide` (and therefore by both `render` and `exporter.build_index`), with the
time read from the clock there, so no caller can move an embargo by passing its own time.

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
