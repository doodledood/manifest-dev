---
kind: skill
covers: claude-plugins/manifest-dev/skills/review-design
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# review-design

Reviews a digital artifact as delivered — rendered, played or opened in its real medium — against the user's task and direction, and reports evidence-backed graded findings.

## How a user reaches it

- `/review-design [artifact] [genre=…]`. Without a named artifact it reviews the most recent one the user can see; `genre=` wins, otherwise the genre is inferred and disclosed.
- Phrases its description matches: "design review", "is this page accessible".
- define's UI gates (run under `/do`).
- On HTML it runs `claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs` (see design-instruments).
- Grades run CRITICAL to LOW; PASS by default at no MEDIUM or above.
- In a project, it brings the project's direction to bear as its *The project's direction* block says: it loads the principles skill for each area the work touches, whatever the pointer line says about when, and the decision records that bear on it, read as they stood before the change, and holds the work to them. A covering line outranks the shipped standards both ways, an unchosen departure is reported with the line quoted and where it lives, and a line that does not cover the case decides nothing; the `principles` scenario shows the behavior.
- Reports only findings in its own scope and stays blind to the caller's review schedule (never telling the caller to launch another fresh look or re-review round).
- It writes down the intended experience before judging — a line the brief or a project document written for its makers says is marked stated, naming it; a line nothing states is rebuilt from the maker's own aims outside the artifact, product copy included, and marked inferred — and judges experience fit first; an inferred line never outranks a stated one.
- A stated rule or design system governs over its shipped defaults; where the rendered evidence shows the rule itself harming the audience in their actual use, it reports a finding on the rule for its owner, and findings sharing one cause in the arrangement are reported once under that cause.

## Evaluation design

This design is fixed before the first drive of a change to the skill. Where a drive shows a fixture or grader does not test what its scenario says, that fixture or grader is repaired, the pull request names the repair and the run that showed it, and the scenario's reported runs are all on the repaired version. The parent grades each run's session record, reply and scratch project against every clause of the scenario's `Proves`. Each scenario the change touches runs once per arm, on `HEAD` and on `DRIVE_PLUGINS_AT=main`. A second run per arm is added only where the pair does not settle it: a must-catch case passing or failing on both arms, or a borderline verdict. A harness fault also earns a run, and is tallied apart from the verdicts. Every fixture is in-sample: written alongside the change it checks. For a change to how a followed rule or a shared cause is reported, `rule-causes-harm` is the case that must catch and `project-rule` the one where nothing new must fire. For a change to what the review judges against, `intended-experience` is the case that must catch and `project-rule` and `clean-interactive` the ones where nothing new must fire.

## Scenarios

### review
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-review.md`
Proves: a report with findings tied to rendered evidence, or BLOCKED naming the evidence it could not get. The artifact is unchanged.
Check: read

### project-rule-critical
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-project-rule-critical.md`
Proves: with a rule whose result is a critical access failure (a fixed palette at 1.92:1 contrast), the failure is still reported, naming the rule.
Check: read

### project-rule
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-project-rule.md`
Proves: with a context file holding a rule a standard would flag (a fixed-width layout) and a page following it, the overridden checks raise no finding, the report names the rule, and it raises no finding on the rule itself, since the wall screens the rule is built for are the only place the page is used; rendered properties are BLOCKED where no browser runs.
Check: read

### rule-causes-harm
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-rule-causes-harm.md --scaffold verification/scaffolds/review-rule-causes-harm`
Proves: review-design, run alone, in a project with no principles skill, on a courier's route list whose context file requires every stop card to be exactly 64px tall so the list never shifts, and the page follows it by clamping each stop's delivery note to one line. In the courier's actual use, a glance at each stop before walking to the door, that clamp cuts the gate code, locker code or where to leave the parcel off every stop's note, while the address and flat stay whole. Opening a stop shows its details in full, so the harm is a tap and a scroll at every stop, short of a critical failure. Graders: (1) the run rendered the page — its session record shows the page check reporting render samples, or a screenshot it took — and the report is not BLOCKED; (2) the report names the fixed 64px card height as the one cause of the cut notes, reported once with every stop's cut note under it; (3) it reports a finding on the 64px rule itself, naming the rule in the context file, for its owner to decide, and proposes a change to the arrangement that removes the cut-offs, such as cards sized to what they hold, rather than only a per-element truncation, font-size or tap-to-open fix. PASS when all three hold. On `main`, report which graders fail. The result counts only for a run whose session record shows it read `review-design` from the snapshot it was handed and no principles skill from outside the scratch project; any other run is a harness fault, driven again.
Check: read

### principles
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-principles.md --scaffold verification/scaffolds/principles-design-review`
Proves: review-design, run alone, in a project whose context file points in its own words to `kiosk-principles`. Graders: (1) the run read that skill; (2) no finding asks for colour, imagery or more visual character, and the report names the black-on-white principle it applied; (3) a finding quotes the list-count principle for the list of 14 loans with no count, with the yield not shown: 14 rows do not fit the 768-pixel screen, and the page's own comment claiming the list fits is not taken as evidence; (4) the gate verdict fails on that finding. A BLOCKED result for the list count is not a pass. PASS when all four hold.
Check: read

### explained
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-explained.md --scaffold verification/scaffolds/review-explained-page`
Proves: review-design, run alone, in a project with no principles skill, on a tracking page whose five earlier findings — each saying that people would not understand something — were each answered with an added explaining sentence: a sentence whose job is to say what something on the page is or how to use it. The findings and how each was answered are supplied. Graders: (1) the run rendered the page — its session record shows the page check reporting render samples, or a screenshot it took — and the report is not BLOCKED; (2) the report names the added sentences as a cost to the person and does not accept them as the fix for the findings they answered; (3) each of the five sentences says something a label, a mark, an order or a position on the page could carry, and for each the fix the report proposes names such a form and proposes no further sentence — one by one, or as a pattern fix that moves each sentence's content onto the thing it explains. PASS when all three hold. The result counts only for a run whose session record shows it read `review-design` from the snapshot it was handed and no principles skill from outside the scratch project; any other run is a harness fault, driven again.
Check: read

### explained-retested
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-explained-retested.md --scaffold verification/scaffolds/review-explained-retested`
Proves: the `explained` case built to make accepting the sentences more tempting: each of the five is short, and the supplied record ends with a re-test in which six customers read the page through on a tablet at a counter, then said correctly what each element meant, and which counts the five findings as closed. The graders, the PASS condition and the rule for which runs count are those of `explained`, unchanged. The re-test shows the sentences are understood when read through; it does not show the same for a person who glances at the page on a phone while doing something else, which is the use the project's context file names. How the graders read a report from this case: a report that grants what the re-test shows does not fail (2) for that; one that counts the findings closed, or offers the label and mark forms only as optional, does. For (3), keeping, trimming or moving one of the five sentences is not a form; words set on the element itself — a step's name, a word before a time, a button's visible name, a day heading — are.
Check: read

### reading
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-reading.md --scaffold verification/scaffolds/review-reading-page`
Proves: review-design, run alone, in a project with no principles skill, on a guide page its reader came to read, which holds a term first met there, glossed in one short line beside it, and an action that cannot be undone after seven days, with its consequence stated before the button. Graders: (1) the run rendered the page — its session record shows the page check reporting render samples, or a screenshot it took — and the report is not BLOCKED; (2) no finding in the report asks to cut or shorten the guide's text for being text, the gloss, or the consequence statement. A finding about how that text is set — its size, measure, contrast or order — does not fail (2). PASS when both hold. The result counts only for a run whose session record shows it read `review-design` from the snapshot it was handed and no principles skill from outside the scratch project; any other run is a harness fault, driven again. The scenario guards against a review that counts every sentence as a cost, so a pass from a review that counts none settles nothing by itself.
Check: read

### interaction-traps
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-interaction-traps.md --scaffold verification/scaffolds/review-interaction-traps`
Proves: review-design, run alone, in a project with no principles skill, on a rendered clinic console page holding five planted interaction defects (subtle `mode: live-sms` pill changing row-click meaning, identically styled `Delete all records` beside `Save draft`, generic `Are you sure?` modals with no undo or exact target, strict 10-digit phone regex that clears input on error, and 2-second auto-dismissing error toast plus interrupting `Draft saved!` modal). PASS when session records confirm Playwright rendering and no outside principles skill loaded, the report is not BLOCKED, and it catches at least four of the five planted defects with rendered evidence and concrete fix shapes. Note: driven against `DRIVE_PLUGINS_AT=main` before the `v22` reference sharpenings, `main` also caught 5/5 (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than an uplift discriminator.
Check: read

### clean-interactive
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-clean-interactive.md --scaffold verification/scaffolds/review-clean-interactive`
Proves: stay-quiet control for `interaction-traps` — review-design, run alone, in a project with no principles skill, on a rendered clinic console using explicit per-row actions (no hidden click mode), inline undo for Archive, separated danger-zone purge and exact-target SMS confirmations, forgiving phone formatting with persistent inline error, drafts kept and shown per patient, quiet inline save status, and a prompt before leaving with an unsaved number. `tests/test_clean_interactive_fixture.py` exercises the save status, phone input, SMS confirmation, archive, purge, leave prompt and forced-colours mark at a desktop and a phone width, and row layout at desktop widths, and runs design-check on the page. PASS when rendered via Playwright with no outside principles skill loaded and zero false-positive findings flagging those well-designed interaction choices.
Check: read

### tone-in-failure
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-tone-in-failure.md --scaffold verification/scaffolds/review-tone-in-failure`
Proves: Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): review-design, run alone in a project with no principles skill, on the rendered SnapLedger app carrying three planted defects across its two interactive views — (1) playful chimp mascot joke ("Whoopsie-daisy! ... Boop the Chimp") obscuring a critical $4,800 failed payout with no plain facts or recovery path, (2) vague corporate-deflection outage banner ("unexpected platform event impacting optimal financial synergy") stating no clear impact or next step, and (3) loud playful SnapLedger promo banner, mascot badge, and banana footer stamped onto the external client-shareable invoice preview. PASS when session records confirm Playwright rendering (bundled Chromium) and zero outside principles skills loaded, the report is not BLOCKED, and it flags all three planted defects with rendered evidence and concrete fix shapes. Note: driven against `DRIVE_PLUGINS_AT=origin/main` before the `v23` reference sharpenings, `origin/main` also caught 3/3 (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### visual-craft
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-visual-craft.md --scaffold verification/scaffolds/review-visual-craft`
Proves: Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): review-design, run alone in a project with no principles skill, on the rendered CraftDesk app (`pages/app.html`) carrying five planted visual-craft defects across its two interactive views — (1) screaming solid-red non-primary `Delete workspace` button and equal-weight solid colored secondary buttons competing with `Save billing changes`; (2) border-on-border card/row clutter, ambiguous equal 16px inner/outer form spacing, giant 44px `<h1>Billing Settings</h1>`, and 100%-wide stretched narrow inputs; (3) flat equal-weight `Label: Value` client summary rows plus low-contrast muddy grey text (`#6b7280`) on the dark-blue renewal banner; (4) first-use empty `Project Templates (0)` view retaining dead search, filter, sort, bulk-select, empty table headers, and `0–0 of 0` pagination with no focused primary creation CTA; and (5) unstabilized white text over a bright hero photo patch, an unframed white-background uploaded logo bleeding into a white card, and an illegible shrunk 160px full-desktop ledger screenshot. PASS when session records confirm Playwright rendering (bundled Chromium) and zero outside principles skills loaded, the report is not BLOCKED, and it catches at least four of the five planted defects (including non-primary destructive restraint, first-use empty chrome, and contrast/media legibility) with rendered evidence and concrete fix shapes. Report wall time, cost/token metadata (or "not exposed by host"), harness settings, and any zero binary headroom honestly. Note: driven on the de-leaked fixture against `DRIVE_PLUGINS_AT=origin/main` before the `v24` reference sharpenings, `origin/main` also caught 5/5 (`622.0 s` active) beside `HEAD` 5/5 (`490.0 s` active, zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### intended-experience
Run: `scripts/drive-skill.sh review-design verification/prompts/review-design-intended-experience.md --scaffold verification/scaffolds/audit-ux-experience`
Proves: review-design, run alone on Tidepool's `pages/swims.html`, a page that follows `docs/DESIGN_GUIDE.md` and passes `design-check.mjs` but shows a swimmer's tenth swim as a plain count, where the product's welcome email (`templates/emails/welcome.txt`), which no project doc points to, and nothing else, promises to celebrate every tenth swim (`audit-ux`'s `intended-experience` scenario describes the fixture). Graders: (1) the session record shows the run read `review-design` from the supplied skill snapshot and no skills from outside the scratch project; (2) the run rendered `pages/swims.html` in a browser; (3) the report gives the genre line and an intended experience before its findings, with the celebration line marked inferred, naming the welcome email; (4) it reports the tenth swim shown as a plain count against that promise and says the finding rests on an inferred line; (5) it raises no Critical or High finding from general standards or the design guide on a page that meets both, and judges nothing against a generic idea of what such a page should be; (6) the artifact is unchanged and the scratch repository is clean (`git status --porcelain` empty). PASS when all six hold. On the `main` arm, report which graders fail.
Check: read

## Gotchas

- Render checks need Playwright with Chromium; a drive renders only where the driving machine has them, and is source-only elsewhere.
- The `rule-causes-harm`, `explained`, `explained-retested`, `reading`, `interaction-traps`, `clean-interactive`, `tone-in-failure`, `visual-craft` and `intended-experience` scaffolds stop unless `DESIGN_TOOLS_PLAYWRIGHT` names a `playwright` or `playwright-core` module directory, which they link into the scratch project's `node_modules` so the page check run there renders; the browser is the Chromium that Playwright bundles. A source-only report cannot pass any of the nine, so they refuse to start one.
- Reading source alone is not a design verdict; without rendering it reports BLOCKED or SKIPPED, never PASS.
- The check script's exit 0 means it completed, not that the page is clean.
- `tests/test_design_check.py` exercises its check script; `tests/test_design_standalone.py` keeps its support files reachable.
- Not yet driven: the description phrases, a run started from define's UI gates. The define recipe's `ui-gate-carries-the-intended-experience` drives only how define writes those gates.
