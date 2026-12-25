---
kind: suite
covers: claude-plugins/manifest-dev/skills/design, claude-plugins/manifest-dev/skills/review-design, claude-plugins/manifest-dev-tools/skills/audit-ux, claude-plugins/manifest-dev-tools/skills/walk-pr, verification/scaffolds/audit-ux-app, verification/scaffolds/audit-ux-experience, verification/scaffolds/audit-ux-layout-cause, verification/scaffolds/review-clean-interactive, verification/scaffolds/review-modality-occlusion-dark-mode, verification/scaffolds/review-rule-causes-harm, verification/scaffold-guard.sh, scripts/scaffold-playwright.sh, scripts/design-evals/browser.mjs, scripts/design-evals/browser-pixels.mjs, scripts/design-evals/capture.mjs, scripts/design-evals/gallery.mjs, scripts/check.sh, scripts/setup.sh, scripts/package.json, scripts/package-lock.json, pyproject.toml, tests/conftest.py, tests/node.py, tests/render.py, tests/test_audit_ux_app_fixture.py, tests/test_cause_fixtures.py, tests/test_clean_interactive_fixture.py, tests/test_design_check.py, tests/test_design_instruments.py, tests/fixtures/design-instruments, tests/test_experience_fixture.py, tests/test_modality_occlusion_fixture.py, tests/test_scaffold_dates.py, tests/test_walk_pr_canvas.py, tests/fixtures/audit-ux-app, tests/fixtures/cause-fixtures, tests/fixtures/clean-interactive, tests/fixtures/experience-fixture, tests/fixtures/modality-occlusion, tests/fixtures/walk-pr-canvas
---
# browser-fixtures

Run this recipe alongside `property-suite` when `scripts/verify affected` lists it.
It launches Chromium. On shared hosts, use a runner that can run browsers.

## How a user reaches it

- Run `scripts/setup.sh` once in the worktree, then `scripts/verify drive browser-fixtures`.
- To iterate, run `scripts/check.sh browser`.

## Scenarios

### render
Run: `scripts/check.sh browser`
Proves: the tests marked `browser` pass in headless Chromium. They check design reports and captures,
the planted faults and controls in the audit and review fixtures, and the walk-pr canvas interactions.

## Gotchas

- Set `MANIFEST_DEV_PLAYWRIGHT` or `DESIGN_TOOLS_PLAYWRIGHT` to a `playwright` or
  `playwright-core` package directory to choose a driver, in that order. Otherwise the tests
  use Node's module path, then the optional driver installed by setup under `scripts/`.
- Playwright looks for matching Chromium in `PLAYWRIGHT_BROWSERS_PATH` or its usual platform
  cache. Setup downloads no browser. To install Chromium for the setup driver, run
  `scripts/node_modules/.bin/playwright-core install chromium`. Missing tools and launch
  failures fail the tests.
- Keep new render tests and their inputs in `covers`. Checks that only read a scaffold's
  files stay in `property-suite`.
