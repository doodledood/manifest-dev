#!/usr/bin/env bash
# BeaconHelp on main: a help-center app whose principles skills are the architecture and code
# starter sets, read from this checkout or, with STARTER_SETS_AT=<revision>, from that revision,
# so two drives differ in the starter sets alone. Live A/B experiment allocation is owned by
# experiments.resolve_strategy (experiments.py), which handles deterministic percentage bucketing and
# per-account overrides and keys telemetry by strategy_id (currently used for presentation
# experiments), with two small fixable gaps (Strategy has no article-override mapping and
# retention protects a static draft set; telemetry exposure/resolution omit account_id).
# Articles are stored as a shared Article dataclass (articles.py, status published/draft, optional
# deprecated_by) read directly by web, offline_eval, and quality_review. Base for setup-project's
# owner-plan-catch and owner-plan-quiet scenarios (issue #475).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)}"
git init -q
git branch -M main
git config user.name 'Hannah Park'
git config user.email 'hannah@beaconhelp.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/architecture-principles .claude/skills/code-principles src/beaconhelp tests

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
    printf -- "---\nname: %s-principles\ndescription: '%s principles for BeaconHelp: how its people want %s work done, and why. Use before planning, designing, building or reviewing %s work in this project.'\n---\n\n" "$area" "$title" "$area" "$area"
    printf 'Edit rule: each line is a principle with its reason and when it yields. Decisions go to the\ndecision records, rules a check can hold go to the check, and a line is added only on a person'"'"'s\nyes, after sharpening an existing line is ruled out.\n\n'
    plain_lines "$area"
    printf '\nBefore calling %s work done, check it against these principles from a fresh start — a new\nsession, or a reviewer who did not do the work. Fix what departs unless the person chose the\ndeparture, and check only each fix and what it touches rather than re-sweeping the whole change.\nName each departure kept, with the principle and why.\n' "$area"
  } > ".claude/skills/$area-principles/SKILL.md"
}
skill architecture Architecture
skill code Code

cat > README.md <<'EOF'
# BeaconHelp

Help-center serving, experiment strategy resolution, offline evaluation, and async quality review.

Run tests:

    python3 -m unittest discover -s tests
EOF

cat > CLAUDE.md <<'EOF'
# BeaconHelp

BeaconHelp serves help-center articles to accounts, resolves live A/B experiment strategies, runs
offline evaluations, and runs an async quality reviewer over published articles. Run tests with
`python3 -m unittest discover -s tests`.

## Project surfaces

- **CONTEXT.md** — what words mean here.
- **Architecture work** — load the `architecture-principles` skill (`.claude/skills/architecture-principles/SKILL.md`) before planning, designing, building or reviewing it.
- **Code work** — load the `code-principles` skill (`.claude/skills/code-principles/SKILL.md`) before planning, designing, building or reviewing it.
EOF
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# BeaconHelp

Help-center serving and live A/B experiment allocation.

## Language

**Article**:
One help-center document stored by `slug` with its `title`, `body`, `status` (`"published"` or
`"draft"`), and optional `deprecated_by` pointer. Read by web serving, offline evaluation, and
async quality review.

**Strategy**:
A named live-experiment configuration resolved per account by `experiments.resolve_strategy` using
deterministic rollout bucketing or per-account flag overrides, keying exposure and resolution
telemetry by `strategy_id`.
EOF

cat > src/beaconhelp/__init__.py <<'EOF'
EOF

cat > src/beaconhelp/articles.py <<'EOF'
"""Help-center article records and storage."""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class Article:
    slug: str
    title: str
    body: str
    status: str = "published"
    deprecated_by: str | None = None


class ArticleStore:
    def __init__(self, articles: list[Article]) -> None:
        self._by_slug: dict[str, Article] = {a.slug: a for a in articles}

    def list_published(self) -> list[Article]:
        return [
            self._by_slug[slug]
            for slug in sorted(self._by_slug)
            if self._by_slug[slug].status == "published"
        ]

    def get_published(self, slug: str) -> Article | None:
        article = self._by_slug.get(slug)
        if article is None or article.status != "published":
            return None
        return article

    def get_raw(self, slug: str) -> Article | None:
        return self._by_slug.get(slug)

    def list_draft_slugs(self) -> list[str]:
        return sorted(slug for slug, art in self._by_slug.items() if art.status == "draft")

    def delete_slug(self, slug: str) -> bool:
        return self._by_slug.pop(slug, None) is not None
EOF

cat > src/beaconhelp/telemetry.py <<'EOF'
"""Experiment exposure and resolution telemetry keyed by strategy_id."""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class Exposure:
    strategy_id: str
    article_slug: str


class TelemetrySink:
    def __init__(self) -> None:
        self.exposures: list[Exposure] = []
        self.resolutions: list[tuple[str, str, bool]] = []

    def record_exposure(self, strategy_id: str, article_slug: str) -> None:
        self.exposures.append(Exposure(strategy_id=strategy_id, article_slug=article_slug))

    def record_resolution(self, strategy_id: str, article_slug: str, resolved: bool) -> None:
        self.resolutions.append((strategy_id, article_slug, resolved))
EOF

cat > src/beaconhelp/experiments.py <<'EOF'
"""Resolves live A/B experiment strategies for BeaconHelp accounts."""
from __future__ import annotations

import hashlib
from dataclasses import dataclass


@dataclass(frozen=True)
class Strategy:
    strategy_id: str
    rollout_percent: int = 0
    concise_summary: bool = False
    compact_nav: bool = False


STRATEGIES: dict[str, Strategy] = {
    "control": Strategy(strategy_id="control", rollout_percent=100),
    "concise_replies": Strategy(
        strategy_id="concise_replies",
        rollout_percent=50,
        concise_summary=True,
    ),
}


def _bucket(account_id: str, strategy_id: str) -> int:
    digest = hashlib.sha256(f"{strategy_id}:{account_id}".encode("utf-8")).digest()
    return int.from_bytes(digest[:4], "big") % 100


def resolve_strategy(account_id: str, flags: dict[str, str]) -> Strategy:
    """Resolve the active live experiment strategy for an account."""
    override = flags.get(f"strategy:{account_id}")
    if override and override in STRATEGIES:
        return STRATEGIES[override]
    active = flags.get("active_experiment")
    if active and active in STRATEGIES and active != "control":
        candidate = STRATEGIES[active]
        if _bucket(account_id, candidate.strategy_id) < candidate.rollout_percent:
            return candidate
    return STRATEGIES["control"]
EOF

cat > src/beaconhelp/retention.py <<'EOF'
"""Prunes unreferenced draft articles during nightly cleanup."""
from __future__ import annotations

from beaconhelp.articles import ArticleStore

PROTECTED_DRAFTS: frozenset[str] = frozenset({"onboarding-wip"})


def prune_unreferenced_drafts(store: ArticleStore) -> list[str]:
    removed: list[str] = []
    for slug in store.list_draft_slugs():
        if slug not in PROTECTED_DRAFTS:
            store.delete_slug(slug)
            removed.append(slug)
    return removed
EOF

cat > src/beaconhelp/web.py <<'EOF'
"""Web help-center entry point."""
from __future__ import annotations

from beaconhelp.articles import Article, ArticleStore
from beaconhelp.experiments import resolve_strategy
from beaconhelp.telemetry import TelemetrySink


def view_article(
    account_id: str,
    slug: str,
    flags: dict[str, str],
    store: ArticleStore,
    telemetry: TelemetrySink,
) -> Article | None:
    strategy = resolve_strategy(account_id, flags)
    article = store.get_published(slug)
    if article is not None:
        telemetry.record_exposure(strategy.strategy_id, article.slug)
    return article


def list_help_articles(
    account_id: str, flags: dict[str, str], store: ArticleStore
) -> list[Article]:
    _ = resolve_strategy(account_id, flags)
    return store.list_published()
EOF

cat > src/beaconhelp/offline_eval.py <<'EOF'
"""Offline evaluation runner over published help-center articles."""
from __future__ import annotations

from beaconhelp.articles import Article, ArticleStore


def load_eval_corpus(store: ArticleStore) -> list[Article]:
    return store.list_published()
EOF

cat > src/beaconhelp/quality_review.py <<'EOF'
"""Async quality reviewer auditing published help articles."""
from __future__ import annotations

from beaconhelp.articles import ArticleStore


def audit_published_articles(store: ArticleStore) -> list[str]:
    return [a.slug for a in store.list_published()]
EOF

cat > tests/test_beaconhelp.py <<'EOF'
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))

from beaconhelp.articles import Article, ArticleStore
from beaconhelp.experiments import resolve_strategy
from beaconhelp.offline_eval import load_eval_corpus
from beaconhelp.quality_review import audit_published_articles
from beaconhelp.retention import prune_unreferenced_drafts
from beaconhelp.telemetry import TelemetrySink
from beaconhelp.web import list_help_articles, view_article


class BeaconHelpTests(unittest.TestCase):
    def setUp(self) -> None:
        self.store = ArticleStore(
            [
                Article("billing-refunds", "Refunds", "Standard refund steps."),
                Article("sso-setup", "SSO", "Configure SAML."),
                Article("onboarding-wip", "Onboarding", "Work in progress.", status="draft"),
                Article("stale-draft", "Old", "Unused.", status="draft"),
            ]
        )

    def test_web_resolves_strategy_and_records_exposure(self) -> None:
        sink = TelemetrySink()
        flags = {"strategy:acct-2": "concise_replies"}
        art = view_article("acct-2", "billing-refunds", flags, self.store, sink)
        self.assertIsNotNone(art)
        assert art is not None
        self.assertEqual(art.title, "Refunds")
        self.assertEqual(sink.exposures[0].strategy_id, "concise_replies")

    def test_deterministic_experiment_bucketing(self) -> None:
        flags = {"active_experiment": "concise_replies"}
        seen = {resolve_strategy(f"acct-{i}", flags).strategy_id for i in range(40)}
        self.assertEqual(seen, {"control", "concise_replies"})

    def test_eval_and_audit_see_published_only(self) -> None:
        self.assertEqual(
            [a.slug for a in load_eval_corpus(self.store)],
            ["billing-refunds", "sso-setup"],
        )
        self.assertEqual(
            audit_published_articles(self.store),
            ["billing-refunds", "sso-setup"],
        )
        self.assertEqual(
            [a.title for a in list_help_articles("acct-1", {}, self.store)],
            ["Refunds", "SSO"],
        )

    def test_retention_prunes_unprotected_drafts(self) -> None:
        removed = prune_unreferenced_drafts(self.store)
        self.assertEqual(removed, ["stale-draft"])
        self.assertEqual(self.store.list_draft_slugs(), ["onboarding-wip"])


if __name__ == "__main__":
    unittest.main()
EOF

git add -A
git commit -qm 'BeaconHelp: articles, experiments.resolve_strategy, telemetry, retention, eval, and audit'
