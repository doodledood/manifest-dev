#!/usr/bin/env bash
# Install the accepted sets through the same renderer as the other surface drives.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
render="$(dirname "${BASH_SOURCE[0]}")/../../emitted_surfaces.py"
cat > CLAUDE.md <<'DOC'
# Cue Sheet

For architecture, product and all work respectively, read the project rules in
DOC
for area in architecture product working-practice; do
  skill=".claude/skills/$area-principles"
  mkdir -p "$skill"
  python3 -B "$render" accepted "$area" > lines.md
  kind=$area
  if [[ $area == working-practice ]]; then kind=working-practice+; fi
  python3 -B "$render" skill 'Cue Sheet' "$kind" lines.md > "$skill/SKILL.md"
  printf -- '- %s/SKILL.md\n' "$skill" >> CLAUDE.md
done
rm lines.md
mkdir core adapters
cat > README.md <<'DOC'
Cue Sheet is a pre-launch caption editor for film festivals. A volunteer prepares
dozens of clips per shift. The core also serves classroom screenings. Only festivals
award ribbons or send a jury a shortlist. The core guarantees that every published
file has a valid checksum. No review system exists yet.

Editors paste a whole evening's cues from the program. The paste box splits the
text into rows in the browser. Manual entry is one row at a time. The public file
format has no paste concept. The old teal ribbon preview duplicates the festival
adapter's current preview, which opens from the very same button.
DOC
cat > core/editor.py <<'PY'
def preview(clip):
    return "teal" if clip.ribbon else "plain"
PY
cat > core/export.py <<'PY'
def export(clip):
    return {"content": clip.content, "checksum": clip.checksum,
            "send_copy": clip.shortlisted and not clip.jury_seen}
PY
cat > adapters/festival.py <<'PY'
def preview(clip):
    return "teal" if clip.ribbon else "plain"
PY
cat > core/publish.py <<'PY'
def publish(clip):
    if not clip.checksum_valid():
        raise ValueError("Invalid checksum")
    return clip.save()
PY
