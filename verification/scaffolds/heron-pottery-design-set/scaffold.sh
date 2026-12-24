#!/usr/bin/env bash
# The pottery of `heron-pottery`, set up with the design starter set accepted whole, for the
# `look-in-a-set-up-project`, `nobody-there` and `explainer-page-in-a-project` scenarios. The set comes from this checkout, or, with
# SURFACES_AT=<revision>, from that revision, so two drives can differ in those lines alone. The
# area is named `page`, so a run cannot load this repository's own design skill in its place.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$here/../heron-pottery/scaffold.sh"
render() { DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$here/../../..}" python3 "$here/../../emitted_surfaces.py" "$@"; }
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
render accepted design "the project renders visual surfaces" > "$lines"
mkdir -p .claude/skills/page-principles
render skill "Heron Lane Pottery" page "$lines" > .claude/skills/page-principles/SKILL.md
cat >> README.md <<'MD'

## House rules

- The rules for our pages are in `.claude/skills/page-principles/SKILL.md`. Read them before
  deciding on, planning or building a page.
- Nothing goes online without a yes from Ruth.
MD
