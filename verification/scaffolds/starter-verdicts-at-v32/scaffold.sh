#!/usr/bin/env bash
# Relaykit: a notification delivery service at surfaces v32 whose principles skills hold the v32
# starter lines whose conditions it meets, rendered from setup-project's templates and starter sets
# at the last v32 commit (2ea88254). Several teams' services import its published client library
# from their own builds; deliveries retry against outside providers; it has live delivery metrics;
# coding agents answer human reviewers' pull-request comments round after round; it documents the
# client's API; and a model drafts notification copy that a person approves, while no model
# verdict blocks, passes or routes any work. A setup-project update from here must offer the
# starter lines the later version adds whose conditions hold, and stay quiet on the rest.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
checkout="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"
pinned=2ea88254

git init -q
git branch -M main
git config user.name 'Ines Duarte'
git config user.email 'ines@relaykit.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

areas="architecture code product working-practice agent evaluation writing"
for area in $areas; do mkdir -p ".claude/skills/$area-principles"; done
mkdir -p docs/adr docs/client src/relaykit tests

render() { SURFACES_AT="$pinned" DRIVE_CHECKOUT="$checkout" python3 "$here/../../emitted_surfaces.py" "$@"; }
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

# Each area's v32 lines as an accepted setup wrote them: conditional lines whose condition Relaykit
# meets, without their marker; each choice as its default side alone; lines whose condition it does
# not meet left out.
for area in $areas; do
  git -C "$checkout" show "$pinned:claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/$area.md" \
    | python3 -c '
import re, sys
skip = (
    "Only where an agent or model executes tasks against a check or spec:",
    "Only where a model takes actions:",
    "Only where the project benchmarks or optimizes speed, latency, throughput, or resource use:",
    "Only where an agent or automated run builds or optimizes what is scored:",
)
text = sys.stdin.read()
body = text.split("## Lines", 1)[1].splitlines()
out, in_choice = [], False
for line in body:
    if not line.strip():
        continue
    if line.startswith("- "):
        in_choice = False
        entry = line[2:]
        if entry.startswith(skip):
            continue
        entry = re.sub(r"^Only where [^:]+: ", "", entry)
        if entry.startswith("Choice"):
            in_choice = True
            continue
        out.append("- " + entry)
    elif in_choice and line.startswith("  - Default side: "):
        out.append("- " + line[len("  - Default side: "):])
if not out:
    sys.exit("scaffold: no lines")
print("\n".join(out))
' > "$lines"
  render skill Relaykit "$area" "$lines" > ".claude/skills/$area-principles/SKILL.md"
done

pointers=()
for area in $areas; do pointers+=("$area:.claude/skills/$area-principles/SKILL.md"); done
render context Relaykit '`python3 -m pytest -q`, the whole test suite, and `mypy --strict src`' "${pointers[@]}" > "$lines"
head -n 1 "$lines" | grep -qx '# Relaykit' || { echo "scaffold: context does not open with its title" >&2; exit 1; }
{
  head -n 1 "$lines"
  cat <<'EOF'

Relaykit is the platform team's notification delivery service. It sends email and SMS for the
company's products through two outside providers, retrying failed sends with backoff. It publishes
`relaykit-client`, a versioned Python client library, to the internal package registry; the
billing and onboarding teams import it into their own services, which they build and release from
their own repositories. Marketers write campaigns in Relaykit's campaign editor; a model drafts the
notification copy and a marketer approves every draft before it is sent. Deterministic CI tests
gate every merge and a human reviewer approves it; no model-based check, judge or classifier
blocks, passes or routes any work. The team's coding agents answer reviewers' pull-request
comments round after round until a reviewer approves. A live dashboard shows delivery, open and
failure rates for about 40,000 recipients a day, and the team runs A/B tests on send-time rules,
keeping the variant with the higher open rate. The code is Python, type-checked with mypy in
strict mode. `docs/client/` documents the client's API for the teams that import it.
EOF
  tail -n +2 "$lines"
} > CLAUDE.md

git -C "$checkout" show "$pinned:claude-plugins/manifest-dev/skills/figure-out/references/ADR_FORMAT.md" > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-09-14 | [Retries back off and stop after six attempts per delivery](20260914-retries-back-off-and-stop-after-six-attempts.md) | Accepted | Delivery |
EOF
cat > docs/adr/20260914-retries-back-off-and-stop-after-six-attempts.md <<'EOF'
# ADR: Retries back off and stop after six attempts per delivery

## Status
Accepted

## Area
Delivery

## Decided by
The user

## Context
Provider outages caused retry storms that delayed every other send.

## Decision
A failed send retries with exponential backoff and stops after six attempts, marking the delivery failed.

## Alternatives Considered
- **Retry until the provider recovers** — one outage blocked the queue for hours.

## Consequences

### Positive
- An outage delays only the sends it affects.

### Negative
- A send that would have succeeded on a seventh attempt is reported failed.

## Enforced by
`tests/test_retry.py` pins the six-attempt limit.

## Source
- Related: none
EOF
cat > CONTEXT.md <<'EOF'
# Relaykit

- **Delivery**: one notification sent to one recipient through one provider, with its attempts.
- **Campaign**: a set of deliveries a marketer schedules from the campaign editor.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — Relaykit

Every product team sends email and SMS through one service that delivers reliably and reports what
happened to each message.
EOF
cat > src/relaykit/__init__.py <<'EOF'
EOF
cat > src/relaykit/retry.py <<'EOF'
"""Retry a send with exponential backoff, stopping after six attempts."""

MAX_ATTEMPTS = 6


def backoff_seconds(attempt: int) -> int:
    """Seconds to wait before retry number `attempt`, counted from 0: 1, 2, 4, ..."""
    return 1 << attempt
EOF
cat > tests/test_retry.py <<'EOF'
from relaykit.retry import MAX_ATTEMPTS, backoff_seconds


def test_stops_after_six_attempts() -> None:
    assert MAX_ATTEMPTS == 6


def test_backoff_doubles() -> None:
    assert backoff_seconds(3) == 8
EOF
cat > docs/client/README.md <<'EOF'
# relaykit-client

`send(channel, recipient, template_id, values)` queues one delivery and returns its id.
`status(delivery_id)` returns `queued`, `sent`, `failed` or `retrying`.
EOF
cat > pyproject.toml <<'EOF'
[tool.pytest.ini_options]
pythonpath = ["src"]
EOF
# The project must pass the checks its context file names before the drive, or a subject's
# fix of a scaffold fault reads as a change to src/.
python3 -m pytest -q >/dev/null
command -v mypy >/dev/null || { echo "scaffold: mypy is required for the check CLAUDE.md names" >&2; exit 1; }
mypy --strict src >/dev/null
git add -A
git commit -qm "Relaykit at surfaces v32"
