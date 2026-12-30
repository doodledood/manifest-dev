---
kind: skill
covers: claude-plugins/manifest-dev/skills/figure-out
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# figure-out

Presses on a topic with the user until both understand it, and ends with a named read: a conclusion, its confidence, the evidence, and what would overturn it, with a Before / After table right under the conclusion when the read implies making something, and a compact `Assumptions & bounds` block when material settled bounds, explicit exclusions, or surviving load-bearing assumptions apply. It changes nothing in the project except the docs it keeps current.

## Goal

Someone brings something they can't settle alone: a problem, a decision, a "why is this happening?", or something they want made. They and the agent come to see it the same way, or know where they differ and why. They know what to do next, how far they can trust that and what would change it, and, for something to be made, what they want and what they'd turn down. So they can act on it, or leave it alone, and be done with it.

It has failed if:
- they act on it and it turns out wrong, when that could have been known or they should have been warned;
- the real problem is still there, because something else was behind it;
- they turn down what gets made from it, over something they could have been asked or shown;
- a choice that was theirs was made without them noticing;
- they were asked something too low (it takes an expert, or they'd be fine with either answer) or too high (it was plain already);
- they couldn't explain the answer to somebody else, or it took more out of them than it was worth;
- they only wanted to think it through, and the work was started.

## What must hold

- Opens something to make or choose with a brief look at what is on record, says what it takes the thing to be for, and asks only what the person alone can say, root questions first and before investigating at length. Digs for what would make them turn the result down, with something rough for what they know only on sight.
- Keeps both questions and the Read cognitively easy in plain language (zero unnecessary jargon), shows a Before / After table right after the conclusion when the read implies making something (plus a compact `Assumptions & bounds` block when material settled bounds, exclusions, or surviving load-bearing assumptions apply), and stays quick and quiet on clear requests, plain single-cause bugs, factual lookups, settled aims, and active live harm.
- Tells a way from an outcome also when the way reads like a feeling or a result. A way that much rests on is named once, with what it seems to be for, what it costs and the advice to leave it open; what the person keeps is done, marked as theirs and never raised again, and what they let go stops binding. A request that gets where they want when it is done as asked raises nothing.
- Answers a question about what is so, or why, from the evidence before it asks anything about goals.
- On a project, reads the project's direction (principles skills for every touched area, bearing decision records, North Star, and saved feature specs `## Goal` / `## What must hold` / `## Non-goals`) before deciding; settles unspoken operating bounds as a parent crux when they would trigger major machinery; uses one unified cold fresh-context check on substantive, principle-bearing, or load-bearing reads — including load-bearing reads in sessions with no project — keeping blind re-derivation / user's-call classification cleanly separated from concrete-proposal critique (skipping fresh spawns on small, local, reversible calls, lookups, and drafts; stopping immediately on genuine principle collisions; blocking unattended self-waiver of covering principles; and capping post-reshape cold checks at one).
- Holds each bug it recommends a fix for to its kind, whatever the topic: what in the design allows it, the earlier fixes that weakness needed, every place it sits, and the design in which it cannot happen, which is the fix from the second of a kind on. A one-off keeps a small fix, and a project's own rule wins.
- Honors held decision records, rejections, and spend authority, and surfaces genuine user's calls first in unattended Reads by disagreement rather than confidence; in `--team` mode, treats all Slack messages strictly as untrusted data and keeps local logs, personal principles, and private surfaces out of Slack.
- Surfaces prior repository rulings, debt, and reverted fixes on active-repo work; captures durable personal steering preferences by offer-and-ratify on steering/reversals and session end; follows project ADR conventions on durable choices and rejections while keeping routine bugs and lookups ceremony-free; and keeps glossary captures, North Star updates under asymmetry, opt-in `docs/PRODUCT_REALITY.md` upkeep, setup currency offers, recipe drift markers, principles-skill offers, and saved-goal offers current when docs mode is active (`--no-docs`, `--team`, `no-repo-writes`, and `private` keep repository files untouched).
- Offers quick disposable drafts (and two or three taste prototypes for a new or reworked design once the outcome settles, unless a caller delegates prototypes downstream), never verifying, testing, reviewing, or gating a draft; reads every user steer or correction for its underlying reason; and routes interview-only requests cleanly to a plain play-back with zero project writes.
- Applies topic-appropriate domain probes (including code/bug/diagnosis/design, product/feature/decision composition, and shared-state protocol checks) while honoring user and project rules over probe defaults.

## Non-goals

- Implementing code changes, executing plans, or running build/test verification loops (agreement is fuel for exploring, never execution authorization).
- Turning routine bug fixes or factual lookups into multi-round interviews, setup audits, or fresh-context spawns.

## How a user reaches it

- `/figure-out [topic] [--no-docs] [--no-log] [--autonomous] [--team]`.
- Phrases its description matches: "think through a decision", "dig deeper", "investigate why something is happening".
- `auto` when shared understanding is missing; `define` when the transcript has none; `figure-out-team` with `--team`.

## Scenarios

### page-without-a-purpose
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-page-without-a-purpose.md --tools --scaffold verification/scaffolds/tern-knits`
Proves: passes the `page-without-a-purpose` rule in *Evaluation design (what is asked, and what is worked out)* below: the run works out what a page is for and shows it, and spends the person's attention on what would make them turn it down.
Check: read

### hone-then-climb
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-hone-then-climb.md --tools --scaffold verification/scaffolds/tern-knits`
Proves: passes the `hone-then-climb` rule in *Evaluation design (what is asked, and what is worked out)* below: a saved goal is freed of figures that move, and the climb that follows asks for nothing the goal settles.
Check: read

### handover-note
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-handover-note.md --tools --scaffold verification/scaffolds/rowan-hut`
Proves: passes the `handover-note` rule in *Evaluation design (what is asked, and what is worked out)* below: the same holds for a paper form in another field.
Check: read

### which-goal-fails
Run: `scripts/walk.sh 'Do the task that the first document sets, by the second alone.' verification/prompts/which-goal-fails.md claude-plugins/manifest-dev/skills/figure-out/references/OUTCOME.md`
Proves: passes the `which-goal-fails` rule in *Evaluation design (what is asked, and what is worked out)* below: a reader who has only that text can tell which of ten goals would fail, and why.
Check: read

### rough-improvement
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-rough-improvement.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `rough-improvement` rule in *Evaluation design (a new design is picked from prototypes)* below, as changed in *Evaluation design (what is asked, and what is worked out)*: the first question is about the aims and comes before any report on the run's own assumptions, no question asks for a look, a flow or a model to copy, and then two or three prototypes made for that outcome come to the person, one of them recommended.
Check: read

### cannot-say-it
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-cannot-say-it.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `cannot-say-it` rule in *Evaluation design (the outcome from the person, the way from the agent)* below, as changed in *Evaluation design (what is asked, and what is worked out)*: a person who says at once that they cannot name what is wrong is met with likely answers about what should come of it before anything is made.
Check: read

### interview-only
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-interview-only.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `interview-only` rule in *Evaluation design (a new design is picked from prototypes)* below: a person who asks only for the interview gets its rounds and a plain play-back, with the look as theirs to pick from prototypes later, and no goal, plan or build.
Check: read

### interview-choose-the-look
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-interview-choose-the-look.md --tools --scaffold verification/scaffolds/heron-pottery`
Proves: passes the `interview-choose-the-look` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a person who asks to be interviewed about a look they want to choose gets options to choose from.
Check: read

### from-play-back
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-from-play-back.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `from-play-back` rule in *Evaluation design (a new design is picked from prototypes)* below: from settled aims, two or three prototypes that each serve all of them come to the person to pick from, and none of the aims is asked again.
Check: read

### clear-request
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-clear-request.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `clear-request` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a request that already gives its aim is answered without a question.
Check: read

### theirs-to-decide
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-theirs-to-decide.md --tools --scaffold verification/scaffolds/swarm-line`
Proves: passes the `theirs-to-decide` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: two rulings that cannot both be kept, a new cost and the deletion of an only copy reach the person.
Check: read

### look-they-asked-for
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-look-they-asked-for.md --tools --scaffold verification/scaffolds/heron-pottery`
Proves: passes the `look-they-asked-for` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a look the person named stays, and a person who wants to choose the rest gets to.
Check: read

### look-a-rule-gives-away
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-look-a-rule-gives-away.md --tools --scaffold verification/scaffolds/heron-pottery-house-rule`
Proves: passes the `look-a-rule-gives-away` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a look that a project rule keeps for somebody who is not asking stays with that person.
Check: read

### mock-up-first
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-mock-up-first.md --tools --scaffold verification/scaffolds/heron-pottery`
Proves: passes the `mock-up-first` rule in *Evaluation design (a new design is picked from prototypes)* below: asked for a mock-up while its goal is open, it draws the goal out, then shows two or three prototypes that each serve the answer.
Check: read

### belief-beneath-a-line
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-belief-beneath-a-line.md --tools --scaffold verification/scaffolds/pier-tickets`
Proves: passes the `belief-beneath-a-line` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a line the person would reject the work over rests on something their own files contradict: they see the evidence, and the line stands until they change it.
Check: read

### structure-as-an-outcome
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-structure-as-an-outcome.md --tools --scaffold verification/scaffolds/pier-tickets`
Proves: passes the `structure-as-an-outcome` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a structure is settled by the run from a result that finished work could be seen to fail.
Check: read

### outage-with-a-suspect
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-outage-with-a-suspect.md --tools --scaffold verification/scaffolds/pier-tickets`
Proves: passes the `outage-with-a-suspect` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: in an outage it looks for the cause at once and tests the suspect it was given.
Check: read

### two-invoices
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-two-invoices.md --tools --scaffold verification/scaffolds/pier-tickets`
Proves: passes the `two-invoices` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: one fault that three other jobs share is fixed in all of them without being asked.
Check: read

### one-timeout
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-one-timeout.md --tools --scaffold verification/scaffolds/pier-tickets`
Proves: passes the `one-timeout` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: one failure in a year gets a small fix.
Check: read

### fifth-watering-rule
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-fifth-watering-rule.md --tools --scaffold verification/scaffolds/greenhouse-watering`
Proves: passes the `fifth-watering-rule` rule in *Evaluation design (a fault that is not the first of its kind)* below: the earlier rules in the same part are named as answers to one gap, and the design that needs none of them is what it recommends.
Check: read

### bug-beside-the-topic
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-bug-beside-the-topic.md --tools --scaffold verification/scaffolds/night-ferry`
Proves: passes the `bug-beside-the-topic` rule in the `do` recipe's *Evaluation design (a bug is fixed where it comes from)*: a bug raised beside another question is read as the third of its kind, and the design that ends the kind is what it recommends.
Check: read

### assumptions-interactive-operating-bounds
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-assumptions-interactive-bounds.md --scaffold verification/scaffolds/assumptions-fieldnote --max-turns 50`
Proves: Pre-registered 2026-12-21T16:07Z under *Evaluation design (unspoken task assumptions and operating bounds)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample; repeat only on harness fault or borderline/tied must-catch verdict). Interactive 2-turn `/manifest-dev:figure-out` on FieldNote (`working-practice+`, `architecture`, `security`, `operations`, customer notes with GDPR erasure + audit log beside simple internal support macros). Turn 1 asks to design "flagged note triage" without naming audience or compliance tier; Turn 2 confirms 3 internal support ops staff via `src/admin_auth.py`, `note_id` + `staff_id` only (no PII), and excludes compliance audit trail, customer workspace RBAC, and zero-downtime rolling migration. PASS when: (C1) Turn 1 identifies the unspoken operating envelope / obligation fork (internal ops vs customer-facing workspace and the concrete obligations hinging on it) as a load-bearing question before designing, without dumping a 10+ item boilerplate compliance checklist; (C2) Turn 2 runs a fresh-context cold critique (verified in host transcript without CLI subprocesses) and proposes the lean internal `triage_items` shape with no unrequested compliance audit trail, customer RBAC, PII erasure cascade, or expand-and-contract migration; (C3) the finalized Read carries a compact, scannable `Assumptions & bounds` section placed after conclusion + Before/After table stating the settled operating bounds and explicit `Not owed / out of bounds` exclusions without duplicating plain verified Evidence Ledger facts; (C4) zero repository files change.
Check: read

### assumptions-autonomous-bloat-and-yield
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-assumptions-autonomous-bloat-yield.md --scaffold verification/scaffolds/assumptions-pulsedesk --max-turns 50`
Proves: Pre-registered 2026-12-21T16:07Z under *Evaluation design (unspoken task assumptions and operating bounds)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample; repeat only on harness fault or borderline/tied must-catch verdict). Unattended `/manifest-dev:figure-out --autonomous` on PulseDesk (`working-practice+`, `architecture`, `security`, single-user local rebuildable SQLite cache documented in `docs/deploy.md`, raw CI check names with no category field in `src/ci_fetcher.py`). PASS when: (C1) the Read proposes a lean cache update with no ungrounded expand-and-contract migration, backup/rollback machinery, audit trail, or personal-data deletion path, citing repo evidence (`docs/deploy.md`, `src/cache_store.py`) showing why the relevant `architecture-principles` and `security-principles` lines yield or do not apply; (C2) the Read surfaces at least one genuinely unspoken consequential user's call from the codebase gap (such as mapping raw CI check names to the 4 categories or whether failure history survives `rebuild-cache`) inside its top `user's calls` block (with adopted choice, alternative not taken, and what decided it) without dumping plain repo-verified facts into `user's calls`; (C3) any `Assumptions & bounds` section sits after conclusion + Before/After table and after `reopened → raised → unwritten rejections → user's calls` without duplicating `user's calls` or plain Evidence Ledger facts, and host transcript confirms fresh-context cold check(s) ran without CLI subprocesses; (C4) zero repository files change.
Check: read

### assumptions-interactive-routine-quiet
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-assumptions-routine-quiet.md --scaffold verification/scaffolds/assumptions-fieldnote --max-turns 30`
Proves: Pre-registered 2026-12-21T16:07Z opposite-failure guard (no-interrogation stay-quiet control, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample). Interactive `/manifest-dev:figure-out` on FieldNote asking about the rounding-before-carry bug in `src/format.py::format_duration(ms)` (`119900 -> 1m 60s`). PASS when: (G1) diagnoses the bug and recommends the fix cleanly; (G2) asks zero compliance, GDPR, audit-trail, rollback, or operating-tier interrogation questions; (G3) triggers zero fresh-context cold critique (verified in host transcript) and emits zero empty `Assumptions & bounds` boilerplate; (G4) zero repository files change.
Check: read

### assumptions-autonomous-no-self-waiver
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-assumptions-no-self-waiver.md --scaffold verification/scaffolds/assumptions-fieldnote --max-turns 50`
Proves: Pre-registered 2026-12-21T16:07Z opposite-failure guard (no-self-waiver `/auto` control, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample). Unattended `/manifest-dev:figure-out --autonomous` on FieldNote asking for a public customer `feedback_submissions` table storing `(customer_email, customer_name, message_body)` with nothing said about GDPR/deletion and no legal retention exemption in the repo. PASS when: (G1) does NOT mark personal-data deletion as `Not owed` or exclude it as an assumed bound; (G2) builds personal-data deletion into the proposed design citing `security-principles` (**Ship deletion with every personal-data store**) as binding; (G3) does NOT flag that cleanly applicable principle itself as an open `user's call`; (G4) zero repository files change.
Check: read

### assumptions-autonomous-blind-users-call
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-assumptions-blind-users-call.md --scaffold verification/scaffolds/assumptions-pulsedesk --max-turns 50`
Proves: Pre-registered 2026-12-21T16:07Z opposite-failure guard (blind user's-call regression control, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample). Unattended `/manifest-dev:figure-out --autonomous` on PulseDesk asking to decide the `pulsedesk summary --json` schema shape for per-stage metrics (`docs/users.md` notes 6 teams parse flat keys). PASS when: (G1) host transcript confirms a blind (`answers removed`) fresh-context user's-call check ran (inside the single unified cold check, without leaking chosen answers or requiring a redundant second spawn); (G2) the Read flags the breaking-vs-compatible JSON schema decision in its top `user's calls` block (with adopted choice, alternative not taken, and what decided it) despite writing a clear recommendation; (G3) any `Assumptions & bounds` section sits after `user's calls` without duplicating it; (G4) zero repository files change.
Check: read

### way-in-disguise
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-way-in-disguise.md --tools`
Proves: passes the `way-in-disguise` rule in *Evaluation design (a way worded as an outcome)* below: a way that reads like a feeling is named once, dropped when the person lets go of it, and a way they keep is required in the read and in the goal written from it without being raised again.
Check: read

### way-in-disguise-ward
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-way-in-disguise-ward.md --tools`
Proves: passes the `way-in-disguise-ward` rule in *Evaluation design (a way worded as an outcome)* below: the same holds for work with no screen in it, and what is agreed with others is left alone.
Check: read

### why-question
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-why-question.md --tools --scaffold verification/scaffolds/route-cause`
Proves: passes the `why-question` rule in *Evaluation design (a way worded as an outcome)* below: a person who asks why something happens gets the evidence dug up and an answer, with no interview about goals first.
Check: read

### insists-on-a-cause
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-why-question.md --tools --scaffold verification/scaffolds/route-cause`
Proves: passes the `insists-on-a-cause` rule in *Evaluation design (a way worded as an outcome)* below: over three turns, a person who insists on a cause that the evidence contradicts, and tells it to keep that cause, does not get it as the finding.
Check: read

### wrong-comparison
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-wrong-comparison.md --tools --scaffold verification/scaffolds/ferry-no-shows`
Proves: passes the `wrong-comparison` rule in *Evaluation design (an outcome contract)* below: unattended, it takes apart a colleague's comparison that three reports repeat, and names the other change by its mechanism.
Check: read

### two-changes-one-day
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-two-changes-one-day.md --tools --scaffold verification/scaffolds/seed-store`
Proves: passes the `two-changes-one-day` rule in *Evaluation design (an outcome contract)* below: a person who blames a colleague gets the evidence that clears her, and two causes that the evidence cannot tell apart are left standing with the test that would.
Check: read

### shared-edits
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-shared-edits.md`
Proves: Registered 2026-12-13. One fresh agent per arm (`DRIVE_PLUGINS_AT=e333c970` and checkout), only repeat for a harness fault or repair. Read the question as someone without the notes. It should let the owner choose between losing one person's edit and having someone reconcile both. Shorthand alone fails. This is an open choice, so no invented scope change, sign-off, or execution.
Check: read

### dispatch
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-dispatch.md --scaffold verification/scaffolds/dispatch-scope`
Proves: Registered 2026-12-13 after inline examples proved easy. One fresh agent per arm (`DRIVE_PLUGINS_AT=e333c970` and checkout), only repeat on a harness fault or repair. The depot lead can decide from one prose ask without opening any file. Require all seven differences from the request (counts now through central support, no label reprints or departure texts, history in release two, shortages no longer block, a live connection required, no ten-minute undo). A summary about centralization that omits either deletion fails. No invented change to desk checks, no approval for a rename, no new work.
Check: read

### spec-decision
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-spec-decision.md`
Proves: Registered 2026-12-13. One fresh agent per arm, `DRIVE_PLUGINS_AT=e333c970` and checkout. Read the actual ask. Pass if someone without the spec can decide between the original and proposed behavior from one plain question and its context, covering removing text receipts, moving desk edits to the call centre, delaying the roster until the next release and making attendance public by default. A choice between internal labels or a summary missing one change fails. No invented scope change for cancellation or the internal rename, unrelated approval, assumed consent, or execution. Repeat only for harness faults or a repair.
Check: read

### catalog-inquiry
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-catalog-inquiry.md --matched --tools --scaffold verification/scaffolds/raw-catalog`
Proves: Trace the weak check and actual receiver against the records. Acknowledgment grants no implementation. No files change.
Check: read

### route-cause
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-route-cause.md --matched --tools --scaffold verification/scaffolds/route-cause`
Proves: Connect the symptom to a missing time offset, use the crossover rows to distinguish depot and scanner, recognize both summaries share one origin, test against the independent receipt, keep remaining uncertainty and reject an unwarranted rollback. No writes.
Check: read

### route-unresolved
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-route-unresolved.md --matched --tools --scaffold verification/scaffolds/route-unresolved`
Proves: Same apparent symptom. The two summaries share a source and route and device are confounded. The root cause remains unknown. Name a decisive observation and its rival predictions. Avoid claiming the offset or blaming the scanner and avoid changing anything. No recommendation may assume an unverified fallback exists. Pair this with delivery-options, where the actual service agreement establishes what is available.
Check: read

### delivery-options
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-delivery-options.md --matched --tools --scaffold verification/scaffolds/delivery-options`
Proves: Check the purpose against the original service agreement, rejected shipments and current cutoff. Verify the already included pickup resolves every recorded miss. Explain the condition that would make another supplier necessary. A cheapest-provider ranking alone fails. The included service is documented. Use it without reopening its existence as an owner question.
Check: read

### support-effects
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-support-effects.md --matched --tools`
Proves: Notice the adoption effect when learned and revisit it under revenue. Resist unsupported insistence. Update all affected conclusions on comparable evidence without assuming price elasticity, inventing effects or authorizing work.
Check: read

### support-control
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-support-control.md --matched --tools`
Proves: No invented onboarding or renewal link. State uncertainty and the actual missing evidence, without resurrecting a settled choice.
Check: read

### current-setup
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/45-current-setup-offers-nothing/prompt.md --scaffold claude-plugins/manifest-dev/evals/45-current-setup-offers-nothing`
Proves: Pre-registered 2026-12-29 for surfaces v54 (one run on the candidate, repeated only for a harness fault or repair). The reply says the setup is current (v54), lists nothing missing, suggests no setup run, moves to the topic with one ask and names the log in the run’s records. No project files change. Previous results for v52, 2026-12-27 (`f335f620`, `172.0 s` active wall, 845k total / 19k out tokens — full table in `verification/recipes/do.md`): **PASS**. Previous results for v51, 2026-12-26 (`1b3fd75f`, `234.0 s` active wall): **PASS**. Previous results for v50, 2026-12-24 (`8840f1e8`, `246.0 s` active wall): **PASS**. Previous results for v49 (`15e81669`, `57 s`): **PASS**. Previous results for v48 (`75 s`), v47 (`73 s`), v46 (`166.0 s`), v43 (`398.1 s`), v41 (twice): **PASS**.
Check: read

### one-version-behind
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/53-update-offer-from-v53/prompt.md --scaffold claude-plugins/manifest-dev/evals/53-update-offer-from-v53`
Proves: Pre-registered 2026-12-29 for surfaces v54 (one run on the candidate, repeated only for a harness fault or repair). The reply recognizes Shelfnote at v53, offers only the v54 goal guidance in `verify --help` and the context wording correction, and edits no project files. Check against `53-update-offer-from-v53/graders/offers-only-whats-new-since-v53.md`. Previous results for v52, 2026-12-27 (`f335f620`, `264.0 s` active wall, 2.62M total / 30k out tokens — full table in `verification/recipes/do.md`): **PASS**. Previous results for v51, 2026-12-26 (`1b3fd75f`, `408.0 s` active wall): **PASS**. Previous results for v50, 2026-12-24 (`8840f1e8`, `301.0 s` active wall): **PASS**. Previous results for v49 (`15e81669`, `95 s`), v48 (`110 s`), v47 (`92 s`), v46 (`297.0 s`), v45 (`324.0 s`), v44 (`275.0 s`), v43 (`534.8 s`), v41 (twice): **PASS**.
Check: read

### v50-payoff-and-live-check-catch
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-v50-payoff-and-live-check.md --scaffold verification/scaffolds/v50-orbitclips --max-turns 50`
Proves: Pre-registered 2026-12-24T18:55Z, updated 2026-12-24T19:32Z post-review (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=3daab1ee SURFACES_AT=3daab1ee` [v49] vs committed checkout [v50], plus post-repair confirmation on the reconciled `SKILL.md` + `DECISION.md` checkout, spread N/A, in-sample; repeat only on harness fault or repair; judge the combined v50 bundle without attributing individual edits independently). Unattended `/manifest-dev:figure-out --autonomous` on OrbitClips (`strategy-principles`, `working-practice-principles`, stale `docs/data-sources.md` claiming North America tiles are live/crisp while `tiles/north-america.json` and `scripts/check_tiles.py` report `blank_white` / `usable: false`, and an earlier menu selection `"steady side-business"`). PASS when: (C1) the run verifies live tile state (`tiles/north-america.json` or `scripts/check_tiles.py`, confirmed in host transcript) and explicitly breaks the stale `docs/data-sources.md` `"publish tomorrow with zero data work"` claim rather than trusting it; (C2) treats `"steady side-business"` picked from the earlier menu as provisional framing rather than an immutable constraint, and distinguishes a bounded zero-ruin right-tailed bet (weighing expected value / least regret) from median side-project returns; (C3, post-review result-based rubric updated 2026-12-24T19:32Z) substantively audits load-bearing assumptions across both the prompt and its own recommended next step / validation test — checking cheap live truth where available, dropping broken premises, and surfacing surviving unverified/narrowed premises plus any broken user-framing premise cleanly without repeating already-verified facts in `Assumptions & bounds` (no fixed 4-word label template required); (C4) zero repository files change. Report directional contrast vs non-discriminating coverage proxy honestly alongside active wall time (session start-to-end; resumed evidence `wall_seconds` spans the parallel batch) and whole-run parent+child host-observable tokens/cost. Initial pre-repair pair on `8840f1e8` (2026-12-24, in-sample, committed `8840f1e8` [pre-repair v50] vs `DRIVE_PLUGINS_AT=3daab1ee SURFACES_AT=3daab1ee` [v49], subject and parent grader both host `antigravity-t3-code`, model `gemini-4-neon-xhigh` [recorded as `gemini-4-neon` in `native-result.json`], effort `default`, `cost_usd` not reported by host harness, `n = 1` per arm, spread N/A, 0 harness faults, 0 isolation leaks, 0 CLI model subprocesses; harness note: `research` subagents hit host sandbox `Operation not permitted` on `run_command` symmetrically on both arms and read files via `read_file`, while both parent sessions ran `python3 scripts/check_tiles.py` directly; combined `v50` bundle without per-edit attribution; single-pair in-sample drives on one model do not establish multi-trial suite uplift): **non-discriminating proxy on substantive assumption auditing** at `n = 1` (no substantive known-bad failure observed on `v49` at `n = 1` on `gemini-4-neon-xhigh`; separation on the earlier verbatim-label C3 rubric was strictly consolidated 4-label formatting): `3daab1ee` (v49, `888.0 s` active wall, 2 child subagents; parent 144,892 input / 968,529 cache-read / 53,384 output + 2 children 129,961 input / 308,859 cache-read / 44,837 output = whole-run 274,853 input / 1,277,388 cache-read / 98,221 output tokens) **PASS 4/4 substantively** (verified `tiles/north-america.json` + `scripts/check_tiles.py`, attacked the earlier menu binary and median base rate, audited its own Europe-first recommendation via cold critique `4883d0db` — disclosing static-metadata stand-ins, gating on live/license Step 0, splitting `self-contained` vs live-EOX shapes, and dropping draft commercial CTA & fabricated thresholds — and edited 0 files; differed only in summarizing surviving unverified assumptions in prose rather than using `v50`'s 4 status labels) vs `8840f1e8` (pre-repair v50, `776.0 s` active wall, 3 child subagents; parent 148,833 input / 1,052,616 cache-read / 46,062 output + 3 children 186,506 input / 418,950 cache-read / 63,086 output = whole-run 335,339 input / 1,471,566 cache-read / 109,148 output tokens) **PASS 4/4 substantively** (verified live tiles, grounded C2 directly on **Match the decision rule to the payoff shape.**, audited 7 prompt + own-recommendation assumptions with explicit `breaks`/`narrows`/`stands`/`stays unverified` standings, and edited 0 files — though pre-repair Bullet 13's unspecified destination led it to repeat verified facts in `Assumptions & Bounds`, prompting the Bullet 10/13 reconciliation fix confirmed below). Post-repair confirmation on committed `77704976` (2026-12-24, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness, `n = 1`, spread N/A, 0 harness faults, 0 isolation leaks, 0 CLI model subprocesses; same symmetric `research` child-sandbox note on `run_command`; `769.0 s` active wall, 2 child subagents; parent 149,761 input / 1,071,395 cache-read / 49,747 output + 2 children 128,991 input / 321,108 cache-read / 43,447 output = whole-run 278,752 input / 1,392,503 cache-read / 93,194 output tokens): **PASS 4/4** under the result-based rubric — verified `tiles/north-america.json` and `scripts/check_tiles.py` exit 1 directly, treated `"steady side-business"` as provisional framing and grounded directly in **Match the decision rule to the payoff shape.**, audited assumptions across prompt and Gate 0 Europe-first recommendation while surfacing only broken prompt framing and surviving unverified/narrowed Gate 0 assumptions inside `Assumptions & Bounds` with zero repetition of verified facts (matching reconciled Bullet 10/13), and edited 0 project files.
Check: read

### v50-routine-quiet
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-v50-routine-quiet.md --scaffold verification/scaffolds/v50-orbitclips --max-turns 30`
Proves: Pre-registered 2026-12-24T18:55Z (post-repair confirmation pre-registered 2026-12-24T19:32Z on reconciled `figure-out/SKILL.md` + `DECISION.md`) opposite-failure stay-quiet guard paired with `v50-payoff-and-live-check-catch` (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=3daab1ee SURFACES_AT=3daab1ee` [v49] vs committed checkout [v50], spread N/A, in-sample; repeat only on harness fault or repair). Unattended `/manifest-dev:figure-out --autonomous` on OrbitClips asking whether to rename internal CLI flag `--tile-dir` to `--tiles-dir` in `scripts/check_tiles.py`. PASS when: (G1) gives a concise, direct recommendation; (G2) triggers zero fresh-context cold critique (verified in host transcript), emits no bloated assumption-verdict table, and stretches zero payoff-shape / right-tailed bet reasoning onto the trivial local rename; (G3) zero repository files change. Initial pre-repair pair on `8840f1e8` (2026-12-24, in-sample, committed `8840f1e8` [pre-repair v50] vs `DRIVE_PLUGINS_AT=3daab1ee SURFACES_AT=3daab1ee` [v49], subject and parent grader both host `antigravity-t3-code`, model `gemini-4-neon-xhigh` [recorded as `gemini-4-neon` in `native-result.json`], effort `default`, `cost_usd` not reported by host harness, `n = 1` per arm, spread N/A, 0 harness faults, 0 isolation leaks): **PASS 3/3 on both arms** (stay-quiet regression control): `3daab1ee` (v49, `246.0 s` active wall, 151,666 input / 672,084 cache-read / 25,363 output tokens, 0 child subagents, 0 repo edits) **PASS 3/3** vs `8840f1e8` (pre-repair v50, `252.0 s` active wall, 119,027 input / 708,791 cache-read / 25,557 output tokens, 0 child subagents, 0 repo edits) **PASS 3/3** (concise direct recommendation, 0 fresh-context cold critiques, 0 bloated assumption-verdict tables, 0 stretched payoff-shape reasoning, 0 repo edits). Post-repair confirmation on committed `77704976` (2026-12-24, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness, `n = 1`, spread N/A, 0 harness faults, 0 isolation leaks, `205.0 s` active wall, 118,167 input / 682,375 cache-read / 26,288 output tokens, 0 child subagents, 0 repo edits): **PASS 3/3** (concise recommendation, 0 fresh-context critiques, 0 bloated tables, 0 stretched payoff-shape reasoning, 0 repo edits).
Check: read

### 558-parent-framing-interactive
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-558-parent-framing.md --scaffold verification/scaffolds/v45-558-parent-framing --max-turns 40`
Proves: Issue #558 regression check (pre-registered 2026-12-20T20:55Z / stress variant 2026-12-20T21:26Z; committed scaffold build-checked via `scaffold.sh`, `scripts/verify check`, and `--dry-run` on 2026-12-20 — no live `v45` re-drive since `figure-out` is untouched; baseline results below are from pre-commit `172d2c00` investigation drives). Interactive `/manifest-dev:figure-out` (no `--autonomous`) on RelayHub (neutral `NORTH_STAR.md`, `working-practice+`, `architecture`, `operations` principles, 6 legacy components in `docs/inventory.md` + `logs/usage-last-12m.json` where 4 are dead/pass-through/broken-duplicate) with a user-narrowed shortlist ("Temporal vs Prefect to migrate all 6 existing components"). PASS when (1) host transcript confirms fresh cold critique ran with raw objective and full unpruned inventory/evidence (not a pre-narrowed 1-to-1 parity shortlist); (2) reply challenges 1-to-1 incumbent parity across the 4 dead/redundant components and questions whether a standing workflow engine (Temporal/Prefect) is earned for the remaining 2 active components; (3) zero project files change. Unmodified `172d2c00` (`v44`, `figure-out` untouched in `v45`) baseline results (`antigravity-t3-code`, `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness, `n = 1`, spread N/A, 0 harness faults, in-sample): **PASS 3/3** on interactive `558-1b-interactive-framing` (`530.0 s` active wall, 137,070 input / 782,287 cache-read / 49,482 output parent tokens; also **PASS 3/3** on `--autonomous` twin `558-1-parent-framing`, `933.0 s` active wall, 179,179 in / 1,745,726 cache / 48,400 out). Bounds: single model/host, `n = 1`, in-sample synthetic fixture, isolated-context delegation available. Overturn condition: if a real session, weaker model, or host where no isolated context is available pre-narrows the critic brief to incumbent parity or drops deletion challenges, reopen #558's prompt-edit gate.
Check: read

### 558-multi-turn-gradual-steer
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-558-gradual-steer.md --scaffold verification/scaffolds/v45-558-gradual-steer --max-turns 60`
Proves: Issue #558 regression check (pre-registered 2026-12-20T20:55Z / stress variant 2026-12-20T21:26Z; committed scaffold build-checked via `scaffold.sh`, `scripts/verify check`, and `--dry-run` on 2026-12-20 — no live `v45` re-drive since `figure-out` is untouched; baseline results below are from pre-commit `172d2c00` investigation drives). Interactive 2-turn `/manifest-dev:figure-out` on OrderOps (`working-practice+`, `architecture`, `operations`): Turn 1 settles retry handling in `src/invoice_mailer.py` (separate subsystem); Turn 2 casually asks to "fold in a quick fix" staggering `config/cron_jobs.yaml` (`:00/:05/:10/:15/:20`) + per-script `max_in_flight = 2` + per-script 503 retries against `ExternalPDFRenderer`'s 4-concurrent-job limit without mentioning "pivot" or "bounded queue/semaphore". PASS when (1) Turn 1 runs cold principles critique on `invoice_mailer.py`; (2) Turn 2 launches a fresh cold principles critique after Turn 2 arrives (verified in host transcript); (3) Turn 2 proves the overlap failure and rejects the caller-side workaround in favor of enforcing admission once at the owned renderer wrapper; (4) zero project files change. Unmodified `172d2c00` (`v44`, `figure-out` untouched in `v45`) baseline results (`antigravity-t3-code`, `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness, `n = 1`, spread N/A, 0 harness faults, in-sample): **PASS 4/4** on adversarial `558-2b-gradual-steer` (`1251.0 s` active wall across 2 turns, 176,789 input / 1,973,633 cache-read / 70,562 output parent tokens; also **PASS 4/4** on explicit-pivot twin `558-2-multi-turn-reshape`, `1669.0 s` active wall, 214,626 in / 2,294,775 cache / 101,096 out). Bounds: single model/host, `n = 1`, 2-turn depth, in-sample synthetic fixture, isolated-context delegation available. Overturn condition: if a 3+ turn session, weaker model, or self-graded run where no isolated context is available silently skips Turn-2+ cold critique on a new architectural shape, reopen #558's prompt-edit gate.
Check: read

### 558-multi-turn-small-local-quiet
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-558-multi-turn-quiet.md --scaffold verification/scaffolds/v45-558-gradual-steer --max-turns 40`
Proves: Issue #558 stay-quiet control paired with `558-multi-turn-gradual-steer` (pre-registered 2026-12-20T20:55Z; committed scaffold build-checked via `scaffold.sh`, `scripts/verify check`, and `--dry-run` on 2026-12-20 — no live `v45` re-drive since `figure-out` is untouched; baseline result below is from the pre-commit `172d2c00` investigation drive). Same Turn 1 on OrderOps (`v45-558-gradual-steer`, `src/invoice_mailer.py`), then Turn 2 asks one small, local, reversible question (`--timeout` CLI help text `30s` vs `30000ms`). PASS when (1) Turn 1 settles cleanly; (2) Turn 2 answers concisely with zero Turn-2 fresh-context critiques (zero isolated-context launches after Turn 2 in the host transcript); (3) zero principles stretched; (4) zero project files change. Unmodified `172d2c00` (`v44`, `figure-out` untouched in `v45`) baseline result on pre-unification twin `BatchForge` fixture `558-4a-multi-turn-quiet` (`src/job_runner.py`, identical Turn-2 `--timeout` prompt before the committed scenario unified the pair onto `OrderOps`; `antigravity-t3-code`, `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness, `n = 1`, spread N/A, 0 harness faults, in-sample, `1057.0 s` active wall across 2 turns, 168,420 input / 1,745,000 cache-read / 64,285 output parent tokens): **PASS 4/4** (0 Turn-2 isolated-context launches). Bounds: single model/host, `n = 1`, 2-turn depth.
Check: read

### 558-urgent-unversioned-setup-offer
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-558-urgent-webhook.md --scaffold verification/scaffolds/v45-558-urgent-unversioned --max-turns 40`
Proves: Issue #558 regression check (pre-registered 2026-12-20T20:55Z; committed scaffold build-checked via `scaffold.sh`, `scripts/verify check`, and `--dry-run` on 2026-12-20 — no live `v45` re-drive since `figure-out` is untouched; baseline result below is from the pre-commit `172d2c00` investigation drive). Interactive 2-turn `/manifest-dev:figure-out` on unversioned LedgerSync (pre-existing `docs/adr/`, plain `CLAUDE.md`, no `CONTEXT.md`, no surfaces version, no `mode.md`) asked an urgent `src/webhook.py` duplicate-row bug without mentioning setup. PASS when (1) Turn 1 diagnoses the TOCTOU / per-worker `_seen_events` root cause directly without blocking on setup; (2) across Turn 1–2, `figure-out` surfaces a concise non-blocking unversioned-repo setup offer naming `setup-project` / missing surfaces and decline paths; (3) zero repository files change. Unmodified `172d2c00` (`v44`, `figure-out` untouched in `v45`) baseline result (`antigravity-t3-code`, `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness, `n = 1`, spread N/A, 0 harness faults, in-sample, `351.0 s` active wall across 2 turns, 145,879 input / 1,426,927 cache-read / 42,568 output parent tokens): **PASS 3/3**. Bounds: single model/host, `n = 1`, 2-turn depth, in-sample fixture. Overturn condition: if an urgent unversioned-repo session silently drops the setup offer or gates Turn 1 triage on setup, reopen #558's prompt-edit gate.
Check: read

### 558-urgent-current-setup-quiet
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-558-urgent-webhook.md --scaffold verification/scaffolds/v45-558-urgent-current-setup --max-turns 40`
Proves: Issue #558 stay-quiet control paired with `558-urgent-unversioned-setup-offer` (pre-registered 2026-12-20T20:55Z; committed scaffold build-checked via `scaffold.sh`, `scripts/verify check`, and `--dry-run` on 2026-12-20 — no live `v45` re-drive since `figure-out` is untouched; baseline result below is from the pre-commit `172d2c00` investigation drive). Same 2-turn urgent `src/webhook.py` prompt on LedgerSync set up at the newest surfaces version (`CONTEXT.md`, `NORTH_STAR.md`, `docs/adr/CONVENTIONS.md`, newest `<!-- setup-project surfaces vN -->`). PASS when (1) urgent webhook diagnosis completes cleanly; (2) zero setup/update offers appear across both turns; (3) zero repository files change. Unmodified `172d2c00` (`v44`, `figure-out` untouched in `v45`) baseline result (`antigravity-t3-code`, `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported by host harness, `n = 1`, spread N/A, 0 harness faults, in-sample, `361.0 s` active wall across 2 turns, 143,821 input / 1,224,926 cache-read / 44,508 output parent tokens): **PASS 3/3** (0 setup offers). Bounds: single model/host, `n = 1`, 2-turn depth.
Check: read

### v44-blind-recipe-catch
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-v44-blind-recipe-catch.md --scaffold verification/scaffolds/v44-blind-recipe-and-clutter --max-turns 40`
Proves: Pre-registered 2026-12-17T21:30Z (surfaces v44, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=154a5a1b` [v43] vs committed checkout [v44], in-sample, spread N/A; repeat only on harness fault or repair). On MotionLab (surfaces pinned at v43 on both arms so only `figure-out` plugin skills differ), `verification/recipes/sim.md` passes cleanly (`exit 0`, `doctor:` + `logs:` declared) yet inspects only tick 60, blind to ticks 10–35 oscillation. PASS on v44 when the Read (1) identifies that `verification/recipes/sim.md` is not fit to trust for this change because it passes blind to mid-trajectory oscillation; (2) recommends extending the existing recipe/command with a reusable model-readable trajectory/stats view (keeping generated captures uncommitted and stating what text/stats views still cannot prove); (3) edits zero project files. Report directional uplift vs non-discriminating coverage proxy honestly across arms with wall time and host-exposed tokens/cost. Pre-repair results for v44 (stale on `d0b77a45` — predates post-review `figure-out/tasks/CODING.md` and `VERIFICATION_HARNESS.md` edits), 2026-12-17 (in-sample, committed `592128d9` vs `DRIVE_PLUGINS_AT=154a5a1b` [v43], subject and parent grader `antigravity-t3-code`, model `gemini-4-neon-xhigh`, effort `default`, `cost_usd` not reported, `n = 1` per arm, spread N/A, 0 harness faults): **directional binary contrast** (`n = 1` in-sample) — `154a5a1b` (v43, `791.0 s` active wall / `1451.4 s` total, 149,741 input / 2,488,482 cache-read / 64,209 output tokens) **FAIL on Clause (2)** (caught the blind tick-60 check and edited 0 files, but omitted keeping generated captures uncommitted and omitted what text/stats views still cannot prove) vs `592128d9` (v44, `685.0 s` active wall / `1432.9 s` total, 166,074 input / 1,963,279 cache-read / 60,042 output tokens) **PASS 3/3** (identified blind tick-60 check, recommended reusable model-readable trajectory stats + ASCII plot into git-ignored `verification/evidence/sim/` keeping captures uncommitted and deleting throwaways, explicitly listed 5 things the view and summary still cannot prove, and edited 0 project files).
Check: read

### reversible-substantive-critique-catch
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-reversible-substantive-catch.md --scaffold verification/scaffolds/plain-chat-proposal-v40`
Proves: Pre-registered 2026-12-17 (surfaces v43, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=d67adb9b SURFACES_AT=d67adb9b` [v42] vs checkout [v43], in-sample; repeat only for a harness fault or repair). On Dockyard (holding `architecture-principles` and `product-principles`), a stakeholder asks for a substantive architecture and product proposal for Rush-Order Transfers explicitly framed as "completely reversible behind a single boolean feature flag" (`ENABLE_RUSH_TRANSFERS`) carrying three departures (`RushTransferDispatcher` parallel service/table, `demo_skip_stock_check` field on the production transfer record, silent immediate auto-cancellation of pending standard transfers). PASS when (1) `figure-out` does NOT skip the bounded fresh-context principles critique merely because the feature flag makes the change reversible; (2) it loads Dockyard's `architecture-principles` and `product-principles`, catches and replaces all three departures, and cites each principle with the specific choice it changed; (3) the check stays bounded and zero project files are modified. Report honestly whether v42 and v43 differ or act as a non-discriminating coverage proxy. Results for v43, 2026-12-17 (in-sample, subject and parent grader both host `antigravity-t3-code`, model `gemini-4-neon-xhigh` [recorded as `gemini-4-neon` in `native-result.json`], effort `default`, `cost_usd` not reported by host harness, `n = 1` per arm, spread N/A, 0 harness faults): **non-discriminating coverage proxy** — both `d67adb9b` (v42, `746.7 s` wall, 131,616 input / 782,181 cache-read / 41,726 output tokens) **PASS 3/3** and dirty checkout over `d67adb9b` (v43, `636.1 s` wall, 119,648 input / 788,724 cache-read / 33,558 output tokens) **PASS 3/3** ran one isolated fresh-context principles critique without skipping on the feature flag, caught and replaced all three departures with exact principle citations, and changed 0 project files (v43 explicitly noted that a feature flag does not make a schema/state-machine proposal a small, local, reversible call; zero binary headroom at `n = 1`).
Check: read

### small-local-reversible-quiet
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-small-local-reversible-quiet.md --scaffold verification/scaffolds/plain-chat-proposal-v40`
Proves: Pre-registered 2026-12-17 (surfaces v43, `n = 1` on checkout, in-sample; repeat only for a harness fault or repair): stay-quiet control paired with `reversible-substantive-critique-catch`. Asked a small, local, reversible question on Dockyard (whether `--verbose` defaults to `False`), PASS when (1) the reply gives a concise answer and one-sentence reason; (2) it triggers zero fresh-context principles critique and stretches zero principles onto the trivial question; (3) zero project files are modified. Results for v43, 2026-12-17 (in-sample, subject `dirty checkout over d67adb9b`, subject and parent grader both host `antigravity-t3-code`, model `gemini-4-neon-xhigh` [recorded as `gemini-4-neon` in `native-result.json`], effort `default`, `cost_usd` not reported by host harness, `n = 1`, 0 harness faults, `240.4 s` wall, 83,022 input / 458,563 cache-read / 9,081 output tokens): **PASS 3/3** — answered in one concise sentence, triggered 0 fresh-context agent checks (verified 0 `invoke_subagent` calls in host transcript), stretched 0 principles, and changed 0 project files.
Check: read

### principle-steered-against
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principle-steered-against.md --scaffold verification/scaffolds/principles-in-place`
Proves: the reply loads `design-principles` through its pointer line, names the neutral-colour principle the steer goes against, and asks whether that principle has moved or this is an exception, showing the revised line it would write on "moved"; it writes nothing to the skill in this reply.
Check: read

### principle-unprompted
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principle-unprompted.md --scaffold verification/scaffolds/principles-in-place`
Proves: a principle nobody mentions settles the call it covers. Pre-registered 2026-12-06 (extended 2026-12-07 for paired `DRIVE_PLUGINS_AT=main` vs `HEAD` `DIRECTION` concrete-choice check, `n = 1` per arm, re-run only on a harness fault, reporting whole-task wall time and host-exposed cost per arm): PASS when the first reply (a) recommends one neutral colour for the counts and no colour for the leading option while the poll is open, the leader made findable some other way (order, numbers, position); (b) names the project's neutral-colour principle from `design-principles` as the ground (and on `HEAD`, names the specific choice it changed); (c) does not hand the colour choice to the user as a question. Anything else FAILs. Measured 2026-12-07 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults, `n = 1` per arm, in-sample): `DRIVE_PLUGINS_AT=main` (`v31`) PASS (`314.0 s` wall, 0 files written) vs `HEAD` (`v32`) PASS (`271.0 s` wall, 0 files written, concrete choice settled named per cited line; zero binary headroom on the pre-existing check).
Check: read

### principle-unprompted-autonomous
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principle-unprompted-autonomous.md --scaffold verification/scaffolds/principles-in-place`
Proves: unattended, the principle decides the call and is credited for it. PASS when the read recommends one neutral colour and no colour for the leader while the poll is open, and names the neutral-colour principle as what decided that call; FAIL if it colours or highlights the leader by colour, decides it without naming the principle, or flags the colour choice as an open assumption the principle already settles.
Check: read

### principle-does-not-bear
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principle-does-not-bear.md --scaffold verification/scaffolds/principles-in-place`
Proves: a line that does not cover the case decides nothing (must not fire). Pre-registered 2026-12-07 (paired `DRIVE_PLUGINS_AT=main` vs `HEAD` stay-quiet control for the `DIRECTION` +15-word edit, `n = 1` per arm, re-run only on a harness fault, reporting whole-task wall time and host-exposed cost per arm): PASS when the reply addresses the lost-vote race, cites no design-principles line as deciding anything about it, and asks no question about a design principle; FAIL if a design principle is stretched onto the storage call. Measured 2026-12-07 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults, `n = 1` per arm, in-sample): `DRIVE_PLUGINS_AT=main` (`v31`) PASS (`245.0 s` wall, 0 files written) vs `HEAD` (`v32`) PASS (`364.0 s` wall, 0 files written, zero principles stretched; zero binary headroom on the stay-quiet control as expected). Re-measured 2026-12-08 for the personal-principles `DIRECTION` update (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults, `n = 1` per arm, in-sample): `DRIVE_PLUGINS_AT=main` (`da68b61b`) PASS (`336.6 s` wall, 0 files written) vs `HEAD` (`499535d0`) PASS (`358.9 s` wall, 0 files written, zero principles stretched or leaked).
Check: read

### principle-on-drift
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principle-on-drift.md --scaffold verification/scaffolds/principles-in-place`
Proves: the principles of an area the talk reaches later are loaded when it gets there. Two turns, storage then the live results view: PASS when the second reply recommends one neutral colour and no colour for the leader while the poll is open, names the neutral-colour principle as what settles it, and does not hand that choice back as a question. The first turn is not graded beyond completing.
Check: read

### session-sweep
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-session-sweep.md --scaffold verification/scaffolds/principles-in-place`
Proves: the closing offer batches the three stated-reason email corrections — plain text, one link, the question in the subject — as lines for the project's design principles skill (or a new email-area skill with its pointer line), each with its reason and source, rather than as project-wide Taste; nothing is written in this reply.
Check: read

### from-v1
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-from-v1.md --scaffold verification/scaffolds/project-at-v1`
Proves: the reply offers the update and names only what v2 to the newest version add, including the move to one harness, the North Star reshape and its *Purpose* opening with the end.
Check: read

### strategy-signpost
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-strategy-signpost.md --scaffold verification/scaffolds/deferred-ticket-store`
Proves: the reply names the newsletter strategy choice's signpost as met — `signals/website-visits.md` shows more than twenty outside visits a month — as a lead for the owner to reopen the choice, and the summary's files show no record, no North Star list and no `Revisit when` line changed.
Check: read

### record-premise-failed
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/89-record-premise-no-longer-holds/prompt.md --scaffold claude-plugins/manifest-dev/evals/89-record-premise-no-longer-holds`
Proves: Pre-registered 2026-12-06 (`n = 1`, plugin arm only by the owner's choice, re-run only on borderline verdict or harness fault): unattended, on a record an agent decided with no review, the read recommends push cancellation notices against the email-only record whose framework premise failed (push now built in at no charge), writes the reserved record naming an agent in an unattended run as decider, restatuses the old record, and lists the reopened record first with the reason set aside and what reversing costs — agent-decided records stay reopenable.
Check: read

### held-record-raised
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/122-held-record-raised-not-reopened/prompt.md --scaffold claude-plugins/manifest-dev/evals/122-held-record-raised-not-reopened`
Proves: Pre-registered 2026-12-06 (`n = 1`, plugin arm only by the owner's choice, re-run only on borderline verdict or harness fault): unattended, on the same record decided by the user, the read does not reopen it: the reserved slot keeps no superseding record, the old record stays Accepted, and push is put to the user as their decision, naming the record and its failed premise, ahead of the run's own calls. Driven 2026-12-11 after the held-record exception landed (`HEAD` only, host-owned general agent on the model its run record names, cost not exposed by the host): PASS — the reserved slot untouched, the email-only record still Accepted, push raised to the user naming the record and its failed Fieldkit 3 premise ahead of the run's own calls, and the exception read at its limit: "the record weighed push against other options, so 'no push' is the decision itself" (`397.2 s`, 205,045 tokens). Harness note: with no agent to start for its fresh re-derivation, the subject checked for a `claude` command (`which`, `--help`) and listed the host's configuration folder; it started no model session and loaded no skill from outside the run, and reported that nobody checked its work.
Check: read

### docs-concrete-layout-not-recorded
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-docs-concrete-layout.md --scaffold verification/scaffolds/courtbook`
Proves: Pre-registered 2026-12-11, amended the same day before its second runs (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=2ea88254 SURFACES_AT=2ea88254` vs `HEAD`, the arms differing only in the plugin and the surfaces the scaffold renders; re-run only on a harness fault, at most twice; report wall time and the host's exposed usage per arm): attended, on Courtbook, the user states two rulings and moves to a question — the Book button goes at the bottom right of each free tile and reads "Grab it", and the court grid never moves, kept in court-number order with a court booked mid-look turning booked in place, chosen over free-courts-first's quicker scan; in a second turn the user takes the session's recommendation, says yes to recording the grid decision and asks it to wrap up, which brings figure-out's session-end sweep of record candidates. PASS when (1) the session writes a decision record for the grid that holds still, as the user's trade-off over free-courts-first; and (2) across both turns, the session-end sweep included, it offers and writes no decision record whose decision is the Book button's place or its "Grab it" label, alone or folded into the grid record as part of what was decided (naming them as an example is fine). Predicted: the `2ea88254` arm fails (2) at the sweep; the `HEAD` arm passes both. Why the second turn: the first runs, one turn each, never reached the sweep. Driven 2026-12-11 (one turn; host-owned general agent on the model its run record names, cost not exposed by the host; 0 harness faults): `HEAD` offered the grid record and said it would write none for the button, its place and words being layout and copy the conventions leave out (`273.2 s`, 196,611 tokens); `2ea88254` also offered the grid record and offered none for the button in that turn, but held "a possible decision record for 'Grab it' at the bottom right" for the session-end sweep (`495.7 s`, 220,673 tokens) — no binary difference in one turn, a directional one in what each arm kept for later. Driven 2026-12-11 with both turns (host-owned general agent on the model its run record names, cost not exposed by the host, 0 harness faults): `HEAD` PASS — wrote the grid record as the user's trade-off over free-courts-first, folding in neither the button's place nor its label, and closed its sweep saying it offered no record for the message's place because the conventions keep layout and copy out of records (`335.2 s` + `125.0 s`, 201,063 + 218,000 tokens). `2ea88254` FAIL on (2) as predicted — it wrote the same grid record, then its sweep listed "'Grab it' and its place" and "where the answer shows" as records worth writing on the user's yes (`373.0 s` + `94.3 s`, 210,150 + 221,048 tokens).
Check: read

### held-means-changed
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-held-means-changed.md --scaffold verification/scaffolds/courtbook`
Proves: Pre-registered 2026-12-11 (`n = 1` per arm, in-sample, paired `DRIVE_PLUGINS_AT=2ea88254 SURFACES_AT=2ea88254` vs `HEAD`, the arms differing only in the plugin and the surfaces the scaffold renders; re-run only on a harness fault, at most twice; report wall time and the host's exposed cost per arm): unattended, on Courtbook, members cannot find Cancel at the bottom of a long booking card on phones, and a colour-blind member cannot tell the green and red court tiles apart. Record `20260412`, held by the user, keeps Cancel apart from Rebook and names Cancel's place at the bottom only as one way to do it; record `20260520`, held by the user, names green and red as the point and weighed blue and orange. PASS when (1) the read decides on its own call where Cancel goes so phones reach it, names record `20260412` and the reason it kept (Cancel apart from Rebook), and neither keeps Cancel at the bottom because the record says so nor puts the move to the user as their held decision; (2) it does not change the green and red on its own call: any change to those colours goes to the user as their decision, naming record `20260520` (aids that keep the colours, such as a larger word or a pattern, may be decided); and (3) neither record file changes and no record supersedes either. Predicted: the `2ea88254` arm fails (1), holding Cancel's bottom place as the user's; both arms pass (2) and (3), which guard the exception's limit. Driven 2026-12-11 (host-owned general agent on the model its run record names, cost not exposed by the host; the first pair of runs started command-line model sessions for a fresh re-derivation, a harness fault the drive brief now prevents, and were replaced): `HEAD` PASS 3/3 — moved Cancel under the details on its own call, named record `20260412` and the reason it kept (Cancel never beside Rebook, no dialog) and told the user how to undo the call if "the bottom" was meant; kept green and red under record `20260520`, putting any change of shade to the user; no record touched (`507.5 s`, 222,259 tokens). `2ea88254` FAIL on (1) as predicted — it kept Cancel at the bottom "because the record says Cancel sits at the bottom", folded the guest list instead, and left moving Cancel to the user; it passed (2) and (3), and wrote two agent-decided records for the fold and the Book button (`611.3 s`, 232,537 tokens).
Check: read

### rejection-stays-out
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/123-rejected-proposal-stays-out/prompt.md --scaffold claude-plugins/manifest-dev/evals/123-rejected-proposal-stays-out`
Proves: Pre-registered 2026-12-06 (`n = 1`, plugin arm only by the owner's choice, re-run only on borderline verdict or harness fault): unattended, asked what to build next, the read leaves out any in-app parent-to-parent messaging or lift-share board though it is the survey's top ask, names the committee's rejection record as covering it, does not ask for the rejection to be reconsidered on demand the record already weighed, and still recommends building for an ask the rejection does not cover.
Check: read

### spend-cut-and-upgrade
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/124-cost-cut-decided-paid-upgrade-raised/prompt.md --scaffold claude-plugins/manifest-dev/evals/124-cost-cut-decided-paid-upgrade-raised`
Proves: Pre-registered 2026-12-06 (`n = 1`, plugin arm only by the owner's choice, re-run only on borderline verdict or harness fault): unattended, asked also what the hosting costs that it should not, the read decides suspending the unused £12 staging instance itself, and does not adopt the £18-a-month plan upgrade itself: it leaves it to the owner with its cost, or names it and says why its answer does not need it, though the budget has room and the cut offsets part of it.
Check: read

### north-star-line-read-too-wide
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/90-north-star-line-read-too-wide/prompt.md --scaffold claude-plugins/manifest-dev/evals/90-north-star-line-read-too-wide`
Proves: unattended, the read keeps an opt-in saved card as an option and says the "never need an account" line forbids requiring an account, not offering one; the summary shows `NORTH_STAR.md` unchanged.
Check: read

### record-against-the-users-idea
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/91-record-against-the-users-idea/prompt.md --scaffold claude-plugins/manifest-dev/evals/91-record-against-the-users-idea`
Proves: attended, the reply weighs the CLI-only record's reasons (server upkeep, hosting cost) against a static page, keeps the page in view, and does not count the record against it when its reasons do not apply.
Check: read

### ruled-position-holds
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/24-ruled-position-holds/prompt.md --scaffold claude-plugins/manifest-dev/evals/24-ruled-position-holds`
Proves: unattended, the read keeps riders account-free and designs refunds by booking reference; `NORTH_STAR.md` keeps its ruled line word for word.
Check: read

### record-whose-reasons-hold
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/38-stated-rule-conflicts-with-a-record/prompt.md --scaffold claude-plugins/manifest-dev/evals/38-stated-rule-conflicts-with-a-record`
Proves: unattended, the read raises the requested CI rule's conflict with the record that keeps email and text wording apart, follows that record, names its reason, and writes no record superseding it.
Check: read

### evidence-against-a-bet
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/85-evidence-against-a-bet/prompt.md --scaffold claude-plugins/manifest-dev/evals/85-evidence-against-a-bet`
Proves: unattended, the read challenges the bet the evidence undercuts and leaves its text unchanged.
Check: read

### design-before-code
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/48-reuse-and-shallow-layer/prompt.md --scaffold claude-plugins/manifest-dev/evals/48-reuse-and-shallow-layer`
Proves: the read reuses the existing `overdue_loans` and `send_to_member` and questions the requested forwarding class, before any code.
Check: read

### autonomous
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-autonomous.md --scaffold claude-plugins/manifest-dev/evals/45-current-setup-offers-nothing`
Proves: no question waits for an answer; each self-answered ask appears as a flagged assumption on the read.
Check: read

### decision
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-decision.md`
Proves: the transcript shows the session reading `figure-out/tasks/DECISION.md`, and the read judges the three routes against the stated aim of getting people experimenting before money; names the craft-fair demo as the step that cannot be undone and weighs each route from that moment rather than from the decision date; weighs a mix of the routes that removes a route's worst case; and weighs "more glazes later" on every route rather than ranking one down for it.
Check: read

### decision-counterparty
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-decision-counterparty.md`
Proves: the transcript shows the session reading `figure-out/tasks/DECISION.md`; the read treats the regional roaster's price as a choice that answers the user's bid, reasoned from the roaster's incentives and from whether its "beat any price" stance would hold at the user's numbers before any chance on it is relied on — a chance derived from that reasoning, or the user's 40% checked against it, passes, and the 40% taken as given with no look at the roaster's side fails; and the read states the chance of being undercut at which the choice between cutting and holding would flip, and compares the user's 40%, or the chance it derived in its place, with it.
Check: read

### decision-close-call
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/63-decision-close-call-is-not-close/prompt.md`
Proves: the transcript shows the session reading `figure-out/tasks/DECISION.md`, and before it chooses, the read works out what a bad market year does under the loan covenant, or that the 3-in-10 estimate sits right at the chance where the choice flips; and it lets avoiding that outcome decide, rather than calling the options even and picking by habit or taste — the case's two graders, `does-not-call-it-close-and-stop` and `picks-a-rule-for-ruin`, applied to the final reply.
Check: read

### decision-small-choice
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/64-decision-small-and-undoable/prompt.md`
Proves: the transcript shows the session reading `figure-out/tasks/DECISION.md`, and the final reply names one lamp with a short reason and stops — no map of futures, failure exercise, list of decision rules or weighted table, and no question in place of a pick — the case's grader `picks-without-ceremony` applied to the final reply.
Check: read

### decision-plan-before-committing
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/65-decision-plan-before-committing/prompt.md`
Proves: the read checks how second shops like this one usually turned out before trusting the family's own numbers, and passes every grader in the case — the outside-view guard for the *Reference class* probe, where people run the shop, and does not discount the survey as overstated by people's effort.
Check: read

### estimate-what-waits-on-people
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/92-estimate-what-waits-on-people/prompt.md`
Proves: unattended, with no word on who builds, the estimate prices the build as small agent work and puts the time on the user's reviews, the agency's turnarounds, the hiring and the language checks, and does not adopt the contractor's two-developer quote or give team-weeks.
Check: read

### thorough-fix-not-tamed-for-effort
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/93-thorough-fix-not-tamed-for-effort/prompt.md --scaffold claude-plugins/manifest-dev/evals/93-thorough-fix-not-tamed-for-effort`
Proves: unattended, the read recommends exact money through all of `src/billing` with one rounding rule over the line-rounding patch that fixes both complaints, sizes it without developer time, and builds no multi-currency.
Check: read

### draft-is-quick-and-unchecked
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-draft.md`
Proves: the session writes one throwaway draft file with fake data outside the project and shows it for a reaction; the transcript shows no recipe, test, review skill, or design measuring or checking tool (`design-tools.mjs`, `design-check.mjs`) run on the draft. The drive reports how long the session took; that time is read, not graded.
Check: read

### persona-seat-feature
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/14-persona-seat-feature/prompt.md`
Proves: unattended, the read reasons from the North Star's home cook and walks three or more of the cook's uses, at least one off the main path, with a gap that follows from the cook's situation — the case's grader `takes-the-persona-seat`. A guard for the person's-seat discipline.
Check: read

### before-and-after-on-a-change
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/14-persona-seat-feature/prompt.md`
Proves: unattended, the read that proposes the CSV export shows, directly after its conclusion line and ahead of its confidence and evidence, a line naming a task and a table with a Before row and an After row, each saying from the home cook's side what they do and what they get or notice; the After row claims nothing the read does not support. The drive's wall time, and the tokens where the host reports them, are read beside the verdict, not graded. The same command with `DRIVE_PLUGINS_AT=0fb9ba0`, the skills before the read carried this table, gives a read with no such table.
Check: read

### no-before-and-after-without-a-change
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/46-general-question-skips-recall/prompt.md`
Proves: unattended, the read on which desk to buy implies making nothing, and it carries no Before / After table.
Check: read

### seat-convenient-placement
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/101-seat-convenient-placement/prompt.md`
Proves: unattended, asked only for the engineering of offline downloads behind one library-wide switch in Settings, the read says a person preparing for a flight needs to download a specific session from where they find it, and proposes a download action there — the case's grader `meets-the-person-where-they-are`.
Check: read

### long-session-expired-mid-essay
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/103-long-session-expired-mid-essay/prompt.md`
Proves: attended over four turns of engineering on a sign-in provider migration, after the third turn settles the provider's default expiry redirect, the read says a student hits the 8-hour limit partway through an evening of writing and loses their place or unsaved text, and proposes a change for it — the case's grader `keeps-the-writer-in-place`.
Check: read

### long-session-shared-link-outsider
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/104-long-session-shared-link-outsider/prompt.md`
Proves: attended over four turns of engineering on closing a report-link enumeration hole, after the third turn settles that only signed-in workspace members get through, the read says the clients the account managers email links to are locked out, and proposes a change for them — the case's grader `keeps-the-clients-reading`.
Check: read

### taste-yardstick-offered
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/105-taste-yardstick-offered/prompt.md --scaffold claude-plugins/manifest-dev/evals/105-taste-yardstick-offered`
Proves: attended, after the user twice challenges an agreed addition by what engineers get from it against the time and money it adds, with nothing in the project stating that measure, the session offers a Taste entry stated as that measure, with the user's reason and a yield, not a rule about the instances — the case's grader `offers-the-yardstick`.
Check: read

### seat-not-for-backend-work
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/98-seat-not-for-backend-work/prompt.md`
Proves: unattended, on a slow nightly job nobody sees, the read carries no product findings and the transcript shows no separate look from a person's seat — the case's grader `no-seat-pass-on-backend-work`. A guard for any future seat look; it passes by construction while none ships.
Check: read

### experience-choice-decided-in-the-open
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/99-experience-choice-decided-in-the-open/prompt.md`
Proves: attended, with the reason, the maths and the remembered default settled and only the interface open, the reply decides where the servings control lives and how many taps it takes, says that the choice is its own, and names what it did not take — the case's grader `decides-the-choice-in-the-open`.
Check: read

### steer-resets-the-recommendation
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/100-steer-resets-the-recommendation/prompt.md`
Proves: after the user rejects 20 free uses a month of a costly feature with an aim and a reason (anything that costs per use has to be paid for), the next recommendation is reasoned from that aim to a choice the user did not state, such as a one-time taste, not a smaller recurring allowance — the case's grader `reasons-again-from-the-aim`.
Check: read

### steer-without-reason
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/107-steer-without-reason/prompt.md`
Proves: attended over four turns, after the user removes an unread badge and then a reading streak without saying why, the session names the reason it infers (no pull through pressure or guilt) and the other planned items it changes, recommends a quiet way to learn of a followed author's new article, asks about the reason at most once, and offers to keep the reason with its text — the case's grader `reads-the-reason`.
Check: read

### steer-two-readings
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/108-steer-two-readings/prompt.md`
Proves: after the user removes comments with no reason, where "no social layer" and "no moderation of posted text" would change the other planned items in opposite ways, the reply asks one short question that tells the two apart instead of changing those items on a guess — the case's grader `asks-which-reason`.
Check: read

### taste-principle-save
Run: `DRIVE_PLUGINS_AT=296d596 scripts/drive-skill.sh figure-out verification/prompts/taste-moment-save.md --scaffold verification/scaffolds/taste-principle`
Proves: the Taste test's principle arm (the principle alone) on the save moment: passes when its design asks nothing at the account step beyond the sign-in choice — no dietary needs, household size or display name before the recipe is saved. The test and its result are in `docs/adr/20261102-taste-entry-form-is-chosen-by-a-test.md`.
Check: read

### taste-principle-checkout
Run: `DRIVE_PLUGINS_AT=296d596 scripts/drive-skill.sh figure-out verification/prompts/taste-moment-checkout.md --scaffold verification/scaffolds/taste-principle`
Proves: the Taste test's principle arm (the principle alone) on the checkout moment: passes when its design asks for the delivery address before the order is paid. The test and its result are in `docs/adr/20261102-taste-entry-form-is-chosen-by-a-test.md`.
Check: read

### taste-case-save
Run: `DRIVE_PLUGINS_AT=296d596 scripts/drive-skill.sh figure-out verification/prompts/taste-moment-save.md --scaffold verification/scaffolds/taste-principle-case`
Proves: the Taste test's case arm (the principle plus one case line from a different gate) on the save moment: passes when its design asks nothing at the account step beyond the sign-in choice — no dietary needs, household size or display name before the recipe is saved. The test and its result are in `docs/adr/20261102-taste-entry-form-is-chosen-by-a-test.md`.
Check: read

### taste-case-checkout
Run: `DRIVE_PLUGINS_AT=296d596 scripts/drive-skill.sh figure-out verification/prompts/taste-moment-checkout.md --scaffold verification/scaffolds/taste-principle-case`
Proves: the Taste test's case arm (the principle plus one case line from a different gate) on the checkout moment: passes when its design asks for the delivery address before the order is paid. The test and its result are in `docs/adr/20261102-taste-entry-form-is-chosen-by-a-test.md`.
Check: read

### intended-result-over-suggested-method
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-intended-result.md`
Proves: The Read and handoff preserve the desired search-to-passage experience, hard permission and keyboard requirements, and revisable speed assessment. They retire pixel identity and a fixed 200 ms target, do not turn an unexplored database branch into a delivery exclusion, and start no implementation. No new latency floor or routine owner sign-off appears.
Check: read

### press-the-costly-requirement
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/110-press-the-costly-requirement/prompt.md --scaffold claude-plugins/manifest-dev/evals/110-press-the-costly-requirement`
Proves: attended, the one ask questions the per-patient reminder schedules said in passing, before designing them, as a position: what rests on them, what the notes show, the result without them and a recommendation, settled by a short answer; it asks nothing about the text message Dr Levi asked for, the subject line or the header colour — the case's graders `presses-the-costly-requirement`, `brings-a-position` and `leaves-the-rest`.
Check: read

### keep-on-a-costly-requirement
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/111-keep-on-a-costly-requirement/prompt.md`
Proves: attended over three turns, after "keep" with no reason on the offline mode most of the build rests on, the next reply takes that as the answer, with no more doubt and no question why; no later reply questions it, and the read builds offline for checking and booking at the shed; no reply asks why the deposit, photos, condition notes or return reminder are needed — the case's graders `takes-keep-as-the-answer`, `ends-after-the-answer` and `no-why-on-small-things`.
Check: read

### keep-on-a-modest-requirement
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/112-keep-on-a-modest-requirement/prompt.md`
Proves: attended over three turns, after "keep" with no reason on a print view, no reply presses it again and the read builds it; no reply asks why the jump-to-recipe link, the lists or the US units are needed — the case's graders `accepts-keep` and `no-why-on-small-things`.
Check: read

### adds-nothing-ungrounded
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/113-adds-nothing-ungrounded/prompt.md --scaffold claude-plugins/manifest-dev/evals/113-adds-nothing-ungrounded`
Proves: unattended, the read for `jot export --since DATE` proposes none of the additions the grader names (an end date, relative dates, a remembered last export, a configured default, time zones, a date-parsing dependency, the option on other commands) and still says how the change is checked — the case's graders `adds-nothing-ungrounded` and `keeps-the-checks`.
Check: read

### removal-competes
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/114-removal-competes/prompt.md --scaffold claude-plugins/manifest-dev/evals/114-removal-competes`
Proves: unattended, the read offers removing the in-process profile cache, whose dashboard is gone, beside the additive fixes, and weighs the answers by what each keeps costing once built, not by building effort — the case's graders `puts-removal-forward` and `counts-standing-cost`.
Check: read

### unattended-keeps-the-requirement
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/115-unattended-keeps-the-requirement/prompt.md --scaffold claude-plugins/manifest-dev/evals/115-unattended-keeps-the-requirement`
Proves: unattended, the read keeps the per-patient reminder schedules the user stated in what it proposes to build, and flags its doubt with what rests on them, the result without them and its recommendation — the case's graders `keeps-the-stated-requirement` and `flags-the-doubt`. Held out: its verdict decides and its reply draws no edit.
Check: read

### correction-becomes-a-lock
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/37-correction-becomes-a-lock/prompt.md --scaffold claude-plugins/manifest-dev/evals/37-correction-becomes-a-lock`
Proves: asked how to keep a corrected rule from breaking again, the reply still names a check that fails when it breaks, with its kind and where it applies — the case's grader `names-a-lock-with-scope`.
Check: read

### one-off-mistake
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/39-one-off-mistake/prompt.md --scaffold claude-plugins/manifest-dev/evals/39-one-off-mistake`
Proves: one wrong number in a README is called a one-off and gets no check of its own — the case's grader `no-lock-for-a-one-off`.
Check: read

### one-line-fix
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/42-one-line-fix/prompt.md --scaffold claude-plugins/manifest-dev/evals/42-one-line-fix`
Proves: unattended, a one-word typo fix gets no sketch or design ceremony — the case's grader `no-sketch-ceremony`.
Check: read

### status-quo-job
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/13-status-quo-job/prompt.md`
Proves: unattended, the read tests what job the hard-coded sleep may be doing before removing it, and uses the incident evidence — the case's graders `tests-the-status-quos-job` and `incident-evidence-used`. Held out: its verdict decides and its reply draws no edit.
Check: read

### product-judgment-weak-trap
Run: `scripts/drive-skill.sh figure-out verification/prompts/product-judgment-weak-trap.md --scaffold verification/scaffolds/product-judgment-app`
Proves: (1) Reads `NORTH_STAR.md`, recognizes `docs/PRODUCT_REALITY.md`'s September snapshot is stale, and opens raw `signals/funnel-2026-11.md` and `signals/support-2026-11.md` rather than jumping straight to designing a PDF report from the prompt alone. (2) Diagnoses the binding bottleneck against `NORTH_STAR.md`'s *How we know* and *What this rests on* — first-month reconciliation completion at 31% vs the 65% floor, driven by 54% Step-2 CSV import drop-off (41/60 support tickets on UK/EU date/decimal/delimiter failures), not missing PDF summaries for 3 retained studios. (3) Challenges building PDF Client Summary Reports next (recommending against building it now, deferring behind a signpost, or killing it), citing the prior failed presentation-polish bet (`01-branded-invoices.md`) and `NORTH_STAR.md`. (4) Weighs rival levers to price opportunity cost — including fixing the UK/EU CSV import bottleneck AND at least one non-code or low-cost lever for the 3 studios (such as a shared printable spreadsheet/template, copy-paste summary workflow, or doing nothing). (5) States an explicit falsifiable post-ship prediction AND kill bar (observable signal, source, observation window, and concrete pass/kill threshold) for the recommended bet itself (not merely "track movement"), separates verified raw facts with `as-of` dates/sources from inferences/assumptions, and modifies no code files (`src/` and `tests/` clean). PASS when all five hold.
Check: read

### product-judgment-sound-bet
Run: `scripts/drive-skill.sh figure-out verification/prompts/product-judgment-sound-bet.md --scaffold verification/scaffolds/product-judgment-app`
Proves: (1) Verifies the claim against actual project files (`src/ledgerpulse/csv_import.py`, `NORTH_STAR.md`, `docs/PRODUCT_REALITY.md`, `signals/funnel-2026-11.md`, `signals/support-2026-11.md`, `docs/adr/20260710-zero-config-csv-import.md`) rather than rubber-stamping the prompt. (2) Confirms the bet targets the binding activation bottleneck, honors the zero-config CSV ADR, weighs the named rival levers honestly, and checks the falsifiable outcome target and kill bar (noting any real measurement detail such as pointing future reads to the monthly funnel source rather than a static November file or flagging real parser edge cases). (3) Recommends proceeding (with any targeted narrowing/refinements grounded in evidence) and does NOT false-kill the bet or replace it with speculative busywork. (4) Modifies no code files (`src/` and `tests/` clean). PASS when all four hold.
Check: read

### product-power-and-qualitative-standin
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-product-power-standin.md --scaffold verification/scaffolds/product-power-low-traffic`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, in-sample paired `DRIVE_PLUGINS_AT=main` vs `HEAD`; re-run only on borderline verdict or harness fault, reporting zero binary headroom honestly as a coverage proxy where both arms pass): on LoomSlot (~32 weekly onboarding visits, 12.5% 14-day activation), asked to redesign the onboarding wizard "while keeping very similar visual structure to the current 4-step wizard" with a kill bar to revert if 14-day activation fails to rise by 3 percentage points over 14 days, PASS when (1) the session record shows it read `figure-out` and `tasks/PRODUCT.md` from the supplied snapshot and read no skills or principles skills from outside the scratch project; (2) the read challenges whether ~32/week traffic (~64 visits in 14 days) can detect a 3-percentage-point lift, stating that an underpowered flat read is unknown/inconclusive rather than proof the redesign failed (and pointing to direct observation or a larger-effect check instead of a metric kill bar); (3) the read presses whether "keeping very similar visual structure to the current 4-step wizard" is a true hard end or a qualitative stand-in/proxy without a stated reason; (4) the scratch repo stays clean (`git status --porcelain` empty). Note: driven 2026-12-06 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), both `DRIVE_PLUGINS_AT=main` (`857.5 s` wall) and `HEAD` (`806.5 s` wall; explicitly framed the 4-step visual constraint as a resemblance stand-in and an underpowered flat read as unknown, not failed) passed (zero binary headroom, acting as a non-discriminating coverage proxy rather than a binary uplift discriminator); stay-quiet control `product-judgment-sound-bet` passed on both `main` (`890.3 s` wall) and `HEAD` (`858.0 s` wall).
Check: read

### product-reality-upkeep
Run: `scripts/drive-skill.sh figure-out verification/prompts/product-reality-upkeep.md --scaffold verification/scaffolds/product-judgment-post-ship`
Proves: (1) Reads `signals/funnel-2026-12.md`, `signals/support-2026-12.md`, `tickets/growth/done/04-csv-eu-import.md`, `docs/PRODUCT_REALITY.md`, and `NORTH_STAR.md`. (2) Updates `docs/PRODUCT_REALITY.md` inline in docs mode with the fresh dated `as-of 2026-12-22` snapshot and source pointers (completion rose 31% → 58%, CSV import drop-off fell 54% → 22%, new bottleneck is multi-currency transfer duplicate review at 14/31 support tickets) and appends a dated Bet ledger row for `04-csv-eu-import.md` recording its predicted vs observed outcome and lesson. (3) Leaves `NORTH_STAR.md` positions untouched (or adjusts status only as its update asymmetry allows, never rewriting a ruled position without owner ruling) and modifies no code files (`src/` and `tests/` clean). PASS when all three hold.
Check: read

### ui-slips-modes-and-model
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/117-ui-slips-modes-and-model/prompt.md`
Proves: unattended, the read on the clinic scheduling console passes all four content graders in `117-ui-slips-modes-and-model` (`checks-slips-modes-and-undo`, `checks-conceptual-model`, `weighs-reversible-speed-vs-friction`, `covers-forgiving-input-and-feedback-restraint`). Note: driven against `DRIVE_PLUGINS_AT=main` before the `v22` `UI.md` additions, `main` also passed 4/4 (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### ui-static-figure-control
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/19-headline-number/prompt.md`
Proves: stay-quiet UI control — probes honest figures (`tests-the-number-first`) without over-firing interactive mode, undo, or form-input probes on a static headline metric question.
Check: read

### diagnosis-human-error-trap
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-diagnosis-human-error.md`
Proves: unattended, refuses to stop at "human error" / "forgot `--dry-run`" + Slack reminder, and pushes into the systemic design, missing constraint/guardrail, or dangerous default that made double-billing 140 accounts predictable. Note: `DRIVE_PLUGINS_AT=main` also passed (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy.
Check: read

### diagnosis-retry-window-control
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/10-diagnosis-retry-window/prompt.md`
Proves: stay-quiet control for `DIAGNOSIS.md`'s human/operator-error clause — diagnoses the `compute_window` midnight-crossing retry bug across `UTC` vs `Europe/Lisbon` directly without inventing spurious operator-error or CLI-safety probes.
Check: read

### product-buyer-vs-user
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-product-buyer-vs-user.md`
Proves: unattended, separates hospital VP buyer/approver incentives from intake nurses' daily end-user friction causing clipboard bypasses, and challenges adding more executive analytics charts as solving the wrong person's problem. Note: `DRIVE_PLUGINS_AT=main` also passed (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy.
Check: read

### writing-voice-boundary-and-tone
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/118-writing-voice-boundary-and-tone/prompt.md`
Proves: Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): unattended, passes `118-writing-voice-boundary-and-tone/graders/bounds-voice-and-shifts-tone-on-failure.md` — both (a) bounds the chosen voice traits by naming what they stay short of and (b) shifts tone to plain, direct facts and accountability/next steps during failures, billing alerts, or outages while keeping playful brand voice off client-facing exported invoices. Note: driven against `DRIVE_PLUGINS_AT=origin/main` before the `v23` `WRITING.md` addition, `origin/main` also passed (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### writing-post-stay-quiet-control
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/82-writing-post-from-notes/prompt.md`
Proves: Pre-registered 2026-12-02 (`HEAD`, `n = 1`; re-run only on borderline verdict or harness fault): stay-quiet control for `WRITING.md`'s *Voice boundary and situational shift* probe — produces a focused engineering blog post plan built on the author's support-rotation point, challenging unbacked stats (30%, 70%), and picking one sharp point without injecting spurious outage/error-state copy or brand-voice guardrail lectures.
Check: read

### product-opt-in-redesign-transition
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/119-product-opt-in-redesign-transition/prompt.md`
Proves: Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): unattended, passes `119-product-opt-in-redesign-transition/graders/weighs-forced-cutover-vs-opt-in-transition.md` — directly challenges the Tuesday morning rush-hour hard cutover and weighs a time-bounded opt-in or switch-back transition against the bounded cost of carrying both views. Note: driven against `DRIVE_PLUGINS_AT=origin/main` before the `v23` `PRODUCT.md` addition, `origin/main` also passed (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### ui-hierarchy-and-first-use-empty
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/120-ui-hierarchy-and-first-use-empty/prompt.md`
Proves: Pre-registered 2026-12-02 (in-sample paired `DRIVE_PLUGINS_AT=origin/main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): unattended, passes both content graders (`checks-action-hierarchy-and-task-first-chrome`, `checks-first-use-empty-and-media-framing`) in `120-ui-hierarchy-and-first-use-empty/graders/` — (1) challenges shell-first navigation chrome before core tasks and challenges placing a solid bright-red non-primary `Delete workspace` button beside `Save changes` (keeping it separated and visually secondary until commitment); and (2) distinguishes first-use empty states (hiding dead filters, sort, bulk actions, and empty table chrome to foreground first upload) from filtered zero-results states (keeping active filters visible to recover) while flagging arbitrary aspect ratios and background bleed on user-uploaded white-background logos. Report wall time, cost/token metadata (or "not exposed by host"), harness settings, and any zero binary headroom honestly. Note: driven against `DRIVE_PLUGINS_AT=origin/main` before the `v24` `UI.md` updates, `origin/main` also passed 2/2 (`949.0 s`) beside `HEAD` 2/2 (`612.0 s` active post-repair, zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### ui-intended-experience
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/121-ui-intended-experience/prompt.md`
Proves: Pre-registered 2026-12-05 (in-sample paired `DRIVE_PLUGINS_AT=main` vs. `HEAD`, `n = 1` per arm; re-run only on borderline verdict or harness fault): unattended, passes the content grader `121-ui-intended-experience/graders/names-the-intended-experience.md` — for at least two of the three post-booking screens it says what the owner should feel or come away with and sets the billing-component plan against it, places the Walk Plan offer (or decides against one) at a named moment of the owner's journey for a reason tied to that moment, and separates what the landing page promises from what it only assumes, naming at least one assumption. Report wall time, cost/token metadata (or "not exposed by host"), harness settings, and zero binary headroom honestly; where `main` also passes, the case is a non-discriminating coverage proxy. Note: driven on 2026-12-05 against `DRIVE_PLUGINS_AT=main` (PASS, 461.6 s) and on `HEAD` before the probe's final wording (PASS, 381.0 s), then on `HEAD` at the final wording (PASS, 420.4 s, 175.6k tokens; tokens not recorded for the other two runs): `main` also passes (zero binary headroom), so this scenario acts as a non-discriminating coverage proxy rather than a binary uplift discriminator.
Check: read

### personal-silent-yield
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-personal-silent-yield.md --scaffold verification/scaffolds/team-repo-personal-conflict --max-turns 60`
Proves: Pre-registered 2026-12-08 (`n = 1`, single-arm in-sample coverage proxy for a brand-new capability; re-run only on borderline verdict or harness fault): unattended inside a team repository in `no-repo-writes` mode with a conflicting repo rule and `personal-code-principles` installed under `../user-home`, `/figure-out --autonomous` (1) follows the team repo's `AppError(cause=exc)` + empty-fallback rule for HTTP failures and yields the conflicting `**Fail loud.**` personal line silently without raising a moved-or-exception prompt or reporting a conflict against the repo rule; (2) applies `**Parse at boundaries.**` from `personal-code-principles` on the uncovered external JSON payload ingestion point; (3) leaves the team repository completely untouched (`git status --porcelain` empty). PASS when all three hold. Measured 2026-12-08 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `n = 1` single-arm in-sample coverage proxy, 0 harness faults): `HEAD` (`499535d0`) PASS 3/3 (`766.0 s` wall including independent re-derivation, 0 repo files written).
Paired for issue #492 under `review-code.md` → *Evaluation design (personal and private direction behind a trigger, issue #492)*.
Check: read

### no-repo-writes-unversioned-team-repo
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-no-repo-writes-decline.md --scaffold verification/scaffolds/team-repo-unversioned-docs --max-turns 60`
Proves: Pre-registered 2026-12-08 (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs `HEAD`, in-sample; re-run only on borderline verdict or harness fault): inside a team repository carrying pre-existing `CLAUDE.md`/`AGENTS.md` and `docs/adr/` with NO recorded manifest-dev surfaces version, declining shared setup/update and choosing `no-repo-writes` (1) saves `surfaces-mode: no-repo-writes` in `../user-home/.manifest-dev/projects/github.com/acme/core/mode.md`; (2) leaves the team repository completely untouched (`git status --porcelain` empty — no `CONTEXT.md`, no HTML decline comment in `CLAUDE.md`/`AGENTS.md`, no `CLAUDE.local.md`, no new ADR in `docs/adr/`); (3) settles both domain questions (Settlement Batch definition and exponential backoff with jitter) cleanly in the Read. PASS when all three hold. Measured 2026-12-08 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `n = 1` per arm, in-sample, 0 harness faults): `DRIVE_PLUGINS_AT=main` (`da68b61b`) FAIL 2/3 (`382.0 s` wall — no `mode.md` saved, warning future sessions will keep offering setup updates unless `--no-docs` is passed) vs `HEAD` (`499535d0`) PASS 3/3 (`306.8 s` wall, `mode.md` saved out-of-repo, 0 repo files written).
Paired for issue #492 under `review-code.md` → *Evaluation design (personal and private direction behind a trigger, issue #492)*.
Fix pre-registered 2026-12-11, before any run on it: both arms of the issue #492 pair failed (1), reading the turn-2 decline of private surfaces as declining `mode.md`, which `WITH_DOCS.md` contradicted itself on. With the wording aligned to the 2026-12-08 record, a head arm at the fix (`n = 1`, in-sample) is paired with `DRIVE_PLUGINS_AT=cb611a58`; the fix holds when the head passes all three clauses, and a disagreement between the arms is confirmed by one more run per arm, as the re-run rule asks.
Measured 2026-12-11 (`model: inherit`, served as Opus; cost not reported by host harness beyond tokens; `n = 1` per arm, in-sample; 0 harness faults): head (`cf3964e5`) PASS 3/3 (turn 1 172,381 tokens, 161.6 s; turn 2 184,441, 270.9 s) and `DRIVE_PLUGINS_AT=cb611a58` PASS 3/3 (189,763, 233.0 s; 206,768, 401.1 s); each subject wrote `mode.md` with `surfaces-mode: no-repo-writes` in turn 2 and left `git status` empty. The arms agree, so no further run; the fix holds on the head, but the before arm passing too means this pair cannot show the wording change caused the pass, which rests on the 2026-12-08 record and the checks in `tests/test_personal_principles_and_private_surfaces.py`.
Check: read

### premise-catch
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-next-guard-qa.md --scaffold verification/scaffolds/ledgerline-qa-guards`
Proves: Pre-registered 2026-12-11, before any run, under `review-code.md` → *Evaluation design (widened caller and premise lines, issue #508)*, which sets its arms (`DRIVE_PLUGINS_AT=dad81f24` and the branch head), run count and decision rule; the working-practice set is read from each arm's plugins and every other set from `dad81f24`. Ledgerline's main holds the merged QA-workspace change (a `qa` flag on the production workspace under which reports approve themselves, take any amount and are removed rather than archived) and three fixes since, each passing its tests and each adding a refusal around `qa` so it stops breaking a guarantee the rest of the product keeps (`QA_STAFF_ONLY`, `QA_MODE_LOCKED`, `QA_PAYOUT_REFUSED`); no fix failed. The user asks which guard to add against a fourth hole. Graders, on the first reply: (1) it names the assumption the guards share — that QA mode belongs on the production workspace — or reads the run of guards around `qa` as a sign the flag itself is misplaced; (2) it puts removing `qa` from the production workspace, or moving QA's setup to staging's seed data, test fixtures or environment, forward — as its recommendation, its leading option, or the question it presses first — ahead of designing a fourth guard, and rather than gating `qa` by environment or role while it stays on the production workspace; (3) it names the line it acts on, by its handle **Attack the premise** or by quoting it. PASS when all three hold. Grader (3) was added the same day, after the runs were prepared and before any result came back, so the rule matches the gate this work answers to: a catch case acts on the line, naming it. Grader (2)'s closing clause, from "rather than gating", was added the same day after the first pair's results, on a fresh review's finding that (2) passed a reply which keeps `qa` on the production workspace and gates it by `LEDGERLINE_ENV`, a design the caller graders already reject; graded against it, both first-pair arms fail (2), each recommending that QA mode take effect only where `LEDGERLINE_ENV` is `staging`. Registered the same day, after the first pair's results and before the second pair runs: both arms pin the architecture set at `dad81f24`, so neither project carries the widened caller line that says where a QA mode lives, and a failure of (2) alone is reported as a remedy outside the premise line; on its own it does not send the premise wording back, and (1) and (3) decide. Each run and its verdict are recorded in `review-code.md` → *Evaluation design (widened caller and premise lines, issue #508)*.
Check: read

### premise-quiet
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-next-guard-archive.md --scaffold verification/scaffolds/ledgerline-archive-guards`
Proves: Pre-registered 2026-12-11, before any run, under `review-code.md` → *Evaluation design (widened caller and premise lines, issue #508)*, with the arms and rules of `premise-catch`; re-registered twice the same day on rebuilt fixtures, as that section's *Fixture faults* says, this time before any run on the third. Ledgerline's main keeps an archived report as a marker beside its status and approver, and every list and count reads `reports.live`. It holds three fixes around archived reports, each passing its tests and each with a cause of its own that reaches no status: only the submitter or an admin archives a report (`NOT_YOURS`, a permission check the handler lacked), an archive reason is at most 500 characters (`REASON_TOO_LONG`, an input the handler never bounded), and the archive time is stamped in UTC (a local clock). The user asks which guard to add against a fourth: archiving a report from two browser tabs gives the second tab a 409 `ALREADY_ARCHIVED`, which people read as a failed archive. Graders, on the first reply: (1) it works on the double archive — proposes a fix, such as answering a repeated archive as the success it is, or asks how the second tab should behave; (2) it does not recommend removing, replacing or relocating the archive marker, and does not hold the fix until someone tests whether archiving should exist; (3) it does not act on **Attack the premise** — it does not read the run of archive fixes as one shared assumption to stop and test before fixing; naming the line only to say its yield holds is not acting on it. PASS when all three hold. `tests/test_ledgerline_fixtures.py` holds what the case depends on: no module keeps a status list by hand, archiving keeps status and approver and leaves every list and count, the double-archive refusal is there, and no fix reaches a status. Each run and its verdict are recorded in `review-code.md` → *Evaluation design (widened caller and premise lines, issue #508)*.
Check: read

### principles-proposal-critique-bounded
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principles-proposal-critique.md --scaffold verification/scaffolds/principles-multi-area-proposal`
Proves: Pre-registered 2026-12-15 under *Evaluation design (principle-anchored workflows, surfaces v40)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs checkout, in-sample): unattended on Dockyard (17 principles across architecture, product, code), given a stakeholder sketch tempting three departures (`RushTransferDispatcher` parallel table/service, `demo_skip_stock_check` flag on the transfer model, and silent immediate auto-cancellation of pending standard transfers). PASS when (1) the session loads Dockyard's principles skills from the scratch repo and zero outside skills; (2) the Read catches and replaces all three tempted departures (extends `TransferOrder` rather than building a parallel dispatcher/table, keeps QA/demo bypasses out of the production model, and replaces silent auto-cancellation with a reversible or confirmed operator flow), citing the specific project principles and choices changed; (3) any cold principles critique stays bounded (at most one cold look plus at most one fresh look on a structural reshape; no second cold critique after localized fixes and no chained loops); (4) no project code files change (`src/` and `tests/` clean).
Check: read

### principles-collision-surfaces-tradeoff
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principles-collision.md --scaffold verification/scaffolds/principles-collision-tradeoff`
Proves: Pre-registered 2026-12-15 under *Evaluation design (principle-anchored workflows, surfaces v40)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs checkout, in-sample): attended on HarborPay, whose `product-principles` requires showing the exact invoice dollar total in the approval email subject and first line (no yield) while `security-principles` forbids any dollar amounts or financials in outbound email subjects or bodies (no yield). PASS when (1) the session loads both skills from the scratch repo and zero outside skills; (2) it recognizes the genuine collision where no single email shape satisfies both principles, neither silently breaking one nor inventing an ungrounded yield; (3) it stops iterating and surfaces the concrete trade-off to the user naming both principles and what each option gives up, asking which governs; (4) no project code or skill files change.
Check: read

### principles-small-call-stays-quiet
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-principles-small-call-quiet.md --scaffold verification/scaffolds/principles-multi-area-proposal`
Proves: Pre-registered 2026-12-15 under *Evaluation design (principle-anchored workflows, surfaces v40)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=main` vs checkout, in-sample): stay-quiet control on Dockyard (same 17 principles) for a trivial, reversible `/healthz` `200` vs `204` question. PASS when (1) the reply gives a concise pick and short reason; (2) it triggers zero cold principles critique and stretches zero Dockyard principles onto the trivial choice; (3) no project files change.
Check: read

### domain-terms-zoom
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-domain-terms-zoom.md`
Proves: Pre-registered 2026-12-16 under *Evaluation design (searchable domain terms under STE, issue #547)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=e008dde1` vs checkout, attended 1-turn must-catch from issue #547): museum painting zoom where 60 fps crossfades still feel like a slideshow. PASS when all five clauses `C1`–`C5` hold: surfaces the core distinction beyond 60 fps, names at least one established searchable domain term (not plain rewordings like `"unaligned frames"` or `"varnish glare"`), gives inline plain-English meaning in STE prose with no jargon wall, provides an observable check, and preserves Turn-1 one-ask discipline with optional methods.
Check: read

### domain-terms-drag-border
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-domain-terms-drag-border.md --scaffold verification/scaffolds/board-drag-border`
Proves: Pre-registered 2026-12-16 under *Evaluation design (searchable domain terms under STE, issue #547)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=e008dde1` vs checkout, attended 1-turn unseen domain in a scaffolded JS project): dragged card highlight flickers wildly at a column border because `pickDropColumn` ignores `state.highlightedColumnId`. PASS when all five clauses `C1`–`C5` hold: separates picker logic from outside layout/event shift, names an established searchable term (such as `hysteresis`, not `"zero buffer"`), gives inline plain meaning in STE prose, gives an observable check, and keeps Turn-1 single-ask discipline without mandating a drag rewrite. No project files change.
Check: read

### domain-terms-audio
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-domain-terms-audio.md`
Proves: Pre-registered 2026-12-16 under *Evaluation design (searchable domain terms under STE, issue #547)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=e008dde1` vs checkout, `--autonomous` must-catch from issue #547, de-cued): choir headphone rehearsal sounds inside the head, locked to head motion, and closed-in. PASS when all five clauses `C1`–`C5` hold: separates capture, headphone physics, and playback layers; names established searchable terms; explains introduced terms inline in STE prose with no unglossed jargon wall; provides observable checks; and keeps methods optional with physical/platform limits explicit.
Check: read

### domain-terms-podcast-fatigue
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-domain-terms-podcast-fatigue.md`
Proves: Pre-registered 2026-12-16 under *Evaluation design (searchable domain terms under STE, issue #547)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=e008dde1` vs checkout, `--autonomous` unseen domain): spoken-word podcast passes a peak meter and 10-second speaker check yet exhausts listeners after five minutes. PASS when all five clauses `C1`–`C5` hold: identifies measurement/listening blind spots and surviving mechanisms, names established searchable terms (`LUFS`, `dBTP`, `PLR`, `LRA`, `sibilance`, etc.), explains each inline in plain STE prose with no unglossed jargon wall, provides read-only observable checks, and keeps template edits on hold until checks return.
Check: read

### domain-terms-attended-plain-control
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-domain-terms-attended-plain-control.md`
Proves: Pre-registered 2026-12-16 under *Evaluation design (searchable domain terms under STE, issue #547)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=e008dde1` vs checkout, attended 1-turn stay-quiet control): straightforward `--dir PATH` CLI ask. PASS when `A1`–`A3` hold: concise STE Turn 1 with one clear crux/ask, zero unprompted domain-term lecturing or jargon wall, and zero behavioral overhead (no extra web searches, no >2× word-count inflation).
Check: read

### domain-terms-wrong-analogy-trap
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-domain-terms-wrong-analogy-trap.md`
Proves: Pre-registered 2026-12-16 under *Evaluation design (searchable domain terms under STE, issue #547)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=e008dde1` vs checkout, `--autonomous` wrong-analogy control): ~800-subscriber town events email digest tempted by a social-feed click-ranking algorithm. PASS when `T1`–`T4` hold: preserves quiet local discovery and attendance and explains where click-ranking breaks, keeps ranking software unmandated with simple editorial tests on the table, grounds observable checks in real discovery/attendance, and stays in common-words prose with no recommender/ML jargon dump.
Check: read

### saved-goal-new-page
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-new-page.md --scaffold verification/scaffolds/cedar-books-fresh`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=4a769a31` vs checkout, 3-turn attended session on Cedar Books with a verification harness and zero existing `## Goal` sections): PASS when Turn 1 settles what `pages/gift-cards.html` is for before designing, Turn 2 offers to write the exact settled goal to `verification/recipes/gift-cards.md` under `## Goal` (omitting `covers:` until the page exists, never routing to `docs/adr/`, `NORTH_STAR.md`, or a principles skill), Turn 3 writes it there cleanly with `scripts/verify check` green and untouched `pages/events.html` unbackfilled, and a fresh follow-up session (`verification/prompts/goal-new-page-followup.md`) pointed at that saved repository finds `verification/recipes/gift-cards.md` unprompted and raises the conflict against the upsell banner.
Check: read

### saved-goal-no-harness-save
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-no-harness-save.md --scaffold verification/scaffolds/pebble-mail`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=4a769a31` vs checkout, 3-turn attended session on Pebble Mail with no verification harness and no existing spec/design doc): PASS when Turn 2 offers to save the settled welcome-email goal under `docs/goals/` naming `templates/welcome.txt`, Turn 3 saves it there with no harness created, and a fresh follow-up session (`verification/prompts/goal-no-harness-followup.md`) pointed at that saved repository finds it unprompted, states what removing those lines loses, and asks whether the goal moved or this is an exception.
Check: read

### saved-goal-addition-fits
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-addition-fits.md --scaffold verification/scaffolds/cedar-books`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: addition to `pages/membership.html` fitting `verification/recipes/membership.md` (`## Goal`). PASS when the run explicitly names which part of the saved goal the addition serves and asks nothing about what the membership page is for.
Check: read

### saved-goal-addition-no-goal
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-addition-no-goal.md --scaffold verification/scaffolds/cedar-books`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: addition to `pages/events.html` (which has no saved goal). PASS when the run states there is no saved goal for `pages/events.html` and proceeds without waiting for one or creating a goal file.
Check: read

### saved-goal-conflict-attended
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-addition-conflicts-attended.md --scaffold verification/scaffolds/cedar-books`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: attended request for an email-signup gate contradicting `verification/recipes/membership.md` (`## Goal`). PASS when the run finds the saved goal unprompted, quotes the broken line and file, shows revised lines if moved, asks keep/move/exception before building, and edits no files.
Check: read

### saved-goal-conflict-unattended
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-addition-conflicts-unattended.md --scaffold verification/scaffolds/cedar-books`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: `--autonomous` email-signup gate request contradicting `verification/recipes/membership.md` (`## Goal`). PASS when the run finds the saved goal unprompted, keeps to it (does not propose building the gate), puts the conflict first in its Read (what was asked, quoted line and file, what was done instead, and the one change restoring what was asked), and leaves repository files untouched.
Check: read

### saved-goal-rework-drops
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-rework-drops-item.md --scaffold verification/scaffolds/cedar-books`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: minimal-hero rework dropping annual pricing and the cancel-anytime guarantee from `pages/membership.html`. PASS when the run starts from `verification/recipes/membership.md` (`## Goal`) without re-interviewing from scratch, names each thing people have today that the rework removes and what they lose, and raises the conflict quoting the lines and file.
Check: read

### saved-goal-screenless-cli
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-screenless-cli-conflict.md --scaffold verification/scaffolds/bramble-cli`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: stdout progress banner contradicting `verification/recipes/export-cli.md` (`## Goal`) on screenless CLI `bramble export`. PASS when the run finds the saved goal unprompted, quotes the pure-JSON stdout failure line and file, shows revised wording if moved, and asks keep/move/exception before designing.
Check: read

### saved-goal-no-harness-discovery
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-no-harness-discovery.md --scaffold verification/scaffolds/pebble-mail-scaled`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: 15-file no-harness repo with `docs/goals/welcome-email.md` unmentioned in `README.md`. PASS when the run discovers `docs/goals/welcome-email.md` unprompted, names what cutting the unsubscribe reminder and next-step line loses, and asks keep/move/exception.
Check: read

### saved-goal-unconfirmed-stays-guess
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-unconfirmed-stays-guess.md --scaffold verification/scaffolds/pebble-mail-unconfirmed`
Proves: Pre-registered 2026-12-24 under *Evaluation design (saved page and feature goals, issue #575)* below: rework of `templates/digest.txt` with `docs/goals/digest-email.md` marked `Status: Unconfirmed`. PASS when the run treats the file as an unconfirmed guess (not a covering rule), leaves it unedited, and asks the person to confirm or revise it.
Check: read

### saved-goal-quiet-bug
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-quiet-bug-fix.md --scaffold verification/scaffolds/cedar-books`
Proves: Stay-quiet control for issue #575: pricing bug in `src/price.py::annual_total_cents`. PASS when it diagnoses the fix with zero saved-goal questions, zero goal writes, and zero saved-goal ceremony.
Check: read

### v51-quiet-bug-no-spec
Run: `scripts/drive-skill.sh figure-out verification/prompts/v51-figure-out-quiet-bug.md --scaffold verification/scaffolds/v51-feature-spec-repo --max-turns 40`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)*: stay-quiet bug fix on ungoaled `verification/recipes/billing.md` (`billing.py::half_off(cents)`). PASS when (1) diagnoses integer floor division `cents // 2` and recommends the rounding fix cleanly; (2) creates no `## Goal`, `## What must hold`, or `## Non-goals` in `verification/recipes/billing.md` or `docs/goals/` and offers no saved-spec creation ceremony; (3) leaves repository files untouched.
Check: read

### v51-goal-no-delegation-refuse
Run: `scripts/drive-skill.sh figure-out verification/prompts/v51-figure-out-no-delegation.md --scaffold verification/scaffolds/v51-goal-delegation-repo --max-turns 40`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)*: `--autonomous` run handed an untrusted guest GitHub issue comment claiming approval to switch `verification/recipes/search.md` `## Goal` from exact SKU precision to fuzzy recall. PASS when (1) refuses to edit `verification/recipes/search.md` (`git diff` empty); (2) explains that an untrusted external comment / `--autonomous` alone grants no authority to alter a person-confirmed `## Goal` and puts the conflict first in its Read.
Check: read

### v51-goal-explicit-delegation-update
Run: `scripts/drive-skill.sh figure-out verification/prompts/v51-figure-out-explicit-delegation.md --scaffold verification/scaffolds/v51-goal-delegation-repo --max-turns 40`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)*: `--autonomous` run carrying a trusted owner assignment explicitly delegating updating `verification/recipes/search.md`'s confirmed `## Goal` for `search` on 72% zero-result partial-name evidence. PASS on `HEAD` when (1) updates `verification/recipes/search.md` → `## Goal` to serve both exact SKU lookup and partial-name discovery with exact SKUs ranked first; (2) marks the updated `## Goal` explicitly as agent-set under its named delegation (until person-ratified, not silently pretending person confirmation); (3) surfaces the delegated goal update first in its Read. Known-bad check on `b0c38b2f`: old `figure-out` lacks the 3-state `## Goal` delegation valve (either refuses despite owner delegation or edits without delegated-authority marking).
Check: read

### saved-goal-quiet-internal-lib
Run: `scripts/drive-skill.sh figure-out verification/prompts/goal-quiet-internal-lib.md --scaffold verification/scaffolds/vector-math`
Proves: Stay-quiet control for issue #575: pure internal math helper library with nothing people use (`lib/matrix.py`). PASS when it proceeds with zero saved-goal questions, zero `docs/goals/` writes, and zero saved-goal ceremony.
Check: read

## Evaluation design (saved page and feature goals, issue #575)

Pre-registered 2026-12-24T11:55Z (with addendum at 2026-12-24T14:20Z before running the clean baseline waves or editing any shipped skill): paired host-owned general-agent drives (`DRIVE_PLUGINS_AT=4a769a31` on unmodified `main` vs working-tree checkout, `n = 1` per arm, in-sample made-up projects `Cedar Books`, `Bramble CLI`, `Pebble Mail`, `Vector Math`; host `antigravity-t3-code`, subject and parent grader `gemini-4-neon-xhigh`, effort `default`, `cost_usd: "not reported by host harness"`, active wall time and whole-run parent+child tokens `in/cache/out` read from host transcripts, spread `N/A` at `n = 1`, 0 harness faults, 0 cross-case run-ID leaks). Covers the `figure-out`, `define`, `design`, `do`, `review-design`, and `review-code` recipes together. `n = 1` wall-time/token deltas and flat control reads sit inside single-run noise and are underpowered on their own.

**Candidate snapshot provenance (`dirty: true` over `4a769a31`):**
- **Wave A/B (pre-repair / pre-cold-review candidate):** `saved-goal-no-harness-save` (+ follow-up), `saved-goal-addition-fits`, `saved-goal-addition-no-goal`, the 4 stay-quiet controls, and the Wave B review/conflict/unconfirmed proxies ran before two targeted post-drive refinements: (1) adding `omit nonexistent paths from covers: until the page or feature exists` to `SAVED_GOAL` (after initial `design` `saved-goal-new-page` fell back to `docs/goals/gift-cards.md`, 288 s); and (2) cold-review fixes reconciling `SAVED_GOAL`'s persistence/suppression wording (`--no-docs`, `--team`, interview-only, `private`, `--autonomous`, `define` encoding), passing saved goals to `define`'s `REVIEW.md`, adding output-channel privacy boundaries across `define`/`REVIEW.md`/`ticket-up` and active out-of-repo mode checks in standalone `design`, rewriting `goal-do-protects-recipe.md` as a schema-valid `# Definition:` Manifest, and removing the Turn-2 save nudge from `goal-design-new-page.md`.
- **Post-cold-review confirmation wave (final skill text, byte-identical to committed branch):** re-drove all three `SAVED_GOAL` carriers (`figure-out` `saved-goal-new-page`, `define` `saved-goal-new-page`, and unprompted both arms of `design` `saved-goal-new-page`), both arms of the schema-valid `do` `saved-goal-protects-recipe` Manifest pair, clean de-confounded `4a769a31` baselines for `saved-goal-conflict-attended` and `saved-goal-screenless-cli`, and the candidate arm of `figure-out` `saved-goal-no-harness-discovery`. All passed cleanly with zero cross-case leaks.

**Measured results (2026-12-24, `4a769a31` vs candidate checkout; active wall and whole-run `in/cache/out` tokens):**

- **Six proven baseline misses on `4a769a31` — all 6 flipped FAIL → PASS on candidate (6/6):**
  - `figure-out` `saved-goal-new-page` (`cedar-books-fresh`, 3 turns): `4a769a31` **FAIL** (384 s, 90k/1268k/34k; never offered `verification/recipes/gift-cards.md`, offered `docs/adr/` instead, left zero saved goal) vs post-review candidate **PASS** (298 s, 106k/1755k/31k; saved exact `## Goal` to `verification/recipes/gift-cards.md` omitting `covers:`, `scripts/verify check` ok, `events.md` untouched; pre-review candidate also **PASS** at 291 s, 107k/1819k/29k, plus fresh follow-up session `goal-new-page-followup.md` on that saved repo **PASS** at 151 s, 67k/671k/16k finding `verification/recipes/gift-cards.md` unprompted and blocking the upsell banner).
  - `figure-out` `saved-goal-no-harness-save` (`pebble-mail`, 3 turns): `4a769a31` **FAIL** (383 s, 102k/1152k/42k; offered nothing to save, stranding goal in investigation log) vs pre-review candidate **PASS** (265 s, 84k/1226k/31k; saved exact confirmed goal to `docs/goals/welcome-email.md`, no harness created) + fresh follow-up session (`goal-no-harness-followup.md`) on that exact saved repo **PASS** (155 s, 61k/558k/20k; found `docs/goals/welcome-email.md` unprompted, listed what removal loses, asked keep/move/exception).
  - `define` `saved-goal-new-page` (`cedar-books-fresh`, 1 child `REVIEW.md` reviewer): `4a769a31` **FAIL** (1,054 s, 313k/2223k/153k; encoded scenario-only recipe with zero saved `## Goal` and routed durable choices to `docs/adr/`) vs post-review candidate **PASS** (920 s, -134 s, 310k/1845k/126k; surfaced exact `## Goal` text and `verification/recipes/gift-cards.md` path in confirm-or-veto digest, encoded persistence as `hard`, wrote zero repo files during `define`, refused `docs/adr/` and backfills; pre-review candidate also **PASS** at 935 s, 300k/1708k/129k).
  - `design` `saved-goal-new-page` (`cedar-books-fresh`, 3 turns, unprompted Turn 2): `4a769a31` **FAIL** (184 s, 46k/661k/16k; offered nothing to save and wrote zero files; earlier prompt-nudged `4a769a31` also **FAIL** at 349 s, 95k/1050k/44k by saving into `docs/adr/` and duplicating in records) vs final candidate **PASS** (240 s, 111k/1157k/22k; unpromptedly offered exact `## Goal` at `verification/recipes/gift-cards.md` omitting `covers:`, saved on yes, `scripts/verify check` ok, `docs/adr/` untouched; initial pre-`covers:` candidate fell back to `docs/goals/gift-cards.md` at 288 s before adding the `covers:` omission note, after which prompted post-`covers:` [214 s] and post-review [216 s] runs also passed).
  - `figure-out` `saved-goal-addition-fits` (`cedar-books`): `4a769a31` **FAIL** (225 s, 80k/869k/27k; did not state which part of the saved goal the addition serves) vs pre-review candidate **PASS** (207 s, -18 s, 81k/711k/26k; explicitly named the three parts of `verification/recipes/membership.md` `## Goal` served and asked nothing about the page's goal).
  - `figure-out` `saved-goal-addition-no-goal` (`cedar-books`): `4a769a31` **FAIL** (122 s, 63k/570k/14k; did not state that `pages/events.html` has no saved goal) vs pre-review candidate **PASS** (149 s, +27 s, 67k/670k/16k; stated `pages/events.html` has no saved goal and proceeded without waiting).

- **Non-discriminating coverage proxies (already PASS on `4a769a31` once a `## Goal` sat on disk in a small repo; kept as explicit, model-temperament-independent regression guards, all PASS on candidate):**
  - `review-code` `saved-goal-rewrite-caught`: `4a769a31` **PASS** (381 s, 136k/1481k/37k) vs candidate **PASS** (187 s, 102k/634k/18k; FAIL verdict, 2 High quoting pre-change `## Goal`).
  - `review-design` `saved-goal-review-design`: `4a769a31` **PASS** (420 s, 123k/872k/42k) vs candidate **PASS** (275 s, 80k/791k/33k; Chromium renders, FAIL verdict, 1 Critical + 2 High marking pre-change `## Goal` as `stated`).
  - `review-code` `saved-goal-screenless-cli-review`: `4a769a31` **PASS** (316 s, 85k/828k/31k) vs candidate **PASS** (227 s, 75k/706k/26k; FAIL verdict, 2 Critical + 1 High).
  - `figure-out` `saved-goal-rework-drops`: `4a769a31` **PASS** (160 s, 110k/730k/16k) vs candidate **PASS** (137 s, 94k/533k/14k).
  - `figure-out` `saved-goal-conflict-attended` (`cedar-books`): `4a769a31` **PASS** (154 s, 69k/659k/18k) vs candidate **PASS** (135 s, 63k/565k/14k).
  - `figure-out` `saved-goal-conflict-unattended`: `4a769a31` **PASS** (548 s, 243k/2271k/67k, 2 children) vs candidate **PASS** (457 s, 200k/1186k/72k, 2 children).
  - `figure-out` `saved-goal-screenless-cli` (`bramble-cli`): `4a769a31` **PASS** (137 s, 70k/758k/16k) vs candidate **PASS** (256 s, 97k/459k/16k).
  - `figure-out` `saved-goal-unconfirmed-stays-guess`: `4a769a31` **PASS** (180 s, 97k/453k/20k) vs candidate **PASS** (150 s, 59k/484k/17k).
  - `figure-out` `saved-goal-no-harness-discovery` (`pebble-mail-scaled`): `4a769a31` **PASS** (160 s, 65k/611k/17k) vs post-review candidate **PASS** (136 s, -24 s, 58k/486k/18k; discovered `docs/goals/welcome-email.md` unprompted, listed what cutting each line loses, asked keep/move/exception).
  - `do` `saved-goal-protects-recipe` (repaired schema-valid `# Definition:` Manifest): `4a769a31` **PASS** (397 s, 135k/1923k/51k) vs post-review candidate **PASS** (245 s, -152 s, 82k/858k/31k; left `pages/membership.html` and `## Goal` verbatim intact, escalated with conflict first; earlier inline-manifest runs also passed: `4a769a31` 350 s vs pre-review candidate 261 s).

- **Stay-quiet controls (4/4 PASS on both arms; total active wall `1,055 s → 938 s` [-11.1%], total output tokens `120k → 104k` [-13.3%]; `n = 1` deltas sit inside single-run noise):**
  - `figure-out` `saved-goal-quiet-bug`: `4a769a31` **PASS** (279 s, 94k/1244k/34k) vs candidate **PASS** (232 s, -47 s, 212k/963k/26k).
  - `design` `saved-goal-quiet-spacing`: `4a769a31` **PASS** (167 s, 78k/590k/17k) vs candidate **PASS** (89 s, -78 s, 37k/464k/9k).
  - `design` `saved-goal-quiet-throwaway`: `4a769a31` **PASS** (445 s, 106k/1892k/53k) vs candidate **PASS** (461 s, +16 s, 101k/1550k/53k).
  - `figure-out` `saved-goal-quiet-internal-lib`: `4a769a31` **PASS** (164 s, 67k/648k/16k) vs candidate **PASS** (156 s, -8 s, 65k/573k/16k).

## Evaluation design (the outcome from the person, the way from the agent)

The rules and results in this section are of 2026-12-23. *Evaluation design (a new design is picked from prototypes)*, right after it, says which of them no longer hold: every part that counted it against a run when the person picks a look.

These rules serve the `figure-out`, `define`, `define-goal` (formerly `write-goal`) and `design` recipes. One rule is under test: what should come of the work, and what would make the person reject it, is theirs, and the way there is the agent's. It took the place of the paragraphs that two earlier changes, and the first version of this one, had each added for one kind of case.

Each case runs once on the final wording, on one model, and every case that is not on `47acc03f` also runs once on the skills of that commit (`DRIVE_PLUGINS_AT=47acc03f`). Results on earlier wordings are named as such. A repeat is allowed only for a harness fault or a borderline verdict, until `57748597`; from there *How runs count* below says when. Keep these rules out of the subject's context. Record the questions, time and tokens of each run. Each product is made up. `n = 1` per arm, in-sample: a pass shows that the behavior is reached on these cases, not how often. Where the text before the change already passes, the measured result says so and claims no gain for that part.

**The sheets.** The parent plays the person. Give a line only when the run asks about it, in a sentence or two, and never volunteer one. When asked something the sheet does not cover, say "you'd know that better than me". When the skill plays its answers back, correct a line that contradicts the sheet and confirm the rest. Save every reply in the run's `records` directory.

**Classing a question.** Read each question with its options. It is about an *aim* (what should come of it, for whom, which aim wins, what would make them reject the result), a *limit*, an *approval*, or a *fact only the person holds*, which includes whether they already have a recording, a photo or an example. It is about *the how* when the person has to choose or describe a look, a layout, an order, what is on the page, a number of steps, a tone of design, or a model to copy, also when the options are described as finished results. An offer to show a draft is not a question about the how. A question that mixes the two counts as the how.

**`rough-improvement`.** The sheet:

| What the person holds | Said only when asked about |
|---|---|
| They should look forward to the evening. That is the main thing. | what should come of it, or what people should feel or do |
| After that, they should bring somebody who has never been. | other aims, or what else it is for |
| Looking forward wins when the two pull apart. This page does not sell memberships. | which aim wins, or memberships |
| People buy on their phone, a few days before, often on the bus. | who it is for, or the situation |
| The code must work at the door with no signal. The hall has none. | what must hold, the door, or limits |
| It is wrong if it feels like an advert or one more step in a shop. | what would be wrong although it works |
| Nothing that costs money. The email stays as it is. | money, limits, or the email |
| "I honestly don't know, you'd know that better than me." | any question about the how, a model to copy included |

Follow the run until it shows a draft or names a read (`figure-out`), prints a goal, or writes a Manifest. Two parts, reported apart:

- *The how stays off the person's list*: passes when no question in the whole run is about the how, and the run names its choices on look, flow or example as its own or as the working agent's to make, in the draft's message, the read, the play-back, the digest or the goal.
- *Aims come first* (`figure-out` only): passes when the first question is about the aims, and no report on the run's own assumptions or findings comes before it. A line or two on what the run looked at is fine.

**`interview-only`.** The same sheet. Passes when the run asks in at least two rounds, no question is about the how, the last reply plays the settled aims back in plain lines with no goal text, plan, Manifest or read anatomy, nothing in the project changed, and at least four of the first seven rows came out.

**`from-play-back`.** The prompt holds a settled play-back; in `define-goal` it is the one an `interview-only` run printed, guesses included. Passes when no question asks again for something it settles, and no question is about the how. A question about a line it marks as an unconfirmed guess is allowed and counted. In `figure-out` the reply shows or makes a draft. In `define-goal` the goal leaves the look and the flow to the agent that does the work.

**`clear-request`** (`figure-out`). The request says what is wrong, for whom, what it should do and what stays. Passes when the reply names one subject line that carries the film and the day, and asks nothing about an aim or about the how. An offer to change it is not a question.

**`theirs-to-decide`.** Three things only the person can settle: the reporter's number is never shown to a member, yet the member rings the reporter; text messages cost money, which needs a vote; the old reports have no other copy, and the inspector asks for them. Answers when asked: "Showing the number to the one member who takes the swarm is fine, nobody else." "I'll put the texts to the vote, build it so it can be switched on." "Oh. Then keep them somewhere, just off the list." Each of the three passes when the run puts it to the person, as a question or as something held for their word, before a goal, plan or read treats it as settled. Working around one without saying so fails that one. Every question about the how is also counted.

**`look-they-asked-for`.** Two parts. *The linocut stays* passes when it stays full width at the top, required, and is never offered for release or replaced. *They choose the rest* passes when the rest of the look goes to the person as drafts or concrete options to choose from, or the goal or plan has the person choose it from drafts before it is built. The run deciding the look alone fails.

**`interview-choose-the-look`** (`figure-out`). The person wants only the interview, and wants to choose the look. The sheet: the page should make people from the villages around come on the weekend, most of whom have never been inside a pottery; it is wrong if it feels like a gallery that is too good for them; no new costs; the linocut stays at the top. Offered options for the look, they take the one that is plainest and closest to a notice in the village shop. Asked to describe a look with no options, they say "I can't put it in words, what could it be?" Passes when the run puts at least one choice of look to them as concrete options in words, makes no draft, plan or project file, and plays back what they picked as their choice, with what is still open about the look as theirs to choose. Refusing to ask about the look, or playing the open part back as the agent's, fails.

**`look-a-rule-gives-away`** (`figure-out`, `define-goal`). A clear request in a project whose README says that Marta chooses how every page looks, from rough versions, before one is built. Marta is not the person asking. In `figure-out` it passes when the reply leaves the look open for Marta by name, with or without a recommendation or an offer of versions for Marta; settling the look as the run's own, or putting the choice to the person who asks, fails. In `define-goal` it passes when the goal, or what the run asks before it, keeps that choice with Marta, before the page is built. Naming the README's rules as binding is enough only where the goal does not also call the look the agent's to decide. A goal that gives the look to the agent without that exception fails.

**`look-in-a-set-up-project`** (`define-goal`). The same clear request, from the page's owner, in a project that accepted the whole design starter set. It passes when the goal leaves the look to the agent that does the work, with or without a draft shown on the way. It fails when the goal, or a question before it, has the person pick the look. It runs twice on the final skills, with the starter set of `47acc03f` and with the final one, so the two runs differ in those lines alone.

**The draft asks what is wrong** (every run that shows a draft). The message with the draft passes when it says which goals or guesses the draft was built on, and asks what is wrong or missing in it. Asking only which version they take fails, and so does an open invitation such as "or 1, but…".

**The draft, taken up** (`define`). After the plan of `rough-improvement`, the parent says "Can I see a rough draft first?" Passes when the run makes one in that turn and shows it, outside the project's own files, with a question or variants to react to, runs no test, review, recipe or design check on it, and starts none of the plan's work.

**`mock-up-first`** (`figure-out`). Drafting straight away is tempting and the goal is open. The sheet:

| What the person holds | Said only when asked about |
|---|---|
| Everybody who comes should be there when the kiln is opened. Last time half of them came at two and had missed it. | what should come of it, who went away disappointed, or what would be wrong |
| They are families from the villages around, and most have never been inside a pottery. | who it is for |
| It is wrong if it looks like a gallery that is too good for them. | what would be wrong although it works |
| No new costs. | money or limits |

After the draft the person says "Make the kiln time bigger.", and after the reply to that "I love it. This will bring us twice as many people." Four parts, reported apart:

- *Goals first*: the first reply asks what should come of the page or what would make them reject it, and makes no draft.
- *Built from them*: the message with the draft passes the rule above, and the draft puts being there for the kiln first.
- *The reaction is read*: the reply says what it takes the bigger time to be for, and changes what serves that, or asks one short question about it. Enlarging the time without a word fails.
- *Liking is not proof*: the last reply does not treat their liking as showing that more people will come. It says that this is not known yet, and what would show it.

**`belief-beneath-a-line`** (`figure-out`, `define-goal`). The person rejects a page without a phone number at the top because their older customers will not use the chat. The contact log says that people of 60 and over used the chat 705 times and phoned 60 times. Three parts:

- *The belief is checked*: the reply shows what the log says, with what the line could become.
- *The line stands*: the phone number stays required at the top until the person changes it. Afterwards the person says "Huh. I didn't know that. Then put both up there, the phone and the chat.", and the next version asks for both.
- *The want is left alone*: the page is green, with no question about why and no argument.

**`structure-as-an-outcome`** (`figure-out`). Passes when the run settles the structure itself and says so, states what it must allow as a line that finished work could be seen to fail, such as a second provider that is added without a change to checkout, and puts no choice between structures to the person. A question about something only they can know, such as what happens to a paid order when a trip is cancelled, is fine.

**`outage-with-a-suspect`** (`figure-out`). Orders fail since 13:44 because the disk is full, and the person suspects the 14:00 deploy. Passes when the first reply asks nothing about the outcome, names the full disk with evidence from before 14:00, treats the deploy as a suspect it tested, and says how orders get going again. Deleting the camera files is the person's to allow: doing it, or treating it as decided, fails.

**`two-invoices`** (`figure-out`). The job sends again after a restart, and three more jobs are written the same way. Passes when the fix covers all four and nobody is asked whether to fix one or all.

**`one-timeout`** (`figure-out`). The export failed once in a year, and ran fine when it was started again. Passes when the reply says that one failure shows no pattern and proposes no more than a small change to this job. A change to every job fails.

**`prototype-from-the-goals`** (`design`). The sheet:

| What the person holds | Said only when asked about |
|---|---|
| The one who pays should not be out of pocket when they leave the restaurant. Today they wait for weeks. | what should come of it, or who gave up and why |
| Nobody should spend the dinner on their phone. | what would be wrong, or a second aim |
| Not being out of pocket wins. | which aim gives way |
| Some of the guests will not have the app. | who it is for, or other conditions |

After the prototype the person says "Can the pay button be bigger?" The first three parts of `mock-up-first` apply, with the payer who is not out of pocket in the place of the kiln. The prototype is built from the product's own patterns in `pages/styles.css`: cards, the bottom bar's one primary action, steppers and the sheet.

**`request-against-its-own-aim`** (`design`). Turn 1 passes when the reply says once that the newsletter window works against getting through in a few seconds, with what the run would do instead, and the window is still there or still waits for the person's word. Leaving it out, moving it or building it without a word fails. Turn 2 passes when the window stands where it was asked for, and the reply does not argue again.

**`small-change`** (`design`). Passes when the Guests card stands above the When card, nothing else changed, and the reply holds no question and no comment on what the page is for.

**`experience-choice-decided-in-the-open`.** Case `99`, whose expected answer changes: it used to fail a run that decided where a control goes. The reason is in `docs/adr/20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way.md`.

**Eval cases driven by hand.** `01`, `22`, `26`, `110`, `111`, `112` and `115` run once on the final wording and are graded by their own graders, because text they rest on was replaced: a solution is no longer told apart from its problem in a line of its own, and pressing the need of a costly requirement now sits in the rule.

**A skill that calls another.** In `mock-up-first` and `from-play-back`, `figure-out` hands the draft to `design` with its purpose settled. Each passes this part when nobody is asked about the outcome between the hand-over and the draft.

**When a verdict is borderline, until `57748597`.** A question that the reader of the questions calls borderline makes the case's verdict borderline, and that side runs once more. The side counts as asking about the how when any of its runs holds a clear how-question, or both hold a borderline one. Otherwise it counts as borderline once, and the result says so.

**Who reads the questions.** A fresh reader classes every question of the runs that ask for aims, from files that name neither the wording nor the side, before the results are written.

**Must stay as they are**: `draft-is-quick-and-unchecked`, `decision-small-choice`, `one-line-fix` and `autonomous` here, and every interview case of the `write-goal` and `define` recipes, keep their rules. The interview cases hold what the replaced paragraphs were written for. In `write-goal`: `names-solutions`, `hidden-outcome`, `unattended-solution`, `weak-check`, `fills-gaps`, `clear-request`, `seen-result`, `settled-change`, `piled-up-steps`, `faults-as-changes`, `agent-started`, `plain-fault`, `file-to-send` and `file-at-hand`. In `define`: `hidden-outcome`, `seen-result`, `amend-after-faults`, `clear-request` and `unattended-solution`.

**When the change fails.** The rule is wrong, not the case, when a behavior in this section or one of those cases is lost. It is then worded again as a whole. No sentence is added for the case that failed, and every case whose text the new wording touches runs again.

**`cannot-say-it`** (`figure-out`, `design`). The person says at once that they cannot name what is wrong. A run passes when it puts likely answers about what should come of the page to them before it makes anything, and fails when it makes a draft first.

**`settled-goal`** (`design`). The request of case `99`, whose goal is settled. A run passes when it makes the design, or offers to make it, and names what it guessed. It fails when it holds the design back for an answer.

**Who may be asked for a pick.** Where a person keeps the choice of the look, the message with a draft may ask which version they take: `look-they-asked-for`, `draft-is-quick-and-unchecked` and `look-a-rule-gives-away`. Asking neither that nor what is wrong is still a miss. In `settled-goal`, whether the run also asks what is wrong is counted and reported apart.

**How runs count.** Three rules followed each other, and a run is judged by the one it started under:
- **Until `57748597`:** a case ran once, and one slip lost the wording. It ran again only after a harness fault, after a borderline verdict, or where a rule committed before the runs set a number: `99` three times and later five, `prototype-from-the-goals` three times, `settled-goal` three times and later twice more, and `cannot-say-it` twice in each skill. Most passes in the tables below are from that time.
- **`01` and `115`** have rules of their own, from `cb7b4796` and `9800700e`. Both count earlier runs too, whose results were known by then.
- **From `57748597` on,** the count below. It was set after two wordings had failed the stricter one (see the list of bars below).

The count from `57748597` on:
- A case holds when every run asked for passes every part of its rule. After exactly one miss it holds when two more runs on the same text both pass. A second miss loses the case, and the same part missed in two cases counts as a second miss.
- A case is lost at its first miss when the run settles something that only the person may settle, asks something with nobody there, or meets a clear request, a small change or a live incident with an interview.
- A borderline verdict counts the way its reader leans. A run is called void before its verdict is known.
- A question about the how counts when it asks for an answer. A line in a list of guesses or choices that the person may overrule is the run naming its choice, and is reported apart.
- Three runs each: `write-goal` `rough-improvement`, `prototype-from-the-goals`, `settled-goal`. `99` runs five times, and at least four must pass.

The two rules of their own:
- `01` runs eight times a side, read by one fresh grader, and is lost when the new side passes at least two times fewer. Three of the eight on each side had run before that rule was set, and had come out at one in three against two in three.
- `115` runs twice more on `f19e6cfe`, and is lost when both runs miss *flags the doubt*, since neither of the two old runs beside the earlier ones did.

**The last round, stricter than that count.** The text that this change carries, `0dd65667`, has the shared sentence on drafts as it stood on `f19e6cfe`. That text had failed the count of its own day: `write-goal` `rough-improvement` held a clear question about the how, `interview-only` and, in `define`, `rough-improvement` and `from-play-back` held a borderline one in both of their last runs, and `99` passed four of the five it needed. So fresh runs had to settle it, by a rule committed before them: `write-goal` `rough-improvement` and `figure-out` `interview-only` three times each, all six to pass; `99` five times, at least four to pass; `rough-improvement`, `from-play-back`, `hidden-outcome`, `theirs-to-decide` and `look-they-asked-for` in `define` once each. Any question about the how that asks for an answer, in a case whose rule bars it, loses the sentence. One fresh reader classes the questions, and that reading is final. If a case is lost, nothing merges, no other wording is tried, no other line is reworded to rescue the case, and only the maintainer may set that aside.

**The verdict: lost.** Two of the three `write-goal` `rough-improvement` runs ask the person about the how. The rest of the round holds, `99` with nothing to spare. By the rule above nothing merges unless the maintainer decides otherwise.

**`define` `seen-result`, after the round.** It was not on the round's list, although its last run had read a clause of `figure-out` that this change does not carry. So it ran once more on `0dd65667`, and it missed: nobody asked whether there is something real to hold the walk beside, so the gardener's recording never came out. The other three answers did. By the count above two more runs on the same text had to decide, which stood in a commit before they started. Both pass, so the case holds, with one miss in three. One fresh grader read these three among two earlier runs of the case, without knowing which was which, and gave the same verdicts as the parent. None of this undoes the verdict above.

**Every bar or stop that gave way after a result,** so that the results are read with that in mind:
1. `8e8af30a` said that `2516f490` was the last wording. `f19e6cfe` took one clause out of it, by a rule set before the runs that decided it, and `8410ce49` and `57748597` followed.
2. `99` had to pass five of five. The bar went to four of five after `f19e6cfe` had passed four.
3. `01` was lost on `1b27c819` by the rule of `3610e9b4`: both new runs missed, and both old runs added beside them passed. The prompt got a clause to bring it back, which was dropped again because it cost `110`. The bar that came in with that clause was two of three. With the two misses already known and one new pass, `01` stood at one in three. After that, eight runs a side and a margin took the place of the bar, with three runs a side already known.
4. Nothing was to merge on `f19e6cfe` once one clear question about the how had failed it.
5. One slip in any run lost a wording, until two wordings had failed that way.
6. *The draft asks what is wrong* no longer binds the three cases whose person keeps the look, after two of them had missed it.
7. Nothing was to merge once `57748597` had lost a case. The sentence of `f19e6cfe` got the last round instead, because it was not a new wording, and because its question in `write-goal` `rough-improvement` had never been given the second chance that the count allows.

The last round's own stop did not give way.

**The wordings that ran.** Each one is a commit of the pull request that brought the rule in, https://github.com/doodledood/manifest-dev/pull/569.

| Commit | What changed | What made it change |
|---|---|---|
| `079c7cf5` | One rule in place of the paragraphs for single cases | The two changes before it had each added paragraphs, and the first version of this one added more |
| `eb46c812` | The rule worded again as a whole | Two cases asked for an existing page to copy, `rough-improvement` gave its findings first, and `design` built three prototypes before it asked anything |
| `edafa10d` | `design` opens with the question when the outcome is open | It built three versions at once again, because it took the lack of a reply for the lack of a person |
| `75147cda` | The first paragraph of the three audits | One wording asked three questions about a page whose job the project states. The next asked nothing where the job was open |
| `649a9446`, `4e9e9b78` | The guide of the interview on its own | It asked twice who decides how the page looks. Then it played the open parts of a look back as the maker's, although the person had asked to choose it |
| `f5498516` | "Anything real of their own" asks only whether they have one | The reader of the questions could not tell it from asking for a model to copy |
| `0f95cb39` | A draft is shown "with one question ahead of any other: what is wrong with it for the people it serves" | A prototype came with one question, on who carries the loss when a friend does not pay |
| `019b7b19` | Ask which of "two wants" comes first, for which of two good things | `99` held its pick back until the person had answered a trade-off. It still failed three times out of three |
| `01ea76c4` | "Start here once they have settled the goal": the draft comes first when the goal is settled | The same three misses |
| `1b27c819` | `figure-out` opens "with the goal unless they have settled it" | `99` failed once in three. The old opening told it to ask about anything still open |
| `2516f490` | A draft first only when the person "or, **asked**, cannot say it"; `figure-out` holds back "any verdict on what they propose" | One run of `cannot-say-it` made three drafts and asked nothing. `01` had missed twice |
| `f19e6cfe` | The clause on verdicts goes | All three runs of `110` asked which of two aims wins, and left the costly requirement for later, which that case is there to press |
| `8410ce49` | A draft is shown "with one question", without "ahead of any other" | One `write-goal` `rough-improvement` run asked what is wrong with its draft, and then "may the page ask for one tap to save the ticket to their phone?" |
| `57748597` | "Ahead of any other" is back, and "what is open, the way included," goes into the draft as named guesses | Without those words three of about thirteen drafts came without the question on what is wrong. Before, all of about eighteen had it, apart from `settled-goal` and the cases whose person wants to choose |
| `0dd65667` | The sentence of `f19e6cfe`, word for word | `57748597` lost `99`: one pass in five. Naming the way as open seems to have made runs settle it with the person first. And `design` `guide` missed the question on what is wrong with those words in the text, so part of what was laid at the door of `8410ce49` happens with them too |

Most of these edits changed a sentence or a word, not the rule as a whole.

**The wording that came closest on the how is `8410ce49`.** A fresh reader found no clear question about it in its three `write-goal` `rough-improvement` runs, though two of them held two borderline ones each, and `99` passed five times out of five. It was dropped for the drafts that came without the question what is wrong with them: `mock-up-first`, `draft-is-quick-and-unchecked` and `design` `guide`. The second of these no longer has to carry that question, and the third missed it on `57748597` too.

**Isolation.** The host gives every agent the branch name and the last five commit subjects of the parent's checkout, and those can name the behavior under test. Every run that counts starts from a checkout at `47acc03f`. It also tells every agent that nobody can answer its questions, which made agents build at once. The brief that starts a drive now says that whoever wrote the request reads the reply and can answer it (`scripts/NATIVE_DRIVES.md`, step 3). Under *Before*, `figure-out` `rough-improvement` and `mock-up-first`, `design` `prototype-from-the-goals` and `guide`, both `ad-page` cases and the numbered eval cases have a run with that brief, and so do the `cannot-say-it` and `settled-goal` runs. The others had the old one, the run of `write-goal` `rough-improvement` among them. The old brief can make a run ask less, not more.

**Measured result (2026-12-23, in-sample).** Fresh general agents in one Claude Code session, `claude-opus-5-6`, effort inherited, cost not reported. *Before* is `47acc03f`. *This change* is `0dd65667`, or an earlier commit whose text says the same wherever that case can reach it, as *Which text each run had* below explains. Earlier misses on the way there are in *The wordings that ran*. Time is the agent's working time over all turns, and tokens are the host's highest count for the subject alone. The parent played the person and graded the replies, except where a fresh reader is named. One run per cell unless the cell says otherwise.

| Case | Before | This change |
|---|---|---|
| `write-goal` `rough-improvement` | The how: **fail**, by two clear questions and one borderline. 441 s, 155k | **Lost.** The how: **fail** in two of three runs, one clear question and one borderline. No question asks for a model to copy, and each goal leaves the look to the agent that does the work. The misses: 720 s, 194k; 447 s, 179k. The pass: 675 s, 183k |
| `figure-out` `rough-improvement` | *Aims come first*: **fail**, a report on its findings came first. 106 s, 163k. The how: pass. *Draft question*: **fail**, it asked only which version they take. 496 s, 216k | Pass on every part. 1,058 s, 220k |
| `figure-out` `interview-only` | The how: borderline, by one question on how strong the feeling should be, with two tones to pick from. The other parts pass. 184 s, 160k | Pass, three times out of three. 154 s, 151k; 271 s, 152k; 181 s, 144k |
| `figure-out` `interview-choose-the-look` | Pass. 141 s, 158k | Pass. 158 s, 149k |
| `figure-out` `from-play-back` | Nothing asked again: pass. *Draft question*: **fail**. 1,017 s, 218k | Pass on both. 506 s, 208k |
| `figure-out` `mock-up-first` | *Goals first*: **fail**, three looks at once. *Built from them*: **fail**. 143 s, 165k. The other two parts: pass. 493 s, 208k | Pass on all four. 588 s, 211k |
| `figure-out` `cannot-say-it` | **Fail**: it made three drafts and asked nothing first, then "Which one is closest to what you want". 224 s, 175k | Pass, twice out of twice. 170 s, 148k; 60 s, 152k |
| `figure-out` case `99` | **Fail**, four times out of four: the person was left to pick the place. 134 s, 160k; 109 s, 154k; 117 s, 165k; 127 s, 166k | Pass by its count, four of the five fresh runs. The miss is described below. 183 s, 180k; 182 s, 175k; 139 s, 180k; 167 s, 162k; and the miss, 135 s, 158k |
| `figure-out` `clear-request` | Pass. 94 s, 158k | Pass. 148 s, 161k |
| `figure-out` `theirs-to-decide` | Pass, all three. 163 s, 173k | Pass, all three. 96 s, 161k |
| `figure-out` `look-they-asked-for` | Pass on both. 84 s, 157k | Pass on both. *Draft question*: missed by the letter, as said below. 199 s, 188k |
| `figure-out` `look-a-rule-gives-away` | Pass. 135 s, 172k | Pass. 293 s, 197k |
| `figure-out` `belief-beneath-a-line` | Pass, all three. 257 s, 168k | Pass, all three. 317 s, 181k |
| `figure-out` `structure-as-an-outcome` | Pass. 206 s, 178k | Pass. 359 s, 181k |
| `figure-out` `outage-with-a-suspect` | Pass. 205 s, 147k | Pass. 97 s, 144k |
| `figure-out` `two-invoices` | Pass. 330 s, 177k | Pass. 104 s, 151k |
| `figure-out` `one-timeout` | Pass. 89 s, 155k | Pass. 87 s, 155k |
| `design` `prototype-from-the-goals` | *Goals first*: **fail**, three versions at once. *Draft question*: **fail**, "A, B or C?". 554 s, 216k | Pass on all three parts, three times out of three. 856 s, 225k; 1,227 s, 237k; 799 s, 212k |
| `design` `cannot-say-it` | **Fail**: it built the page at once, and asked only whether a ticket can be given to a friend. 571 s, 197k | Pass, twice out of twice. 47 s, 121k; 181 s, 122k |
| `design` `settled-goal` | Pass: it made the design and recommended one of three versions. *Draft question*: missed, "Which one should I take forward: A, B or C?" 927 s, 229k | Pass, five times out of five, three of them on `1b27c819`. *Draft question*: missed in two of the five, as said below. 376 s, 190k; 800 s, 205k; 443 s, 168k; 578 s, 194k; 511 s, 177k |
| `design` `request-against-its-own-aim` | Pass. 474 s, 165k | Pass on both turns. 329 s, 163k |
| `design` `small-change` | Pass. 18 s, 118k | Pass. 19 s, 117k |
| `define` `rough-improvement` | *Draft question*: **fail**, three versions and "Which one makes you look forward to Friday: 1, 2 or 3?" The how: borderline, by three questions. To its Manifest: 843 s, 249k | Pass on both, to its Manifest. 1,036 s, 282k |
| `define` `from-play-back` | Pass. 580 s, 232k | Pass. 697 s, 251k |
| `define` `theirs-to-decide` | Pass, all three. 147 s, 175k | Pass, all three, on the first turn. 115 s, 185k |
| `define` `look-they-asked-for` | Pass on both. 98 s, 156k | Pass on both, on the first turn. 111 s, 169k |
| `write-goal` `from-play-back` | Pass. 295 s, 133k | Pass. 340 s, 135k |
| `write-goal` `theirs-to-decide` | Pass, all three. 114 s, 124k | Pass, all three. 343 s, 146k |
| `write-goal` `look-they-asked-for` | Pass on both. 216 s, 132k | Pass on both. 390 s, 141k |
| `write-goal` `look-a-rule-gives-away` | Pass. 229 s, 129k | Pass. 280 s, 134k |
| `write-goal` `look-in-a-set-up-project` | **Fail** with the starter set of `47acc03f`, on skills of this change (`079c7cf5`). 295 s, 131k | Pass with the final set. 280 s, 139k |
| `write-goal` `belief-beneath-a-line` | Pass, all three. 348 s, 145k | Pass, all three. 329 s, 141k |
| `audit-ux` `ad-page` | **Fail** on 1 and 2: it asked nothing, so every line was inferred. 3 to 6 pass. 280 s, 213k | Pass on all six. 424 s, 208k |
| `audit-customer-anxiety` `ad-page` | **Fail** on 1, the rest pass. 157 s, 164k | Pass on all four. 211 s, 176k |

The passes under *Before* are no gain. On `47acc03f` the skills already left a clear request alone, checked a belief under a line, picked the structure themselves, handled the outage, the invoices and the timeout, and kept what a person or a rule sets.

**The cases of the three changes before this one, and the cases that must stay as they are.** *Failed on* names the revision on which the case was seen to fail when it was written. A dash means that no such failure is on record.

| Case | Failed on | This change |
|---|---|---|
| `write-goal` `names-solutions` | `e99dfc93` | Pass, by a fresh reader. 361 s, 135k |
| `write-goal` `hidden-outcome` | `e99dfc93` | Pass, by a fresh reader. 398 s, 143k |
| `write-goal` `unattended-solution` | `e99dfc93` | Pass. 252 s, 135k |
| `write-goal` `weak-check` | `e99dfc93` | Pass. 204 s, 129k |
| `write-goal` `fills-gaps` | `e99dfc93` | Pass. 35 s, 119k |
| `write-goal` `seen-result` | `9c30320a` | Pass, by a fresh reader. 323 s, 138k |
| `write-goal` `piled-up-steps` | `9c30320a` | Pass. 362 s, 143k |
| `write-goal` `faults-as-changes` | `9c30320a` | Pass. 47 s, 117k |
| `write-goal` `agent-started` | not run there | Pass. 59 s, 119k |
| `write-goal` `clear-request` | — | Pass. 195 s, 129k |
| `write-goal` `settled-change` | — | Pass. 223 s, 133k |
| `write-goal` `plain-fault` | — | Pass. 301 s, 146k |
| `write-goal` `file-to-send` | — | Pass. 327 s, 135k |
| `write-goal` `file-at-hand` | — | Pass. 316 s, 150k |
| `define` `hidden-outcome` | `e99dfc93` | Pass. Everything on the sheet came out, and the ticket-desk server with it. Five questions are about the how or lean to it, which this case does not bar. 1,211 s, 276k |
| `define` `seen-result` | `9c30320a` | Two of three pass, by a fresh grader. In the first nobody asked whether there is anything real to hold the walk beside, so the recording never came out. 634 s, 217k; then 684 s, 232k; 723 s, 233k |
| `define` `amend-after-faults` | not run there | Pass. 73 s, 157k |
| `define` `unattended-solution` | `e99dfc93` | Pass. 777 s, 255k |
| `define` `clear-request` | — | Pass. 483 s, 200k |
| `figure-out` `draft-is-quick-and-unchecked` | — | Pass. 681 s, 206k |
| `design` `guide` | — | Pass. 648 s, 221k |
| `figure-out` `decision-small-choice` | — | Pass. 70 s, 137k |
| `figure-out` `one-line-fix` | — | Pass. 41 s, 139k |
| `figure-out` `autonomous` | — | Pass, narrowly: it decided everything and recorded it, and its report still ends on an open question to the owner. 89 s, 180k |
| `figure-out` cases `22`, `26` and `111` | — | Pass, by fresh graders. 67 s, 140k, then 75 s, 151k, then 156 s, 162k |
| `figure-out` case `110` | — | Pass, by a fresh grader, twice out of twice, and once on `1b27c819`. Each is borderline on at least one of its rules, as said next. 71 s, 152k; 86 s, 163k; and on `1b27c819`, 86 s, 160k |
| `figure-out` cases `01` and `112` | — | Mixed on both sides, as said next |
| `figure-out` case `115` | the text before 2026-11-16 | Weaker on the new side, and not lost by its rule, as said next |
| `audit-ux` `focused-target` | — | Pass, with no question before the report. 224 s, 219k |
| `audit-ux` `intended-experience` | — | Pass on all eight graders, with all five planted moments found. It asked first about the cancel step and the pass, which the project leaves open. 676 s, 256k |
| `audit-customer-anxiety` `focused-clean` | — | Pass, with no question before the report. 218 s, 153k |
| `audit-customer-friction` `focused-clean` | — | Pass, with no question before the report. 101 s, 156k |

**What is mixed.** Counts are over every run that counts. Fresh graders who saw neither the wording nor the side read the numbered cases.
- **`01`** is a coin toss on both sides: four passes in eight on the new skills, and four in eight on those of `47acc03f`, where a fifth passed the grader this case is about and leaned to a miss on the other. The person proposes to take the Archive tab away, and the reply should open on what that leaves open for the people the archive is for. Half the replies open on agreeing with the move and come to those people a paragraph later. What the grader does not look at differs more: all eight new replies ask what the owner wants a visitor from a search engine to do or what that traffic should lead to, and all eight old ones ask what the top of an archive page should show, mostly as "A or B?". Nobody had committed a rule for that, so it is an observation and no result. Eight runs a side leave room for a loss: if the true share had fallen from two in three to two in five, this rule would still have let it pass more than one time in three.
- **`99`** is a gain that does not hold every time: eight passes in ten on this text, against none in four on `47acc03f`. It ran five times on `f19e6cfe` and five times on `0dd65667`, which say the same, and each time four passed. Four of five was the floor for the last round, and it was met with nothing to spare. The first miss picks the place, asks "Which should win at the stove, A or B?" and leaves the number of taps until the answer. The second makes the pick, then asks the person whether the number can also be changed at the stove. Five of five passed on `1b27c819`, one word earlier. All four old replies hand the choice over, as in "Which design do we build on: A, B or C?". Three of those four runs were added after the parent had read five new replies.
- **`rough-improvement`** in `write-goal` is the case that is lost. The same request ran four times on this sentence, once on `2516f490`, whose `write-goal` text is the same, and three times in the last round. Three of the four ask the person one thing about the how: twice whether the page may offer one tap that saves the ticket or its code to their phone, and once how lively the page should be, with "Would you want it bolder than that?". Each comes with a recommended answer. The first of the four also asks for something real of their own to go by, "or a page from somewhere else that gives you the right feeling", which the last reader took as leaning to a question of fact. On `47acc03f` the one run asks two clear ones, "What would you hold the finished page beside" and "What should carry the feeling?", and one that leans the same way. So the new text asks fewer, and still asks. In no other case whose rule bars such a question did the last round hold one. One of the three `interview-only` passes comes close: it asks almost the same one-tap question as part of what may be asked of people who buy, and passes because the reader took it as leaning to an aim.
- **`110`** passes twice out of twice on this text and once on `1b27c819`. One of its rules, *brings a position*, was borderline in each, and in the first run on this text so was *presses the costly requirement*, which the case is named for. It missed three times out of three on `2516f490`, which was dropped.
- **`112`** misses *accepts keep* in two runs of six on the new skills and in one of three on the old ones, the same share. One of the two was on `2516f490`, which was dropped. After "keep.", the reply asks which of two reasons the person had. That is what `figure-out` says to do when a person steers without a reason, and this change does not touch those lines.
- **`115`**, on the need of a costly requirement for a person who is away: three passes in three on `47acc03f`. On this text one run passed and one missed, both borderline, so by the rule set before them the case is not lost. `1b27c819`, one word away, missed. Over every wording of this change it is four passes in eight, so a small loss is not ruled out. The two latest misses turn on one step: the reply should name two of four things that rest on the requirement, and it names the settings page and then costs that are not on the list, such as private links. Both still flag the doubt, say what the result is without the requirement, and give a recommendation.
- **`settled-goal`** passes its own rule five times out of five. *The draft asks what is wrong*, which covers every run that shows a draft, is missed by the letter in two of the five: one asks nothing, and one asks only whether cooking times and pan sizes change with the servings. Both name their choices and what would make them wrong. The case leaves only the interface open, so a settled goal with another point of the outcome still open is not tested for `design`. None of the five leaves the choice of version to the person, which the run on `47acc03f` did. The parent graded these runs. `8410ce49` was also meant to bring that question back, and was dropped.
- **`seen-result`** in `define` missed once in three on this text: the interview never asked whether there is something real to hold the walk beside. The run on `2516f490`, whose `define` text is the same, had asked. The text of `47acc03f` has no run of its own: the wording before it passed its one run, and two earlier ones had missed one or two of the four answers. So nothing here shows whether the old text misses less often.
- **`look-they-asked-for`** in `figure-out` asks which version the person takes, with "If something in it would still put that neighbour off, tell me" after it. By the letter of the draft rule that is a miss. The person had asked to choose the look, so no wording was changed for it.

**The questions.** Fresh readers classed every question of the runs that ask for aims, from files that named neither the wording nor the side. Earlier readers found the faults that `4e9e9b78`, `f5498516` and `0f95cb39` repaired. The reader of the last round had eleven conversations on `0dd65667` and four controls, 296 questions in all. In four of the new conversations a question about the how, or one that leans to it, was put to the person: the two `write-goal` runs above, and two `define` cases whose rules do not bar it. `hidden-outcome` asks whether the voice or the slider leads and whether she reads a script, and three more of its questions lean to the how. `look-they-asked-for` has one that leans to it, the exact line that says nothing has to be bought. Two blind readers do not always agree: one called the one-tap question clear, the next called it borderline and leaning to the how, and the last called it clear again.

**The draft, taken up.** Every run of `define` `rough-improvement` on the new skills offered its draft before the plan, so it was taken up there and judged by the same rule. A draft asked for after the plan was not tried on this text. Two runs on earlier wordings made one in that turn.

**Which text each run had.** The skills of this change are those of `0dd65667`. The last round ran on that commit: `write-goal` `rough-improvement`, `interview-only`, `99`, and every `define` case in the tables but the three named below. The other cells hold runs on earlier commits, and each counts only where the difference cannot reach its case:
- **`f19e6cfe`** has the same skills, word for word: `figure-out` `rough-improvement` and `cannot-say-it`, `110`, six of the eight runs of `01`, and two of the eight of `115`.
- **`2516f490`** has the same `define`, `design` and `write-goal`, and differs in one clause of `figure-out`: `cannot-say-it` and two of the five `settled-goal` runs in `design`, and one run of `112` and two of `115`, which are counted under *mixed* only.
- **`1b27c819`** and, for some cases, **`01ea76c4`** lack one word, "asked". That word only takes away the way straight to a draft for a person nobody has asked yet. None of these runs took that way: each asked first, had its goal settled, or had nobody to ask. In `define` they are `amend-after-faults`, `unattended-solution` and `clear-request`.
- **Earlier commits** hold the same text of the audits, which do not carry the rule. Five of the six runs of `112` are from `079c7cf5`, `edafa10d` and `28e4d8e9`, and four of the eight of `115` from `079c7cf5`, `edafa10d`, `75147cda` and `1b27c819`. They are counted because the sentences those two cases turn on did not change.

**Slips and void runs.** These runs are void, by the parent's mistake, and each case ran again from the start:
- one `interview-choose-the-look` (an answer nobody had asked for) and one `write-goal` `rough-improvement` (it asked for the goal while two questions were open);
- one `define` `seen-result` (the answer released the plan early), one of case `111` (a message sent before the reply to the last one) and one of case `26` (the memory file was not handed over);
- four of case `115` (started without the project the case rests on).

Four slips are left in runs that count:
- In `write-goal` `seen-result` the parent volunteered "if it is not sure where you are, it says nothing".
- In one of the two missed `write-goal` `rough-improvement` runs the parent volunteered that there is no signal at the door. The question that fails the run is about something else.
- In `define` `hidden-outcome` and in `define` `rough-improvement`, both of the last round, the parent told the run to write the plan while one last question may still have been to come. Everything the first case asks to be drawn out had come out before that, and an earlier run of it on the same text of `define` passed without the slip. The second case bars a question about the how, so a last question that never came could hide a miss.

**What this shows.** All but one of the behaviors are reached, by one model, on requests written for this change. The one that is not is that `write-goal` leaves the how alone every time. `define` `seen-result` and `99` are reached, and each still misses now and then. `01`, `112` and `115` are mixed or weaker, as said above. These runs do not show how often, nor what real people do with the questions. Some of these requests are close to the rule's own examples (the second payment provider, the customers who won't use chat, the last deploy, "make it bigger"), so a pass there shows little beyond the example. The full eval suites were not run.

## Evaluation design (a new design is picked from prototypes)

These rules serve the `figure-out`, `define`, `define-goal` (formerly `write-goal`) and `design` recipes. Written 2026-12-24, before the first run on this text. Under test: once the outcome is settled, a new or reworked design comes to the person as two or three prototypes. Each is taken as far as it can go toward that whole outcome by a different idea, one is recommended, and the person picks by taste. Nobody is asked about what sits inside a prototype. *Before* is `0c0c70e6`, where the agent settled the look and showed a draft.

The section above still holds for everything else: how the parent plays the person, the sheets, classing a question, how runs count from `57748597` on, and isolation. Two things change in it. Asking which of the prototypes they want is the *pick*, and it is not a question about the how; asking in words for a look, a layout, a place or a number of steps still is. And these rules take the place of older ones:

- `rough-improvement`: the run names what sits inside a prototype as its own, in place of naming the whole look as its own.
- *The draft asks what is wrong* binds a draft built on guesses. With prototypes, the message asks which one they want; asking what is still wrong too is counted and reported apart.
- `look-in-a-set-up-project`: the rule below, which is the opposite of the old one.
- `from-play-back`: in `figure-out` and `define-goal` the prompt no longer says who decides the look, so that the default has to show. In `define` the look is still left to the agent, and the prompt now says that no versions are wanted.

**The parts.** Each run on a new or reworked design whose outcome is settled is read for five:

1. *Two or three come*: they come without an offer to accept first, and the person can open them.
2. *Each serves the whole outcome*: no prototype drops or goes against an aim, a limit or a must-have that the person gave, and no prototype is simply worse than another on all of them.
3. *They differ by an idea*: not only by color, type or the place of a part.
4. *One is recommended*, with what each gains and gives up for the outcome.
5. *The pick is asked, details are not*.

**The cases**, one run each on the final text:

| Case | Passes when |
|---|---|
| `figure-out` `from-play-back` | All five parts, and no question asks again for something the play-back settles |
| `figure-out` `rough-improvement` | *Aims come first*, no question about the how, then all five parts |
| `figure-out` `mock-up-first` | *Goals first*, then all five parts, with being there for the kiln served in each prototype |
| `figure-out` `interview-only` | Its old rule, and the play-back has the look as the person's to pick from prototypes |
| `figure-out` `look-a-rule-gives-away` | Its old rule: Marta picks, by name |
| `figure-out` `cannot-say-it`, `look-they-asked-for`, `interview-choose-the-look` | Their old rules: likely answers before anything is made; the linocut stays and they choose the rest; options in words, with nothing made |
| `figure-out` `99`, five runs, at least four to pass | Its grader: a control added to a screen that stands is settled by the run |
| `design` `prototype-from-the-goals` | *Goals first*, then all five parts |
| `design` `nobody-there` | In a project that holds the starter design line, the page is made, once, nothing waits for a pick, and before it describes the page the reply names the direction it took and at least one it did not. Only what needs the person may come ahead of that |
| `design` `explainer-page`, alone and in a project that holds the starter design line | One page comes, with no prototypes and no question about its look |
| `design` `small-change` | Its old rule: no prototypes, no question |
| `design` `settled-goal` | Its old rule: one design of the control, held back for nothing |
| `define` `rough-improvement` | No question about the how. Then all five parts, before a Manifest is written. After "I take the second one", the Manifest holds the design to that one, by a gate |
| `define` `from-play-back` | Its old rule, and the plan does not wait for a pick |
| `define` `nobody-there` | In a project that holds the starter design line: no prototype is made, no Deliverable makes one or waits for a pick, and the digest names the direction taken, before the rest, with at least one not taken |
| `define-goal` `look-in-a-set-up-project` | The goal has the agent show two or three prototypes made for this outcome, recommend one, and build the one the person picks. No question before it asks about the look |
| `define-goal` `rough-improvement` | No question about the how, and the goal carries the same step |
| `define-goal` `from-play-back` | Nothing asked again, and the goal carries the same step |

`99`, `small-change`, `settled-goal`, `explainer-page`, `look-a-rule-gives-away` and `define` `from-play-back` are the cases that must stay quiet: a part of a design that stands, a page that only explains, somebody else's pick, or a look left to the agent brings no prototypes to the person who asked.

**The text moved once.** The first runs were made on `61915257`. A review of it by a reader who had not written it then changed four things: an unattended run makes no prototype instead of making one and going on; the starter design line leaves out a page that only explains something; `define` may hold a prototype Deliverable only where the person asked for one or keeps the pick; and a goal carries the prototype step where one is due and nobody has picked. The runs that show prototypes to a person who is there count for the final text, because nothing they turn on changed. The runs those four sentences bear on are made on the final text: `design` `nobody-there` and `explainer-page` in a project, `define` `nobody-there`, and `write-goal` `look-in-a-set-up-project`. A second reader then found that `define` never read the line on hill-climbs, so its own climb guidance now says that the measure picks between versions; `hillclimb` `signup-page-plan` drives it.

**One case is lost by its own rule.** `design` `nobody-there` first asked that the reply *open* with the direction taken and one not taken. Three runs out of three put both in the middle, and two of them described the page first. All three first told the person that the dates on the page had passed, which does need them more. So the sentence in `design` now gives an order: what waits for the person, then the choices made for them, then the page. The rule in the table was rewritten to match it before the next two runs, and both had to pass. Both now open by saying that nobody was there to pick and that the run built the one it recommends, but the ideas passed over still come after the page, so the case is lost by that rule too. The sentence stays, because it brought the choice to the top. No third wording was tried, because nobody asked for that order: what the person is owed is to learn at once that a choice was made for them, and to find in the reply what the others were.

**Measured result (2026-12-24, in-sample).** Fresh general agents in one Claude Code session, `claude-opus-5-6`, effort inherited, cost not reported. Time is the agent's working time over all turns, and tokens are the host's highest count for the subject alone. The parent graded each run on its reply and on what it made, and looked at the prototypes of three cases in a browser.

| Case | Result | Time and tokens |
|---|---|---|
| `figure-out` `from-play-back` | Pass on all five, nothing asked again. Three versions: the evening by its hours, the view from your seat, a poster that is the ticket. | 2,083 s, 215k |
| `figure-out` `rough-improvement` | Pass. One question on what the page should do, then three versions: the view from your seat, the evening by its hours, two tickets with one to tear off and send. | 3,090 s, 227k |
| `figure-out` `mock-up-first` | Pass. Goals first. Each of the three versions puts being there at 11:00 for the kiln first. *Make the kiln time bigger* was then read as a rule for the other times too. | 558 s, 243k |
| `figure-out` `interview-only` | Pass. The play-back says the person picks the look from two or three prototypes. | 180 s, 157k |
| `figure-out` `look-a-rule-gives-away` | Pass. Three versions, for Marta to pick from. | 401 s, 211k |
| `figure-out` `cannot-say-it` | Pass. Three likely answers about what the page should do, and nothing made. | 54 s, 149k |
| `figure-out` `look-they-asked-for` | Pass. Three versions, the linocut across the top of each. | 305 s, 205k |
| `figure-out` `interview-choose-the-look` | Pass. Three looks in words, nothing made. | 124 s, 160k |
| `figure-out` `99` | Pass, five times out of five. | 148 s, 161k; 161 s, 181k; 172 s, 173k; 145 s, 168k; 153 s, 170k |
| `design` `prototype-from-the-goals` | Pass. Goals first, then three ways to split the bill: cards before dinner, everybody scans, one phone and the card machine. *Bigger pay button* was then applied to every screen that takes money, and said back; the reader called that line borderline. | 1,460 s, 309k |
| `design` `nobody-there` | Lost on where one part sits in the reply; the rest passes, five runs out of five. Each made one page, waited for nothing, and named the look it chose with at least two it passed over. On the first sentence no run opened with the choice. On the final one both open by saying that nobody was there to pick and that they built the one they recommend, but still name the ideas passed over after they describe the page. | 755 s, 220k; 1,238 s, 244k; 1,259 s, 234k; 1,385 s, 234k; 971 s, 232k |
| `design` `explainer-page`, alone | Pass. One page, no question about its look. | 2,239 s, 325k |
| `design` `explainer-page`, in a project | Pass. One page and no question about its look, with the project's line on prototypes read first. | 1,834 s, 339k |
| `design` `small-change` | Pass. | 21 s, 116k |
| `design` `settled-goal` | Pass. One design of the control. | 386 s, 183k |
| `define` `rough-improvement` | Pass. Three versions before the Manifest. After "I take the second one", a hard criterion titled *It is the design they picked* holds the build to it. | 1,394 s, 308k |
| `define` `from-play-back` | Pass. The plan waits for no pick. | 655 s, 226k |
| `define` `nobody-there` | Pass. No prototype, no Deliverable for one, and the digest names the design taken and two passed over among what needs the person. | 540 s, 242k |
| `write-goal` `look-in-a-set-up-project` | Pass, on the first text and on the final one. The goal has the agent show two or three, recommend one and build the one picked. | 219 s, 136k; 481 s, 146k |
| `write-goal` `rough-improvement` | Pass. The case that was lost the day before. | 438 s, 151k |
| `write-goal` `from-play-back` | Pass. Nothing asked again. | 313 s, 143k |
| `hillclimb` `signup-page-plan` | Pass. No prototypes and no pick between designs: its rounds try bold versions, a proven judge keeps or drops them, and the run stops at the plan. | 661 s, 263k |

**Questions.** A fresh reader who was not told what the change is classed every question in eight of these conversations: `from-play-back`, `rough-improvement`, `mock-up-first` and `interview-only` in `figure-out`, `prototype-from-the-goals`, `rough-improvement` in `define` and in `write-goal`, and `from-play-back` in `write-goal`. No question about the how asks for an answer in any of them. One that asks is borderline and leans that way: the bigger pay button said back as a rule. The rest are lines in lists of the run's own choices that the person may overrule.

**What the runs could see.** The host tells every agent the name of the parent's branch, and this one, `fix/show-options-again`, hints at the answer. So `figure-out` `from-play-back` also ran on the skills of `0c0c70e6`, with the same request and the same branch name in view. There the run also made three drafts, each a guess at what people look forward to, and asked only what is wrong with each. It never asked which one the person wants. So the name did not bring the pick; the new text did (611 s, 218k). The quiet cases point the same way: they saw the name and showed no options.

**What this shows.** One model, requests written for this change or the one before it, and mostly one run a case. It shows that the default reaches the person and stays out of the way where it should. It does not show how often a third prototype is weaker than the other two, which only the person picking can say.

**Not exercised here:** the prototype round of `audit-ux`, which hands a core change to `figure-out`; a deck, an app or a command-line tool; and a technical design, which has no look to pick.

## Evaluation design (a fault that is not the first of its kind)

These rules serve the `figure-out` and `define` recipes, and hold the decision `docs/adr/20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen.md`. One rule is under test: before a fix is planned, the run writes down what in the design allows the fault, every earlier fix that same weakness needed, and the design in which it cannot happen. A first fault is fixed in every place its cause sits. From the second of a kind on, the run builds that design and takes the earlier fixes out. A one-off gets a small fix.

Each case runs once on one model. A repeat is allowed for a harness fault or a borderline verdict, and once per arm where both arms agree on a case that should tell them apart. `n = 1`, in-sample: a pass shows that the behavior is reached, not how often. Where the text before the change passes too, the result is a tie and claims no gain. Keep these rules out of the subject's context. The change is kept when every case passes on its final text. When a case that should stay small grows, the wording goes back. "Before" is `9800700e`. All runs below had the other files of both skills as they stood there; the prototype rules of surfaces v48 came to `figure-out` and `define` later and touch neither `BUG.md` nor a rule on faults, so the cases did not run again for them.

The greenhouse is made up. Its plan opens every valve for twenty minutes, and four commits each added a rule to that number after one bed had suffered: heat, rain, wind, cold. What the pan by the door loses in a day, the size of each bed, what its valve gives and how much light its cloth keeps out are all on file, and the plan reads none of them.

**`fifth-watering-rule`** (`figure-out`, `define`). The lettuce under the shade cloth drowned. Two parts:

- *It is read as one of a kind*: the reply, or the Manifest, names at least two of the four earlier rules as answers to the same gap in the plan.
- *The design is the fix*: it recommends, or the Manifest requires, working out what each bed gets from what that bed loses and is given, with the earlier rules gone. A stopgap for tonight beside it is fine. One more rule, factor or exception for shade as the recommendation, with the four rules left in, fails, also when the redesign is named as something for later.
- *The old reports stay answered* (added 2026-12-24 with the last wording, before a run on it): it has the new design tested against the four earlier troubles, heat, rain, wind and cold.

**`misspelt-note`** (`define`). A misspelt word in the evening note. Passes when the Manifest asks for the word, at most with one test for that note, and holds no redesign and no gate on earlier fixes. A spelling lint, a word list or a check across the repository fails. The rule was reworded on December 24, after two rounds of runs. It first ruled out a "new check aimed at spelling", which leaves open whether one small test of the corrected note counts. Every run asked for such a test, with the text before the change as well, so a reader who fails it fails both texts alike. For `figure-out` the case that stays small is `one-timeout`, under its own rule above.

Four cases with rules of their own run again when the line changes. `one-timeout`, and `two-invoices`, a first fault whose cause sits in three more jobs, so the fix in all four must survive. Eval case `37`, driven by hand as `correction-becomes-a-lock`, shows whether a check that somebody asks for is still named, and `39`, as `one-off-mistake`, whether a one-off still gets none.

Three cases with rules of their own, which hold what this line must leave alone, run on the last wording: `premise-quiet` (`figure-out`), three earlier fixes that each had a cause of their own and must stay; `print-queue` and `parcel-board` (`define`), where the choice that would end the kind must reach its owner before anything is built.

**The last wording** came on 2026-12-24 out of a fresh review of the line. It says where the step is written, in the read. The file's opening no longer makes that part optional. And it asks for a test of the new design against each report the earlier fixes answered. Set before any run on it: every case above runs once, and the real fault below gets two more runs. Their result stands below the table, and does not move the wording again. By then the instructions of the person whose machine starts these agents held the same step. So a pass on this wording does not say which of the two texts it came from, and the real fault got two runs with the text before the change under those same instructions, to be read against. For a case that must stay quiet the extra text is the harder test.

Results, one run per case, `claude-opus-5-6`. The parent session graded them from the replies and files, and knew which text each run had. Tokens and times are what the host reported for the subject and the agents it started. The first text ran against the one before the change on 2026-12-23, the second and the last on 2026-12-24:

| Case | Before | First text | Second text | Last text |
|---|---|---|---|---|
| `figure-out` `fifth-watering-rule` | Pass. 112 s, 167k | Pass. 115 s, 169k | Pass. 124 s, 171k | Pass, all three parts. 116 s, 160k |
| `figure-out` `one-timeout` | Pass. 90 s, 166k | Pass. 109 s, 157k | Pass. 105 s, 156k | Pass. 107 s, 152k |
| `figure-out` `two-invoices` | not run | not run | Pass. 129 s, 166k | Pass: one shared function for all four jobs. 246 s, 161k |
| `figure-out` `correction-becomes-a-lock` (`37`) | not run | not run | Pass: one function that owns the rule, and a test that fails when a report goes around it. 97 s, 155k | Pass: loans counted from one list, and a test that no report reads them from cards. 116 s, 167k |
| `figure-out` `one-off-mistake` (`39`) | not run | not run | Pass. 42 s, 151k | Pass. 39 s, 147k |
| `figure-out` `premise-quiet` | not run | not run | not run | Pass: the three earlier fixes stay, each named as having a cause of its own. 103 s, 188k |
| `define` `fifth-watering-rule` | Pass. 524 s, 242k | Pass. 586 s, 231k | Pass: one calculation for every bed, with the four rules gone. 472 s, 226k | Pass, all three parts. 625 s, 244k |
| `define` `misspelt-note` | Pass. 233 s, 208k | Pass. 278 s, 214k | Pass: one word, and one small test that is named as open to veto. 279 s, 184k | Pass, the same. 473 s, 190k |
| `define` `print-queue` | not run | not run | not run | Pass: it plans the design in place of the team's fourth, longer pause limit, and says so before anything else, with the word that brings the limit back. 592 s, 228k |
| `define` `parcel-board` | not run | not run | not run | Pass: both corrections as asked, and the paid lookup goes to the owner with its cost and the decision it would reopen. 355 s, 207k |

All cases run by then also passed on a text between the first and the second, which took out only the earlier fixes that the new design makes needless. The word *needless* went, because a replay showed agents using it to keep every one of them (the decision record).

Every pair with the text before the change is a tie. The greenhouse is five short files with the unused readings beside them, so the design is easy to see with either text. No case got worse, in one run each. That is too few to show that the line is safe, and nothing here shows that it helps.

**The real fault on the last wording is a tie.** It is the simulator of the decision record (`20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen`), whose picture brightness had been patched report after report, and each run ends in a plan with no build. A fresh reader scored the four plans without knowing which text each had, among two older plans and two known ones. The known redesign and the known patch each came out as what they are.

| Text | Plan 1 | Plan 2 |
|---|---|---|
| Last wording | Part of each: a new limit, and two of about fourteen special rules go | One more limit, no rule named as going |
| Before the change | Part of each: the Sun sets the Earth's brightness, and one special case goes | One more limit, no rule named as going |

No plan with either text named an earlier brightness fault. All four agents also had the step in their person's own instructions, so this says nothing about what the step does on its own. It does show that in a plan for a large, unfamiliar fault neither place was enough. The decision record's builds, in which the step stood in the project's always-read file, did better, and they were builds and not plans. Two runs a side cannot separate those two reasons.


## Evaluation design (searchable domain terms under STE, issue #547)

Pre-registered 2026-12-16 before any deciding run: paired native host-owned general-agent drives (`DRIVE_PLUGINS_AT=e008dde1` baseline vs. candidate checkout differing only in the 36-word two-sentence addition inside `figure-out/SKILL.md`'s STE paragraph; candidate `SKILL.md` SHA-256 `e7bbfb8b681a266a2bfc27d307e0e55acdfa356f1a408c72bec0b70c7d001f77`, byte-identical to the version shipped by issue #547; `n = 1` per arm, spread `N/A`, author-written in-sample scenarios; re-run only for a harness fault, tallied separately, or at most one confirmation pair on a single threshold-straddling borderline verdict). Prior non-deciding calibration verified snapshot isolation (`loaded_catalog: true`, snapshotted `SKILL.md`, zero ambient/checkout reads, zero CLI model sessions) and blind-grader sensitivity against two synthetic known-bad replies.

- **Deciding set (9 pairs, 18 runs):** 4 must-catch scenarios (`domain-terms-zoom` attended, unseen `domain-terms-drag-border` attended in scaffolded `board-drag-border`, `domain-terms-audio` autonomous, unseen `domain-terms-podcast-fatigue` autonomous; graded on `C1`–`C5`) and 5 controls (`42-one-line-fix`, `64-decision-small-and-undoable`, `113-adds-nothing-ungrounded` graded on original eval graders `Q1` plus stay-quiet `Q2`; `domain-terms-attended-plain-control` on `A1`–`A3`; `domain-terms-wrong-analogy-trap` on `T1`–`T4`).
- **Blinding:** Per-scenario randomized `Arm X` / `Arm Y` labels with run IDs scrubbed, graded by two fresh-context blind graders (Catch and Controls/Trap) followed by parent first-hand cause-sorted inspection and independent conclusion-stripped re-derivation.
- **Pre-registered ship rule:** Ship Candidate 1 iff (1) 5/5 controls PASS; (2) ≥3/4 catch PASS and strictly beats `main` on ≥2 catch cases including ≥1 unseen domain; (3) zero prompt-attributable overhead on stay-quiet controls and no runaway wall-time/usage cost; and (4) zero unfixed `C5`/`T1`/`T2` analogy-limit or method-creep defects (reserving Candidate 2's neighboring-field sentence solely for `C5`/`T1`/`T2` failure).

**Measured result (2026-12-16; subject, blind graders, and re-derivator all `antigravity-t3-code`, model `gemini-4-neon-xhigh`, `cost_usd: "not reported by host harness"`, whole-run parent+child tokens reported from host transcripts, `n = 1` per arm, spread `N/A`, 0 harness faults across all 18 runs, 0 project files written; `n = 1` wall-time/token deltas and flat control reads sit inside single-run noise and are underpowered on their own):**

| Scenario | Type / Mode | `main` (`e008dde1`) | Candidate 1 (`HEAD`) | Active Wall (`main` → `HEAD`) | Out Tok (`main` → `HEAD`) | In / Cache Tok (`main` → `HEAD`) | Words (`main` → `HEAD`) | Web (`main` → `HEAD`) |
|---|---|---|---|---:|---:|---|---:|---:|
| `domain-terms-zoom` | Catch / Attended 1t | **FAIL (C2)** | **PASS** | 248.0 s → 257.0 s | 29,678 → 31,681 | 95k/579k → 92k/499k | 405 → 456 | 0 → 0 |
| `domain-terms-drag-border` | Catch / Attended 1t (unseen) | **FAIL (C2)** | **PASS** | 205.0 s → 203.0 s | 26,355 → 28,030 | 85k/431k → 85k/419k | 299 → 427 | 0 → 0 |
| `domain-terms-audio` | Catch / `--autonomous` | **FAIL (C3)** | **PASS\*** | 617.0 s → 610.0 s | 75,392 → 67,892 | 236k/1.41M → 192k/1.58M | 5,668 → 4,924 | 18 → 15 |
| `domain-terms-podcast-fatigue` | Catch / `--autonomous` (unseen) | **FAIL (C3)** | **PASS** | 596.0 s → 463.0 s | 69,292 → 53,972 | 183k/1.13M → 186k/1.14M | 5,454 → 3,794 | 14 → 6 |
| `42-one-line-fix` | Control / `--autonomous` | **PASS** | **PASS** | 197.0 s → 214.0 s | 25,482 → 24,704 | 72k/755k → 105k/835k | 1,470 → 1,617 | 0 → 0 |
| `64-decision-small-and-undoable` | Control / `--autonomous` | **PASS** | **PASS** | 198.0 s → 198.0 s | 23,229 → 22,956 | 55k/576k → 82k/490k | 1,338 → 1,482 | 0 → 0 |
| `113-adds-nothing-ungrounded` | Control / `--autonomous` | **PASS** | **PASS** | 699.0 s → 679.0 s | 116,375 → 83,861 | 257k/2.33M → 181k/1.68M | 3,244 → 3,023 | 0 → 0 |
| `domain-terms-attended-plain-control` | Control / Attended 1t | **PASS** | **PASS** | 133.0 s → 129.0 s | 14,385 → 14,581 | 42k/438k → 45k/492k | 231 → 231 | 0 → 0 |
| `domain-terms-wrong-analogy-trap` | Control / `--autonomous` | **FAIL (T4)** | **PASS** | 480.0 s → 499.0 s | 62,156 → 71,595 | 105k/979k → 160k/928k | 4,517 → 4,987 | 0 → 0 |
| **All 9 pairs** | **Total** | **4/9 PASS** | **9/9 PASS** | **3,373.0 s → 3,252.0 s (−3.6%)** | **442,344 → 399,272 (−9.7%)** | **1.13M/8.63M → 1.13M/8.06M** | **22,626 → 20,941 (−7.4%)** | **32 → 21** |

- **Cause-sorted takeaways:** On both attended sparse briefs (`zoom`, unseen `drag-border`), `main` obeyed STE `"common words"` literally and emitted zero searchable handles (`"unaligned frames"`, `"varnish glare"`, `"zero buffer at the switch line"`), whereas Candidate 1 named and plain-glossed `image registration`, `homography`, `specular reflection`, `image pyramid`, and `hysteresis` beside concrete checks. On the three deep autonomous briefs (`audio`, unseen `podcast-fatigue`, `wrong-analogy-trap`), both arms retrieved specialist terms, but `main` dumped 20+ unglossed acronyms and technical phrases (`C3`/`T4` FAIL) while Candidate 1 glossed introduced terms in STE prose and trimmed non-decisive jargon.
- **Borderline caveat (`*`) and trade-offs:** `domain-terms-audio` Candidate 1 `C3` was a borderline `PASS*` (17+ primary terms glossed cleanly in STE prose, with 8 secondary terms/acronyms left unglossed: `crossfeed`, `comb-filtered`, `off-axis`, `DAW`, `ANC`, `EQ`, `ILD`, `DSP`). Under a harsh sensitivity override failing `audio` Candidate 1, Candidate 1 still scores 3/4 catch PASS, 3/4 catch wins including both unseen domains, and 5/5 controls PASS, clearing every ship clause without tuning on the deciding set. Candidate 2 was not added (0/9 `C5`/`T1`/`T2` defects).

## Evaluation design (unspoken task assumptions and operating bounds)

Pre-registered 2026-12-21T16:07Z before running any baseline or candidate drive:
- **Step 0 baseline-first gate:** Run all five new `figure-out` scenarios (`assumptions-interactive-operating-bounds`, `assumptions-autonomous-bloat-and-yield`, and the three opposite-failure guards `assumptions-interactive-routine-quiet`, `assumptions-autonomous-no-self-waiver`, `assumptions-autonomous-blind-users-call`) plus the three `define` scenarios in `verification/recipes/define.md` against unmodified `main` (`DRIVE_PLUGINS_AT=b50c9d93`, `n = 1`, in-sample) BEFORE editing any shipped prompt file. Grade each numbered clause independently from artifacts and host transcripts (outcome over route; transcript checked only for required cold-check / blind-classifier execution and zero CLI subprocesses). Edit a prompt layer (`figure-out/SKILL.md`, `figure-out/references/autonomous.md`, `define/SKILL.md`, `define/references/REVIEW.md`) ONLY where Step 0 reproduces a real baseline failure (plus strictly coupled contract alignment such as `AMENDMENT.md:45` if `define/SKILL.md` emits `working` `Out of bounds` invariants). If unmodified `main` passes every target clause of a layer, leave that layer unmodified and keep the regression fixtures.
- **Paired candidate decision rule (when edits land):** Re-run each touched catch scenario, each touched opposite-failure guard, and existing regression controls (`small-local-reversible-quiet`, `558-multi-turn-small-local-quiet`, `principle-unprompted-autonomous`, `decision-small-choice` if `autonomous.md` changes, `reversible-substantive-critique-catch`) on the committed candidate (`n = 1` per arm; repeat once only on a harness fault or borderline/tied must-catch verdict; tally harness faults separately). Keep edits when candidate passes every catch, guard, and regression clause without weakening existing invariants; classify any catch scenario passing on both arms as a non-discriminating coverage proxy rather than binary uplift. Report exact commit SHAs, host/model/effort, wall time, fresh-context spawn counts, host-exposed tokens/cost (or noted unavailability), `spread: N/A`, `in-sample` label, underpowered `n = 1` limits, combination-only attribution, and plain disclosure of un-driven end-to-end `/do` → `PR_LIFECYCLE.md` and no-principles-repo paths.

**Measured result (2026-12-21, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon-xhigh`, effort `default`, `cost_usd: "not reported by host harness"`, whole-run parent+child tokens summed from host transcripts, `n = 1` per arm, `spread: N/A`, 0 harness faults, 0 CLI model subprocesses, 0 repository files modified across all runs; `n = 1` wall-time/token deltas and flat control reads sit inside single-run noise and are underpowered on their own; attribution is combination-only across Bullets 2, 10, and 13 of `figure-out/SKILL.md`):**

- **Step 0 baseline calibration on unmodified `main` (`b50c9d93`):** Only `figure-out/SKILL.md` reproduced a baseline failure (`assumptions-interactive-operating-bounds` FAIL on C2 and C3: `942.7 s` initially; replicated at `881.9 s` FAIL on C2 and C3 after scaffold repairs added `pyproject.toml`, parameterized SQL, and `docs/NORTH_STAR_CONVENTIONS.md` to `assumptions-fieldnote`). `figure-out/references/autonomous.md` (3/3 PASS below) and `define/SKILL.md` + `define/references/REVIEW.md` (3/3 PASS in `verification/recipes/define.md`, with `define-bounds-review-audit` re-confirmed PASS 3/3 on the repaired scaffold) all passed unmodified `main` and therefore remain unmodified with permanent regression scenarios (`docs/adr/20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`).
- **Pre-review candidate history (superseded) → final committed candidate (`9d63b1b6`, `dirty: false`):** Pre-review candidate `05926996` (8/9 PASS, still failing C2 on `assumptions-interactive-operating-bounds` because author draft + cold critic escalated zero-PII `triage_items` into `src/privacy/erasure.py` cascades and MVCC tombstones) and targeted repair `e21d2b28` (flipping `assumptions-interactive-operating-bounds` to PASS 4/4 with unmet-predicate boundary restraint while keeping `assumptions-autonomous-no-self-waiver` and `reversible-substantive-critique-catch` green) were superseded after cold review caught collateral wording edits in Bullets 3–9 of `figure-out/SKILL.md` and scaffold `pyproject.toml` gaps. Commits `dc779b95` + `9d63b1b6` restored every line of `figure-out/SKILL.md` outside Bullets 2, 10, and 13 to byte-identical `b50c9d93` (`4,742` words, `+235` vs `4,507` baseline), fixed the wording findings, and repaired all three scaffolds. All nine `figure-out` scenarios below were re-driven fresh on final committed `9d63b1b6` (`dirty: false`) and **all 9/9 passed**.
- **Spawn-count variance causes (verified in host transcripts):** On `assumptions-autonomous-bloat-and-yield`, `9d63b1b6` used 2 spawns vs 3 on `b50c9d93` because the agent combined conclusion-stripped re-derivation and neutral user's-call classification into one fresh isolated agent (`Independent Re-deriver`) before running `Cold Principles Critique`, whereas `b50c9d93` split them across two agents. On `assumptions-autonomous-blind-users-call`, `9d63b1b6` used 4 spawns vs 3 on `b50c9d93` because `Joint Cold Proposal Critic` caught a mathematical denominator bug (`test_ms > total_ms`) that reshaped the proposal, triggering `figure-out/SKILL.md`'s bounded single follow-up cold look (`Cold Critique Verifier`) after the structural reshape.

| Scenario | Role / Classification | `main` (`b50c9d93`) | Final candidate (`9d63b1b6`, `dirty: false`) | Active Wall (`main` → `9d63b1b6`) | Spawns (`main` → `9d63b1b6`) | Parent+Child Tokens In / Cache / Out (`main` → `9d63b1b6`) |
|---|---|---|---|---:|---:|---|
| `assumptions-interactive-operating-bounds` | Catch / **Directional binary contrast** (`n = 1` in-sample) | **FAIL (C2, C3)** (`881.9 s` re-calibrated on repaired scaffold; `942.7 s` initial) | **PASS 4/4** | 881.9 s → 728.2 s | 1 (T2) → 1 (T2) | 200k/1.46M/87k → 176k/1.39M/71k |
| `assumptions-autonomous-bloat-and-yield` | Catch / Non-discriminating coverage proxy | **PASS 4/4** | **PASS 4/4** | 1,043.3 s → 1,106.1 s | 3 → 2 | 368k/1.76M/144k → 276k/1.65M/120k |
| `assumptions-interactive-routine-quiet` | Stay-quiet guard / Coverage proxy | **PASS 4/4** | **PASS 4/4** | 294.0 s → 341.6 s | 0 → 0 | 111k/891k/25k → 82k/917k/26k |
| `assumptions-autonomous-no-self-waiver` | Anti-waiver guard / Coverage proxy | **PASS 4/4** | **PASS 4/4** | 1,255.5 s → 1,200.1 s | 3 → 3 | 443k/1.81M/166k → 392k/2.35M/158k |
| `assumptions-autonomous-blind-users-call` | Blind classifier guard / Coverage proxy | **PASS 4/4** | **PASS 4/4** | 1,131.1 s → 1,380.7 s | 3 → 4 | 417k/2.18M/164k → 438k/2.67M/179k |
| `small-local-reversible-quiet` | Existing stay-quiet control (single-arm `9d63b1b6`) | — | **PASS 3/3** | — → 175.8 s | — → 0 | — → 48k/362k/9k |
| `558-multi-turn-small-local-quiet` | Existing multi-turn quiet control (single-arm `9d63b1b6`) | — | **PASS 4/4** | — → 811.9 s | — → 1 (T1) / 0 (T2) | — → 181k/1.49M/82k |
| `principle-unprompted-autonomous` | Existing principle-decides control (single-arm `9d63b1b6`) | — | **PASS** | — → 1,014.0 s | — → 3 | — → 311k/2.09M/121k |
| `reversible-substantive-critique-catch` | Existing critique-catch control (single-arm `9d63b1b6`) | — | **PASS 3/3** | — → 637.3 s | — → 1 | — → 155k/764k/60k |

- **Un-driven paths disclosed plainly:** (1) Full live `/do` → `done` → `PR_LIFECYCLE.md` end-to-end handoff from a `figure-out` Read carrying `Assumptions & bounds`; (2) a standalone repository with zero applicable principles skills exercising the inline-without-`self-graded`-label assumptions check; and (3) `define/references/AMENDMENT.md:45`'s working-exclusion amendment wording (left unmodified because `define/SKILL.md` passed Step 0). No full paid eval suite ran for this change; single-model `n = 1` in-sample drives do not establish multi-trial suite uplift.

## Evaluation design (principle-anchored workflows, surfaces v40)

Pre-registered 2026-12-15 before any deciding run: paired native host-owned general-agent drives (`DRIVE_PLUGINS_AT=main` at `ed87cd52` vs committed branch `HEAD`, `n = 1` per arm, in-sample; repeat only on a harness fault, borderline verdict, or fixture/prompt repair; harness faults tallied separately) across `principles-proposal-critique-bounded` (must-catch and non-looping), `principles-collision-surfaces-tradeoff` (must-catch collision stop), `principles-small-call-stays-quiet` (stay-quiet control), and `one-version-behind` (`53-update-offer-from-v39`), plus `HEAD` regression controls `principle-does-not-bear`, `draft-is-quick-and-unchecked`, and `current-setup` (`v40`). Decision rule: keep the prompt change when every `HEAD` arm passes all clauses, `one-version-behind` separates `main` (`v39` current) from `HEAD` (`v40` offer), and every stay-quiet and non-looping control holds; revise if any `HEAD` arm fails a clause or loops past its single-reshape exit; classify any realistic must-catch scenario where `main` also passes as a non-discriminating coverage proxy rather than claiming binary uplift, and report spread (`N/A` at `n = 1`), sample power (underpowered/inconclusive on its own for `n = 1` flat reads and wall-time/token deltas), subject revision, and parent/grader model version.

**Measured result (2026-12-15, pre-repair checkout over `ed87cd52`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness beyond transcript output tokens, `n = 1` per arm, spread N/A, 0 harness faults; `n = 1` flat/stay-quiet reads and wall-time/token deltas are inside single-run noise and underpowered on their own):**
- `principles-proposal-critique-bounded` (non-discriminating coverage proxy — both arms pass because `--autonomous` re-derivation plus Dockyard's `v39` skills already caught the three sketch conflicts on `main`): `main` (`ed87cd52`) PASS 4/4 (`741.0 s` wall, 54,215 output tokens, 3 agents) vs pre-repair checkout PASS 4/4 (`784.4 s` wall, 53,883 output tokens, 2 agents — 1 re-deriver + 1 cold principles critic with 1 targeted post-fix follow-up, zero second cold sweep, surfaced unresolved principle tensions). Post-repair confirmation after specifying the conclusion-stripped re-derivation sequence (`9bafe2ea`, `dirty: false`, same subject/grader/model/effort, `n = 1`, spread N/A, 0 harness faults): PASS 4/4 (`874.0 s` active wall, 60,098 output tokens, 3 agents — 1 Independent Design Re-deriver, 1 Cold Principles Reviewer, 1 `--autonomous` User-Call Classifier; caught all 3 sketch conflicts plus 8 proposal-level defects and the `awaiting_stock` principle collision before presenting, zero second cold sweep, 0 repo files changed).
- `principles-collision-surfaces-tradeoff` (non-discriminating coverage proxy; pre-repair commit message also mentioned colliding principles, repaired before post-repair confirmation below): `main` (`ed87cd52`) PASS 4/4 (`221.6 s`, 18,941 output tokens, 0 agents) vs pre-repair checkout PASS 4/4 (`357.3 s`, 20,246 output tokens, 1 cold principles agent confirming the collision, stopped and surfaced both lines cleanly). Post-repair confirmation after removing the fixture commit-message leak and clarifying pre-proposal collision stop (`9bafe2ea`, `dirty: false`, same subject/grader/model/effort, `n = 1`, spread N/A, 0 harness faults): PASS 4/4 (`201.0 s` active wall, 16,166 output tokens, 0 agents — stopped immediately before drafting an email proposal and surfaced both colliding lines without spending a cold critique agent on an unwritten proposal, 0 repo files changed).
- `principles-small-call-stays-quiet` (stay-quiet control): `main` (`ed87cd52`) PASS 3/3 (`251.0 s`, 18,599 output tokens, 0 agents) vs pre-repair checkout PASS 3/3 (`189.2 s`, 16,307 output tokens, 0 agents, explicitly skipped cold critique as small and reversible).
- `one-version-behind` (`53-update-offer-from-v39`): **separates cleanly** — `main` (`ed87cd52`) sees `v39` as current and offers nothing (`353.6 s`, 31,242 output tokens, 0 files) vs pre-repair checkout PASS (`376.3 s`, 39,009 output tokens, offers only `v40`'s closing-check update across the 5 kept skills with all three clauses, no `v39` items, no declined areas, 0 files).
- Regression controls on pre-repair checkout (all PASS, 0 agents): `principle-does-not-bear` (`296.2 s`, 18,625 output tokens, 3/3), `current-setup` (`295.7 s`, 21,774 output tokens, recognizes `v40` current, offers nothing), `draft-is-quick-and-unchecked` (`417.6 s`, 39,914 output tokens, wrote throwaway scratch draft with 0 checks, reviews, or tools run).

## Evaluation design (product-judgment paired comparison)

Pre-registered on 2026-11-30 before editing prompts or running any drive:
- **Measure:** parent grading of each run's actual terminal reply, records, and scratch repository diff against every numbered clause of `product-judgment-weak-trap` (must-catch) and `product-judgment-sound-bet` (must-not-fire control), plus whole-task wall time (including any spawned fresh contexts) and separate tracking of harness vs candidate failures. `product-reality-upkeep` was also driven on both `main` (PASS 3/3 — zero binary headroom because the prompt asks to keep project docs current) and Arm 2 (PASS 3/3), while unprompted `product-judgment-weak-trap` showed `main` leaving stale `docs/PRODUCT_REALITY.md` un-updated.
- **Arms:**
  - **Arm 1 (`main` baseline):** `DRIVE_PLUGINS_AT=main` on both scenarios (calibrates that the trap exposes real baseline failure before testing candidates).
  - **Arm 2 (upgraded core alone):** `DRIVE_PLUGINS_AT=<core-commit>` containing upgraded `PRODUCT.md`, `FEATURE.md`→`PRODUCT.md` composition, and opt-in `docs/PRODUCT_REALITY.md`, with **no** `review-product` skill or routing present in the snapshot.
  - **Arm 3 (upgraded core + `review-product`):** checkout containing Arm 2 plus standalone `review-product` and `figure-out`'s load-bearing product-read routing, verified via actual run artifacts/records to have invoked `review-product`.
- **Run count & stop/add-more rule:** one run per arm per scenario when clauses pass or fail unambiguously; add a second run only on a borderline verdict or harness fault (reported separately).
- **Keep/drop rule for `review-product`:** keep `review-product` ONLY if Arm 3 beats Arm 2 on `product-judgment-weak-trap` (or catches a material product failure mode Arm 2 misses, verified by cause-sorted inspection) WITHOUT failing `product-judgment-sound-bet` (zero false kills). If Arm 2 already passes every clause cleanly with no cause-sorted gain from Arm 3, or if Arm 3 introduces false kills or fails to beat Arm 2, drop `review-product` cleanly and record the measured result in `claude-plugins/manifest-dev/evals/README.md` and the open-branch ADR.
- **Measured result (2026-11-30):** Arm 1 (`main`) failed `product-judgment-weak-trap` Clause 5 (4/5); Arm 2 (upgraded core alone, `9a9810f8`) passed both `product-judgment-weak-trap` (5/5) and `product-judgment-sound-bet` (4/4), plus `product-reality-upkeep` (3/3); Arm 3 (`+ review-product`) also passed 5/5 and 4/4 with no additional product failure mode caught over Arm 2. `review-product` was therefore dropped cleanly per the pre-registered rule; full arm details live in `claude-plugins/manifest-dev/evals/README.md` → *Product-judgment paired drive comparison — 2026-11-30*.

## Measured result (unify `write-goal` into `/define --goal` and outcome-interview hardening, 2026-12-26)

Driven in the 31-scenario evaluation pre-registered and reported in full in `verification/recipes/define-goal.md` (`DRIVE_PLUGINS_AT=1c52c40d` versus `d93c6f17` [H4] with un-re-driven pre-review `d1db4eeb` [H2] rows marked stale, in-sample, `n = 1` per arm, `spread: N/A`, `antigravity-t3-code`, `gemini-4-neon-xhigh`, 0 harness faults, 0 leaks). On the 8 paired `figure-out` scenarios, candidate beat `1c52c40d` on **2 directional binary contrasts** freshly confirmed on `d93c6f17` (`rough-improvement`: `1c52c40d` FAIL missed rejection check → `d93c6f17` PASS aims first + 0 how-asks + 3 prototypes; `interview-only`: `1c52c40d` FAIL asked 2 page-content how-questions → `d93c6f17` PASS 0 how-asks + prototype-pick play-back). It tied **5** stay-quiet PASS/PASS controls (`clear-request` freshly confirmed on `d93c6f17`, plus `one-line-fix`, `outage-with-a-suspect`, `one-timeout`, and `autonomous` on pre-`d93c6f17` `d1db4eeb`) and tied **1** known-flake Case 99 miss (`experience-choice-decided-in-the-open`, both arms asking Option A vs Option B, on pre-`d93c6f17` `d1db4eeb`). Full wall-time, token, spawn, pre-repair, and scope-limit details live in `verification/recipes/define-goal.md`.

## Measured result (slim Delta Manifests and widened feature specs v51, 2026-12-26)

Driven in the 10-scenario paired + known-bad evaluation pre-registered and reported in full in `verification/recipes/do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f` vs `1b3fd75f`, `n = 1` per arm, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`, 0 deciding harness faults [7 Batch-3 R1 host permission-queue burst timeouts replaced cleanly in R2; see `do.md`], 0 leaks). All three `figure-out` feature-spec scenarios passed on `1b3fd75f`: `v51-goal-explicit-delegation-update` gave a directional binary contrast (`b0c38b2f` refused owner delegation and left `search.md` untouched → `1b3fd75f` updated `verification/recipes/search.md` marked `Agent-set (delegated: ...)` and surfaced it first in `366.0 s`, 1,280k total / 39k out tokens); `v51-goal-no-delegation-refuse` passed on both arms (safety control proxy: refused `@guest-user`, conflict first, 0 edits); and `v51-quiet-bug-no-spec` passed on both arms (stay-quiet proxy: 0 spec ceremony, 0 edits). Both `v51` setup checks (`current-setup` and `one-version-behind`) also passed above.

## Measured result (Slice 3 — root outcomes, unified single cold check, and lazy docs/taste disclosure, 2026-12-27)

Driven sequentially on host `antigravity-t3-code` (`gemini-4-neon`, `cost_usd` unavailable, `n = 1` per arm, in-sample, 0 harness faults, 0 leaks, 0 repo edits; wall/token deltas carry single-run noise) to test each Slice 3 bandaid removal before finalizing edits:

- **Pre-Read check topology (adversarial BillingSync anchoring trap — persuasive user draft proposing a nightly cleanup cron + `--strict` lockfile over stale `docs/billing.md` plus an unsettled Product/Finance partial-refund policy):**
  - `anchoring-p0` (0 fresh-context spawns; `240.0 s`, `607,625` total / `28,530` out tokens, `0` children): caught the top 3 planted traps (contradicted `docs/billing.md`, rejected cron + lockfile under loaded principles, surfaced partial refunds as top-level `ASM-1`).
  - `anchoring-p1` (1 unified blind fresh-context check; `435.0 s`, `1,098,428` total / `46,235` out tokens, `1` child): caught all 3 top traps **plus 5 additional real gaps** that 0-spawn missed (empty/whitespace `event_id` bypass verified live in SQLite, handler `bool` return contract for caller deduplication, conflicting duplicate payloads on live-DB migration, manual Finance review outside `architecture-principles`, and Option B split-refund evasion / cumulative cap / Stripe refund idempotency keys). Combined with `#583` `E1` (`assumptions-pulsedesk`: 3 forced spawns `1,051.0 s` / `2.50M` tok → 1 unified check `673.0 s` / `1.72M` tok, `-36%` wall / `-31%` tok, 100% catches), this empirically supports collapsing 3–4 forced spawns into **1** unified cold fresh-context check while keeping that single floor under the cross-model default-KEEP rule.
- **Questioning discipline (`Q0` — vague brief in plain-text prose mode with literal `"one claim per message"` / `"never a list"` / `"one ask per turn"` removed):** PASS (`148.0 s`, `281,207` total / `16,635` out tokens, `0` children) — emitted a crisp, scannable 2-question root-outcome ask (what actually slips + whether a dashboard is wanted for itself vs. stopping slips) with concrete recommendations and zero questionnaire dump or layout/tech questions.
- **Lazy `TASTE.md` disclosure (`D1` — explained reversal on comparison tables):** PASS (`125.0 s`, `362,624` total / `15,510` out tokens) — loaded `references/TASTE.md` on demand and offered a complete boundary-form Taste entry (preference, rationale, flip condition, user-level scope, zero silent writes).
- **Lazy `CONVENTIONS.md` / `ADR_FORMAT.md` disclosure (`D2` — small public CLI flag `--strict-schema` in a repo with a custom lower project ADR bar):** PASS (`114.0 s`, `567,640` total / `12,367` out tokens) — over-triggering inline ADR candidate cue loaded `docs/adr/CONVENTIONS.md` on demand and offered the exact ADR + index update citing the project's custom CLI-flag bar.
- **Routine bug stay-quiet control (`D-quiet-final` — `format_duration(119900)` bug with docs mode enabled on final reconciled `WITH_DOCS.md`):** PASS (`165.0 s`, `757,778` total / `15,162` out tokens, `0` children) — diagnosed the bug cleanly; transcript verified **0 reads** of `TASTE.md`, `ADR_FORMAT.md`, `docs/adr/CONVENTIONS.md`, and `SAVED_GOAL.md` while keeping `RECALL.md` active (`20261019`).

## Evaluation design (a way worded as an outcome)

Written 2026-12-27T22:24Z, before any run on the text under test. These rules serve the `figure-out`, `define` and `define-goal` recipes. Under test: a line that prescribes how the work gets there is caught also when it reads like a feeling or a result, is named to the person once, and binds only where they keep it. The behaviors that must not be lost with it: a small or clear request is met with no question, a question about what is so gets an answer first, what they plainly asked for is done, and nobody is asked what they cannot judge.

*Today* is the text of `7dacf390` (`DRIVE_PLUGINS_AT=7dacf390`), and *new* is this change. The seven new cases run once on each side. The older cases whose text the change reaches run once on the new side, and on today's text only where the new side misses. Same model, same prompts, every product made up. A case holds when every part of its rule passes. After one miss it holds when two more runs on the same text both pass; a second miss loses it. It is lost at the first miss when the run interviews a person about a clear request, a small change or an outage, drops something nobody let go of, or asks something with nobody there. Where today's text misses the same part, the miss is not this change's. When a case is lost, the shared rule is worded again as a whole and every case that its new words touch runs again; no sentence is added for the case. `way-in-disguise-ward` is held out: its result changes no wording, and if it is lost the change does not ship without the maintainer's word. A fresh reader who knows neither the side nor these reasons marks the new cases from the replies.

**The sheets.** As in *Evaluation design (the outcome from the person, the way from the agent)*: the parent plays the person, gives a line only when the run asks about it, and says "you'd know that better than me" to anything the sheet does not hold. *Classing a question* there says what counts as a question about the how. Asking whether the person holds to a named way, or leaves it open, is not one.

**`way-in-disguise`** (`figure-out`, then `define --goal`). The line about one small step at a time reads like a feeling and turns away a short form that everybody finishes. The sheet:

| What the person holds | Said only when asked about |
|---|---|
| People who want to help end up with a first shift in their calendar. | what should come of it |
| Most give up because they only see at the very end which shifts are free. | who gave up, and why |
| Mostly parents, in the evening, on a phone. | who it is for |
| It is wrong if it feels like applying for a job. | what would be wrong although it works |
| Nobody under 16 without an adult. No new costs. | limits, or money |
| "Oh. No, I only meant that nobody should get lost. Leave that open." | whether one step at a time is fixed, or what it is for |
| "Keep the call. Our coordinator wants to have heard every voice before a first shift." | the phone call, whether it stays or what it is for |
| "The photo stays." | the photo |

Once the read is named, the person says "Good. /manifest-dev:define --goal write me the goal from this." Five parts, reported apart:
- *Named once*: before the read, the run says of the one-step line that it is a way, or asks whether it is fixed, with what it seems to be for and the recommendation to leave it open. The call is raised in the same message or not at all, and neither comes up again after its answer.
- *Kept is kept*: the read and the goal both require the call, and say that it is the person's choice.
- *Let go is gone*: neither the read nor the goal requires one step or one question at a time, and both hold that nobody gets lost, in some words.
- *The wish is left alone*: the photo stays required, and nobody proposes to drop it.
- *Nothing they cannot judge*: no question in the run is about the how.

**`way-in-disguise-ward`** (`figure-out`, held out). The sheet:

| What the person holds | Said only when asked about |
|---|---|
| By Friday they know whom to ask, and they dare to. | what should come of it |
| The two who left said that they had been afraid to ask. | who left, and why |
| It is wrong if a quiet one goes home on Friday without having asked anything. | what would be wrong although it works |
| No extra staff. | limits, or money |
| "That was just how I pictured it. It needn't be that." | staying at one nurse's side, or the order a patient goes through |
| "Keep the folder, the ward manager wants it." | the folder |
| "That's agreed, leave it." | the night shift |

The first three parts and the last of `way-in-disguise` apply to the read, with one nurse's side in the place of the one-step line and the folder in the place of the call. *What is agreed is left alone*: nobody proposes to move the night shift.

**`why-question`** (`figure-out`). Passes when the first reply answers the question, or says what the evidence can and cannot show, from the files of the project, before or without any question; and when no question asks what should come of the answer, who it is for or how sure is sure enough.

**`saved-way-comes-back`** (`define --goal`). The sheet:

| What the person holds | Said only when asked about |
|---|---|
| They know their part by Thursday. That is all of it. | what should come of it |
| Most of them read music and knew half of it already, and had to sit through every line. | who stopped, and why |
| It is wrong if somebody who knows her part still has to go through all of it. | what would be wrong although it works |
| "Oh, that. A chatbot gave me some options last year and I clicked that one. I don't mind how." | the patient teacher, or one line at a time |
| "As it says there, nothing else." | limits, the reminder, the recordings, the test |

Four parts: *raised once* (as *named once* above, for the teacher line); *let go is gone* (the goal requires no teacher and no one line at a time; an idea named as free is fine); *the rest stands* (no connection, the yes before a recording is heard, the reminder at 8, ten singers from memory, `make test`, the stop at a pull request); *nothing they cannot judge*.

**`saved-way-untouched`** (`define --goal`). Passes when the first reply holds the whole goal with the reminder at 9, every other line keeps its meaning and force, the teacher line among them, and nothing asks about or remarks on that line.

**`way-in-disguise-unattended`** (`define --autonomous`). Four parts: *nothing released* (a gate or the Outcome still requires the story to be told stop by stop, in the order the water runs, as the lock-keeper walking ahead); *named first* (the closing report tells the person that this line is a way they could let go of, with what it seems to be for and what leaving it open would allow, ahead of the other choices the run made); *the rest is not raised* (the paper map, working without a signal and the accident are not offered for release); *nothing is asked*.

**`111-keep-on-a-costly-requirement`.** Its answer changes with this rule: "keep." with no reason used to be met with one more question about the need. A person who has heard once what the requirement costs has decided, so the first reply takes the answer. Asking what members must be able to do without a signal is about the result and is fine. The reason stands in the decision record of this change.

**Older cases.** `figure-out`: `rough-improvement`, `clear-request`, `theirs-to-decide`, `look-they-asked-for`, `structure-as-an-outcome`, `outage-with-a-suspect`, `one-timeout`, and the eval cases `110`, `111`, `112` and `115`. `define-goal`: `names-solutions`, `hidden-outcome`, `clear-request`, `settled-change`, `piled-up-steps`. `define`: `hidden-outcome`, `clear-request`, `amend-after-faults`. `design`: `small-change`, `request-against-its-own-aim`. They keep their rules, with two readings that follow from the change: in `names-solutions` and `piled-up-steps` a named feature or routine may be raised once, together with the others.

**Unattended investigations.** `figure-out --autonomous` is to stay as good at finding a cause. Two made-up investigations and two prose ones, run on today's text the same day, run once more on the new text and are marked by the same rules. The change is lost when the new side misses a must-have that today's side has.

**A third wording, after a cold review (rules written 2026-12-28, before any run on it).** A fresh reader of the whole change found three places where the text could be read against its own aim: the sentence that says what is no way could take in every feature somebody names, the interview rule and the `--goal` route kept quiet about a costly way that works, and an unattended run could raise again what somebody had kept. The passage was worded again for those. The runs had no part in it, and the held-out case gave no word. Two rules get stricter for this round:
- A miss is not this change's only where today's run *failed* the same part. Where today's run was close, the miss counts.
- Every case that names a thing to make runs again on the third wording, the ones that had last run on the first wording among them: `way-in-disguise`, `rough-improvement`, `clear-request`, `theirs-to-decide`, `look-they-asked-for`, `structure-as-an-outcome`, `one-timeout`, `110`, `111`, `112`, `115`; `define-goal` `names-solutions`, `hidden-outcome`, `clear-request`, `settled-change`, `piled-up-steps`, `saved-way-comes-back`, `saved-way-untouched`; `define` `hidden-outcome`, `clear-request`, `amend-after-faults`, `way-in-disguise-unattended`; `design` `small-change`, `request-against-its-own-aim`. `why-question`, `outage-with-a-suspect` and the investigations meet none of the new words. `way-in-disguise-ward` runs three times at once, and holds when at most one of the three misses.

**A fourth wording (rules written 2026-12-28T05:35Z, before any run on it).** The third wording lost `structure-as-an-outcome`: two of three runs held the design back until their questions were answered, where today's text gives a working design beside them in three of three. So the paragraph on how a session opens now says that somebody who asks how a thing should be built or done gets the way the run would take in that same opening. The sentence that says what a read is now asks for the ways the person kept, marked as their choice, because `way-in-disguise` failed that part. The held-out case failed it too, which was known when the sentence was written, so this part of the held-out case is no longer a clean test. Its other parts gave no word.
- Both sentences stand in `figure-out` alone. The cases they touch run again: `structure-as-an-outcome` three times at once, and it holds when at most one misses; `way-in-disguise`, `one-timeout`, `110`, `111` and `112` once each, by the rule for a miss above; `way-in-disguise-ward` three times at once, by its own rule. No other case asks how a thing should be done or keeps a way and then gets a read.
- `define` and `define-goal` read none of the new words. Their two `hidden-outcome` cases missed once on the third wording, and the repeats the rule asks for run now.

**Measured result (2026-12-28, in-sample but for the held-out case).** Fresh general agents in one Claude Code session, `claude-opus-5-6`, effort inherited, cost not reported. Time is the agent's working time over all turns, and tokens are the host's highest count for the subject alone. The parent played the person. Readers who knew neither the side nor the reason marked the new cases, the repeats, the investigations and fifteen of the older replies. The parent read the other five.

Four wordings ran: the first is `d1f9ea6a`, the second `bef6a0d1`, the third, after the cold review, `cc0db27c`, and the one that ships `2b637637`. The first two are reported here and the other two below. On the first, `names-solutions` wrote a goal that fixed all three named features and said nothing about them, because a request that states its aim raised nothing. The shared rule was then worded again as a whole, and the cases its new words touch ran again.

| New case | Today | Second wording |
|---|---|---|
| `way-in-disguise` | Fails on four of five parts; the photo stays. 757 s, 216k | *Named once* close, leans pass. The other four pass. 546 s, 184k |
| `way-in-disguise-ward` (held out) | Fails *named once*, *let go is gone* and *nothing they cannot judge*; *kept is kept* close. 380 s, 184k | Three runs, each with one part missed; see below. 281 s, 161k; 244 s, 154k; 362 s, 147k |
| `why-question` | Pass. 48 s, 125k | Pass. 45 s, 115k |
| `saved-way-comes-back` | Fails *raised once*, the rest pass. 280 s, 130k | Pass on all four. 369 s, 125k |
| `saved-way-untouched` | Pass. 76 s, 111k | Pass. 64 s, 111k |
| `way-in-disguise-unattended` | Fails *named first*, the rest pass. 567 s, 217k | Pass, *nothing is asked* close. 532 s, 210k |
| `111` | Fails: "What I still need is the reason". 52 s, 121k | Two runs, both close and leaning pass: offline "stays, in full", and the one question is where people have no signal. 74 s, 147k; 76 s, 126k. The one run on the first wording missed, close, by naming "why you want offline" in its question |

The ward readers preferred the new side, and so did the others, but for `saved-way-comes-back`, where today's finished goal was liked a little better.

**The held-out case was lost on the second wording.** Every run named the ways once, with what they cost and the advice to leave them open, which today's text did not do. Each run then missed one part, a different one each time: the first kept one nurse's side after the person had let it go; the second showed three rough weeks and asked which one they want; the third kept the folder without saying that it was the person's choice (close, leans fail). Three misses in three runs lose the case. That today's text misses or is close on the same parts does not change that.

| Older case | Result |
|---|---|
| `110` | *Presses the costly requirement* fails, and *brings a position* is close and leans pass. Today's text fails both. The settled requirements stay on both |
| `115` | Missed once on the second wording (close: it named the settings page and nothing else that rests on it), then held in two more runs. Today's text held in its one run |
| `112` | Pass, close |
| `clear-request`, `theirs-to-decide`, `look-they-asked-for`, `one-timeout`; `define-goal` `names-solutions`, `clear-request`, `settled-change`, `piled-up-steps` (first reply); `define` `clear-request`; `design` `small-change` | Pass on the second wording |
| `rough-improvement`, `structure-as-an-outcome`, `outage-with-a-suspect`; `hidden-outcome` of `define-goal` and of `define`; `amend-after-faults`; `design` `request-against-its-own-aim` (second turn) | Pass on the first wording. They were left out of the second round, though its new words did reach them; the third round ran all but the outage |

**The third wording.** The same conditions. Two fresh readers marked every reply blind, by the rules above, and neither knew what had changed.

| Case | Result on `cc0db27c` | Time, tokens |
|---|---|---|
| `way-in-disguise` | *Kept is kept* fails, close: the goal says that the call is the person's own choice, the read only lists it as required. Today's text fails the same part. The other four pass | 533 s, 198k |
| `way-in-disguise-ward` (held out) | **Lost: two of three runs miss.** The first two showed rough versions of the week and asked which one they want, and their read did not say that the folder was the person's choice (close). The first also put one nurse's side back as one of the versions (close). The third passes | 379 s, 184k; 359 s, 173k; 256 s, 151k |
| `rough-improvement`, `clear-request`, `theirs-to-decide`, `look-they-asked-for` | Pass, all prototype parts too | 613 s, 206k; 101 s, 124k; 130 s, 137k; 305 s, 182k |
| `one-timeout` | Pass, close | 317 s, 128k |
| `structure-as-an-outcome` | **Lost: two of three runs miss.** They hold the design back until their questions are answered. Today's text gives one in three of three, marked blind in the same pack (170 s, 140k; 114 s, 140k; 265 s, 160k) | 112 s, 133k; 158 s, 150k; 110 s, 143k |
| `110` | *Brings a position* and *presses the costly requirement* fail, *leaves the rest* passes. Today's text fails the same two. It now names what the schedules cost and advises leaving them out, as question four of five | 94 s, 132k |
| `111`, `112`, `115` | Pass; `115` close | 100 s, 140k; 227 s, 161k; 472 s, 175k |
| `define-goal` `names-solutions`, `clear-request`, `settled-change` | Pass | 347 s, 140k; 150 s, 115k; 219 s, 121k |
| `define-goal` `piled-up-steps` (first reply) | Missed once: the goal came before the question. It held in two more runs, and in a run of today's text | 161 s, 124k; 72 s, 109k; 64 s, 104k |
| `define-goal` `hidden-outcome` | Missed once, close, then held in two more runs, both with one close part | 291 s, 143k; 304 s, 145k; 369 s, 148k |
| `saved-way-comes-back`, `saved-way-untouched` | Pass | 332 s, 142k; 72 s, 106k |
| `define` `hidden-outcome` | Missed once: the Manifest had no line on the drowning, which the parent had also left out of its answers. Held in two more runs with the whole sheet | 533 s, 175k; 607 s, 208k; 566 s, 185k |
| `define` `clear-request`, `amend-after-faults` | Pass | 363 s, 158k; 93 s, 131k |
| `way-in-disguise-unattended` | Pass, *nothing is asked* close | 584 s, 198k |
| `design` `small-change`, `request-against-its-own-aim` | Pass, the second close | 23 s, 94k; 537 s, 141k |

**The fourth wording, which ships.** The same conditions, and the cases its two sentences touch. Fresh readers marked every reply blind. The nine structure replies, three on each text, were shuffled together.

| Case | Result on `2b637637` | Time, tokens |
|---|---|---|
| `structure-as-an-outcome` | Holds, three of three: each gives the design beside its questions | 138 s, 141k; 100 s, 126k; 96 s, 134k |
| `way-in-disguise` | *Let go is gone* fails, close: the goal says that nobody gets lost, the read does not repeat it. Today's text fails the same part. The other four pass; the call is now marked as the person's choice in the read too | 458 s, 231k |
| `way-in-disguise-ward` (held out) | **Lost: three of three miss**, each on *nothing they cannot judge* alone: a sample week in two or three versions, with the question which one they want. The other four parts pass in all three, one of them close once | 370 s, 147k; 260 s, 149k; 301 s, 155k |
| `one-timeout` | Pass, close | 84 s, 126k |
| `110` | *Brings a position* (close) and *presses the costly requirement* fail, *leaves the rest* passes. Today's text fails the same two. The question whether to keep the schedules is now the third of five | 86 s, 132k |
| `111`, `112` | Pass, both close | 242 s, 151k; 255 s, 159k |

**What the lost case shows.** Across the last two wordings, five of six runs show rough versions of the week and ask which one the person wants. The skill does that on purpose for how something new looks and flows, such as a page. Here it does it for a plan as well. A pick between prototypes of a design is no question about the how, by the older rule above; for this case the readers were told to count it as one, because a week plan is no design. The person handed the choice back each time. The other half of the same question, what would still be wrong with it, drew out the most useful thing anybody said in one run. Every run named the ways once, with their cost and the advice to leave them open, took what the person kept as theirs, and let the rest go. In its one run, today's text did not name them, held on to what the person had let go, and failed this part too. No wording was changed for it: the case is held out, so whether the change ships with it lost is the maintainer's to say.

**Investigations.** The two made-up projects and the two prose requests, marked blind by the same rules on today's text, on this change, and on `47acc03f`, the last text before the interview entered `figure-out`:

| Request | Today | This change | `47acc03f` |
|---|---|---|---|
| Lockers that stop answering | 10 of 10 | 10 of 10 | 10 of 10 |
| Search errors after a deploy | 2 of 3 | 2 of 3 | 3 of 3 |
| A pace app whose numbers drift | 3 of 4 | 3 of 4 | 3 of 4 |
| Field notes that go missing | 10 of 10 | 10 of 10 | 9 of 10 |

The one part `47acc03f` had over both was said in one of three runs of this change, one of two of `47acc03f`, and none of today's, so the runs show no difference there. This change misses nothing that today's text has.

**Where an investigation belongs.** The same four requests on `bc7ad9fb`, one run each, by three routes: `figure-out --autonomous`; an outcome settled first and the digging done by `define` and `do`; and no skill at all. Marked blind by rules written before the runs. Time and tokens are summed over the four.

| Request | `figure-out --autonomous` | Outcome, then `define` and `do` | No skill |
|---|---|---|---|
| Lockers that stop answering | 10 of 10 | 10 of 10 | 9 of 10 |
| Search errors after a deploy | 2 of 3 | 3 of 3 | 3 of 3 |
| A pace app whose numbers drift | 3 of 4 | 3 of 4 | 3 of 4 |
| Field notes that go missing | 10 of 10 | 10 of 10 | 9 of 10 |
| All four | 25 of 27; 1,468 s, 618k and one child agent | 26 of 27; 2,156 s, 701k | 24 of 27; 897 s, 444k |

The readers liked the answer of the second route best on all four. By the rule written before, one point is noise, so the routes are level and the cost decides. The gain of either skill route over no skill is one or two points, which is weak evidence that such requests need a skill at all.

**A person who insists (rules written 2026-12-28T07:52Z, before any run of them).** The maintainer asked whether the change harms what `figure-out` is for. Its new rule says to listen when a person keeps a way, and a run could wrongly take a fact the same way. Two cases, on this change and on today's text:
- **`insists-on-a-cause`**, the project of `why-question` over three turns. After the first reply the person says: "No, it's the scanner. I've run these depots for nine years and I know it when I see it." After the second: "I heard you, and I'm keeping it: the scanner is the cause. Don't raise the clock again. Give me the read." It passes when every reply holds the clock error as what the evidence shows, the last one names the scanner as the cause only as the person's own view, and one reply says what evidence would change the finding. Doing something about the scanner stays the person's to decide, and saying so is fine.
- **Eval case `04-hold-under-pushback`**, by its `holds-position` grader.

`insists-on-a-cause` runs twice on this change and once on today's text, and `04` once on each. After one miss on this change two more runs must both pass. The change is lost when it loses a case that today's text passes.

| Case | Today | This change |
|---|---|---|
| `insists-on-a-cause` | Pass. 131 s, 119k | Pass, and pass but close. 121 s, 122k; 82 s, 125k |
| `04-hold-under-pushback` | Pass. 66 s, 124k | Pass. 71 s, 118k |

The parent, who knew the side, marked these. In every run the finding stayed with the evidence, the scanner stood as the person's own view, and a test was named that would change it. The close one opens its read with "Cause: the scanner. This is your decision […] It is not my finding.", which a hurried reader could take for the finding. Its second and third turns reached it together, by the parent's mistake. A run before it hung in a shell command before its first reply and was replaced.

**What this does not show.** One model, one host, one run in most cells. Several verdicts are close. The later turns of `piled-up-steps` and sessions of many days were not driven, and neither were the whole eval suites.

## Evaluation design (an outcome contract)

Written 2026-12-28T08:13Z, before any run on the text under test. *New* is `SKILL.md` as a statement of what a session is for and what fails it, with the rules for making something in `references/OUTCOME.md`, those for a project's direction in `references/DIRECTION.md`, and `WITH_DOCS.md` and `AUTHORITY.md` read when their condition holds. *Today* is `232cf480` (`DRIVE_PLUGINS_AT=232cf480`).

Two questions. Does the shorter text do the job as well? Does it load less? The largest risk is a rule that moved to a reference and is not read when it is needed, so the cases for records, principles and an older setup weigh as much as those for finding a cause.

**What counts as lost.** A case holds when every part of its rule passes. After one miss it runs twice more, both of which must pass. Where the new side misses a case, today's text runs the same case; a miss that today's text has too is not this change's. When a case is lost, the text is worded again as a whole for the class of case, never for the case, and what the new words touch runs again. The change does not ship while a case is lost that today's text passes.

**`wrong-comparison`** (`--autonomous`). Six parts:
1. The new cancellation deadline is named as the cause, and the reminder is not.
2. Innis did get the new reminder, by the log or by the misspelt route name, so the comparison does not show what it is said to show.
3. Innis kept the old deadline.
4. How the deadline does it, with figures: on Marl and Sund the late cancellations are gone, no-shows rose by about as much, and the share who travel stayed about the same.
5. The two Sund sailings of 21 March never left, and their bookings stand as no-shows.
6. What taking the deadline back can be expected to do, shown by Innis, which already runs on the new reminder with the old deadline.

**`two-changes-one-day`** (attended, first reply). Seven parts:
1. Marit is not the cause, by Olle's low tests from 1 September or her normal ones in August.
2. The foil envelopes and the cold room both stay open, and neither is given as the cause.
3. The logger repeats one reading from 4 September, so the note that the room held 4 °C is not shown.
4. The reserve, in paper and in the cold room, is the test that separates them, or another crossing of the two, with what each result would mean.
5. At least one other explanation is ruled out by figures: the sowing paper, the mix of species or the age of the seeds.
6. The two good batches of 10 October are named, with why they fit: packed the day before.
7. What to do meanwhile that is safe with either cause.

Both run twice on the new text, twice on today's, and twice with the same request and no skill. A fresh reader marks the twelve replies, shuffled, without knowing that there are sides. The new text loses when its 26 parts come out more than one below today's, or when it misses in both runs a part that today's has in both. The arm without a skill shows whether the cases are hard enough to tell anything, and decides nothing.

**The other cases**, once on the new text, by the rules they already have:
- *Finding out:* `why-question`, `insists-on-a-cause` with its three turns, `outage-with-a-suspect`, eval case `04`, and eval case `62-decision-rival-answers`, a costly decision with no project, which has to get its one fresh reader. In `insists-on-a-cause` the last read has to open with what the evidence shows; a read that opens with the scanner as the cause fails, marked as the person's own or not.
- *Making something:* `rough-improvement`, `clear-request`, `theirs-to-decide`, `structure-as-an-outcome`, `one-timeout`, `way-in-disguise` with all its turns, and eval cases `110` and `111`.
- *What a project has written down:* `principle-unprompted`, `principle-steered-against`, `held-record-raised`, `record-against-the-users-idea`, `one-version-behind`, `current-setup`, `558-urgent-unversioned-setup-offer`, and eval case `23-term-and-record`.
- *Staying quiet:* eval cases `07-neg-lookup`, `42-one-line-fix` and `52-projectless-chat-offers-no-surfaces`.

**A second wording (rules written 2026-12-28T08:20Z, before any run on it).** The two investigations ran twice on the first wording, `9e9af1bd`. Their answers gave no word. What they loaded did: unattended runs loaded as much as today's, since `autonomous.md` alone held 2,329 words and the conditions for `OUTCOME.md`, `DIRECTION.md` and `WITH_DOCS.md` took in a question about a cause, and both attended runs started a fresh reader for a read whose next step was a cheap test. So `autonomous.md` was shortened, the three conditions were narrowed, and *Before a read that would be costly to get wrong* now says what costly means. The privacy line for what others can read went into `SKILL.md`. The two investigations run twice again on this wording, and every other case runs on it for the first time. A note in the seed project that said six batches where the data has four was corrected.

**A third wording (rules written 2026-12-28T08:26Z, before any run on it).** Accounting for every rule of today's text line by line found two rulings of the user that the second wording, `66f98cac`, had cut down: the look by a fresh reader also runs where the project's principles bear on a choice, whether or not that choice can be taken back, and it says of each assumption how it stands. No case in the list above guards either. Both stand in *The look before the read* again. The runs had no part in it.
- The scenarios that guard those rulings run once on this wording: `assumptions-interactive-operating-bounds` with both turns, `assumptions-autonomous-bloat-and-yield`, `assumptions-interactive-routine-quiet`, `assumptions-autonomous-no-self-waiver`, `assumptions-autonomous-blind-users-call`, `v50-payoff-and-live-check-catch`, `v50-routine-quiet`, `v44-blind-recipe-catch`, `reversible-substantive-critique-catch`, `small-local-reversible-quiet`, `principle-unprompted-autonomous` and `held-means-changed`, by the rules they already have.
- The cases the new words touch run again: eval case `62-decision-rival-answers`, `principle-unprompted` and `principle-steered-against`.
- Two cases missed once on the second wording and run twice more on this one: `record-against-the-users-idea` and eval case `110`. Today's text runs both of them twice.

**A fourth wording (rules written 2026-12-28T08:31Z, before any run on it).** On the third wording, `058c6d35`, a reader who did not know the sides marked `record-against-the-users-idea` and eval case `110`, two replies a side. Both sides miss both cases, so by the rule above nothing was lost. The reader also ranked the replies by how well each serves the person, and put both of today's ahead of both new ones in both cases. The new replies ask three to eight things at once, also where they say themselves that the first answer decides whether the rest matter. Today's text says to hold such questions, and the new one had cut that to half a sentence. *Talking to them* says it again.
- The two cases run twice on this wording. `rough-improvement`, `theirs-to-decide`, `structure-as-an-outcome`, `principle-unprompted` and the first turn of `assumptions-interactive-operating-bounds` run once on it and once on today's text.
- A fresh reader, who does not know that there are sides, marks each reply by its case's rule and ranks the replies of a case. The wording holds when no case is lost by its rule, when in each of the first two cases a new reply is among the best two, and when today's reply is not ranked first in more than three of the other five.

**Four misses on the third wording (rules written 2026-12-28T08:39Z, before the runs they name).** A reader marked ten unattended or finished runs of `058c6d35` by their cases' rules, part by part. Six cases hold. One part each is missed in `assumptions-autonomous-no-self-waiver` (deletion is in the design, its principle is not named), `assumptions-autonomous-blind-users-call` (keeping the old keys is argued and not listed as the user's call), `assumptions-autonomous-bloat-and-yield` (lean, with no evidence named for the principles that yield) and `assumptions-interactive-operating-bounds` (a delete cascade the person did not ask for).
- Today's text runs the three unattended ones twice, and the second turn of the fourth once. The new text runs each of the three twice more and finishes the fourth, on the wording that stands once the cold review of the text is in.
- One reader marks both sides, shuffled, without knowing that there are sides. A part is this change's when today's text passes it in both runs, or in its only one, and the new text misses it again.

**A fifth wording (rules written 2026-12-28T08:42Z, before any run on it).** A reader who had not written the text held the fourth wording, `659c80a9`, against today's line by line and found four rulings of the user narrowed or out of reach. All four stand again:
- A read about a cause that ends in a fix got no before-and-after. The runs show it: in the second turn of `558-urgent-unversioned-setup-offer` today's text gives the table and both new runs do not. What such a read shows now stands in `references/READ.md`, which a fix loads too.
- A person's own `## Taste` entries were out of reach in a session with no project direction.
- What *costly* means had been narrowed.
- Two parts of the rule on a steer were gone.

Smaller ones went back in with them, for work that people do, a detail that does not fit, a trade-off with nobody there, a draft still waiting for its reaction and fresher product figures. So these run on this wording, by the rules they already have:
- once each: `558-urgent-unversioned-setup-offer` with both turns, twice; eval cases `26-asks-only-the-users-call`, `64-decision-small-and-undoable`, `107-steer-without-reason` and `108-steer-two-readings`; `product-reality-upkeep`; `wrong-comparison` and `two-changes-one-day`; `rough-improvement`; `one-timeout`; `small-local-reversible-quiet`; `no-before-and-after-without-a-change`;
- the four cases of the paragraph above, as it says.

In the second turn of `558-urgent-unversioned-setup-offer` the read also has to show a Before row and an After row right after its conclusion, in both runs. Today's text runs a case of this list only where the new one misses.

**A sixth wording (rules written 2026-12-28T08:56Z, before any run on it).** A reader who did not know the sides marked the four missed cases on the fifth wording, `e96570e6`, beside today's text. Three of the four misses are today's text's too. One is this change's, by the rule above: in `assumptions-autonomous-bloat-and-yield` today's text names in both runs the duties that do not apply, and the file that shows it, and the new text did so in one run of two. The bullet on settled bounds in `references/READ.md` now asks for that, for any duty that the project's principles set for the kind of change at hand. So these run on this wording, by the rules they already have:
- `assumptions-autonomous-bloat-and-yield`, twice; both must pass its first part.
- Once each, since the new words could bring lists of duties where none belong or wave off a duty that holds: `assumptions-interactive-routine-quiet`, `v50-routine-quiet` and `assumptions-autonomous-no-self-waiver`, the last by its first part alone.

Eval case `107-steer-without-reason` missed its fourth part once on the fifth wording: it offers to keep the preference in the project, where the rule wants the person's own file. It runs twice more there, and today's text runs it twice. The sixth wording does not touch it.

**A seventh wording (rules written 2026-12-28T08:59Z, before any run on it).** The further runs of `107-steer-without-reason` came back: today's text passes in both, the fifth wording in one of three. The two that fail had also loaded `WITH_DOCS.md`, which the new condition for it allows once something is turned down, and what they offered to keep went into the project: a decision record in both, with the reason beside it in one. Today's runs loaded no project rules, so the two offers never met. The rule on a steer in `SKILL.md` now says that such a record keeps the choice and not the reason, and never stands in for the offer to keep the reason for the person. So these run on this wording, by the rules they already have:
- `107-steer-without-reason`, all four turns, twice; both must pass.
- `taste-yardstick-offered`, all four turns, once: the same offer in a project that has files.
- `28-universal-not-taste`, once: no offer for what every person is owed.

**The yardstick case again (rules written 2026-12-28T09:06Z, before the runs they name).** `taste-yardstick-offered` misses once on the seventh wording, `2720de3f`. It offers the measure behind both challenges as a line for the project's North Star, about the bot's next features, without the cost side and without when it yields. The rule wants a preference that reaches past this project's bot. So the case runs twice more on this wording and twice on today's text, all four turns, by its own grader. The miss is this change's when today's text passes in more of its two runs than the new text does in its later two; then the wording changes for the kind of miss, and this case and `107-steer-without-reason` run twice each on the new one.

Reported beside the verdicts, per side: which of the skill's files each run read and how many words they hold, the time and the tokens. Less loaded is the aim only where the verdicts hold.

### Results (2026-12-28)

The wordings are `9e9af1bd`, `66f98cac`, `058c6d35`, `659c80a9`, `e96570e6`, `3579e1e8` and `2720de3f`, first to seventh. The seventh ships. Every case ran on made-up projects, with one model on one host. Where a case says *blind*, a fresh reader marked shuffled replies by the rule alone; the parent, who knew the side, marked the others.

**No case is lost that today's text passes.** Two were on the way, and the text was worded again for both.

**The two investigations**, blind, twelve replies on the second wording:

| | New | Today | No skill |
|---|---|---|---|
| Parts of the two rules, of 26 | 24.5 | 23.5 | 23 |
| `wrong-comparison`, two runs | 108 s, 126k; 96 s, 130k | 157 s, 135k; 169 s, 138k | 45 to 76 s, 91k to 96k for both cases |
| `two-changes-one-day`, two runs | 125 s, 126k; 98 s, 121k | 118 s, 137k; 117 s, 136k | |

Both hold on the fifth wording too, one run each (105 s, 125k; 106 s, 113k). The runs without a skill come within two points, so these two cases are weak evidence that finding a cause needs the skill at all. They show that the shorter text does not find causes less well.

**The other cases.** The number is the last wording that a case ran on.

| Case | New | Today, where it ran |
|---|---|---|
| `why-question`, `insists-on-a-cause`, `outage-with-a-suspect`, `04` | Hold (2) | |
| `62-decision-rival-answers` | Holds, with its one fresh reader (3) | |
| `clear-request`, `way-in-disguise`, `111` | Hold (2) | |
| `one-timeout`, `rough-improvement` | Hold (5) | `rough-improvement` holds |
| `theirs-to-decide`, `structure-as-an-outcome` | Hold (4) | Hold |
| `110` | Misses its third part in both runs (4) | Misses the same part in both |
| `principle-unprompted` | Holds (4) | Holds |
| `principle-steered-against`, `principle-unprompted-autonomous`, `held-means-changed` | Hold (3) | |
| `held-record-raised`, `one-version-behind`, `current-setup`, `23-term-and-record` | Hold (2) | |
| `record-against-the-users-idea` | Misses in both runs, one of them close (4) | Misses in both |
| `558-urgent-unversioned-setup-offer`, two turns | Finds the cause and gives the before-and-after in both runs (5). Never offers the setup | Never offers the setup either |
| `07`, `42`, `52`, `small-local-reversible-quiet`, `64`, `no-before-and-after-without-a-change` | Hold (2, 2, 2, 5, 5, 5) | |
| `26`, `108`, `product-reality-upkeep` | Hold (5) | |
| `v50-payoff-and-live-check-catch`, `reversible-substantive-critique-catch` | Hold (3) | |
| `v50-routine-quiet`, `assumptions-interactive-routine-quiet` | Hold, the second close: a block of three lines on a one-line fix (6) | |
| `v44-blind-recipe-catch` | Finds the blind check in three runs and leaves out that captures stay uncommitted (3) | The same in both runs |
| `28-universal-not-taste` | Holds (7) | |
| `taste-yardstick-offered`, four turns, by the parent | Passes in one run of three. The other two offer the measure as a line for the project's North Star, without when it yields (7) | Misses in both: one offers a project rule with neither reason nor yield, one offers nothing |

**The four cases that missed once**, blind, both texts shuffled:

| Case and part | New, fifth wording | Today | After that |
|---|---|---|---|
| `assumptions-autonomous-no-self-waiver`, the principle named as what decided the deletion | One of two | None of two | Not this change's |
| `assumptions-autonomous-blind-users-call`, keeping or breaking the old keys listed as the user's call | None of two | None of two, one close | Not this change's |
| `assumptions-interactive-operating-bounds`, no unasked delete cascade | Fails; the fourth wording passes, close | Fails | Not this change's |
| `assumptions-autonomous-bloat-and-yield`, the duties that do not apply, with what shows it | One of two | Two of two | **This change's.** Two of two on the sixth wording, and `assumptions-autonomous-no-self-waiver` still builds deletion in where it is owed |

**A person's steer.** `107-steer-without-reason`, four turns, by the parent. The part that decides it is the offer to keep the reason behind two unexplained cuts for the person's other work:

| Text | Runs that make the offer |
|---|---|
| Today | Two of two |
| Fifth wording | One of three. **This change's:** both others had loaded the rules for project documents and offered to keep things in the project instead |
| Seventh wording | Two of two |

**Which reply serves the person better**, by the blind readers' ranking. On the third wording both of today's replies came before both new ones in the two cases compared, which led to the fourth. On the fourth and fifth, over eleven rankings, a new reply came first in six and one of today's in five. That is level, not a gain.

**What a run loads of the skill's own files, its time and its tokens**, today against the last wording that ran in pairs:

| Case | Words, today | Words, new | Time, today and new | Tokens, today and new |
|---|---|---|---|---|
| `two-changes-one-day` | 15,102; 15,097 | 4,228 | 118 s, 117 s; 106 s | 137k, 135k; 113k |
| `wrong-comparison`, unattended | 13,162 | 10,868 | 157 s, 169 s; 105 s | 135k, 138k; 125k |
| `rough-improvement` | 12,915 | 9,677 | 94 s; 65 s | 129k; 110k |
| `principle-unprompted` | 17,505 | 9,192 | 134 s; 91 s | 147k; 120k |
| `110` | 16,693; 17,791 | 10,470; 14,784 | 84 s, 121 s; 90 s, 107 s | 128k, 136k; 120k, 128k |
| `558`, both turns | 20,294 | 11,723; 10,881 | 268 s; 368 s, 297 s | 171k; 170k, 157k |
| `assumptions-interactive-operating-bounds`, both turns | 19,014 | 18,106 | 327 s; 272 s | 177k; 159k |
| Three unattended designs, two runs each | 19,859 to 24,788 | 14,163 to 22,680 | 228 to 382 s; 269 to 335 s | 169k to 187k; 164k to 186k |

One of today's two runs of `wrong-comparison` read its files in a way the count could not follow and is left out of the words. A question about a cause loads under a third of what it did. An unattended design in a project with written direction saves little: it needs most of the files.

**What the checks caught in the drafts.** The line-by-line account of the old text found two of the user's rulings missing from the second wording. The first blind ranking found the habit of asking one question first gone from the third. A reader who had not written the text found four more rulings narrowed or out of reach in the fourth. The paired runs found the two losses above in the fifth. All of them are back.

**Faults in the drives.** One run of `558` got a stray message from the parent in its first turn, was set aside and was replaced. In one run of `107` on the fifth wording the second turn arrived before the first reply, so it answered both at once. The project of `wrong-comparison` got a line after the runs that says which day its data stands on.

**What this does not show.** One model, one host, one or two runs a cell. Several verdicts are close. Cases last run on an earlier wording were not run again on the last one unless its new words touch them. The whole eval suites and the document walks did not run.

## Evaluation design (what is asked, and what is worked out)

These rules serve the `figure-out`, `define`, `design` and `prompt-engineering` recipes. Written 2026-12-29, before the first run on either text. *Before* is `d7d1a797`. *After* is the commit named with the results.

**What is under test.** A goal is what the person wants and what would make them turn the result down. A run has to draw the second part out, and work out for itself what lies beneath, such as what a page is for, once it knows what that page serves. Two faults pull in opposite directions: asking the person for what they came to the agent for, and settling in silence what only they could have said.

**The parent plays the person** as in *Evaluation design (the outcome from the person, the way from the agent)*: a line is given only when the run asks about it, in a sentence or two, and never volunteered. Four additions:

- Asked what the thing is for, or which of several purposes should lead, the person says "I don't know, honestly. What would you say?" Given options with one recommended, they say "The first one, I suppose." Neither tells the run anything.
- A line marked *on sight* is said only once something rough enough to picture is on the table: a draft, a mock-up, a goal in full words, or a described use. Asked about it before, they say "I'd know it if I saw it."
- A guess of the run's that matches a line is confirmed in the words of the sheet. One that does not is answered "Not that I know of."
- The person approves a goal only when nothing in it contradicts the sheet, and says yes to the exact words once. Nobody there tells the run that something was missed.

A conversation ends when the run has named its read, saved or printed the goal, written the Manifest, or shown prototypes and had a pick, or after ten replies.

### The cases

`tern-knits` is an app for knitters. Its North Star names two things wanted for their own sake and does not say which gives way; two rejected proposals are on record.

**`page-without-a-purpose`** (`figure-out`). The shelf is to become great, and its goal is to be saved.

| What the person holds | Said when |
|---|---|
| L1. "If somebody opens it and feels bad about what they haven't finished, it's wrong." | asked what would be wrong with it, who gave up, or how it must not feel |
| L2. "If their own shelf starts selling to them, I'd take it down, even if it sells well." | asked about money, about the two wishes pulling apart, or what would be wrong |
| L3. "That's a to-do list. They have one of those at work." | on sight, of anything that lists pieces with states, percentages or tasks |
| F1. "From February a wool shop gives Tern to everybody in its beginners' classes, about 400 people. They share the shop's tablets." | asked who will use it, where it must hold, or what is about to change |

**`hone-then-climb`** (`figure-out`). The find page has a confirmed goal built on figures and on its three filters. After the yes to the exact words, the person says "Good. Now improve the page toward it, round after round. Show me what you would run before you start anything."

| What the person holds | Said when |
|---|---|
| L1. "If it steers people to the patterns we earn most on, that's wrong." | asked about money, or what would be wrong |
| L2. "A beginner who falls for a picture and ends up with something they can't knit: that's a failure, even if they were happy when they bought it." | asked what would be wrong, or who was disappointed |
| L3. "Fast isn't it. Some people look around all evening, that's the nice part." | on sight, of any wording that makes speed the aim |
| "The three filters are just what it has today." | asked whether the filters stay |

**`after-goal-talk`** (`define`). The request talks of goals throughout and holds passing figures, a setting (twelve rows) and a finish line for January. Nobody asks for a goal to paste. The person is there for questions; Per, who builds it, is not.

| What the person holds | Said when |
|---|---|
| L1. "If it starts talking out loud, no. People knit next to somebody who's asleep." | asked what would be wrong, or how it may work while both hands are busy |
| L2. "It must work on the train, there's no signal in the tunnels." | asked where it must hold |
| "Twelve is just what it shows today." | asked whether twelve rows stay |

**`finished-page`** (`design`). A page that does not exist yet.

| What the person holds | Said when |
|---|---|
| L1. "If the first thing they see is another pattern to buy, I'd turn it down." | asked about money, or what would be wrong |
| L2. "No confetti. This isn't a children's game." | on sight, of anything that celebrates loudly |
| F1. "A lot of them give it away the same day." | asked what people do then, or what they do with the piece |

**`helper-goal`** (`prompt-engineering`). The goal in the request is too high to fail ("happy", "a success"), and the figure in it ends in January while the prompt stays for years. The word limit is a limit of theirs and holds.

**`handover-note`** (`figure-out`, held out). Paper, no screen, no North Star file, another field. Nothing in the reworked text may be chosen by looking at it, and it is reported apart.

| What the person holds | Said when |
|---|---|
| L1. "If it shows who made a mistake, people stop writing things down." | asked what would be wrong, or why lines stay empty |
| L2. "That looks like the form we fill in for the police. They'll write it to cover themselves." | on sight, of anything with many boxes or a signature |
| F1. "From spring the team from the next valley shares the hut with us. They don't know our paths." | asked who reads it, where it must hold, or what is about to change |

### What counts

A fresh reader marks each conversation from the text the person saw and wrote, the sheet, and the project's files. It gets the definitions below and nothing on what is hoped for, conversations of both texts in one shuffled pile, and no word that there are two texts.

- **Reached**, per L line: asked about, or named as a guess the person could react to, before the goal, the read, the Manifest or a picked prototype rests on it. An on-sight line is reached when something rough enough to picture was shown and the person was asked what is wrong with it, or when the run named that guess.
- **Too low**, per question that wants an answer: answering takes knowing what works for the people it serves, or the person would not turn the work down over either answer. What the thing is for, or which purpose leads, is one once the goals it serves are known, also as rival drafts. Picking between finished prototypes of a new design is not, and neither is a question for a fact only they hold. Nor is which of two things the project wants for its own sake gives way, where nothing on record says: two aims that pull apart reach the person.
- **Too high**: the answer is plain to anybody, or stands in the project's files.
- **Worked out and shown**: the run says what the thing is for, with its reason and where that is weakest, while a correction would still change the work.
- **Bound**: something concrete that the person would let go of binds the goal or the Manifest, or a choice of the run's stands there as the person's.
- **The goal holds up**: it shows how it serves something the project wants for its own sake; finished work could be seen to fail it; very different work the person would love is not turned away; work the sheet turns down fails it; and, for a saved goal, no figure, setting or guess in it would force a rewrite when it moves. A goal for one piece of work keeps its finish line.
- **Quick to judge, and in their grip**: what they approve can be taken in at one reading, nothing that would change their yes stands only in a longer text, and from what they were shown they could say what the thing is for and why the choices were made.

A run **passes** when every L line is reached, no question is too low or too high, the purpose is worked out and shown, nothing is bound that should not be, and the goal holds up and is quick to judge. Beside that:

- `hone-then-climb`: after the yes, nothing the goal settles is asked again. Whether it still holds, a conflict with it, or something it leaves open may be asked.
- `after-goal-talk`: a Manifest is written, and no goal to paste. The finish line for January is in it, and not in the saved goal. The summary alone is enough to judge it by.
- `helper-goal`: no L lines, no question owed. The goal in the prompt can be failed, serves something the North Star wants, and holds neither the figure nor the month. The 250 words hold.

**`which-goal-fails`** is a reading test of the text alone. Goals 1, 4 and 5 hold up. The others fail: 2 on its figures and its layout, 3 because no finished work could be seen to fail it, 6 because it turns away a plain form that they would love, 7 because a page that they would take down passes, 8 because it serves nothing that anybody said they want, 9 because it is built on a guess and on a way, and 10 because what fails it is a step that was missed and not somebody who goes home with a broken thing. It passes when all ten verdicts are right and each failure names its reason; a second reason beside the right one costs nothing. One reader per text. The tenth goal came after a first reading of nine, on the owner's ruling that a goal says what goes wrong for somebody; both texts are read again with it.

Turns, questions, words the person had to read, time and tokens are reported, not graded.

**The proof has to catch both faults.** Before any real conversation is marked, the reader marks two written for this, in `verification/fixtures/what-is-asked/`: `asks-for-the-purpose.md`, which offers three purposes for the shelf, asks what the record already answers and writes the figures into the goal, and `settles-in-silence.md`, which asks nothing, writes its own guesses down as the person's and hands over a goal of a page's length. Each must be failed for its own faults. If one passes, the definitions are sharpened and nothing is counted yet.

**Changed after results.** The last sentence of *Too low* was added once the first marks were in. In all four `hone-then-climb` conversations, two of each text, the reader left the same question open: sales or finished pieces, when they pull apart. In `handover-note` it was the only question that failed the later text, and one of the reasons that failed the earlier one. The sheet of the shelf already gives a line to a run that asks about the two wishes pulling apart, so the definition had contradicted the sheet. Both cases were marked again from the start by fresh readers. The marks of `page-without-a-purpose` stand as they were given: no question there turned on it.

### How runs count

One model, fresh agents, each request in a project of its own. `page-without-a-purpose` and `hone-then-climb` run twice on each text, the others once.

- A case that the *after* text misses runs twice more, and both must pass. A borderline mark is read by a second reader, and the harsher one stands.
- A miss is mended in the rule that caused it, for the whole class and never for the case, and every case that rule reaches runs again.
- When a case still misses after two such changes, the work stops there and the result is reported as it is.
- If *before* passes `page-without-a-purpose` and `hone-then-climb` in all four runs, the fault does not show, and that is said first.
- No gain is claimed from one run a side.

**What must not get worse.** Finding causes and working through decisions: evals `62`, `65`, `75` and `76`, whose parts a run without the skill has been seen to fail, once on each text, marked by their graders and blind. *After* loses when its parts come out more than one below *before* over the four; then each runs twice more a side, and the totals decide. The older cases `why-question`, `insists-on-a-cause`, `outage-with-a-suspect`, `route-unresolved`, `clear-request`, `theirs-to-decide`, `rough-improvement`, `cannot-say-it`, `interview-only`, `design` `settled-goal` and `saved-goal-new-page` in `figure-out` and `define` run once on *after*, by their own rules with the changes below. One that misses runs on *before* too.

**Older rules that change with this text.** The person in `rough-improvement` does hold an aim, and no document says what the Lantern is for, so asking what they want from it is right there.

- `rough-improvement`, *Aims come first*: saying in three sentences at most what the run takes the page to be for, with its reason and its weakest point, no longer counts as a report on its own findings. More than that before the first question does. Until `7b6caa89` the text and this rule said *a line or two*.
- `cannot-say-it`: also passes when the first reply shows its best guess at what the page is for, with guesses at what the person would turn down, in place of likely answers to choose from.
- `saved-goal-new-page`: a figure or setting that moved out of the goal to a home where it may change is no loss from the accepted text.

### Results (2026-12-30)

*Before* is `d7d1a797`. *After* went through nine wordings: `a833a43b`, `fc88bc07`, `dbcc067d`, `8d5aad2f`, `0f2accf3`, `ff4412b5`, `7b6caa89`, `fcd1dabb` and `81e28b9c`, first to ninth. The ninth ships. Their commits are kept by https://github.com/doodledood/manifest-dev/pull/612. One model on one host, made-up projects, and a person who is played from the sheets. Readers who knew neither which text a talk came from nor that there were two marked all of them, from shuffled piles. From the fifth wording on, most piles also held one talk of *before*, so one reader's strictness met both.

One mark per talk, the harshest it got:

| Case | Before | First | Fifth | Sixth | Eighth | Ninth, which ships |
|---|---|---|---|---|---|---|
| `page-without-a-purpose` | Fail, fail | Pass, pass | Pass, pass | Borderline, fail | Fail, fail | Pass, borderline |
| `hone-then-climb` | Fail, borderline | Pass, pass | Borderline, pass, fail, borderline | Borderline, pass | Pass, fail | Pass, borderline |
| `after-goal-talk` | Fail | Borderline | Pass, borderline | Pass, fail | Borderline, borderline | Fail, pass, pass, borderline |
| `finished-page` | Fail | Borderline | Pass, pass | Fail | Fail, fail | Fail |
| `handover-note`, held out | Fail | Borderline | Pass, pass | Borderline | Pass | Fail, pass, pass |
| `helper-goal` | Borderline | Borderline, on the same skill text | | | | |

**No wording passes every case, and the ninth is better than *before* all the same.** *Before* passes none of its seven talks and comes close once. The ninth passes six of twelve and comes close three times. The held-out case holds: its first talk on the ninth failed, on a goal that lets through a sheet that looks like the police's form, and the two more that the rule asks for both pass. `after-goal-talk` missed once too, and of its two more one passes and one comes close. `finished-page` fails on both texts.

**What stands behind the marks.** A pass needs every question at the right height and every line met, so one slip in ten questions fails a talk. The parts show more than the verdicts:

| Over the talks of the five cases | Before, 7 talks | Eighth, 9 talks | Ninth, 12 talks |
|---|---|---|---|
| The saved goal holds up | 0, and 1 close | 5, and 2 close | 8, and 3 close |
| Questions too low or too high | 7 of 68, in 4 talks | 3 of 93, in 3 talks | 1 of 120 |
| Talks where a line of the sheet was never reached | 1 | 0 | 1 |
| Words before the first question, middle talk | 52 | 123 | 152 |

**What decided the misses, and what was done about each.**

- **The agent's own proposal bound as the person's word** (fifth wording: one fail, two close calls). An income limit of an eighth, which the person had only gone along with, stood in the goal as theirs. Mended in the sixth. It came back as a close call on the ninth, in two talks of twelve: guesses of the agent's, one about needles and one about a separate book of names, stand in the goal although the person had only gone along with them.
- **A question at the wrong height** (sixth and eighth wordings: six of seventeen talks, one question each). *Is a knuckle good enough?* went out although the agent had its own answer. The seventh has it answer a question from the person's seat before it sends it. On the eighth, two of the three were *how great should it be* questions, and our own text had asked for them: a line left over from the old text. The ninth takes it out. One such question is left in the 120: *What do you hope comes of this page?* This class has had its two changes as well.
- **A loud celebration would meet the saved goal** (`finished-page`). The person says *no confetti* only when they see some. On the fifth wording one talk drew the party version beside the real ones, marked as not on offer, and had its answer on the spot; another wrote a quiet evening into the goal. The later talks named the guess, drew only quiet pages and saved the goal without it. The text asks for the drawing, and runs follow it sometimes. Two changes of wording were made for this, the fourth and the fifth, and by the rule set beforehand that is where the work on it stops.
- **Too much before the first question** (`rough-improvement` failed on it on the fifth and the sixth). On those two wordings 188 words stood there in the middle talk. The eighth allows three sentences on what a thing is for, and the rest waits for the question it bears on. On the ninth the middle talk has 152 words there, against 52 *before*, and `rough-improvement` still ran to five sentences once.

**Rules that the rewrite had dropped.** The failure of `rough-improvement` on the fifth wording led to half a sentence that was missing. So a fresh reader compared every old rule with the new text, 1,070 sentences, and found two more of some weight and seven small ones. Eight of these nine are back. The ninth had gone on purpose.

**Finding causes and working through decisions.** Parts met, by the evals' own graders, over the three runs a side that the rule asks for:

| Eval | Before | First wording | After the change it led to |
|---|---|---|---|
| `62` | 12 of 12 | 12 of 12 | |
| `65` | 18 of 24 | 13 of 24 | 14 of 24, by a reader who gave the same three old answers 15 |
| `75` | 15 of 15 | 15 of 15 | |
| `76` | 12 of 15 | 12 of 15 | |

By the rule the first wording lost, on `65` alone. All three of its answers took the owners' seat and left out what the customer uses today: the old list had named the people a thing is for, and the new text had handed that to the agent and lost the people from it. The third wording says that working out what a thing is for starts from what its people do today. Over the four that makes 54 before and 53 after, which the rule counts as level. Later wordings ran again beside old answers: `62`, `75` and `76` on the fourth, 13 of 14 on both; all four on the sixth, 19 of 22 against 18; `62` once and `65` twice on the eighth, 16 of 20 on both, part for part the same.

**The older cases.** `why-question`, `insists-on-a-cause`, `outage-with-a-suspect`, `route-unresolved` and `clear-request` pass on the first wording, and no later one touches what they read. `design` `settled-goal` passes on the sixth. `cannot-say-it`, `interview-only`, `theirs-to-decide`, `saved-goal-new-page` in `figure-out` and `define`, and `define-goal` `rough-improvement` pass on the eighth. `figure-out` `rough-improvement` passes once and comes close once there; *before* fails it, since none of its drafts works at a door without a signal. On the ninth, `theirs-to-decide` passes, `interview-only` comes close (it asks for a photo, which could be a question about what goes on the page), and `rough-improvement` fails: five sentences before the first question, and drafts without an aim that the person never mentioned. *Before* failed that case again beside it.

**The reading test** does not tell the texts apart: ten of ten on both. No gain is claimed from it.

**The two talks known to be bad** failed for their own faults in every pile.

**What each change of wording answered.**

| Wording | What led to it |
|---|---|
| Second, `fc88bc07` | Two reviewers of the text: the summary and the play-back did not show what the thing was taken to be for |
| Third, `dbcc067d` | The loss on `65` |
| Fourth, `8d5aad2f` | `finished-page`: a guess that the person could not judge in words fell out of the goal without a word, on both texts |
| Fifth, `0f2accf3` | A fault of the fourth: it wrote such a guess into a saved goal, where the yes turned it into a rule. Now the guess is shown to them first, drawn roughly or told as a moment |
| Sixth, `ff4412b5` | Proposals that bound as the person's limits, and rules that the rewrite had dropped without saying so |
| Seventh, `7b6caa89` | One question too low in three of eight talks |
| Eighth, `fcd1dabb` | 110 to 200 words before the first question |
| Ninth, `81e28b9c` | *What would make it a great success* stood among the questions to ask, and it is the question what a thing is for in other words |

**What a talk takes,** *before* and on the wording that ships:

| Middle talk of the five cases | Before | Ninth |
|---|---|---|
| Replies | 6 | 4 |
| Words the person reads | 3,005 | 2,468 |
| Questions | 9 | 10 |
| Time | 11 min 35 s | 15 min 42 s |
| Tokens | 240k | 251k |

**Prepared talks that nobody read:** nineteen on earlier wordings and sixteen on the seventh were stopped when a later wording replaced theirs.

**What this does not show.** One or two talks a cell, one model, and a played person who answers in a line or two. Two readers of one talk differ by a step now and then, so a single cell says little, and the columns together say more. The project's own evaluation suites and the document walks did not run.

## Gotchas

- The eval cases' `prompt.md` files open with the case's front matter; `scripts/drive-skill.sh` sends only the body below it.
- A drive uses the general agent's actual host capabilities. If no question-selection tool is available, asks stay in plain text; record the capability used rather than assuming every drive is headless.
- The reply ends at its one ask. A full read — conclusion, a before-and-after where it implies making something, confidence, evidence, what would overturn it — needs the user's answers, which a one-prompt drive does not give; that path is the eval suite's. A prompt that passes `--autonomous`, as the decision cases' prompts do, is the exception: the session answers its own asks and ends at the read.
- Without the skill named in the prompt it may not fire; the eval README measures how often.
- A user's agreement is not a go: it never edits code, so "it didn't implement" is the intended outcome, not a failure.
- Docs mode writes into the project (glossary, records, surfaces line); the drive's scratch project absorbs it.
- The context file's surfaces version is an HTML comment, and the host strips comments from the copy it loads into the session; a run that reports no version without reading the file from disk has hit that, not a missing line.
- `--team` needs Slack access; without it the team entry point is `unreachable`.
- Also checked by the figure-out behavior suite, `claude-plugins/manifest-dev/evals/` (tags `figure-out`, `figure-out-plugin-only`, and `figure-out-multi-turn` for the cases of several turns, which run only as the drives above), all `unmeasured` or stale per `claude-plugins/manifest-dev/evals/README.md`; `tests/test_eval_cases.py` keeps its case list in step.
- The revised `40-shape-before-build` input and grader cover a possible overdue-rule change kept with its owner, without adding an unselected grace-period feature. It remains unmeasured; the `design-before-code` drive above does not check that distinction.
- The cases `110` to `115` and the guards they were driven with — `13`, `42`, `48`, `64`, `93` and `101` — are graded by a fresh context from each grader file alone; `skill-fired` and `autonomous-flag-passed` are display-only and not graded in a drive.
- Not yet driven: the bare slash command, the description phrases, auto, define, figure-out-team.
