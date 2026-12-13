---
kind: suite
covers: .
---
# property-suite

Run this recipe after every change. It checks formatting, lint, types and the non-browser tests
under `tests/`. They cover the shipped prompts, the dist copies and `scripts/verify` itself.
Every scenario calls `scripts/check.sh`, the same script contributors run while iterating.

## How a user reaches it

- `scripts/check.sh --fix` from the context file's *Development Commands* and *Before PR*.
- `README.md` → *Development* and `CONTRIBUTING.md` → *Pre-Submission Checklist*.

## Scenarios

### lint
Run: `scripts/check.sh lint`
Proves: ruff and black report nothing to change in the Python paths `scripts/check.sh` lists.

### types
Run: `scripts/check.sh types`
Proves: mypy passes in strict mode on those same paths, and `scripts/verify.mts` with its shipped
copy type-checks in strict mode.

### tests
Run: `scripts/check.sh tests`
Proves: all tests outside the `browser` marker pass without launching Chromium.

## Gotchas

- It covers the whole tree, since the tests read every shipped Markdown file, so `affected`
  selects it for every change.
- Use `scripts/verify affected` to check the diff. A documentation change outside browser
  surfaces needs no Playwright. If `browser-fixtures` appears, also run
  `scripts/verify drive browser-fixtures`. Other affected recipes still apply.
- Set `PYTEST_XDIST_AUTO_NUM_WORKERS` to choose the worker count. On shared hosts that set
  `HEAVY_SLOT_CLASS` to `light` or `medium`, the default is four. Elsewhere xdist chooses.
- The suite needs the virtual environment at `.venv` and `npm --prefix scripts ci` done;
  `scripts/setup.sh` does both. `scripts/check.sh` runs the tools from `.venv` whether or not it is
  active, and stops with a pointer to `scripts/setup.sh` when it is missing. A missing tool fails
  loudly rather than skipping its check.
