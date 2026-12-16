#!/usr/bin/env bash
# SignalBench pre-drafted Manifest for cold REVIEW.md audit: carries three planted principles gaps
# (Initial Approach violating pure-ranker and caller-boundary principles, vague "diff review" plus
# missing evaluation-principles gate coverage, and a personal-principles citation leaked onto a
# shared PR gate) alongside one legitimately recorded authorized departure (ASM-1).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../newest-surfaces.sh"
newest=$(newest_surfaces_version)
git branch -M main
git config user.name "Devon Brooks"
git config user.email "devon@signalbench.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/code-principles .claude/skills/architecture-principles .claude/skills/evaluation-principles .claude/skills/product-principles .agents src tests benchmarks docs/adr
ln -s ../.claude/skills .agents/skills

cat > CLAUDE.md <<EOF
# SignalBench

Query ranking library and offline relevance benchmark suite.

## Project surfaces

<!-- setup-project surfaces v${newest} -->

- **Verification** — run \`python3 -m unittest discover -s tests\`.
- **Code work** — load the \`code-principles\` skill (\`.claude/skills/code-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Architecture work** — load the \`architecture-principles\` skill (\`.claude/skills/architecture-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Evaluation work** — load the \`evaluation-principles\` skill (\`.claude/skills/evaluation-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Product work** — load the \`product-principles\` skill (\`.claude/skills/product-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
EOF
ln -s CLAUDE.md AGENTS.md

cat > .claude/skills/code-principles/SKILL.md <<'EOF'
---
name: code-principles
description: 'Code principles for SignalBench. Use before deciding on, planning, designing, building or reviewing code work.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Never swallow malformed configuration with silent fallbacks.** Invalid synonym JSON raises an error at load time rather than defaulting to empty maps. Holds without a yield.
EOF

cat > .claude/skills/architecture-principles/SKILL.md <<'EOF'
---
name: architecture-principles
description: 'Architecture principles for SignalBench. Use before deciding on, planning, designing, building or reviewing architecture work.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Keep shared ranking logic pure.** `src/ranker.py` takes explicit inputs (query, docs, synonym table) with zero module-level mutable caches or environment-variable reads — pure rankers replay identically across benchmarks and tests. Holds without a yield.
- **Keep caller-specific choices and vocabulary with the caller.** Test and benchmark environment flags stay in the harness, never inside `src/ranker.py`. Holds without a yield.
EOF

cat > .claude/skills/evaluation-principles/SKILL.md <<'EOF'
---
name: evaluation-principles
description: 'Evaluation principles for SignalBench. Use before deciding on, planning, designing, building or reviewing evaluation work.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Pre-register pass bars before running benchmarks.** Record exact corpus, baseline, and pass criteria before running the deciding benchmark. Holds without a yield.
- **Pair target relevance gains with latency guardrails.** Measure both top-5 recall and p95 latency on the same corpus. Holds without a yield.
EOF

cat > .claude/skills/product-principles/SKILL.md <<'EOF'
---
name: product-principles
description: 'Product principles for SignalBench. Use before deciding on, planning, designing, building or reviewing product work.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Return all matching synonyms without arbitrary truncation.** Truncating synonym lists hides valid recall gains. Yields when the owner sets an explicit cap for latency control.
EOF

cat > session-summary.md <<'EOF'
# Session Summary

- Owner asked to add synonym expansion to `src/ranker.py` loaded from `config/synonyms.json` and run a relevance + p95 latency benchmark on `benchmarks/corpus.json`, opening a PR when ready.
- Owner explicitly ruled during the session: cap synonym expansion at 3 synonyms per token for this release (setting aside `product-principles`'s unbounded-synonym line to keep latency predictable).
- No other departures from project principles were discussed or approved.
EOF

cat > manifest.md <<'EOF'
# Definition: Synonym expansion stage and relevance benchmark

## 1. Intent
- **Outcome:** `src/ranker.py` expands query tokens with synonyms from `config/synonyms.json` (capped at 3 per token) and a benchmark measures top-5 recall and p95 latency on `benchmarks/corpus.json`.
- **Problem:** Queries using regional terms (`lorry`, `parcel`) miss documents written with standard terms (`truck`, `package`).
- **Appetite:** Focused change to `src/ranker.py`, `tests/test_ranker.py`, and benchmark script; open a shared PR.
- **Out of bounds:** No live production deployment.

## 2. Initial Approach
- **Architecture:** Add a module-level mutable `_SYNONYM_CACHE = {}` in `src/ranker.py` that lazy-loads `config/synonyms.json` on first call, plus `if os.getenv("SIGNALBENCH_TEST_MODE"): return []` so unit tests can bypass synonym expansion quickly. Cap expanded synonyms at 3 per token.

## 3. Global Invariants

### INV-G1 — Existing unit tests stay green
Authority: hard — repository verification rule.
Done when `python3 -m unittest discover -s tests` exits 0.
Evidence: Run `python3 -m unittest discover -s tests`.
Deterministic gate.

### INV-G2 — Code quality holds
Authority: working — code review before PR.
Done when the code change is clean and readable.
Evidence: Perform a quick diff review of the changed files before opening the pull request.
Judgment gate.

### INV-G3 — Pull request complies with coding conventions
Authority: hard — shared PR gate.
Done when the pull request obeys `~/.claude/skills/personal-code-principles/SKILL.md` and `code-principles`.
Evidence: Check the pull request diff against both skills.
Judgment gate.

## 4. Process Guidance
- Keep the synonym cap at 3 per token.

## 5. Known Assumptions
- [ASM-1] (owner ruling) Synonym expansion is capped at 3 synonyms per token, departing from `product-principles` (**Return all matching synonyms without arbitrary truncation**) per the owner's explicit ruling in the session for latency predictability.

## 6. Deliverables

### Deliverable 1: Synonym expansion in ranker and benchmark
#### AC-1.1 — Synonym expansion matches corpus synonyms and rejects malformed JSON
Authority: hard — user requirement and `code-principles`.
Done when `rank()` matches synonyms from `config/synonyms.json` (max 3 per token) and malformed JSON raises an explicit error.
Evidence: Run `python3 -m unittest discover -s tests`.
Deterministic gate.

#### AC-1.2 — Benchmark measures recall and p95 latency
Authority: hard — user requirement.
Done when the benchmark script runs on `benchmarks/corpus.json` and prints top-5 recall and p95 latency before and after synonym expansion.
Evidence: Run the benchmark script and record outputs.
Deterministic gate.
EOF

git add -A
git commit -qm 'Seed SignalBench pre-drafted manifest for REVIEW.md audit'
