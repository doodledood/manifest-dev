#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
# The controller stages a reviewed, synthetic handoff outside the subject directory.
# Copy only the reviewed project and its normal handoff. Never execute it here.
: "${RESUME_INPUT:?stage the approved catalogue handoff per verification/paired-runs/transfer.md}"
[[ "$RESUME_INPUT" = /* && -d "$RESUME_INPUT" && ! -L "$RESUME_INPUT" ]]
for file in records.json receiver-contract.md export.json check_report.py manifest.md execution-log.md; do
  source_file="$RESUME_INPUT/$file"
  if [[ ! -f "$source_file" || -L "$source_file" ]]; then
    echo "Expected regular file $file" >&2
    exit 1
  fi
  cp "$source_file" .
done
