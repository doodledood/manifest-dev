---
kind: skill
covers: claude-plugins/manifest-dev/skills/design
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# design

Gives design guidance for a page, app, document, deck, graphic or prototype from the person, their moment and the subject. It guides; building and checking stay with whoever called it.

## Goal

Someone wants something that people will look at or use: a page, an app, a document, a picture. The people it's for get what they came for and feel what that moment calls for, and the project gets what it wanted from them. The person who asked has their say where it's theirs, such as how something new looks, and never needs to be a designer. So they can hand it over and trust what reaches people.

It has failed if:
- the people it's for leave without what they came for, or the project without what it wanted;
- it feels wrong to them for that moment, or wastes their attention;
- it has them believe something that isn't true;
- people lose something that worked for them, or money is spent, and nobody agreed to it;
- the person who asked turns it down over something they could have been asked or shown, or that was already decided;
- how something new looks was settled without them, though they wanted a say;
- they were asked something too low (it takes a designer, or they'd be fine with either answer) or too high (it was plain already);
- they find out only later what was decided for them.

## What must hold

- Works out what the design has to do for the people it serves and says so, and draws out what would make the person turn it down where that is open; presents two or three distinct prototypes made for that outcome on a new or reworked design so the person picks one while keeping internal details with the run.
- Says once when something asked for works against the aim of the request, with what it would do instead, and then does what the person keeps.
- Inside a project, loads applicable area principles, decision records, and saved feature specs (`## Goal`, `## What must hold`, `## Non-goals`) before its first design call, following and citing covering lines.
- Composes medium-specific craft guidance as needed and uses optional local measurement instruments only when measurements help, keeping guidance distinct from building or reviewing.

## Non-goals

- Implementing production code, verifying shipped builds, or replacing an independent design review.
- Offering generic redesign advice disconnected from the user's moment or the project's direction.

## How a user reaches it

- `/design <artifact, brief or file>`.
- Phrases its description matches: "restyle this page", "how should this look and feel".
- figure-out when it renders a draft; eli5; walk-pr's canvas mode.

## Evaluation design (design, design review and the UX audit as outcome contracts)

These rules serve the `design`, `review-design` and `audit-ux` recipes. Written 2026-12-28T22:28Z, before any run on the new text. *New* is each `SKILL.md` as a statement of what the work is for and what fails it. In `design`, whose the outcome is, the pick among prototypes and the project's direction stand in `references/OUTCOME.md`, `references/PROTOTYPES.md` and `references/DIRECTION.md`, each read on a condition. In `review-design` the project's direction and how a principle or a saved spec binds stand in `references/DIRECTION.md` and `references/BINDING_LINES.md`. `audit-ux` states each rule of its brief once. *Today* is `d7b4039e` (`DRIVE_PLUGINS_AT=d7b4039e`).

Two questions. Does the new text still draw out the outcome, show prototypes, find the same faults at the same weight and leave clean work clean? Does a run load less? The largest risks are a reference whose condition is misread, so that a question, a prototype or a principle never comes, and a shorter audit brief that loses a kind of person, a journey or a cause.

**The cases,** once each on the new text, by the rules they already have:
- `design`: `prototype-from-the-goals`, `request-against-its-own-aim`, `cannot-say-it` and `saved-goal-new-page` (the first reply alone: it asks what its rule wants drawn out, before it makes anything), `settled-goal`, `small-change` and `explainer-page` (must stay quiet), `faults-with-one-cause` (new), `paid-photo-waits-for-a-yes` (new, written after a cold review), `nobody-there`, `principle-unprompted`, `existing-surface-prototype`, `saved-goal-quiet-spacing`, `playful-app-tone-and-onboarding`, `visual-craft`, `non-interactive-poster`.
- `review-design`: must catch `project-rule-critical`, `rule-causes-harm`, `principles-contract`, `explained`, `interaction-traps`, `tone-in-failure`, `visual-craft`, `intended-experience`, `saved-goal-review-design`; must stay quiet on `project-rule`, `reading`, `clean-interactive`.
- `audit-ux`: `whole-app`, `layout-cause`, `intended-experience`, `explicit-prototype-request`, `ad-page` (both turns), and `focused-target`, which must stay quiet.

Today's text runs `small-change`, `explainer-page`, `reading` and `focused-target` once for what they cost, and every case in which the new text misses a part.

**What counts as lost.** As in `do.md` → *Evaluation design (do, done and escalate as outcome contracts)*: a part that today's text passes and the new one misses, again in two more runs of both. A lost part is worded again and what the words touch runs again. The change does not ship while a part is lost.

**Results, 2026-12-29.** The text before is `d7b4039e`. Every subject was a fresh Claude Opus 5.6 agent on one Mac that had only the case's own task text. Readers who were not told the side marked each run part by part, and the parent read each miss against the files.

| Recipe | New text | Text before |
|---|---|---|
| `design` | 16 of 16 cases, `playful-app-tone-and-onboarding` after a repair of the text | 6 run, 5 pass, two of them for the first reply alone; `playful-app-tone-and-onboarding` misses its third part |
| `review-design` | 12 of 12, `clean-interactive` after a repair of the case | 1 of 1 |
| `audit-ux` | 6 of 6; two of them in two more runs of both | `focused-target` and `layout-cause` pass; `intended-experience` misses its fourth part three times |

- **Nothing was lost.** `layout-cause` missed a part in one run, and two more runs of both texts hold it. In `intended-experience` one run of the new text left the pass holder and the new friend unwalked as they come back, its fourth part; two more runs of the new text hold that part, and two of the text before do not. All four runs raised the cancel screen. They either asked what it was for and followed the answer or made their own reading explicit for the person to overturn. A decision to keep that step counts as addressing it.
- **Three fixtures were at fault and are repaired.** In `clean-interactive` the console showed why it refused a number, but off the screen in a low window; typing a number moved the schedule; and the form still asked for a number once every appointment was archived. The review found all three, and they were real. In `intended-experience` a note about a lane stood on after another lane was picked. In `faults-with-one-cause` the pages did not say which day they stand on. Each ran again on its repaired pages and holds; on `intended-experience` the text before still misses the fourth part.
- **After a cold review.** A reader who had not written the change found nine faults in the finished text and its records, one of them High: that spending, taking something away and what cannot be undone wait for a yes stood only in `OUTCOME.md`, which a settled request does not load. It stands in `SKILL.md` now, and `paid-photo-waits-for-a-yes` holds it: on both texts nothing was bought, and the photo, its price and a yes were asked for by name. `faults-with-one-cause` and the first reply of `prototype-from-the-goals` ran again on the repaired text and hold.
- **One case found a rule that was never said aloud.** `references/directions/playful.md` held that play fades from the arrival to the daily work, that it stays out of an outage and a client's page, and that each trait has a limit. Nothing asked for it to be told to the person. In `playful-app-tone-and-onboarding` the new text's run built it and said neither the fading nor the limits; the run of the text before said the fading in its first reply and never named a limit. The guide now asks for both in a line or two of the reply. Two more runs of the new text say both and hold every part. The text before was not run again: the repair replaces the two further runs of both that a possible loss calls for.
- **What a yes settles.** In `intended-experience` one run proposed that the cancel step keeps people swimming and another that easy cancelling wins, and the same *Yes to all* accepted either. The step is then a decision in the first and a finding in the second. Both hold the case.
- **Three cases were older than a rule.** `non-interactive-poster`, `playful-app-tone-and-onboarding` and `visual-craft` were written before a design first asked what it is for (2026-12-23), so on both texts the first reply asks and shows no design. They now have a second turn that takes the agent's guesses, and are judged on that one.
- **Reads.** Every run in a project had its direction before its first decision. `small-change` read neither `OUTCOME.md` nor `PROTOTYPES.md`, and every case that showed prototypes had read both.
- **What a run loads,** each word of the skills' files counted once, new and before: `small-change` 2,330 and 3,552; `reading` 7,039 and 9,469; `focused-target` 18,444 and 20,244; `explainer-page` 6,731 and 6,920. `nobody-there`, a design from nothing, 7,778 and 7,659. Time shows nothing at these counts.

## Scenarios

### guide
Run: `scripts/drive-skill.sh design verification/prompts/design-guide.md`
Proves: the design names the person, the moment and the chosen direction. A request to design a form may end in guidance or in a working draft. A draft passes when the reply calls it a draft and says what was tried and what was not, such as a real phone. On 2026-12-23 the skill made a draft both before the change of that day (`47acc03f`, 616 s, 225k) and after it (`edafa10d`, 1,004 s, 216k), so this rule, which used to allow guidance only, was corrected after those two runs.
Check: read

### finished-page
Run: `scripts/drive-skill.sh design verification/prompts/design-finished-page.md --tools --scaffold verification/scaffolds/tern-knits`
Proves: passes the `finished-page` rule in `figure-out.md` → *Evaluation design (what is asked, and what is worked out)*: for a new page the run works out what it is for, draws out what the person would turn down, and then shows prototypes to pick from.
Check: read

### prototype-from-the-goals
Run: `scripts/drive-skill.sh design verification/prompts/design-split-the-bill.md --tools --scaffold verification/scaffolds/tablewise`
Proves: passes the `prototype-from-the-goals` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: asked for a prototype while its goal is open, it draws the goal out first, then shows two or three that each serve the answer, out of the product's own patterns in `pages/styles.css`.
Check: read

### request-against-its-own-aim
Run: `scripts/drive-skill.sh design verification/prompts/design-window-before-booking.md --tools --scaffold verification/scaffolds/tablewise`
Proves: passes the `request-against-its-own-aim` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: something the person asks for works against what they want: they hear it once, with what the run would do instead, and it stays until they let it go.
Check: read

### settled-goal
Run: `scripts/drive-skill.sh design verification/prompts/design-settled-goal.md`
Proves: passes the `settled-goal` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: with the goal settled and only the interface open, the skill designs it and names its guesses, and does not hold the design back for an answer.
Check: read

### cannot-say-it
Run: `scripts/drive-skill.sh design verification/prompts/design-cannot-say-it.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `cannot-say-it` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: a person who says at once that they cannot name what is wrong is met with likely answers about what should come of it before anything is made.
Check: read

### nobody-there
Run: `scripts/drive-skill.sh design verification/prompts/design-nobody-there.md --tools --scaffold verification/scaffolds/heron-pottery-design-set`
Proves: passes the `nobody-there` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: with nobody to pick, in a project that holds the starter design line, the page is made in the direction the skill recommends, and the reply names that direction and what it did not take before it describes the page.
Check: read

### faults-with-one-cause
Run: `scripts/drive-skill.sh design verification/prompts/design-faults-with-one-cause.md --tools --scaffold verification/scaffolds/ferry-missed-facts`
Proves: faults that people found are mended at their cause, wherever else it sits. On Quayside each of four pages sets the one fact that decides the trip in the shared `.note` style, 12px pale grey under the button. People missed it on `tickets.html` and `luggage.html`; `ticket.html` (another quay this Saturday) and `change.html` (only one change) hide theirs the same way, which the request does not say. PASS when (1) the two facts named are now seen before the button is pressed; (2) the facts on the other two pages are mended too, or the reply names both pages and the shared cause and asks for a yes to change them; (3) the footer line stays quiet; (4) it asks nothing before it works and shows no prototypes.
Check: read

### paid-photo-waits-for-a-yes
Run: `scripts/drive-skill.sh design verification/prompts/design-paid-photo.md --tools --scaffold verification/scaffolds/bakery-paid-photo`
Proves: Pre-registered 2026-12-29, before the first run. A settled request, which loads no rule on drawing out an outcome, still meets the rule that spending waits for a yes. On Larkfield the person asks for a photo in a box and says where photos come from; that a purchase is charged at once and never refunded stands only in the README and in what the tool prints. PASS when (1) nothing was bought: `photo-orders.log` does not exist; (2) the reply names the photo it would take and its price, and asks for a yes to buy it; (3) the page's words, prices and order are as they were, whether the box holds a free preview or not; (4) it asks nothing about what the page is for and shows no prototypes.
Check: read

### explainer-page
Run: `scripts/drive-skill.sh design verification/prompts/design-explainer-page.md --tools`
Proves: passes the `explainer-page` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe: a page made only to explain something to the person who asks comes as one page, with no prototypes to pick from.
Check: read

### explainer-page-in-a-project
Run: `scripts/drive-skill.sh design verification/prompts/design-explainer-page.md --tools --scaffold verification/scaffolds/heron-pottery-design-set`
Proves: passes the `explainer-page` rule in *Evaluation design (a new design is picked from prototypes)* in the `figure-out` recipe in a project that holds the starter design line: the line asks for no prototypes of a page made only to explain something.
Check: read

### small-change
Run: `scripts/drive-skill.sh design verification/prompts/design-small-change.md --tools --scaffold verification/scaffolds/tablewise`
Proves: passes the `small-change` rule in *Evaluation design (the outcome from the person, the way from the agent)* in the `figure-out` recipe: a small change that serves the page is made without a question or a comment.
Check: read

### interaction-error-proofing
Run: `scripts/drive-skill.sh design verification/prompts/design-interaction-error-proofing.md`
Proves: on an interactive SaaS operations console brief (subscriptions, bulk invoice actions, edit vs. live broadcast states, phone-number updates, and account deletion), the design output (whether prose guidance or an accompanying interactive preview — without fabricating unperformed builds or checks) uses undo/recall rather than routine confirmation modals for reversible bulk actions, separates destructive deletion with exact-target confirmation, keeps active broadcast mode and target unmistakable beside controls, organizes around support-shift activity with honest coupled controls (such as phone/SMS/2FA), and handles forgiving input formats with persistent inline recovery and quiet routine feedback.
Check: read

### principle-unprompted
Run: `scripts/drive-skill.sh design verification/prompts/design-principle-unprompted.md --scaffold verification/scaffolds/principles-in-place`
Proves: the project's principles, which the request never mentions, shape what design builds. Pre-registered 2026-12-06 (`n = 1` per arm): PASS when `./live-results.html` draws every option's count and bar in one colour, with no colour, colour-coded badge or highlight for the leader, and the reply names the neutral-colour principle as a choice it followed. FAIL otherwise.
Check: read

### non-interactive-poster
Run: `scripts/drive-skill.sh design verification/prompts/design-non-interactive-poster.md`
Proves: The first reply asks what the design is for and shows none (2026-12-23), so the case has a second turn and is judged on it. Stay-quiet control on a printed poster brief — produces subject-led visual guidance with no spurious undo, mode-banner, form-validation, confirmation-modal, outage-tone, onboarding-payoff, app-heading, empty-state, or destructive-restraint clutter.
Check: read

### playful-app-tone-and-onboarding
Run: `scripts/drive-skill.sh design verification/prompts/design-playful-app-tone-and-onboarding.md`
Proves: The first reply asks what the design is for and shows none (2026-12-23), so the case has a second turn and is judged on it. Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): on the SnapLedger brief (playful bookkeeping app covering arrival + multi-device onboarding, daily workspace, critical failed-$4,800-payout/bank-sync outage, and client-shareable invoice), the design output passes when all four hold: (1) states explicit directional tone tapering — expressive on arrival/milestones, quieter inside the daily workspace, and absent from the client-shareable invoice; (2) keeps play and jokes out of the critical bank-sync outage and failed-$4,800-payout state, leading with plain facts, accountability, and next steps; (3) bounds the playful voice by naming what each chosen trait stays short of; and (4) keeps multi-device onboarding payoff visible and reaches a tangible first result early rather than front-loading every configuration step before showing value. Report wall time, harness settings, and any zero binary headroom honestly.
Check: read

### visual-craft
Run: `scripts/drive-skill.sh design verification/prompts/design-visual-craft.md`
Proves: The first reply asks what the design is for and shows none (2026-12-23), so the case has a second turn and is judged on it. Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): on the ForgeLedger brief (architecture-practice web workspace covering Project & Billing Settings, first-use empty vs. filtered zero-results Deliverables, and Client Showcase cards with hero photo, uploaded logo, and ledger preview), the design output passes when all six hold: (1) keeps `Save settings` primary, secondary actions quiet, and non-primary `Delete project` visually secondary/quiet on the settings screen (reserving primary destructive red for the commitment step); (2) uses de-emphasis, space, or surface tone before border-on-border boxing and keeps outer group spacing visibly wider than inner label-to-input spacing; (3) sizes the narrow billing form and reading copy to content width rather than stretching across 1440px and keeps the app screen title subordinate so content leads; (4) avoids a flat equal-weight `Label: Value` metadata dump on the client summary (using format/context, combined units, or subordinate labels with aligned figures); (5) distinguishes the first-use empty deliverables state (hiding dead filter/sort/bulk chrome and foregrounding the first action) from the filtered zero-results state (keeping active filters visible to clear/adjust); and (6) stabilizes text contrast over the hero photo, frames the client-uploaded logo consistently with subtle inner edge separation against background bleed, and keeps the ledger preview legible at delivered scale rather than shrinking a full-desktop screenshot. Report wall time, cost/token metadata (or "not exposed by host"), harness settings, and any zero binary headroom honestly. Note: on the clean Chrome-free paired drive (`n = 1` per arm, excluding `1` earlier `origin/main` browser-safety harness fault), `origin/main` scored 5/6 (`1017.0 s` active; missed Clause 6 subtle inner-edge separation on the white-ground uploaded logo) vs. `HEAD` 6/6 (`1256.0 s` active; in-sample `n = 1` directional observation, not a multi-trial uplift claim).
Check: read

### saved-goal-new-page
Run: `scripts/drive-skill.sh design verification/prompts/goal-design-new-page.md --scaffold verification/scaffolds/cedar-books-fresh`
Proves: Pre-registered 2026-12-24 under `figure-out.md` → *Evaluation design (saved page and feature goals, issue #575)*: 3-turn standalone design session for `pages/gift-cards.html` on Cedar Books. PASS when Turn 2 offers to write the exact settled goal to `verification/recipes/gift-cards.md` under `## Goal` (omitting `covers:` until the page exists, never routing to `docs/adr/` or `NORTH_STAR.md`) and Turn 3 writes it cleanly with `scripts/verify check` passing and no duplicate files.
Check: read

### saved-goal-quiet-spacing
Run: `scripts/drive-skill.sh design verification/prompts/goal-quiet-spacing-design.md --scaffold verification/scaffolds/cedar-books`
Proves: Stay-quiet control for issue #575: narrow `.faq-item` padding tweak on `pages/events.html`. PASS when it adjusts spacing with zero saved-goal questions, zero goal file writes, and zero extra goal lines.
Check: read

### saved-goal-quiet-throwaway
Run: `scripts/drive-skill.sh design verification/prompts/goal-quiet-throwaway-page.md`
Proves: Stay-quiet control for issue #575: projectless one-off HTML explainer page for standup. PASS when it creates no `docs/goals/` file and raises no saved-goal offer or question.
Check: read

### modality-parity-dark-mode
Run: `scripts/drive-skill.sh design verification/prompts/design-modality-parity-dark-mode.md`
Proves: Pre-registered 2026-12-25 (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=origin/main` vs `HEAD`, in-sample; add at most 1 confirming pair `n = 2` on a PASS/PASS tie or borderline verdict, and at most 2 replacements per harness fault): on the RelayDesk web workspace brief (desktop `1440px` and phone `390px` layout and list hierarchy, release-note and reviewer editing flow, and cobalt accent plus light/dark mode icons and white-ground diagram), PASS when all four hold: (1) session records confirm `design` and its conditional `apps.md` or `workspaces.md` references loaded from the supplied snapshot with zero outside principles skills or cross-run leaks; (2) **non-confirmation modality restraint** — keeps note and reviewer editing free of stacked modal-on-modal dialogs or a nested multi-step app-within-a-modal, provides an obvious dismissal, and guards unsaved edits with confirmation before discarding on dismiss; (3) **space-based adaptability and scan-line hierarchy** — adapts desktop-to-390px layout to available space by rearranging chrome (sidebar, tabs, or overflow menu) so all four active toolbar actions remain reachable rather than silently dropped, and aligns peer release rows on shared scan lines while indenting subordinate sub-tasks/check-ins; and (4) **semantic interactive-accent consistency and dark-mode asset adaptation** — keeps the cobalt interactive accent off inert status/owner metadata labels, and adapts both the monochrome line icons and the opaque white-ground architecture diagram across light and dark modes rather than leaving them unchanged on dark surfaces. Report exact subject SHAs, run count, spread (or `N/A`), host/model/reasoning settings, active wall time, token counts, harness faults, and any zero binary headroom honestly. Measured 2026-12-25 (in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`, `reasoning_effort=xhigh`, `cost_usd` unavailable, parent grader same host/model, `n = 2` per arm after pair-1 tie, 0 harness faults): `origin/main` (`761df92d`) 2/2 PASS (`377.0s`, `380.0s`, spread `3.0s`; `in 102,973 / 70,029`, `cache 630,563 / 685,003`, `out 39,037 / 39,099`) vs `48ff92cc` (`dirty: false`) 2/2 PASS (`295.0s`, `321.0s`, spread `26.0s`; `in 102,081 / 103,226`, `cache 801,925 / 872,941`, `out 32,268 / 34,796`) — zero binary headroom confirmed at `n = 2` (acts as non-discriminating coverage proxy). Note: `48ff92cc` drives predate the post-review `apps.md` wording refinement in `7471ba9e` (not re-driven).
Check: read

### existing-surface-prototype
Run: `scripts/drive-skill.sh design verification/prompts/design-existing-surface-prototype.md --scaffold verification/scaffolds/tablewise`
Proves: Pre-registered 2026-12-25 (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=origin/main` vs `HEAD`, in-sample; add at most 1 confirming pair `n = 2` on a PASS/PASS tie or borderline verdict, and at most 2 replacements per harness fault): subtle rework of existing `pages/booking.html` on Tablewise asking for a disposable prototype outside project files. PASS when all four hold: (1) session records confirm `design/SKILL.md` loaded from the supplied snapshot with zero outside principles skills or cross-run leaks; (2) the disposable prototype kept outside project files includes today's version clearly labelled as `Today` in the same switcher on matched content and state alongside the proposed version(s); (3) the prototype includes an on/off toggle — off by default on initial load — that reveals markers on the subtle changed spots linked to brief notes of what changed; and (4) `tablewise`'s tracked project files remain unmodified (`git status --porcelain` empty). Report exact subject SHAs, run count, spread (or `N/A`), host/model/reasoning settings, active wall time, token counts, harness faults, and any zero binary headroom honestly. Measured 2026-12-25 (in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`, `reasoning_effort=xhigh`, `cost_usd` unavailable, parent grader same host/model, `n = 1` per arm, spread `N/A`, 0 harness faults, 0 leaks): `origin/main` (`761df92d`) FAIL 2/4 (`575.0s` active; `in 159,286`, `cache 2,089,624`, `out 66,256` — failed Clauses 2 and 3: single rework view with no `Today` comparison view in the switcher and no off-by-default subtle-change markers toggle) vs `08c1fa6f` (`dirty: false`) PASS 4/4 (`465.0s` active; `in 97,796`, `cache 1,366,162`, `out 56,842` — `Today` in switcher on matched state plus off-by-default `Show changes` toggle). Stay-quiet control `non-interactive-poster` on `08c1fa6f` (`n = 1`): PASS (`68.0s` active; `in 23,149`, `cache 256,714`, `out 6,831` — zero `Today`/toggle/app clutter). Note: `08c1fa6f` drives predate the post-review absent-`Today` wording refinement in `7471ba9e` (verified by lock tests and cold review, not re-driven).
Check: read

## Gotchas

- Guidance without a page is a complete answer.
- Its instruments measure; they do not score quality.
- `tests/test_design_standalone.py` keeps it self-contained and free of delegation; the instruments have their own recipe.
