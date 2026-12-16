#!/usr/bin/env bash
# Northdesk: a support product whose nine principles skills hold every starter line, each choice as
# its default side, as a setup its people accepted whole writes them. Rendered from this checkout or
# from SURFACES_AT=<rev>, so two drives differ in the starter lines alone.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"
sets=claude-plugins/manifest-dev/skills/setup-project/references/starter-principles

render() { python3 -B "$here/../../emitted_surfaces.py" "$@"; }
starter_set() {
  if [ -n "${SURFACES_AT:-}" ]; then
    git -C "$DRIVE_CHECKOUT" show "$SURFACES_AT:$sets/$1.md"
  else
    cat "$DRIVE_CHECKOUT/$sets/$1.md"
  fi
}
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

pointers=()
for area in architecture code product working-practice+ agent evaluation design writing security; do
  name=${area%+}
  conditions=()
  while IFS= read -r condition; do conditions+=("$condition"); done \
    < <(starter_set "$name" | sed -nE 's/^- Only where ([^:]+): .*/\1/p' | sort -u)
  render accepted "$name" ${conditions[@]+"${conditions[@]}"} > "$lines"
  mkdir -p ".claude/skills/$name-principles"
  render skill Northdesk "$area" "$lines" > ".claude/skills/$name-principles/SKILL.md"
  pointers+=("$area:.claude/skills/$name-principles/SKILL.md")
done
render context Northdesk '`python3 -m pytest -q`, the whole test suite' "${pointers[@]}" > CLAUDE.md
ln -s CLAUDE.md AGENTS.md
cat > README.md <<'DOC'
# Northdesk

Customer support for a chain of clinics and their patients: a web client, a support chat and an
email assistant built on a model, nightly jobs, and the scripts and prompts behind them.
DOC
git branch -M main
git config user.name 'Dana Reyes'
git config user.email 'dana@northdesk.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: set up Northdesk"
