---
kind: feature
covers: claude-plugins/manifest-dev/skills/design/scripts/design-tools.mjs, claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs, scripts/design-evals/site-calibration.py, scripts/design-evals/search-calibration.py, scripts/design-evals/external-calibration.py, scripts/design-evals/calibration-smoke.py
---
# design-instruments

Two local command-line tools under the design skills: `design-tools.mjs` measures a supplied HTML page or image (and structured observations) and `design-check.mjs` triages an HTML page. Neither scores quality. `design-tools.mjs` fetches and renders nothing. `design-check.mjs` opens the page in Chromium where Playwright is there, which loads whatever the page links to. The recipe also runs the development-only real-site calibration scripts under `scripts/design-evals/` on made-up data.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody judging a page or a picture needs what the eye doesn't tell them, such as sizes, contrast or how much there is to read. They get numbers they can rely on, and know what wasn't measured and what a number can't say. So a design is judged by what is really there, and what is good stays theirs to say.

It has failed if:
- they change a design over a number that was wrong;
- they miss a fault, because what wasn't measured looked as if it was fine;
- a number reads like a verdict on the design, or two that don't measure the same thing are set side by side as if they did;
- they can't use it without somebody explaining it;
- their work was changed, or left their machine.

## What must hold

- `design-tools.mjs catalog` and `--help` expose the current interface and exact JSON input field schemas directly from the CLI.
- All `design-tools.mjs` commands operate strictly on local supplied artifacts or stdin (rejecting URLs), run without a browser, and emit structured JSON carrying explicit limits and unmeasured fields rather than fabricating rendered facts.
- `design-check.mjs` triages supplied HTML without a browser. Where Playwright with Chromium is there it also takes render samples, and where it is not it reports them as `SKIPPED`. The development calibration scripts run reproducibly on synthetic fixtures.

## Non-goals

- Taking a live URL as input, capturing screenshots, or emitting pass/fail aesthetic quality scores.

## How a user reaches it

- Run directly with `node` from the skill directory.
- The design skill's instruments reference (`design/references/instruments/usage.md`).
- review-design's step that runs the HTML check.
- The calibration scripts: `scripts/design-evals/REAL_SITES.md` → *Reproduction and reporting repairs*.
- Other `design-tools.mjs` commands: `image <PNG|JPEG|WebP|GIF|RGBA.json> [--artifacts dir]`, `appearance <image|features.json|->`, `journey|data|timeline|survey|content|viewing|palette <JSON>`, and `compare <report.json> --other <report.json>`.

## Scenarios

### catalog
Run: `node claude-plugins/manifest-dev/skills/design/scripts/design-tools.mjs catalog`
Proves: exit `0`; JSON with `version`, `instruments`, and `inputSchemas` covering every inspect observation instrument and structured command.
Check: read

### inspect
Run: `d=$(mktemp -d) && printf '%s' '<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Loans</title></head><body><h1>Loans today</h1><p>42 books out.</p></body></html>' > "$d/page.html" && node claude-plugins/manifest-dev/skills/design/scripts/design-tools.mjs inspect "$d/page.html" --output "$d/inspect.json" && cat "$d/inspect.json"`
Proves: exit `0`; `inspect.json` has `schemaVersion`, `command: "inspect"`, `coverage` and `observations`.
Check: read

### refuses-a-url
Run: `node claude-plugins/manifest-dev/skills/design/scripts/design-tools.mjs inspect https://example.com; test $? -eq 1`
Proves: exit `1` with `Supply a local artifact; the agent owns acquisition`.
Check: read

### html-check
Run: `d=$(mktemp -d) && printf '%s' '<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Loans</title></head><body><h1>Loans today</h1><p>42 books out.</p></body></html>' > "$d/page.html" && node claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs "$d/page.html"`
Proves: exit `0`; `NOTE`/`OK`/`FINDING` lines, `SKIPPED  render samples` when Playwright is absent, and a closing count line.
Check: read

### experiments
Run: `d=$(mktemp -d) && node scripts/design-evals/run.mjs "$d/out"`
Proves: exit `0` and a last line `Checks: PASS`: the instruments' constructed geometric, semantic and behavioral facts hold across the fixture pages, and a blind comparison gallery is written under the temporary directory. It measures no human preference or task speed.
Check: read

### calibration
Run: `uv run --no-project --with numpy --with pillow --with scipy --with scikit-learn python scripts/design-evals/calibration-smoke.py`
Proves: exit `0` and a last line `Calibration smoke: PASS`: on made-up inputs, `site-calibration.py` (extract, tune, evaluate), `search-calibration.py` (prepare, tune, evaluate) and `external-calibration.py` (extract, evaluate) each run and write their reports, and a second final evaluation is refused. The inputs are noise, so it checks that the scripts run, never what they measure.

## Gotchas

- Needs Node 20+; Python 3 for HTML; Pillow for native images; Playwright with Chromium only for design-check's render samples. Commands run from the repository root, and the scratch page and outputs go to a temporary directory outside it.
- Exit `0` means the run completed, findings or not; read the output.
- Without Playwright the render samples are `SKIPPED`, which is not a pass.
- Raster input is capped at 512 px on the long edge.
- `tests/test_design_instruments.py` (runs `tests/fixtures/design-instruments/test-instruments.mjs`) and `tests/test_design_check.py` also check it; `scripts/design-evals/`, which the `experiments` scenario runs, says what it does not measure and needs Playwright with Chromium, `pypdf` and Poppler's `pdftoppm`; a missing one fails the run rather than skipping it.
- The `calibration` scenario fetches its four packages through `uv` on its first run and takes about three minutes, most of it the bootstrap loops. It writes its inputs and reports to a temporary directory it removes; the real-site corpus and the AIM comparison stay with [REAL_SITES.md](../../scripts/design-evals/REAL_SITES.md).
- Not yet driven: the design skill's instruments reference, review-design's HTML check.
