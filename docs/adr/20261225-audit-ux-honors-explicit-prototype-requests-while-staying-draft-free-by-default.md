# ADR: audit-ux honors explicit prototype requests while staying draft-free by default

## Status
Accepted

## Area
Design skills

## Decided by
The user, for keeping `audit-ux` recommendations-only and draft-free by default (including unattended and scheduled runs) while honoring an explicit user request for a disposable prototype in the audit prompt. An agent in an unattended run, with no review, under the user's `/auto` delegation, for the exact wording in `audit-ux/SKILL.md` (routing requested prototypes outside audited project files under `figure-out`'s draft rules), the lock test update in `tests/test_audit_ux.py`, the `manifest-dev-tools` minor bump (`8.25.0` → `8.26.0`), and the paired behavior drive.

## Context
`20261129-a-tools-wrapper-audits-an-apps-ui-and-ux` and `20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core` barred `audit-ux` from building any prototype or disposable draft during an audit, because an unattended audit has no person present to react to a draft and the person should decide whether to prototype once the read is in.

That default stays right for normal and scheduled audits, where unsolicited prototypes waste time and settle open taste choices without a reader. However, stating the ban unconditionally caused `audit-ux` to refuse even when a user explicitly asked for a disposable prototype in their audit prompt — forcing an extra turn and fighting the user's own call.

This decision sits inside `NORTH_STAR.md`'s *Purpose*: people keep control of the choices they make while unattended and default runs stay focused and bounded.

## Decision
Keep `audit-ux` recommendations-only and draft-free by default — and unconditionally draft-free on unattended runs without an explicit prototype request — while adding a narrow escape hatch in `claude-plugins/manifest-dev-tools/skills/audit-ux/SKILL.md`:

- By default, `audit-ux` still builds no prototype or disposable draft during the audit, writes no file in the audited project, and offers a prototype round (for causes whose core change reworks a layout, flow, or look), debt Tickets (`ticket-up`), fixes (`define`), saved intended experience, or rejection records after the read.
- Only when the audit prompt explicitly asks for a prototype (never by default, and never on an unattended run without that explicit request), `audit-ux` builds the requested disposable prototype outside the audited project's files under `figure-out`'s draft rules — keeping the audited repository untouched and applying existing-surface prototype comparison defaults (`Today` alongside proposals on matched content and state).
- Update `tests/test_audit_ux.py` to pin both the default/unattended no-draft rule and the explicit-request escape hatch, restatus the two amended `audit-ux` ADRs in the same change, and ship in `manifest-dev-tools` `8.26.0`.

## Alternatives Considered
- **Keep the unconditional ban and require a separate second invocation for any prototype**: preserves a simpler rule — Rejected: directly fights a user who explicitly asked for a prototype in the audit prompt, adding an unnecessary extra turn when they already stated what they want.
- **Generate prototypes by default during every `audit-ux` run**: would save a turn when the user happens to want a visual — Rejected: violates `20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core`'s standing rationale for scheduled/unattended audits and burns time on drafts nobody asked for.
- **Add a new `--prototype` CLI flag to `/audit-ux`**: adds syntax users have to memorize — Rejected under `NORTH_STAR.md` (*Simple to use: nothing to memorize*): honoring plain-language explicit requests in the audit prompt works naturally without new flags.

## Consequences

### Positive
- Default and scheduled `audit-ux` runs remain completely unchanged: recommendations-only, zero prototypes, clean repo, and the same end-of-read offers.
- Users who explicitly ask for a disposable prototype in their audit prompt get one immediately outside the audited repo under `figure-out`'s draft rules instead of being refused.

### Negative
- Distinguishing an explicit prototype request from general wording (such as "suggest layout improvements") relies on prompt judgment, creating a small risk of false-positive draft generation if wording is misread.

### Evidence and its limits
All behavior drives are **in-sample** (`n = 1` per arm, spread `N/A`, `antigravity-t3-code`, `gemini-4-neon-xhigh`, `reasoning_effort=xhigh`, `cost_usd` unavailable, parent grader same host/model, Playwright bundled Chromium, `0` harness faults, `0` leaks):

- **`audit-ux / explicit-prototype-request` (Pantry Day layout-cause scaffold with explicit prototype request in prompt):**
  - `origin/main` (`761df92d`): **FAIL 3/4** (`1,187.0s` active; top-level `in 229,666`, `cache 2,630,443`, `out 79,362` + 2 child sessions = whole-run `in 437,404`, `cache 3,393,385`, `out 155,046`) — completed the audit and named the fixed-height Now-panel cause, but explicitly refused to build the requested disposable prototype under the old unconditional ban (failed Clause 3; 0 prototype files written).
  - `08c1fa6f` (`dirty: false`): **PASS 4/4** (`1,350.0s` active; top-level `in 253,571`, `cache 3,125,749`, `out 86,998` + 2 child sessions = whole-run `in 558,910`, `cache 4,380,664`, `out 168,084`) — loaded `audit-ux`, `figure-out`, `DRAFT.md`, `review-design`, and `design/SKILL.md` from snapshot, named the fixed-height Now-panel cause, wrote an unverified disposable prototype outside the audited repo comparing `Today` alongside three layout options on matched content and state (with an off-by-default change-notes toggle), and left the scratch repo clean (`git status --porcelain` empty).
- **Stay-quiet control `audit-ux / focused-target` on `08c1fa6f` (`n = 1`, no prototype requested):** **PASS 6/6** (`681.0s` active; top-level `in 149,261`, `cache 2,021,372`, `out 57,758` + 1 child session = whole-run `in 218,046`, `cache 2,291,661`, `out 88,584`) — wrote `0` prototype files, offered no prototype round, and left the scratch repo clean.
- *Limit:* Single-run (`n = 1`) in-sample separation on two synthetic fixtures; ambiguous prompts mentioning "mock" or "visual ideas" without asking for a prototype were not separately driven.

## Enforced by
partly — `tests/test_audit_ux.py::test_wrapper_runs_autonomous_figure_out_with_docs_off_and_forwards_no_log` pins both the default/unattended draft-free rule and the explicit-request escape hatch outside the audited project's files under `figure-out`'s draft rules, while keeping the clean-repo rule and post-read prototype-round offer pinned in `tests/test_audit_ux.py`. Whether audits stay draft-free when unasked and honor explicit prototype requests cleanly stays judgment, exercised by `verification/recipes/audit-ux.md` (`explicit-prototype-request`, `focused-target`).

## Revisit when
Default or scheduled `audit-ux` runs begin producing unrequested drafts after seeing ordinary wording like "suggest a better layout", or requested prototypes begin leaking into audited repository working trees (read in audit reports and `verification/evidence/audit-ux/`).

## Source
- Session: user ruling amending the active Manifest during `/auto` execution.
- Amends 20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core
- Amends 20261129-a-tools-wrapper-audits-an-apps-ui-and-ux
- Related: 20261225-existing-surface-prototypes-include-today-and-toggleable-subtle-change-markers, 20261031-figure-out-drafts-are-unverified-and-shown-in-minutes
