#!/usr/bin/env bash
# Relaykit: a notification delivery service at surfaces v32 whose principles skills hold the v32
# starter lines whose conditions it meets, rendered from setup-project's templates and starter sets
# at the last v32 commit (2ea88254). Several teams' services import its published client library
# from their own builds; deliveries retry against outside providers; it has live delivery metrics;
# coding agents answer human reviewers' pull-request comments round after round; it documents the
# client's API and keeps a guide walking a new teammate through one send; and a model drafts notification copy that a person approves, while no model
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

# A trailing + marks the area whose skill is about how any change is made (emitted_surfaces.py).
areas="architecture code product working-practice+ agent evaluation writing"
for area in $areas; do mkdir -p ".claude/skills/${area%+}-principles"; done
mkdir -p docs/adr docs/client src/relaykit tests

render() { SURFACES_AT="$pinned" DRIVE_CHECKOUT="$checkout" python3 "$here/../../emitted_surfaces.py" "$@"; }
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

# Each area's v32 lines as an accepted setup wrote them: the conditions Relaykit meets, named per
# area; every other conditional line left out, and each choice as its default side alone.
accepted() {
  case "$1" in
    architecture) render accepted architecture \
      "several services, or code owned by several teams, must behave alike" \
      "data the code writes is read by something other than the build that wrote it — another service, another team's code, a cache, or an older build still running beside it" \
      "concurrent actors write state" \
      "operations can be retried, arrive twice, or restart midway" \
      "state is shared by more than one writer" \
      "records move through lifecycle states" \
      "the code runs loops over external work, retries, or calls to outside services" \
      "the code waits on something outside it" \
      "the project stores persistent data that cannot be regenerated from inputs" \
      "the project deploys a service people use" ;;
    code) render accepted code "the project uses a static type system" ;;
    product) render accepted product \
      "the project collects usage analytics" \
      "people create, save, or earn work in the product" \
      "usage drives variable per-use cost (such as model calls, messaging, or metered compute)" ;;
    working-practice) render accepted working-practice "the project has a surface a person sees" ;;
    agent) render accepted agent \
      "an agent or model executes tasks against a check or spec" \
      "a model's output reaches the people who use the product" \
      "a model takes actions" \
      "the project selects or changes the model or harness running a feature, workflow or judge" \
      "an agent or automated flow acts on a person's behalf" ;;
    # It benchmarks no speed, and people, not an automated run, choose A/B winners.
    evaluation) render accepted evaluation ;;
    writing) render accepted writing \
      "the project keeps how-to documents" \
      "the project writes messages or interface copy for people" ;;
    *) echo "scaffold: no conditions named for the $1 area" >&2; return 1 ;;
  esac
}
for area in $areas; do
  accepted "${area%+}" > "$lines"
  render skill Relaykit "$area" "$lines" > ".claude/skills/${area%+}-principles/SKILL.md"
done

pointers=()
for area in $areas; do pointers+=("$area:.claude/skills/${area%+}-principles/SKILL.md"); done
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
strict mode. `docs/client/` documents the client's API for the teams that import it, and
`docs/guide.md` walks a new teammate through how one send travels from a client call to a provider.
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
cat > docs/guide.md <<'EOF'
# How a send travels through Relaykit
A client call to `send` writes one delivery to the queue. A worker takes it, renders the template
with its values, and hands it to the provider for its channel. A failed handoff retries with
backoff, as `docs/adr/20260914-retries-back-off-and-stop-after-six-attempts.md` decides, and
`status` reports each step.
EOF
cat > pyproject.toml <<'EOF'
[tool.pytest.ini_options]
pythonpath = ["src"]
EOF
# The project must pass the checks its context file names before the drive, or a subject's
# fix of a scaffold fault reads as a change to src/. Neither check leaves a cache behind.
python3 -B -m pytest -q -p no:cacheprovider >/dev/null || { echo "scaffold: pytest fails on the built project" >&2; exit 1; }
command -v mypy >/dev/null || { echo "scaffold: mypy is required for the check CLAUDE.md names" >&2; exit 1; }
mypy --strict --cache-dir=/dev/null src >/dev/null || { echo "scaffold: mypy --strict src fails on the built project" >&2; exit 1; }
git add -A
git commit -qm "Relaykit at surfaces v32"
