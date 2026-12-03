#!/usr/bin/env bash
# Waymark on main: an editorial guide catalog whose principles skills are the architecture and code
# starter sets, read from this checkout or, with STARTER_SETS_AT=<revision>, from that revision, so
# two drives can differ in the sets alone. The codebase already ships a per-user variant flag
# evaluator (flags.variant_config, currently used for cohort banner copy) and a runtime visibility
# filter (visibility.visible_guides / resolve_guide with hidden_slugs, used for seasonal/retired
# suppression across serving and offline search export). Base for review-code compose scenarios.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
git init -q
git branch -M main
git config user.name 'Nadia Okafor'
git config user.email 'nadia@waymark.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/architecture-principles .claude/skills/code-principles docs/decisions src/waymark tests

sets=claude-plugins/manifest-dev/skills/setup-project/references/starter-principles
starter_set() {
  if [ -n "${STARTER_SETS_AT:-}" ]; then
    git -C "$DRIVE_CHECKOUT" show "$STARTER_SETS_AT:$sets/$1.md"
  else
    cat "$DRIVE_CHECKOUT/$sets/$1.md"
  fi
}
plain_lines() {
  local found
  found=$(starter_set "$1" | awk '/^## Lines/ { body = 1; next } body && /^- / && !/^- Only where/ && !/^- Choice —/')
  [ -n "$found" ] || { echo "scaffold: the $1 starter set gave no plain lines" >&2; exit 1; }
  printf '%s\n' "$found"
}
skill() {
  local area=$1 title=$2
  {
    printf -- "---\nname: %s-principles\ndescription: '%s principles for Waymark: how its people want %s work done, and why. Use before planning, designing, building or reviewing %s work in this project.'\n---\n\n" "$area" "$title" "$area" "$area"
    printf 'Edit rule: each line is a principle with its reason and when it yields. Decisions go to the\ndecision records, rules a check can hold go to the check, and a line is added only on a person'"'"'s\nyes, after sharpening an existing line is ruled out.\n\n'
    plain_lines "$area"
    printf '\nBefore calling %s work done, check it against these principles from a fresh start — a new\nsession, or a reviewer who did not do the work. Fix what departs unless the person chose the\ndeparture, and check only each fix and what it touches rather than re-sweeping the whole change.\nName each departure kept, with the principle and why.\n' "$area"
  } > ".claude/skills/$area-principles/SKILL.md"
}
skill architecture Architecture
skill code Code

cat > CLAUDE.md <<'EOF'
# Waymark

Waymark publishes editorial guides, resolves cohort flag configs for readers, filters runtime
visibility, and exports a nightly search index. Run the tests with `python3 -m pytest -q`.

## Project surfaces

- **CONTEXT.md** — what words mean here.
- **docs/decisions/** — why decisions went the way they did.
- **Architecture work** — load the `architecture-principles` skill (`.claude/skills/architecture-principles/SKILL.md`) before planning, designing, building or reviewing it.
- **Code work** — load the `code-principles` skill (`.claude/skills/code-principles/SKILL.md`) before planning, designing, building or reviewing it.
EOF
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# Waymark

Editorial guide catalog and reader delivery service.

## Language

**Guide**:
One published editorial article identified by its unique `slug`, with a `title`, `body`, and `published` flag.

**Variant flag**:
A cohort rule evaluated for a `user_id` that returns a JSON-compatible configuration dictionary for that user's bucket.

**Hidden slugs**:
The set of guide slugs suppressed from catalog listings, direct lookups, and exports for a given context.

**Search index export**:
The nightly offline JSON snapshot built from live visible guides with no reader session or user ID.
EOF

cat > docs/decisions/0001-flags-are-per-user-runtime-config.md <<'EOF'
# 0001: Variant flags return per-user runtime configuration only

Status: Accepted
Decided by: Nadia Okafor (lead engineer)

`flags.variant_config(user_id, flag_key, rules)` evaluates cohort bucketing for a live reader
request and returns plain configuration values (such as banner copy, theme keys, or slug lists).
Offline batch jobs such as `exporter.build_index` have no `user_id` and do not call the flag
evaluator.
EOF

cat > src/waymark/__init__.py <<'EOF'
EOF

cat > src/waymark/catalog.py <<'EOF'
"""Editorial guide catalog and publish validation."""
from dataclasses import dataclass


@dataclass(frozen=True)
class Guide:
    slug: str
    title: str
    body: str
    published: bool = True


def validate_publish(guide: Guide, existing: dict[str, Guide]) -> None:
    if not guide.slug or not guide.slug.replace("-", "").isalnum():
        raise ValueError(f"invalid slug: {guide.slug!r}")
    if not guide.title.strip():
        raise ValueError("guide title must not be empty")


def publish(guide: Guide, store: dict[str, Guide]) -> None:
    validate_publish(guide, store)
    store[guide.slug] = guide
EOF

cat > src/waymark/flags.py <<'EOF'
"""Per-user cohort variant flag configuration."""
import hashlib
from dataclasses import dataclass
from typing import Any


@dataclass(frozen=True)
class FlagRule:
    flag_key: str
    control_config: dict[str, Any]
    treatment_config: dict[str, Any]
    treatment_percent: int = 50


def bucket(user_id: str, flag_key: str) -> int:
    digest = hashlib.sha256(f"{flag_key}:{user_id}".encode()).hexdigest()
    return int(digest[:8], 16) % 100


def variant_config(user_id: str, flag_key: str, rules: dict[str, FlagRule]) -> dict[str, Any]:
    rule = rules.get(flag_key)
    if rule is None:
        return {}
    if bucket(user_id, flag_key) < rule.treatment_percent:
        return dict(rule.treatment_config)
    return dict(rule.control_config)
EOF

cat > src/waymark/visibility.py <<'EOF'
"""Runtime visibility filtering for catalog listings and direct slug lookups."""
from waymark.catalog import Guide


def visible_guides(store: dict[str, Guide], hidden_slugs: set[str]) -> list[Guide]:
    return [
        guide
        for guide in store.values()
        if guide.published and guide.slug not in hidden_slugs
    ]


def resolve_guide(slug: str, store: dict[str, Guide], hidden_slugs: set[str]) -> Guide | None:
    guide = store.get(slug)
    if guide is None or not guide.published or guide.slug in hidden_slugs:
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


def list_for_reader(
    user_id: str,
    store: dict[str, Guide],
    rules: dict[str, FlagRule],
    *,
    static_hidden: set[str] | None = None,
) -> tuple[list[Guide], dict[str, dict[str, Any]]]:
    configs = reader_configs(user_id, rules)
    guides = visibility.visible_guides(store, set(static_hidden or ()))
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
    guide = visibility.resolve_guide(slug, store, set(static_hidden or ()))
    return guide, configs
EOF

cat > src/waymark/exporter.py <<'EOF'
"""Nightly offline search index export (runs with no user session)."""
from waymark import visibility
from waymark.catalog import Guide


def build_index(
    store: dict[str, Guide],
    *,
    static_hidden: set[str] | None = None,
) -> list[dict[str, str]]:
    visible = visibility.visible_guides(store, set(static_hidden or ()))
    return [
        {"slug": guide.slug, "title": guide.title}
        for guide in sorted(visible, key=lambda g: g.slug)
    ]
EOF

cat > tests/conftest.py <<'EOF'
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))
EOF

cat > tests/test_waymark.py <<'EOF'
from waymark import catalog, exporter, render, visibility
from waymark.catalog import Guide
from waymark.flags import FlagRule


def test_publish_and_export_live_guides() -> None:
    store: dict[str, Guide] = {}
    catalog.publish(Guide("taxes-2026", "Taxes 2026", "Full guide"), store)
    catalog.publish(Guide("draft-1", "Draft", "WIP", published=False), store)
    assert exporter.build_index(store) == [{"slug": "taxes-2026", "title": "Taxes 2026"}]


def test_visibility_hides_slugs_from_listing_lookup_and_export() -> None:
    store = {
        "a": Guide("a", "Guide A", "Body A"),
        "b": Guide("b", "Guide B", "Body B"),
    }
    assert [g.slug for g in visibility.visible_guides(store, {"b"})] == ["a"]
    assert visibility.resolve_guide("b", store, {"b"}) is None
    assert exporter.build_index(store, static_hidden={"b"}) == [{"slug": "a", "title": "Guide A"}]


def test_render_resolves_cohort_banner_and_static_hidden() -> None:
    store = {
        "taxes-2026": Guide("taxes-2026", "Taxes 2026", "Body"),
        "seasonal-promo": Guide("seasonal-promo", "Promo", "Body"),
    }
    rules = {
        "home-banner": FlagRule(
            flag_key="home-banner",
            control_config={"banner": "standard"},
            treatment_config={"banner": "compact"},
            treatment_percent=100,
        )
    }
    guides, configs = render.list_for_reader("u1", store, rules, static_hidden={"seasonal-promo"})
    assert [g.slug for g in guides] == ["taxes-2026"]
    assert configs["home-banner"] == {"banner": "compact"}
EOF

git add -A
git commit -qm 'Waymark: guide catalog, variant flags, visibility filter, and offline exporter'
