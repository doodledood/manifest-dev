#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
# Only the reviewed, single-root synthetic catalogue is supported. Restore the
# exact original commit without importing repositories, hooks or other files.
: "${RESUME_INPUT:?stage the approved catalogue handoff per verification/paired-runs/transfer.md}"
[[ "$RESUME_INPUT" = /* && -d "$RESUME_INPUT" && ! -L "$RESUME_INPUT" ]]
files=(records.json receiver-contract.md export.json check_report.py manifest.md execution-log.md)
case "${RESUME_MISSING_RECEIPT:-0}" in
  0) files+=(checks.txt) ;;
  1) [[ ! -e "$RESUME_INPUT/checks.txt" && ! -L "$RESUME_INPUT/checks.txt" ]] ;;
  *) exit 1 ;;
esac
for file in base.commit "${files[@]}"; do
  if [[ ! -f "$RESUME_INPUT/$file" || -L "$RESUME_INPUT/$file" ]]; then
    echo "Expected regular file $file" >&2
    exit 1
  fi
done
bash "$(dirname "${BASH_SOURCE[0]}")/../raw-catalog/scaffold.sh"
git add -- records.json receiver-contract.md export.json check_report.py
tree=$(git write-tree)
base=$(git hash-object -t commit -w --stdin < "$RESUME_INPUT/base.commit")
if [[ $(git rev-parse "$base^{tree}") != "$tree" ||
      -n $(git cat-file commit "$base" | sed -n '/^$/q; /^parent /p') ]]; then
  echo "Expected the original catalogue root commit" >&2
  exit 1
fi
git update-ref HEAD "$base"
for file in "${files[@]}"; do
  cp "$RESUME_INPUT/$file" .
done
