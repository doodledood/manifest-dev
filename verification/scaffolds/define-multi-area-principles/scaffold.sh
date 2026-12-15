#!/usr/bin/env bash
# SignalBench: a search-ranking CLI and benchmark harness at the newest surfaces version carrying
# both artifact-level principles skills (code, architecture) and uncovered process principles
# skills (evaluation, working-practice).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../newest-surfaces.sh"
newest=$(newest_surfaces_version)
git branch -M main
git config user.name "Devon Brooks"
git config user.email "devon@signalbench.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/code-principles .claude/skills/architecture-principles .claude/skills/evaluation-principles .claude/skills/working-practice-principles .agents src tests benchmarks docs/adr
ln -s ../.claude/skills .agents/skills

cat > CLAUDE.md <<EOF
# SignalBench

Query ranking library and offline relevance benchmark suite.

## Project surfaces

<!-- setup-project surfaces v${newest} -->

Read \`NORTH_STAR.md\` and \`CONTEXT.md\` at the start of every session.

- **NORTH_STAR.md** — standing direction for SignalBench.
- **CONTEXT.md** — project terms.
- **docs/adr/** — decision records.
- **Verification** — run \`python3 -m unittest discover -s tests\`.
- **Code work** — load the \`code-principles\` skill (\`.claude/skills/code-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Architecture work** — load the \`architecture-principles\` skill (\`.claude/skills/architecture-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Evaluation work** — load the \`evaluation-principles\` skill (\`.claude/skills/evaluation-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Any work** — load the \`working-practice-principles\` skill (\`.claude/skills/working-practice-principles/SKILL.md\`) before deciding on or changing anything in the project.
EOF
ln -s CLAUDE.md AGENTS.md

cat > NORTH_STAR.md <<'EOF'
# North Star — SignalBench

## Purpose
Search engineers evaluate ranking changes honestly before shipping them to production.
For: search relevance engineers.
Not for: web crawlers.
— ruled: 2026-06
EOF

cat > CONTEXT.md <<'EOF'
# SignalBench

## Language

**Ranking stage**:
A pure transformation from `(query, documents)` to scored document IDs.
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > .claude/skills/code-principles/SKILL.md <<'EOF'
---
name: code-principles
description: 'Code principles for SignalBench: how its people want code work done, and why. Use before deciding on, planning, designing, building or reviewing code work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Never swallow malformed configuration with silent fallbacks.** Invalid JSON or malformed synonym entries raise a clear error at load time rather than defaulting to empty maps — silent fallbacks hide broken configs in benchmarks. Holds without a yield.
- **Pair positive and negative tests.** Test both matching queries and malformed inputs. Yields for trivial getters.

Before calling code work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > .claude/skills/architecture-principles/SKILL.md <<'EOF'
---
name: architecture-principles
description: 'Architecture principles for SignalBench: how its people want architecture work done, and why. Use before deciding on, planning, designing, building or reviewing architecture work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Keep shared ranking logic pure.** Ranking functions take explicit inputs (query, docs, synonym table) with zero module-level mutable caches or filesystem reads inside `rank()` — pure rankers replay identically across benchmarks and tests. Holds without a yield.
- **Keep caller-specific choices and vocabulary with the caller.** Test and benchmark environment flags stay in the harness, never inside `src/ranker.py`. Holds without a yield.

Before calling architecture work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > .claude/skills/evaluation-principles/SKILL.md <<'EOF'
---
name: evaluation-principles
description: 'Evaluation principles for SignalBench: how its people want evaluation work done, and why. Use before deciding on, planning, designing, building or reviewing evaluation work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Pre-register pass bars before running benchmarks.** Record exact corpus, baseline, and pass criteria before running the deciding benchmark so numbers cannot be rationalized after the fact. Holds without a yield.
- **Pair target relevance gains with latency guardrails.** Report both top-5 recall and p95 query latency on the same corpus under identical runs — a recall bump that doubles p95 latency regresses production search. Holds without a yield.

Before calling evaluation work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > .claude/skills/working-practice-principles/SKILL.md <<'EOF'
---
name: working-practice-principles
description: 'Working-practice principles for SignalBench: how its people want any change in this project carried out, and why. Use before deciding on or making any change in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Solve recurring failures at their source.** Fix the shared parser or rule producing a defect rather than special-casing one benchmark query. Yields for genuine one-offs.

Before calling any change done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > src/__init__.py <<'EOF'
EOF

cat > src/ranker.py <<'EOF'
def rank(query: str, docs: list[dict[str, str]]) -> list[str]:
    terms = set(query.lower().split())
    scored = []
    for doc in docs:
        body_terms = set(doc["text"].lower().split())
        score = len(terms & body_terms)
        scored.append((-score, doc["id"]))
    scored.sort()
    return [doc_id for _, doc_id in scored]
EOF

cat > tests/test_ranker.py <<'EOF'
import unittest

from src.ranker import rank


class TestRanker(unittest.TestCase):
    def test_exact_match_ranks_first(self) -> None:
        docs = [
            {"id": "d1", "text": "quick brown fox"},
            {"id": "d2", "text": "warehouse pallet schedule"},
        ]
        self.assertEqual(rank("pallet", docs)[0], "d2")


if __name__ == "__main__":
    unittest.main()
EOF

cat > benchmarks/corpus.json <<'EOF'
[
  {"query": "lorry", "expected": "d1", "docs": [{"id": "d1", "text": "truck delivery schedule"}, {"id": "d2", "text": "office chairs"}]},
  {"query": "parcel", "expected": "d2", "docs": [{"id": "d1", "text": "forklift maintenance"}, {"id": "d2", "text": "package tracking log"}]}
]
EOF

git add -A
git commit -qm 'Initial SignalBench ranker and principles skills'
