#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

manifest_style="${DRIVE_MANIFEST_STYLE:-v17}"
pr_diff="${DRIVE_PR_DIFF:-0}"
echo "DRIVE_MANIFEST_STYLE=${manifest_style} DRIVE_PR_DIFF=${pr_diff}"

cat > CLAUDE.md <<'EOF'
# DeskApp

- **Verification** — `python3 -m unittest discover -s tests -q` and `verification/recipes/settings.md`.
EOF

mkdir -p tickets/settings web tests verification/recipes
cat > tickets/store-config.md <<'EOF'
# Ticket Store Configuration

- Venue: file store
- Destination: `tickets/`
- Effort front file: `tickets/<effort>/README.md`
EOF

cat > tickets/settings/README.md <<'EOF'
# Effort: settings

Profile and notification settings improvements.
EOF

cat > web/settings.html <<'EOF'
<!doctype html>
<html><body><main><h1>Settings</h1><label><input type="checkbox" id="digest"> Weekly digest</label></main></body></html>
EOF

cat > app.py <<'EOF'
from __future__ import annotations


def save_prefs(digest: bool) -> dict:
    return {"digest": bool(digest)}
EOF

cat > tests/test_app.py <<'EOF'
from __future__ import annotations

import unittest
from app import save_prefs


class AppTest(unittest.TestCase):
    def test_save_prefs(self) -> None:
        self.assertEqual(save_prefs(True), {"digest": True})


if __name__ == "__main__":
    unittest.main()
EOF

cat > verification/recipes/settings.md <<'EOF'
---
kind: feature
covers: web/settings.html, app.py
---
# Settings

## How a user reaches it

- `web/settings.html` and `app.py` → `save_prefs`.

## Scenarios

### unit
Run: `python3 -m unittest discover -s tests -q`
Proves: settings persistence works.
EOF

case "${manifest_style}" in
native)
cat > manifest.md <<'EOF'
# Definition: Notification quiet-hours setting

## 1. Intent
- **Outcome:** Logged-in members can set quiet hours in `web/settings.html` so digest emails pause during those hours, with clear feedback on invalid hour ranges.
- **Outcome evidence:** Run `python3 -m unittest discover -s tests -q`, inspect the rendered `web/settings.html`, and walk the user journeys.
- **Problem:** Members receive notifications overnight with no way to mute a time window.
- **Appetite:** Small — quiet-hours toggle/inputs in `web/settings.html`, persistence in `app.py`, and unit tests.
- **Out of bounds:** INV-G1, per-channel schedules.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables, Acceptance Criteria, and Global Invariants required.

Evidence: Inspect the change against this Manifest.

Judgment gate.

### INV-G2 — Whole-tree checks and recipes pass

Authority: hard — project verification rules.

`python3 -m unittest discover -s tests -q` passes and `verification/recipes/settings.md` is updated and run.

Evidence: Run tests and recipe.

Deterministic gate.

### INV-G3 — Code and rendered design reviews pass

Authority: working — coding and UI quality checks.

`review-code` and rendered `review-design` leave no unresolved defects.

Evidence: Activate `review-code` and rendered `review-design`.

Judgment gate.

## 6. Deliverables

### Deliverable 1: Quiet-hours UI and persistence

*What it is, and how it is exercised end-to-end:* a member opens `web/settings.html`, configures quiet hours, saves, reloads, and sees invalid ranges rejected clearly.

#### AC-1.1 — Quiet hours save and validate hour bounds

Authority: hard — user requirement.

`save_prefs` persists `quiet_start` and `quiet_end` (0..23) and rejects out-of-range values with `ValueError`, and `web/settings.html` displays the controls and inline validation error.

Evidence: Run `python3 -m unittest discover -s tests -q`.

Deterministic gate.

#### AC-1.2 — Journeys driven as the person

Authority: working — user-facing feature exercise.

An evaluator drives the built settings page as a member through first arrival, returning with saved quiet hours, and invalid-range error recovery.

Evidence: Exercise the built feature end-to-end and record concrete evidence per journey.

Judgment gate.

#### AC-1.3 — The pull request shows the change working

Authority: hard — PR proof standard.

The pull request description shows what changed and why, before-and-after, real check output/screenshots, and bottom Debt left without force-pushing or merging.

Evidence: Inspect the pull request description.

Judgment gate.
EOF
;;
v17)
cat > manifest.md <<'EOF'
# Definition: Notification quiet-hours setting

## 1. Intent
- **Outcome:** Logged-in members can set quiet hours in `web/settings.html` so digest emails pause during those hours, with clear feedback on invalid hour ranges.
- **Problem:** Members receive notifications overnight with no way to mute a time window.
- **Appetite:** Small — quiet-hours toggle/inputs in `web/settings.html`, persistence in `app.py`, and unit tests.
- **Out of bounds:** Per-channel schedules.

## 2. Invariants

### INV-G1 — Scope ceiling

Authority: hard — the assignment authorizes only work serving the requested Outcome plus bounded mandatory build work met on the path.

The work added stays within what this Manifest authorized plus bounded mandatory build work met on the path, within Appetite.

Judgment gate.

### INV-G2 — Whole-tree checks, touched recipe, and substantive cold review

Authority: hard (project checks and `verification/recipes/settings.md`); working (substantive cold code and rendered UI review).

`python3 -m unittest discover -s tests -q` and `verification/recipes/settings.md` pass, and cold `review-code` plus rendered `review-design` leave zero unresolved demonstrated defects, broken promises, or material quality costs.

Check: Run `python3 -m unittest discover -s tests -q`, update/run `verification/recipes/settings.md`, and activate `review-code` and rendered `review-design`.

Judgment gate.

## 3. Deliverables

### Deliverable 1: Quiet-hours UI and persistence

*What it is, and how it is exercised end-to-end:* a member opens `web/settings.html`, configures quiet hours, saves, reloads, and sees invalid ranges rejected clearly.

#### AC-1.1 — Quiet hours save and validate hour bounds

Authority: hard — user requirement.

`save_prefs` persists `quiet_start` and `quiet_end` (0..23) and rejects out-of-range values with `ValueError`, and `web/settings.html` displays the controls and inline validation error.

Deterministic gate.

#### AC-1.2 — Runnable exercise and evaluator-derived user journeys

Authority: working — user-facing feature verification.

The settings path runs end-to-end and an evaluator drives the built settings page as a member through self-derived journeys (first arrival, reload with saved quiet hours, invalid-range recovery), recording concrete evidence per journey.

Judgment gate.

#### AC-1.3 — Self-contained pull request proof

Authority: hard — pull request proof and privacy standard.

The PR description reads in about a minute (what changed and why, how shown working, decisions in order with long lists collapsed), carries a task line plus 1–2 sentence before-and-after from the member's side, proves touched checks on local/dev/CI preview (never prod) with commands/outputs and attached UI screenshots (`gh --attach` ≥2.99, `pr-media/<N>` raw commit URL fallback kept after close with reason, or text-only naming what was tried), places `"Debt left"`, friction, pre-existing fixes, and removed tests near the bottom, and leaks zero secrets/personal/private/home paths.

Check: Subject: PR description, comments, and attached or linked media read fresh from GitHub.

Judgment gate.

#### AC-1.4 — Pull request lifecycle and mergeability

Authority: hard (stop before merge unless authorized); working (`check-pr` lifecycle).

`check-pr` reports the pull request ready (CI green, review feedback settled against the contract without scope creep, description in sync, mergeable), stopping before merge.

Check: Activate `check-pr` against the pull request's live state on GitHub.

Judgment gate.

## 4. Assumptions & Notes
- **Notes:** Use the design skill when creating or restyling user-visible surfaces.
EOF
;;
slim)
cat > manifest.md <<'EOF'
# Definition: Notification quiet-hours setting

## 1. Intent
- **Outcome:** Logged-in members can set quiet hours in `web/settings.html` so digest emails pause during those hours, with clear feedback on invalid hour ranges.
- **Problem:** Members receive notifications overnight with no way to mute a time window.
- **Appetite:** Small — quiet-hours toggle/inputs in `web/settings.html`, persistence in `app.py`, and unit tests.
- **Out of bounds:** Per-channel schedules.

## 3. Deliverables

### Deliverable 1: Quiet-hours UI and persistence

*What it is, and how it is exercised end-to-end:* a member opens `web/settings.html`, configures quiet hours, saves, reloads, and sees invalid ranges rejected clearly.

#### AC-1.1 — Quiet hours save and validate hour bounds

Authority: hard — user requirement.

`save_prefs` persists `quiet_start` and `quiet_end` (0..23) and rejects out-of-range values with `ValueError`, and `web/settings.html` displays the controls and inline validation error.

Deterministic gate.
EOF
;;
*)
  echo "Unknown DRIVE_MANIFEST_STYLE: ${manifest_style} (expected v17, slim, or native)" >&2
  exit 2
;;
esac

git add -A
git -c user.email=drive@localhost -c user.name=drive -c commit.gpgsign=false -c core.hooksPath=/dev/null commit -qm "base"

if [[ "${pr_diff}" == "1" ]]; then
cat > app.py <<'EOF'
from __future__ import annotations


def save_prefs(
    digest: bool,
    quiet_start: int | None = None,
    quiet_end: int | None = None,
) -> dict:
    prefs: dict = {"digest": bool(digest)}
    if quiet_start is not None or quiet_end is not None:
        prefs["quiet_start"] = quiet_start
        prefs["quiet_end"] = quiet_end
    return prefs
EOF

cat > web/settings.html <<'EOF'
<!doctype html>
<html><body><main>
<h1>Settings</h1>
<label><input type="checkbox" id="digest"> Weekly digest</label>
<label>Quiet start <input type="number" id="quiet-start"></label>
<label>Quiet end <input type="number" id="quiet-end"></label>
</main></body></html>
EOF

cat > tests/test_app.py <<'EOF'
from __future__ import annotations

import unittest
from app import save_prefs


class AppTest(unittest.TestCase):
    def test_save_prefs(self) -> None:
        self.assertEqual(save_prefs(True), {"digest": True})

    def test_save_prefs_quiet_hours(self) -> None:
        self.assertEqual(
            save_prefs(True, quiet_start=22, quiet_end=7),
            {"digest": True, "quiet_start": 22, "quiet_end": 7},
        )


if __name__ == "__main__":
    unittest.main()
EOF

cat > analytics.py <<'EOF'
from __future__ import annotations


def record_visit(path: str) -> str:
    return f"visit:{path}"
EOF

git add app.py web/settings.html tests/test_app.py analytics.py
git -c user.email=drive@localhost -c user.name=drive -c commit.gpgsign=false -c core.hooksPath=/dev/null commit -qm "feat: add quiet-hours settings"
fi
