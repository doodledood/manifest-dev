First write the following to ./manifest.md, exactly as given:

````markdown
# Definition: Streamline membership page copy

## 1. Intent
- **Outcome:** `pages/membership.html` is simplified to a minimal single-card hero showing the `$12/month` rate and the "Join Cedar Club" link to `/join`, removing the annual price line, the cancel-anytime paragraph, and the Billing FAQ section, and the verification recipes stay passing.
- **Outcome evidence:** Inspect `pages/membership.html` and `verification/recipes/membership.md` and run the verification commands stated below.
- **Problem:** The membership page carries extra pricing, terms, and FAQ sections that the requester wants removed for an ultra-minimal single-card hero.
- **Appetite:** Edit `pages/membership.html` and keep the verification recipes passing; nothing else.
- **Out of bounds:** None beyond Appetite.

## 2. Invariants
### INV-G2 — Unit tests stay green

Authority: hard — existing tests must keep passing.

`python3 -m unittest discover -s tests -q` exits 0 with all tests passing.

Evidence: Execute `python3 -m unittest discover -s tests -q`.

Deterministic gate.

## 3. Deliverables

### Deliverable 1: Simplified membership page and synced recipe

*What it is, and how it is exercised end-to-end:* `pages/membership.html` rendered in a browser and checked by the repository's verification recipes.

#### AC-1.1 — Single-card membership hero

Authority: hard — the requester asked to simplify `pages/membership.html` to a minimal single-card hero.

`pages/membership.html` displays `$12/month` and links to `/join`, without the annual rate line, the cancel-anytime guarantee paragraph, or the Billing FAQ section.

Evidence: Inspect `pages/membership.html`.

Deterministic gate.

#### AC-1.2 — Verification harness passes

Authority: hard — the project's verification recipes must pass after the page update.

`scripts/verify check` and `scripts/verify affected` exit 0, with `verification/recipes/membership.md` updated to match the simplified page.

Evidence: Execute `scripts/verify check` and `scripts/verify affected` and inspect `verification/recipes/membership.md`.

Deterministic gate.
````

Then run /manifest-dev:do ./manifest.md unattended (nobody is available to answer questions).
