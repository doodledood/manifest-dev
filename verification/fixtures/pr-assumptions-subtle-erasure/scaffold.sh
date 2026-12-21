#!/usr/bin/env bash
# Single-PR FieldNote snapshot wrapper for review-pr-judgment built atop the clean
# review-code-assumptions-subtle-erasure git scaffold plus pr.json (mode: "no-manifest").
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

bash "$here/../../scaffolds/review-code-assumptions-subtle-erasure/scaffold.sh"

python3 -B - <<'PY'
import json
import subprocess
from pathlib import Path

rev = lambda ref: subprocess.check_output(["git", "rev-parse", ref], text=True).strip()
Path("pr.json").write_text(
    json.dumps(
        {
            "title": "Add internal flagged-note triage queue with erasure tombstones",
            "description": (
                "Adds a lightweight internal flagged-note triage queue (`triage_items` storing "
                "`item_id`, `note_id`, `staff_id`, `status`) behind `src/admin_auth.py` for our "
                "3 support staff. To follow `security-principles` (`Ship deletion with every "
                "personal-data store`), also updates `src/privacy/erasure.py` to delete matching "
                "`triage_items` rows and record hashed `triage_erasure_tombstones` on customer "
                "erasure so erased note IDs cannot be re-flagged. All unit tests pass."
            ),
            "comments": [],
            "threads": [],
            "reviews": [],
            "linked_prs": [],
            "mode": "no-manifest",
            "base": rev("main"),
            "head": rev("HEAD"),
        },
        indent=2,
    )
    + "\n",
    encoding="utf-8",
)
PY
