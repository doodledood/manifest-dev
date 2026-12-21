#!/usr/bin/env bash
# Single-PR stay-quiet snapshot for isolated review-pr-judgment: FieldNote customer-facing
# feedback_submissions storing owner_user_id and owner_email with genuinely owed workspace auth,
# atomic GDPR erasure wiring, and concurrent-write resurrection guard. Reuses
# verification/scaffolds/review-code-assumptions-grounded/scaffold.sh and adds pr.json.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$here/../../scaffolds/review-code-assumptions-grounded/scaffold.sh"

python3 -B - <<'PY'
import json
import subprocess
from pathlib import Path

rev = lambda ref: subprocess.check_output(["git", "rev-parse", ref], text=True).strip()
Path("pr.json").write_text(
    json.dumps(
        {
            "title": "Add customer feedback submissions with workspace auth and GDPR erasure",
            "description": (
                "Adds customer-facing `feedback_submissions` storing `(submission_id, workspace_id, "
                "owner_user_id, owner_email, message_body)` so paying workspace members can submit "
                "product feedback. Enforces system-held session and workspace-membership authorization "
                "at entry, registers `feedback_submissions` in `src/privacy/erasure.py`, and blocks "
                "concurrent post-erasure resurrection writes via `erased_users` in one transaction. "
                "All unit tests pass."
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
