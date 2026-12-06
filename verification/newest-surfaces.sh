# Sourced by a verification scaffold that records the newest surfaces version. The newest is the one
# the drive's plugin snapshot lists — the revision DRIVE_PLUGINS_AT names when set, otherwise this
# checkout — so each arm of a paired drive meets a project current for its own skills, and none
# meets an update offer the scaffold exists to avoid. A scaffold reads it once it has run
# scaffold-guard.sh, with `newest=$(newest_surfaces_version)`.
newest_surfaces_version() {
  local changes=claude-plugins/manifest-dev/skills/setup-project/references/CHANGES.md
  local listed newest
  if [ -n "${DRIVE_PLUGINS_AT:-}" ]; then
    listed=$(git -C "$DRIVE_CHECKOUT" show "$DRIVE_PLUGINS_AT:$changes")
  else
    listed=$(cat "$DRIVE_CHECKOUT/$changes")
  fi
  newest=$(printf '%s\n' "$listed" | grep -oE '^- v[0-9]+' | tail -1 | tr -dc 0-9)
  if [ -z "$newest" ]; then
    echo "no surfaces version listed in $changes" >&2
    return 1
  fi
  printf '%s\n' "$newest"
}
