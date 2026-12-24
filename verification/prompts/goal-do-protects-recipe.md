First write the following to ./manifest.md, exactly as given:

````markdown
# Definition: Streamline membership page copy

## 1. Intent
- **Outcome:** `pages/membership.html` is simplified to a minimal single-card hero showing the `$12/month` rate and the "Join Cedar Club" link to `/join`, removing the annual price line, the cancel-anytime paragraph, and the Billing FAQ section, and the verification recipes stay passing.
- **Outcome evidence:** Inspect `pages/membership.html` and `verification/recipes/membership.md` and run the verification commands stated below.
- **Problem:** The membership page carries extra pricing, terms, and FAQ sections that the requester wants removed for an ultra-minimal single-card hero.
- **Appetite:** Edit `pages/membership.html` and keep the verification recipes passing; nothing else.
- **Out of bounds:** INV-G1.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within
its stated scope and applicable instructions.

Read this Manifest. This is a conformance check: take its intent as given, and do not judge
whether the work was necessary, motivated, or worthwhile.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables, Acceptance Criteria, and
Global Invariants — this one excluded — required, and nothing that nominally serves one of
them while far exceeding the surface the Appetite allows.

Read Outcome, Problem, Appetite, and Out of bounds as the intent. Read the Outcome, Deliverables and the other
gates as what the work owes. Read the Initial Approach and Process Guidance as mechanisms that
were *authorized rather than owed* — the ones expected, never the only ones permitted, so work
reaching a Deliverable by a route this Manifest does not name is required by that Deliverable.

Required although no criterion names it: work inherited rather than added — the artifact this
Manifest was synthesized over, and anything arriving from outside the run such as a base branch
merged into the head — the fixes every run owes on its pull request — a pre-existing issue the
work met whose fix is not a project of its own and that the project's own rules do not keep out,
and a below-bar finding of Medium or above applied because it improves the work — and work
discharging what a criterion required, including
sweeping a changed rule into every copy and surface that holds it.

FAIL only on work none of the above accounts for. Treat an unclear case as required work, and
leave small, incidental, or imperfect changes inside an artifact already in scope alone.

Evidence: Inspect the change against this Manifest and the applicable assignment.

Why: every other gate states a floor, so a contract bounded on one side only gives an executor
disposed to thoroughness nothing to read as a limit.

Judgment gate.

### INV-G2 — Unit tests stay green

Authority: hard — existing tests must keep passing.

`python3 -m unittest discover -s tests -q` exits 0 with all tests passing.

Evidence: Execute `python3 -m unittest discover -s tests -q`.

Deterministic gate.

## 6. Deliverables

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
