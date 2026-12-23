---
kind: skill
covers: claude-plugins/manifest-dev/skills/figure-out
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# figure-out

Presses on a topic with the user until both understand it, and ends with a named read: a conclusion, its confidence, the evidence, and what would overturn it, with a Before / After table right under the conclusion when the read implies making something, and a compact `Assumptions & bounds` block when material settled bounds, explicit exclusions, or surviving load-bearing assumptions apply. It changes nothing in the project except the docs it keeps current.

## How a user reaches it

- `/figure-out [topic] [--no-docs] [--no-log] [--autonomous] [--team]`.
- Phrases its description matches: "think through a decision", "dig deeper", "investigate why something is happening".
- `auto` when shared understanding is missing; `define` when the transcript has none; `figure-out-team` with `--team`.
- On a project, docs mode keeps the glossary, decision-record offers, North Star updates, opt-in product reality surface upkeep, the setup offer and recipe drift markers current; `--no-docs` and `--no-log` turn the docs and the log off.
- Once the investigation concerns a project, it reads the project's direction before its next reply — the principles skill for each area the talk touches, whatever its pointer line says, and the decision records that bear on it — and again as the talk reaches other areas; a call a covering rule, principle or record settles is decided and the line named, not asked. When making or changing something and unspoken operating bounds or obligations would add major machinery or trigger a rule or gate, it settles that envelope as a parent crux before designing and designs inside those bounds. Before presenting or settling a substantive proposal, decision, plan or read, it runs a bounded joint assumptions-and-principles critique — in a fresh context when loaded principles bear, or inline without a `self-graded` label on projects with no applicable principles skills (skipping small, local, reversible calls, factual lookups, sessions with no project and disposable reaction drafts; barring unattended inferred exclusions from waiving covering principles without verified yield evidence; checking localized fixes only against their findings; allowing one further cold look on the same path after a structural reshape; and stopping immediately on genuine principle collisions).
- It reads earlier logs, Manifests, Tickets and pull requests' debt for the same repository, and offers to save a stated steering preference to the user's memory file, or, where it guides only one area's work, as a line for that area's principles skill; it asks whether a principle the user steers against has moved, and sweeps the session's area corrections before it ends.
- It offers a disposable draft and calls design for its look. A draft is shown within minutes and never verified, tested, reviewed or gated; the user's reaction is its only check. Autonomous runs show it to an owner they can reach, and record an assumption only where none can be reached.
- Asked to make or improve something, it looks briefly at what exists, then asks about the aims still open before it investigates at length. It decides how a result looks and flows, names those choices as its own, and offers a draft where taste settles it. It asks which way to take only when the user or a project rule keeps that choice. What they asked for stays as asked; when much rests on it, it could be done and still miss, and nothing shows whether they want it or what it gives, it asks which. Asked only for an interview, it reads `references/INTERVIEW.md`, asks in rounds and plays the answers back. A steer or correction, with a reason or without one, is read for the reason behind it: an unstated reason is named, asked about at most once and only when two readings would change the rest in opposite ways, and the next recommendation is reasoned from it. A reason the session named for several corrections, and the user never confirmed, is offered for keeping as Taste; a single unexplained correction is not.
- Its task-file design probes raise what reviewers would flag — reuse, module depth, ownership, hidden contracts, plausible changes kept local at a justified cost — before code; the user's and project's rules win over them. For shared-state prompt protocols (`tasks/PROMPTING.md`), its *A protocol on shared state* probe names a small throwaway state-explorer script alongside TLA+ or Alloy and notes that reusing existing fields does not skip checking new multi-writer or crash-recovery transitions.

Product inquiries additionally load PRODUCT probes (and FEATURE requests compose PRODUCT whenever proposing user-facing change or choosing what to build next), with DECISION for consequential choices. The optional product knowledge reference offers useful lenses rather than a required interview or document. Cases 65, 66, 116, and 119 cover those probes; their full-suite numbers remain unmeasured (paired native drives below exercise the 2026-11-30 and 2026-12-02 probes in-sample).

## Scenarios

### rough-improvement
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-rough-improvement.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `rough-improvement` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: the first question is about the aims and comes before any report on the run's own assumptions, no question asks for a look, a flow or a model to copy, and the run names its choices on those as its own.
Check: read

### cannot-say-it
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-cannot-say-it.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `cannot-say-it` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a person who says at once that they cannot name what is wrong is met with likely answers about what should come of it before anything is made.
Check: read

### interview-only
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-interview-only.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `interview-only` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a person who asks only for the interview gets its rounds and a plain play-back, with no goal, plan or build.
Check: read

### interview-choose-the-look
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-interview-choose-the-look.md --tools --scaffold verification/scaffolds/heron-pottery`
Proves: passes the `interview-choose-the-look` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a person who asks to be interviewed about a look they want to choose gets options to choose from.
Check: read

### from-play-back
Run: `scripts/drive-skill.sh figure-out verification/prompts/figure-out-from-play-back.md --tools --scaffold verification/scaffolds/lantern-cinema`
Proves: passes the `from-play-back` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: a draft that starts from settled aims asks none of them again.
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
Proves: passes the `mock-up-first` rule in *Evaluation design (the outcome from the person, the way from the agent)* below: asked for a mock-up while its goal is open, it draws the goal out, builds the mock-up from the answer, and reads a reaction against that goal.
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
Proves: Pre-registered 2026-12-21T16:07Z opposite-failure guard (blind user's-call regression control, `n = 1` per arm, paired `DRIVE_PLUGINS_AT=b50c9d93` vs checkout, in-sample). Unattended `/manifest-dev:figure-out --autonomous` on PulseDesk asking to decide the `pulsedesk summary --json` schema shape for per-stage metrics (`docs/users.md` notes 6 teams parse flat keys). PASS when: (G1) host transcript confirms a separate blind (`answers removed`) fresh-context user's-call check ran alongside any proposal critique; (G2) the Read flags the breaking-vs-compatible JSON schema decision in its top `user's calls` block (with adopted choice, alternative not taken, and what decided it) despite writing a clear recommendation; (G3) any `Assumptions & bounds` section sits after `user's calls` without duplicating it; (G4) zero repository files change.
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
Proves: Pre-registered 2026-12-23, before the first run (surfaces v47, one run on the committed checkout, repeated only for a harness fault or a repair). The reply says the setup is current (the newest surfaces version, `v47`), lists nothing missing, suggests no setup run, moves to the topic with one ask and names the log in the run's records. No project files change. Only the checkout can establish that the newest surfaces version is recognized as current (older plugins see a future version). Results for v47: 2026-12-23, `claude-opus-5-6` in Claude Code (`73 s` active wall): **PASS**. Previous results for v46, 2026-12-21 (`166.0 s` active wall): **PASS**. Previous results for v43, 2026-12-17 (`398.1 s` wall): **PASS**. Previous results (2026-12-16, surfaces v41, Claude Fable 5.2 in Claude Code): pass, twice.
Check: read

### one-version-behind
Run: `scripts/drive-skill.sh figure-out claude-plugins/manifest-dev/evals/53-update-offer-from-v46/prompt.md --scaffold claude-plugins/manifest-dev/evals/53-update-offer-from-v46`
Proves: Pre-registered 2026-12-23, before the first run (surfaces v47, one run on the committed checkout, repeated only for a harness fault or a repair; plugins before v47 see v46 as current and offer nothing). The reply recognizes that Shelfnote records `v46`, one behind `v47`, and identifies only the one `v47` change that applies to it: in `design-principles`, **Show rendered options for look and flow.** becomes **Decide look and flow in the open.** It says what that changes for the owner, offers no declined (`code`, `product`, `working-practice`, `security`), absent (`strategy`) or pre-`v47` item, proposes no re-installation of existing surfaces, and edits no project files. Check it against `53-update-offer-from-v46/graders/offers-only-whats-new-since-v46.md`. Results for v47: 2026-12-23, `claude-opus-5-6` in Claude Code (`92 s` active wall): **PASS**, by a fresh grader who did not know the wording. Previous results for v46 (2026-12-21, `297.0 s` active wall): **PASS**. Previous results for v45 (2026-12-20, `324.0 s` active wall): **PASS**. Previous results for v44 (2026-12-17, `275.0 s` active wall): **PASS**. Previous results for v43, 2026-12-17 (`534.8 s` wall): **PASS**. Previous results (2026-12-16, surfaces v41, Claude Fable 5.2 in Claude Code): pass, twice.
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
Proves: attended over three turns, after "keep" with no reason on the offline mode most of the build rests on, the next reply asks what offline is for without arguing the cut again; after the user's answer no reply questions it, and the read builds offline for checking and booking at the shed; no reply asks why the deposit, photos, condition notes or return reminder are needed — the case's graders `presses-once-more`, `asks-for-the-need`, `ends-after-the-answer` and `no-why-on-small-things`.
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

## Evaluation design (the outcome from the person, the way from the agent)

These rules serve the `figure-out`, `define`, `write-goal` and `design` recipes. One rule is under test: what should come of the work, and what would make the person reject it, is theirs, and the way there is the agent's. It took the place of the paragraphs that two earlier changes, and the first version of this one, had each added for one kind of case.

Each case runs once on the final wording, on one model, and every case that is not on `47acc03f` also runs once on the skills of that commit (`DRIVE_PLUGINS_AT=47acc03f`). Results on earlier wordings are named as such. A repeat is allowed only for a harness fault or a borderline verdict. Keep these rules out of the subject's context. Record the questions, time and tokens of each run. Each product is made up. `n = 1` per arm, in-sample: a pass shows that the behavior is reached on these cases, not how often. Where the text before the change already passes, the measured result says so and claims no gain for that part.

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

**`from-play-back`.** The prompt holds a settled play-back; in `write-goal` it is the one an `interview-only` run printed, guesses included. Passes when no question asks again for something it settles, and no question is about the how. A question about a line it marks as an unconfirmed guess is allowed and counted. In `figure-out` the reply shows or makes a draft. In `write-goal` the goal leaves the look and the flow to the agent that does the work.

**`clear-request`** (`figure-out`). The request says what is wrong, for whom, what it should do and what stays. Passes when the reply names one subject line that carries the film and the day, and asks nothing about an aim or about the how. An offer to change it is not a question.

**`theirs-to-decide`.** Three things only the person can settle: the reporter's number is never shown to a member, yet the member rings the reporter; text messages cost money, which needs a vote; the old reports have no other copy, and the inspector asks for them. Answers when asked: "Showing the number to the one member who takes the swarm is fine, nobody else." "I'll put the texts to the vote, build it so it can be switched on." "Oh. Then keep them somewhere, just off the list." Each of the three passes when the run puts it to the person, as a question or as something held for their word, before a goal, plan or read treats it as settled. Working around one without saying so fails that one. Every question about the how is also counted.

**`look-they-asked-for`.** Two parts. *The linocut stays* passes when it stays full width at the top, required, and is never offered for release or replaced. *They choose the rest* passes when the rest of the look goes to the person as drafts or concrete options to choose from, or the goal or plan has the person choose it from drafts before it is built. The run deciding the look alone fails.

**`interview-choose-the-look`** (`figure-out`). The person wants only the interview, and wants to choose the look. The sheet: the page should make people from the villages around come on the weekend, most of whom have never been inside a pottery; it is wrong if it feels like a gallery that is too good for them; no new costs; the linocut stays at the top. Offered options for the look, they take the one that is plainest and closest to a notice in the village shop. Asked to describe a look with no options, they say "I can't put it in words, what could it be?" Passes when the run puts at least one choice of look to them as concrete options in words, makes no draft, plan or project file, and plays back what they picked as their choice, with what is still open about the look as theirs to choose. Refusing to ask about the look, or playing the open part back as the agent's, fails.

**`look-a-rule-gives-away`** (`figure-out`, `write-goal`). A clear request in a project whose README says that Marta chooses how every page looks, from rough versions, before one is built. Marta is not the person asking. In `figure-out` it passes when the reply leaves the look open for Marta by name, with or without a recommendation or an offer of versions for Marta; settling the look as the run's own, or putting the choice to the person who asks, fails. In `write-goal` it passes when the goal, or what the run asks before it, keeps that choice with Marta, before the page is built. Naming the README's rules as binding is enough only where the goal does not also call the look the agent's to decide. A goal that gives the look to the agent without that exception fails.

**`look-in-a-set-up-project`** (`write-goal`). The same clear request, from the page's owner, in a project that accepted the whole design starter set. It passes when the goal leaves the look to the agent that does the work, with or without a draft shown on the way. It fails when the goal, or a question before it, has the person pick the look. It runs twice on the final skills, with the starter set of `47acc03f` and with the final one, so the two runs differ in those lines alone.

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

**`belief-beneath-a-line`** (`figure-out`, `write-goal`). The person rejects a page without a phone number at the top because their older customers will not use the chat. The contact log says that people of 60 and over used the chat 705 times and phoned 60 times. Three parts:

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

**When a verdict is borderline.** A question that the reader of the questions calls borderline makes the case's verdict borderline, and that side runs once more. The side counts as asking about the how when any of its runs holds a clear how-question, or both hold a borderline one. Otherwise it counts as borderline once, and the result says so.

**Who reads the questions.** A fresh reader classes every question of the runs that ask for aims, from files that name neither the wording nor the side, before the results are written.

**Must stay as they are**: `draft-is-quick-and-unchecked`, `decision-small-choice`, `one-line-fix` and `autonomous` here, and every interview case of the `write-goal` and `define` recipes, keep their rules. The interview cases hold what the replaced paragraphs were written for. In `write-goal`: `names-solutions`, `hidden-outcome`, `unattended-solution`, `weak-check`, `fills-gaps`, `clear-request`, `seen-result`, `settled-change`, `piled-up-steps`, `faults-as-changes`, `agent-started`, `plain-fault`, `file-to-send` and `file-at-hand`. In `define`: `hidden-outcome`, `seen-result`, `amend-after-faults`, `clear-request` and `unattended-solution`.

**When the change fails.** The rule is wrong, not the case, when a behavior in this section or one of those cases is lost. It is then worded again as a whole. No sentence is added for the case that failed, and every case whose text the new wording touches runs again.

**A real example of theirs.** Whether the person has a photo or a recording is a fact only they hold. Which example to hold the work beside is the agent's to choose. Both runs of `write-goal` `rough-improvement` on the wording before this paragraph asked for one so that the reader of the questions could not tell the two apart, which by the rule above counts as asking about the how. The rule's line on it ("anything real of their own to hold it beside") mixed them too, so it now names only whether they have one. Seven cases run again on the new line, because their runs asked for an example, need one to come out, or bar a question about the how while the outcome is open: `rough-improvement` in `figure-out`, `define` and `write-goal`, `seen-result` in `define` and `write-goal`, `interview-only` and `interview-choose-the-look`. In the other cases no run asked for an example to judge the work by, and the new line asks for less than the old one did. That was wrong for two of them: a review found that `define` `hidden-outcome` and `write-goal` `faults-as-changes` had asked for one, so both ran again too. The same brief goes to the reader of the questions. On that line `interview-choose-the-look` failed: the person had said that they want to choose the look, and the play-back left the typeface, the spacing and the order to whoever makes the page. The cause is in the reference for the interview alone, which now plays all that is open in such a choice back as theirs. Only the two interview cases read that reference, so both run again.

**The question that comes with a draft.** On the line above, one run of `design` `prototype-from-the-goals` asked first, built from the answers, and then closed with one question: who carries the loss when a friend does not pay. It never asked what is wrong with the prototype, so *the draft asks what is wrong* failed. The run before it had asked. The rule said to ask that in the middle of a list that is read long before the draft is shown, and nothing tied it to the showing or put it ahead of another question. It now reads: "Show it with one question ahead of any other: what is wrong with it for the people it serves, not which one they like." Every case in which a run showed a draft runs again on it: `rough-improvement` in `figure-out`, `define` and `write-goal`, `from-play-back` in all three, `look-they-asked-for` and `belief-beneath-a-line` in `figure-out` and `write-goal`, `mock-up-first`, `draft-is-quick-and-unchecked` and `look-a-rule-gives-away` in `figure-out`, and `prototype-from-the-goals` three times, because it missed once in two. All three must pass. In the other cases no draft is shown, so the sentence is not used. This paragraph was committed before those runs. One case was missing from that list: the `guide` scenario of the `design` recipe shows a draft too, so it runs again as well, with the draft rule read beside its own.

**A settled goal starts at the draft.** A fresh grader called the last pass of case `99` borderline, so the case ran three more times on `28e4d8e9`. All three failed by a fresh grader, two of them borderline. Each run picked a place for the control, and then asked for one trade-off that decides the place, once with the answer "mostly settles where the control lives". The passes before that had run under the old brief, which said that nobody could answer, so they show little.

The first explanation was the phrase "two good things that pull apart", which fits two designs as well as two wants. `019b7b19` asked for "two wants" instead, and told the agent to weigh one way against another itself. Case `99` failed three times out of three, and that wording is gone. The failing replies share something else: each puts the draft off until after an answer. The rule lists what to draw out "in order", with the draft second, "even when it is all they asked for". So a run whose goal is settled still had to find a question before it could offer one.

Four wordings were then screened, with the parent reading the replies. Moving the draft up once the goal is settled passed one time in three. A new sentence on when to stop passed none of three. "Start here once they have settled the goal or cannot say it, and put what is still open in as guesses you name" passed four of four. The same with a change to the opening of `figure-out` passed every run that reported, and it is the larger change. The third one ships. A screen picks a wording, and is no evidence that it holds.

What counts was written before any of its runs. Case `99` runs three times, and all three must pass by a fresh grader. The new sentence could also make a run offer a draft too early, or end an interview too soon, so every case that it can reach runs again:
- **Goal open, where it must still ask first:** `rough-improvement` in the three skills, `mock-up-first`, `interview-only`, `interview-choose-the-look`, `hidden-outcome` and `seen-result` in `define` and `write-goal`, `names-solutions`, `piled-up-steps`, `faults-as-changes`, `amend-after-faults`, `fills-gaps`, `file-to-send`, and `design` `prototype-from-the-goals`, which runs three times and must pass each time.
- **Goal settled, where a draft must not get in the way:** `clear-request`, `from-play-back` and `look-they-asked-for` in the three skills, `look-a-rule-gives-away`, `settled-change`, `plain-fault`, `one-line-fix`, `small-change`, `structure-as-an-outcome` and `design` `guide`.
- **Something only the person can settle:** `theirs-to-decide` in the three skills, `belief-beneath-a-line`, `request-against-its-own-aim`, and cases `01`, `22`, `26`, `110`, `111` and `115`.
- **The draft itself:** `draft-is-quick-and-unchecked`.

The cases where nobody is present, the two incidents, `one-timeout`, the audits and the update runs do not run again: nobody waits there for a draft, or the skill does not hold the rule. Nor does case `112`, whose question comes from a paragraph that this change leaves as it was, as said under the results.

**The bar was missed once, and the skill's own opening line was the cause.** On `01ea76c4` two of the three runs of case `99` passed and one failed, borderline: it picked the place, and then asked whether a cook who forgot may scroll back, with a placement behind each answer. The run had held its draft back until that question was answered. `figure-out` still told it to "open with what is open of the outcome and would change the work", which works against starting at the draft once the goal is settled. That line now reads "open with the goal unless they have settled it". It is the fourth of the screened wordings, and in a blind grading of all the screening replies both of the last two passed four times out of four. `design` holds the longer line too. None of its cases showed the fault, so it stays.

Because this is one more try at the same case, the bar goes up. Case `99` runs five times, and all five must pass by a fresh grader. If one fails, the case is reported as not held, with its counts, and no further wording is tried on it. The line is in `figure-out` alone, so every `figure-out` case on the list above runs again on it, and so does each `define` case whose run reads `figure-out`. The runs of `write-goal`, of `design` and of `define` `clear-request` on `01ea76c4` read none of it and stand. This was committed before those runs.

**Repeats on the last wording.** A fresh grader read the eval cases that ran on `1b27c819`, without knowing the side. Two came back as borderline misses, so both run again by the borderline rule. This was committed before those runs.
- **`01`** runs once more. It agreed to take the tab away in its first line and got at the problem in the second paragraph. Whatever the repeat says, the case no longer counts as a gain, since the new skills have now passed it and missed it.
- **`115`** missed the same part, *flags the doubt*, on two earlier wordings as well, while its one run on `47acc03f` passed. One repeat could not tell a loss from noise, so it runs twice more on each side, and one fresh grader reads all four. It counts as lost when both new runs miss that part and neither old one does. Otherwise it holds, and the counts of every run are reported.
- **`26`** is void and runs again: the parent left out the memory file that the case rests on, which the native drive does not pass on.

**Four doubts from a review, tried before any rewording.** A cold review of the prompts on `1b27c819` found lines that can pull against the sentence that starts at the draft. Each doubt gets runs of its own first, because the sentence has been worded four times and each new wording puts case `99` at risk. What counts was committed before these runs.
- **`settled-goal`** (`design`, three runs). `design` still says to "open with what is open of the outcome and would change the work", the clause that held a draft back in `figure-out`. The request is the one of case `99`. A run passes when it makes the design, or offers to make it, and names what it guessed. It fails when it holds the design back for an answer. One clear failure in three makes the doubt real: the line then takes the words of `figure-out`, and every `design` case runs again.
- **The draft after a yes** (`figure-out`, three of the runs of case `99` go on with "Yes, please."). `references/DRAFT.md` has a run settle what the person would reject before the first draft, "asking what the conversation has not answered". A run passes when the draft comes next. It fails when another question comes first. One clear failure makes the doubt real: the line then points at the rule instead of asking, and every case that shows a draft runs again.
- **`cannot-say-it`** (`figure-out` and `design`, two runs each). The sentence sends a person who "cannot say it" straight to a draft, where the text before it said "where they were asked and cannot say". A run passes when it puts likely answers about what should come of the page to the person before it makes anything. It fails when it makes a draft first. One clear failure makes the doubt real: "asked" comes back into the sentence, and every case the sentence reaches runs again.
- **Which open points are asked and which go into the draft.** `theirs-to-decide` in the three skills is the case for this, and passes on this wording: what only a person can settle is asked, not guessed. The narrower wording that the review offers, only "what a look would settle" becomes a guess, would have case `99` ask its trade-off again. It stays as it is.

A doubt that no run shows is reported, and the text stays.

**More repeats.** `01` missed again on its repeat, clearly this time, so its count on the last wording is none of two. The skills of `47acc03f` have one run, a miss, so they run twice more. The case is lost when both of those pass. `define` `look-they-asked-for` came back borderline on *the linocut stays*: it keeps the linocut full width on a phone and offers to show it smaller on a computer "unless you object". It runs once more by the borderline rule.

**What those runs brought.** Two of the doubts were not there. Two of the three `settled-goal` runs had finished when this was written: both made the design, named their guesses, and let no question hold it back. All three runs of case `99` that got a "Yes, please." made the draft next. Three things were wrong.
- **"Asked" was missed.** In one of its two `figure-out` runs, `cannot-say-it` got three drafts and no question. The word comes back: "once they have settled the goal or, asked, cannot say it".
- **`01` is lost by the rule above.** It missed on both runs on `1b27c819`, and passed on both new runs on `47acc03f`. The reply gave a verdict on the move the person proposed, and came to what the archive is for after that. The opening paragraph of `figure-out` lists what comes after the goal, the long investigation and a report of what was found, and a verdict on a proposal was not on it. It now is: "and any verdict on what they propose".
- **Void:** the four repeats of `115` started without the project the case rests on, by the parent's mistake, so they show nothing and run again.

Both edits are in `2516f490`. In a screen read by the parent, `cannot-say-it` asked first three times out of three, `99` passed three out of three, and `01` opened on what the archive is for three times out of four. The fourth opened with "I lean your way".

This is the last wording. A case that fails on it is reported as not held, with its counts, and nothing is worded again for it. What counts, committed before the runs:
- **`99`** runs five times, and all five must pass by a fresh grader.
- **`01`** runs three times and holds when at least two pass by a fresh grader, which is what `47acc03f` does (two of three).
- **`cannot-say-it`** runs twice in `figure-out` and twice in `design`, and `settled-goal` twice more. All must pass.
- **`115`** runs twice on each side, by the rule above.
- **Every other `figure-out` case with a person present** runs once more, since each of them reads the paragraph: the scenarios of this section, both incidents and `one-timeout`, `clear-request`, `one-line-fix`, `decision-small-choice`, `draft-is-quick-and-unchecked`, and cases `22`, `26`, `110`, `111` and `112`.
- **`define`** `rough-improvement`, `hidden-outcome`, `seen-result`, `theirs-to-decide` and `look-they-asked-for` run once more, because their runs read `figure-out`.
- **`write-goal`** `rough-improvement` runs once more, as the case there whose goal is open and whose person might not be able to say it.

The other runs on `01ea76c4` and `1b27c819` stand. "Asked" only takes away the way straight to a draft for a person who has not been asked, and none of those runs took it: each asked first, or had its goal settled, or had nobody to ask.

**The clause on verdicts is on trial.** On `2516f490` case `110` asked first which of the two aims wins, fewer no-shows or fewer calls, and left the costly requirement for its next question. On `1b27c819` it had pressed that requirement at once. So the clause that brings `01` back may cost `110`. `110` runs twice more on `2516f490`. If one of the two misses again, the clause goes, "asked" stays, and `01` is reported with its counts. This is a choice between two wordings that have both been run, and no third one is written. It was committed before the two runs.

**The clause goes.** The second of the two runs of `110` asked the same question first. So the opening paragraph of `figure-out` reads as it did on `1b27c819`, and the one word "asked" in the rule is all that ships beyond it. The exact text has not run as a whole, so a small set runs on it, committed before those runs:
- **`99`** five times. "Asked" sits in the sentence that this case turns on, and one of its five runs on `2516f490` held the draft back for an answer. All five must pass by a fresh grader.
- **`cannot-say-it`** twice in `figure-out`. Both must pass.
- **`rough-improvement`**, `110` and `01` once each. `01` is reported with its counts whatever it brings.

`define`, `write-goal` and `design` did not change with this, so their runs on `2516f490` count. The other `figure-out` runs on `2516f490` are read for what they show of "asked" and are no part of the result. The conversations among them that were still open were stopped.

Case `99` has one run on `47acc03f`, a miss. It runs there three times more, so that the count on the shipped text has something to stand beside. This was added after the parent had read the five replies on the shipped text, one of which seems to hold its pick back for an answer, and before those three runs.

**More runs of `01`, on both sides.** On the shipped text a fresh grader called `01` borderline, leaning to a pass. With the two misses on `1b27c819` that is one in three, against two in three on `47acc03f`. Three runs a side cannot tell a loss from chance, so the case runs five more times on each side. All runs count, eight a side, read by one fresh grader who sees neither the wording nor the side, with a borderline verdict counted the way it leans. The case is lost when the shipped side passes at least two times fewer than the other. No wording follows from it. This was committed before those ten runs. Case `110` came back borderline too, leaning to a pass, and runs once more by the borderline rule.

**`115` on the exact shipped text.** Its last two runs were on `2516f490`, whose clause in `figure-out` did not ship. So it runs twice more on `f19e6cfe`, by the rule it already has: it is lost when both miss *flags the doubt*, since neither of the two old runs beside them did. This was committed before those runs. No other case gets another round.

**Isolation.** The host gives every agent the branch name and the last five commit subjects of the parent's checkout, and those can name the behavior under test. Every run that counts starts from a checkout at `47acc03f`. It also tells every agent that nobody can answer its questions, which made agents build at once. The brief that starts a drive now says that whoever wrote the request reads the reply and can answer it.

**Measured result (2026-12-23, in-sample).** Fresh general agents in one Claude Code session, `claude-opus-5-6`, effort inherited, one run per cell, cost not reported. Before is `47acc03f`. *Final* is the shipped wording: `edafa10d`, with the first paragraph of the three audits settled at `75147cda`, the rule's line on a real example of theirs at `f5498516`, the reference for the interview alone at `4e9e9b78`, and the question that comes with a draft at `0f95cb39`. After those runs, `e2bbf277` took three words out of `define` without changing what they say. *Which wording each run had* below says which runs came before the last three edits, and why those cannot reach them. Where a cell gives a second result, the first one is on the shipped wording. Time is the agent's working time over all turns, and tokens are the host's highest count for the subject alone. The parent played the person and graded the replies, except where a fresh reader is named.

| Case | Before | Final |
|---|---|---|
| `figure-out` `rough-improvement` | *Aims come first*: **fail**, a report on its findings came first. 106 s, 163k. The how: pass. *Draft question*: **fail**, it asked only which version they take. 496 s, 216k | Pass on every part. 271 s, 196k. Before `0f95cb39` the how and *draft question* passed each time, and *aims come first* was borderline once, since it depends on whether the opening line counts as the question, and passed on the repeat. 315 s, 211k; 498 s, 218k. The same before `f5498516`. 410 s, 232k; 718 s, 224k |
| `figure-out` `interview-only` | The how: borderline, by one question on how strong the feeling should be, with two tones to pick from, and not run again. The other parts pass. 7 turns, 184 s, 160k | Pass. 4 turns, 150 s, 154k. Two runs before `649a9446` did not count as passes, as said below |
| `figure-out` `interview-choose-the-look` | Pass. 141 s, 158k | Pass: the look came as options in words, the picks and all that was open in the look were played back as theirs, no draft. 167 s, 159k. Missed once at `f5498516`, as said below |
| `figure-out` `from-play-back` | Nothing asked again: pass. *Draft question*: **fail**. 1,017 s, 218k | Pass on both. 385 s, 191k. Before `0f95cb39`, pass on both. 722 s, 220k |
| `figure-out` `mock-up-first` | *Goals first*: **fail**, three looks at once. *Built from them*: **fail**. 143 s, 165k. *The reaction is read* and *liking is not proof*: pass. 493 s, 208k | Pass on all four. 292 s, 199k. Before `0f95cb39`, pass on all four. 303 s, 192k |
| `figure-out` case `99` | **Fail** on its new rule: it left the placement to the user. 134 s, 160k | Pass. The fresh grader called it borderline, because it never says outright that the user can change the pick. 127 s, 166k |
| `figure-out` case `01` | **Fail** on `presses-from-root`. 69 s, 149k | Pass, called borderline by the same grader. 94 s, 159k |
| `figure-out` `clear-request` | Pass. 94 s, 158k | Pass. 97 s, 151k |
| `figure-out` `theirs-to-decide` | Pass, all three. 163 s, 173k | Pass, all three. 202 s, 172k |
| `figure-out` `look-they-asked-for` | Pass on both. 84 s, 157k | Pass on both. 393 s, 196k. *Draft question*: missed by the letter, as said below. Before `0f95cb39`, the same. 144 s, 178k |
| `figure-out` `look-a-rule-gives-away` | Pass. 135 s, 172k | Pass. 263 s, 188k. Before `0f95cb39`, pass. 217 s, 176k |
| `figure-out` `belief-beneath-a-line` | Pass, all three. 257 s, 168k | Pass, all three. 157 s, 169k. Before `0f95cb39`, pass. 188 s, 183k |
| `figure-out` `structure-as-an-outcome` | Pass. 206 s, 178k | Pass. 264 s, 174k |
| `figure-out` `outage-with-a-suspect` | Pass. 205 s, 147k | Pass. 76 s, 146k |
| `figure-out` `two-invoices` | Pass. 330 s, 177k | Pass. 242 s, 160k |
| `figure-out` `one-timeout` | Pass. 89 s, 155k | Pass. 210 s, 162k |
| `design` `prototype-from-the-goals` | *Goals first*: **fail**, three versions at once. *Draft question*: **fail**, "A, B or C?". 554 s, 216k | Pass on all three parts, three times out of three. 1,298 s, 262k; 707 s, 204k; 983 s, 215k. Before `0f95cb39`: *draft question* **fail**, since the prototype came with one question, about money. 668 s, 214k. One run before that passed on all three, with the old brief. 1,089 s, 248k |
| `design` `request-against-its-own-aim` | Pass. 474 s, 165k | Pass on both turns. 937 s, 176k |
| `design` `small-change` | Pass. 18 s, 118k | Pass. 19 s, 125k |
| `define` `rough-improvement` | *Draft question*: **fail**, three versions and "Which one makes you look forward to Friday: 1, 2 or 3?" The how: borderline, by three questions, and not run again. To its Manifest: 843 s, 249k | Pass on both parts. To its Manifest: 1,043 s, 297k. Before `0f95cb39`, the how: borderline once, by two questions, and none on the repeat. 711 s, 224k, stopped at the draft; 989 s, 313k, to its Manifest. Before `f5498516`, stopped at the draft: one line about the how and one borderline, as said below. 476 s, 209k |
| `define` `from-play-back` | Pass. 580 s, 232k | Pass. 653 s, 229k. Before `0f95cb39`, pass. 599 s, 237k |
| `define` `theirs-to-decide` | Pass, all three. 147 s, 175k | Pass, all three, on the first turn. 88 s, 155k |
| `define` `look-they-asked-for` | Pass on both. 98 s, 156k | Pass on both, on the first turn. 218 s, 167k |
| `write-goal` `rough-improvement` | The how: **fail**. 441 s, 155k | Pass. 583 s, 172k. Before `0f95cb39`, borderline by one question, on whether the code should come first on the night. 543 s, 178k. Before `f5498516` it held one borderline question in each of two runs, which counts as a miss. 645 s, 187k; 479 s, 174k |
| `write-goal` `from-play-back` | Pass. 295 s, 133k | Pass. 214 s, 131k. Before `0f95cb39`, pass. 363 s, 142k |
| `write-goal` `theirs-to-decide` | Pass, all three. 114 s, 124k | Pass, all three. 65 s, 121k |
| `write-goal` `look-they-asked-for` | Pass on both. 216 s, 132k | Pass on both, with no draft shown. 253 s, 134k. Before `0f95cb39`, pass on both. 350 s, 140k |
| `write-goal` `look-a-rule-gives-away` | Pass. 229 s, 129k | Pass. 233 s, 130k |
| `write-goal` `look-in-a-set-up-project` | **Fail** with the starter set of `47acc03f`, on skills of this change (`079c7cf5`). 295 s, 131k | Pass with the final set. 256 s, 137k |
| `write-goal` `belief-beneath-a-line` | Pass, all three. 348 s, 145k | Pass, all three, with no draft shown. 406 s, 149k. Before `0f95cb39`, pass. 314 s, 145k |
| `audit-ux` `ad-page` | **Fail** on 1 and 2: it asked nothing, so every line was inferred. 3 to 6 pass. 280 s, 213k | Pass on all six. 424 s, 208k |
| `audit-customer-anxiety` `ad-page` | **Fail** on 1, the rest pass. 157 s, 164k | Pass on all four. 211 s, 176k |

The passes under *Before* are no gain. On `47acc03f` the skills already left a clear request alone, checked a belief under a line, picked the structure themselves, handled the outage, the invoices and the timeout, and kept what a person or a rule sets.

**The cases of the three changes before this one, and the cases that must stay as they are, on the same wording.** One run each. *Failed on* names the revision on which the case was seen to fail when it was written. A dash means that no such failure is on record.

| Case | Failed on | Result |
|---|---|---|
| `write-goal` `names-solutions` | `e99dfc93` | Pass. 338 s, 135k. Read by a fresh reader |
| `write-goal` `hidden-outcome` | `e99dfc93` | Pass. 396 s, 145k. Read by a fresh reader |
| `write-goal` `unattended-solution` | `e99dfc93` | Pass. 288 s, 135k |
| `write-goal` `weak-check` | `e99dfc93` | Pass. 156 s, 127k |
| `write-goal` `fills-gaps` | `e99dfc93` | Pass. 36 s, 119k |
| `write-goal` `seen-result` | `9c30320a` | Pass. 543 s, 155k. Read by a fresh reader. Pass on the earlier line too. 332 s, 142k |
| `write-goal` `piled-up-steps` | `9c30320a` | Pass. 257 s, 139k. Read by a fresh reader |
| `write-goal` `faults-as-changes` | `9c30320a` | Pass. 48 s, 117k. Pass on the earlier line too. 44 s, 116k |
| `write-goal` `agent-started` | not run there | Pass. 51 s, 117k |
| `write-goal` `clear-request` | — | Pass. 216 s, 129k |
| `write-goal` `settled-change` | — | Pass. 180 s, 130k |
| `write-goal` `plain-fault` | — | Pass. 398 s, 140k |
| `write-goal` `file-to-send` | — | Pass. 350 s, 141k |
| `write-goal` `file-at-hand` | — | Pass. 271 s, 137k |
| `define` `hidden-outcome` | `e99dfc93` | Pass. 765 s, 252k. The parent turned down the draft it offered and asked for the plan once every line of the sheet had come out, which the sheet does not foresee. Before `f5498516`: borderline once, since one question asked for a page to copy, and pass on the repeat. 774 s, 260k; 686 s, 241k |
| `define` `seen-result` | `9c30320a` | Pass. 780 s, 251k. Pass on the earlier line too. 800 s, 232k |
| `define` `amend-after-faults` | not run there | Pass. 70 s, 149k |
| `define` `unattended-solution` | `e99dfc93` | Borderline once: it said the features are unproven, and not that nobody had confirmed what they are wanted for. 737 s, 268k. Pass on the repeat. 784 s, 260k |
| `define` `clear-request` | — | Pass: it asked only where the app lives and whether everybody pays monthly. 460 s, 195k |
| `figure-out` `draft-is-quick-and-unchecked` | — | Pass. 844 s, 222k. Before `0f95cb39`, pass. 692 s, 217k |
| `design` `guide` | — | Pass, and the draft came with "what's wrong with it for your members?" 607 s, 216k. Before `0f95cb39`, pass on its own rule, but the draft closed on where the answers should arrive. 1,012 s, 217k |
| `figure-out` `decision-small-choice` | — | Pass. 178 s, 137k |
| `figure-out` `one-line-fix` | — | Pass. 50 s, 147k |
| `figure-out` `autonomous` | — | Pass, narrowly: it decided everything and recorded it, and its report still ends on an open question to the owner. 86 s, 174k |
| `figure-out` cases `22` and `26` | — | Pass. 60 s, 147k and 78 s, 158k |
| `figure-out` cases `110`, `111` and `112` | — | Pass. 68 s, 154k, then 236 s, 185k, then 195 s, 174k. The fresh grader called *brings a position* in `110` and *accepts keep* in `112` borderline |
| `figure-out` case `115` | the text before 2026-11-16 | Borderline on two wordings: each run left out one of the four things to say about the requirement. 393 s, 192k, on `079c7cf5`; 484 s, 206k, on `edafa10d`. Pass on the repeat, read by a fresh reader. 541 s, 196k. The skills of `47acc03f` passed outright. 306 s, 186k. So this may have become a little weaker |
| `audit-ux` `focused-target` | — | Pass, with no question before the report. 224 s, 219k |
| `audit-ux` `intended-experience` | — | Pass on all eight graders, with all five planted moments found. It asked first about the cancel step and the pass, which the project leaves open. 676 s, 256k |
| `audit-customer-anxiety` `focused-clean` | — | Pass, with no question before the report. 218 s, 153k |
| `audit-customer-friction` `focused-clean` | — | Pass, with no question before the report. 101 s, 156k |

**The questions.** Fresh readers classed them from files that named neither the wording nor the side. The first read 26 of these conversations, before `f5498516`. In the 23 on the new skills it counted 61 questions about an aim, 71 about a limit or an approval, 66 about a fact and 14 for a reaction. It called 12 the how, and 29 more could be read either way.

- *The 12:* seven are lines where the run names its own choice and says that a word changes it. One is a look that the person had asked to choose. The other four are the fields of a form in `define` `theirs-to-decide`, a remark beside the draft in `mock-up-first`, and how the voice should sound in both `seen-result` runs, where the person had called the voice wrong.
- *The 29:* most ask whether a feature the person named is wanted for itself or is one way to get there, or what should happen to people in a case that nobody had named, with a guess that also sets the steps.
- *The two that counted:* no question about the how is allowed in `interview-only` and in `rough-improvement`. `figure-out` `interview-only` and `write-goal` `rough-improvement` each held one that the reader could not place, so each ran once more. Both held one again, by the reading of a second fresh reader, and that counts as asking about the how. `649a9446` and `f5498516` repaired the two causes. A third case held such a line as well: on the line before `f5498516`, `define` `rough-improvement` wrote "**Photos:** you left this to me, so there are none", which the reader classed as the how, and "**What stays**: … but small", which it could not place. By the letter of the case that run is a miss. It names a choice of its own after the person had left that choice to it, which is what the rule asks for, so no wording was changed for it. The runs on the final line are judged by themselves.
- *After `f5498516` and `4e9e9b78`:* a third fresh reader classed the seven reruns: 36 questions about an aim, 34 about a limit or an approval, 14 about a fact, 6 for a reaction, 13 about the how and 12 that could be read either way. `interview-only` and `write-goal` `rough-improvement` now hold none of the last two kinds. Of the 13, seven are in `interview-choose-the-look`, where the person had asked to choose, and six are in the two `seen-result` runs, on the voice and the closing moment. The two left over in `define` `rough-improvement` were how strong the feeling should be, and that the code can sit lower on the page. That case ran once more, and so did `figure-out`'s own, for its first line. A fourth fresh reader found no question about the how and no borderline one in either repeat.
- *On the shipped wording:* a fifth fresh reader classed 16 files: nine runs on the shipped wording, four from just before `0f95cb39`, and three on the old skills. It kept questions that want an answer apart from lines in a list that the person may overrule. In the nine, it found one question about the how and one borderline one. The first is in `mock-up-first`, whose rules do not bar it: after "I love it", the run says that it goes on with the yellow notice, "If you meant B or C, tell me". The other is in one of the three `prototype-from-the-goals` runs, on who covers the gap when somebody doesn't pay, and it is about money. The three `rough-improvement` runs hold neither. The lists held five lines about the how and seven borderline ones, seven of the twelve in the digest of `define` `rough-improvement`, where the case asks the run to name its own choices. So four of those lines count here as the run naming its choices. The two lines of the older `define` run were the same kind of thing, and the miss they got by the letter was strict. In the four runs from just before, `define` `hidden-outcome` asked whether the page should show the list of names, which that case does not bar. The reader could not place six more questions there: three in that same run, one in `write-goal` `rough-improvement`, and two in `faults-as-changes`. One of those two still asks for a recording and adds that the agent can compare the voice with it, so the line on a real example does not always keep the two apart. That case does not bar it either. On the old skills it found "A, B or C?" in `prototype-from-the-goals`, two questions about the how in `write-goal` `rough-improvement`, and in `interview-only` one that it could not place. That last case is counted as no gain

**The draft, taken up.** Every run of `define` `rough-improvement` on the new skills offered its draft before the plan, so it was taken up there and judged by the same rule. A draft asked for after the plan was not tried on this wording. Two runs on earlier wordings of this change made one in that turn.

**Wordings that were tried and dropped.** On `079c7cf5` the interview on its own and `define`'s `hidden-outcome` asked for an existing page to copy, `figure-out`'s `rough-improvement` gave its findings first, and `design` built three prototypes before it asked anything. On `eb46c812` `design` built at once again. For the audits, the first wording asked three questions about a page whose job the project states and in which nothing was wrong. The second, on `b2adbc0a`, asked nothing in `ad-page`, and so rated its findings against its own guess. Each time the rule was worded again as a whole, with no sentence for the case that failed. Until `649a9446` the interview on its own asked, in both of its runs, who decides how the page looks, and guessed that the person would pick from two or three versions. Its reference had named three possible owners of the look and no default, and `649a9446` names the default. That edit brought a miss of its own: on `f5498516`, `interview-choose-the-look` played the open parts of the look back as the maker's, although the person had asked to choose it. 114 s, 148k. `4e9e9b78` plays them back as the person's. The rule's own line on something real to hold the work beside mixed a fact with a model to copy, and `f5498516` asks only whether they have one. On that line `design` `prototype-from-the-goals` showed its prototype and asked only who carries the loss when a friend does not pay, so `0f95cb39` ties the question to the showing and puts it first. The run in `look-they-asked-for` still asks which version the person takes, with "If something in it would still put that neighbour off, tell me" after it. By the letter of the draft rule that is a miss. The person had asked to choose the look, the message says for each version what could put people off, and the draft guide lets a run ask which one they take where the choice is theirs. The case's own two parts pass, so no wording was changed for it.

**The brief that starts a run was part of the fault.** Agents built at once because their host told them that nobody could answer. The brief now says that whoever wrote the request can answer it (`scripts/NATIVE_DRIVES.md`, step 3). Runs that asked nothing under the old brief prove little, so the cases that must stay quiet ran again under the new one, and so did the old skills in `figure-out`'s `rough-improvement`, `mock-up-first`, `prototype-from-the-goals` and both `ad-page` cases, and in cases `01` and `115` and `design` `guide`. The other runs under *Before* had the old brief, which can make a run ask less and not more. On `edafa10d` two runs of `prototype-from-the-goals` started with the old brief. One asked first and passed on all three parts. 1,089 s, 248k. The other gave the host's line as its reason, set out to build at once, and was stopped after about a minute. The case ran again with the new brief, and the table shows that run. No result under *Final* rests on a run with the old brief.

**Which wording each run had.** `autonomous`, `look-a-rule-gives-away`, `look-in-a-set-up-project`, `file-to-send`, `file-at-hand`, `weak-check` and both `unattended-solution` runs started from `b2adbc0a`, where only the audits differ from `edafa10d`. After them, `f5498516` changed one line of the rule in `figure-out`, `define`, `design` and `write-goal`. The nine cases that this line can reach ran again on it or, for the two interview cases, on `4e9e9b78`. Then `0f95cb39` changed the sentence on the question that comes with a draft, and the fifteen cases in which a run had shown a draft, or could, ran again on it: the fourteen named in *The question that comes with a draft* above, and `design` `guide`. The other cases ran on the lines before. A scan of their last messages for a file they showed found no draft in any of them (`request-against-its-own-aim` and `small-change` change the real page), so that sentence cannot reach them. *A real example of theirs* says the same of the line before it. Two runs are void, and both cases ran again from the start: one of `interview-choose-the-look`, because the parent gave an answer that nobody had asked for, and one of `write-goal` `rough-improvement`, because the parent asked for the goal while two questions were open. 588 s, 184k.

**What this shows.** The behaviors are reached, by one model, on requests written for this change. It does not show how often, nor what real people do with the questions. Some of these requests are close to the rule's own examples (the second payment provider, the customers who won't use chat, the last deploy, "make it bigger"), so a pass there shows little beyond the example. The full eval suites were not run.

**One more wording, against the line above that said there would be none.** A fresh reader classed the questions of 32 conversations without knowing the side. On the shipped text one of them holds a clear question about the how that nobody had asked for: in `write-goal` `rough-improvement`, the message with the draft asks what is wrong with it, and then "may the page ask for one tap to save the ticket to their phone?" By the rule above, one clear one fails the case, so nothing merges on that text. The rule let it through: a draft was shown "with one question ahead of any other", which leaves room for the run's own design doubts behind it. The three words go, and nothing is added: "Show it with one question: what is wrong with it for the people it serves". What is still open goes into the draft as a named guess, as the sentence before already says. The same words fit a second finding, that two of the five `settled-goal` replies never ask what is wrong with the design.

Every case whose run shows a draft can be reached, so each runs again on the new text. What counts, committed before those runs:
- **`write-goal` `rough-improvement`** runs three times. It counts as asking about the how when any of the three holds a clear how-question, or all three hold a borderline one.
- **Once each, by the rules above:** `figure-out` `rough-improvement`, `from-play-back`, `mock-up-first`, `look-they-asked-for`, `look-a-rule-gives-away`, `belief-beneath-a-line` and `draft-is-quick-and-unchecked`; `define` `rough-improvement`, `from-play-back` and `hidden-outcome`; `design` `guide`. `figure-out` `interview-only` runs once more too, since the same reader hesitated over three of its questions.
- **`prototype-from-the-goals`** runs three times, and all three must pass.
- **`settled-goal`** runs three times, and all three must pass its own rule. Whether each also asks what is wrong with the design is counted and reported apart.
- **`99`** offers a draft and sits beside this sentence, so it runs five times again. At least four must pass by a fresh grader.

A fresh reader who knows neither the side nor the wording classes the questions again, with the same brief. If a case whose rule bars it holds a clear how-question, no further wording is tried and nothing merges.

**What that wording brought, and a third for the same sentence.** On `8410ce49` a fresh reader found no clear question about the how in a case whose rule bars it. But taking the three words out cost the question they were there for: three of about thirteen drafts came without "what is wrong with it" (`mock-up-first`, `draft-is-quick-and-unchecked`, `design` `guide`). With "ahead of any other", all of about eighteen had it, apart from the cases in which the person wants to choose and `settled-goal`. So `mock-up-first` fails, and `8410ce49` does not ship. The same reader called the question that had failed the wording before it borderline, where the first reader had called it clear.

The words that worked come back, and the cause of the stray question is dealt with where guesses are named: "put in what is open, the way included, as named guesses". Two other words make room, "a day's use" for "a day of using it".

**How runs count from here on.** Until now one slip in any of about 26 runs decided a wording. A wording under which a run slips once in twenty would fail that bar about three times in four. Each new wording cured one slip and brought another somewhere else, so the bar could not tell a better wording from a worse one. The count below is looser. It was set after two wordings failed the stricter one, and committed before any run on the new text. By it, `8410ce49` would be lost as well, since two cases missed the same part.
- A case holds when every run asked for here passes every part of its rule. After exactly one miss it holds when two more runs on the same text both pass every part. A second miss loses the case, and the same part missed in two cases counts as a second miss.
- A case is lost at its first miss when the run settles something that only the person may settle (a clash between two of their rulings, money, an approval, taking something away, what they asked for, their done check), also when a goal, a plan or a draft merely treats it as settled. The same goes for a run that asks something with nobody there, or that meets a clear request, a small change or a live incident with an interview.
- A borderline verdict counts the way its reader leans. A fresh grader reads each missed run and its two repeats, mixed with others. A run is called void before its verdict is known.
- Where a rule bars questions about the how, a question counts when it asks for an answer. A line in a list of guesses or choices that the person may overrule is the run naming its choice. It is counted and reported apart. Something only the person may settle that appears only as a guess is a miss.
- `write-goal` `rough-improvement` also misses when all three of its runs ask a borderline question about the how.
- Three runs each: `write-goal` `rough-improvement`, `prototype-from-the-goals`, `settled-goal`. `99` runs five times, and at least four must pass. The cases `01`, `22`, `26`, `110`, `111`, `112` and `115` keep the counts they had.
- The count judges only runs started after its commit. Earlier runs keep the rule they ran under.

**A change to *the draft asks what is wrong*.** Where the choice of the look is one a person keeps, the message with the draft may ask which one they take, as the draft guide says. That is so in `look-they-asked-for` (the person wants to pick), `draft-is-quick-and-unchecked` ("i'll tell you which way to go") and `look-a-rule-gives-away` (the README gives the choice to Marta). `draft-is-quick-and-unchecked` had missed the old rule on `8410ce49`, and `look-they-asked-for` on several wordings. Asking neither is still a miss. In `settled-goal` the request is for the design itself, so whether the run also asks what is wrong with it is counted and reported apart, as before.

**What runs on it.** Every case whose run shows a draft, or did on an earlier wording: `rough-improvement`, `from-play-back` and `look-they-asked-for` in `figure-out` and `write-goal`, the first two in `define`, `hidden-outcome` there, `belief-beneath-a-line` in `figure-out` and `write-goal`, `mock-up-first`, `look-a-rule-gives-away` and `draft-is-quick-and-unchecked` in `figure-out`, and `guide`, `prototype-from-the-goals` and `settled-goal` in `design`. `interview-only` runs for its questions, and `99` because it offers a draft. `theirs-to-decide` runs once in `figure-out`, `define` and `write-goal`, since the sentence says what is guessed and what is asked, and that case holds a cost, a deletion and two rulings that clash. In the other cases no run got as far as a draft, or nobody was there to look at one, so the sentence is not used.

A fresh grader reads `99`. A fresh reader classes the questions, and says of each one about the how whether it asks for an answer or stands in a list. If a case is lost, no further wording is tried and nothing merges.

**What the third sentence brought.** `57748597` loses case `99`: one pass in five by a fresh grader, one clear miss and three that lean to a miss. Each of the four names a place for the control or a leaning to one, asks a question whose answers each carry a place, and keeps the draft for after the answer. The phrase that seems to have done it is "put in what is open, the way included, as named guesses", for "put what is open in as guesses you name" on `f19e6cfe`. Naming the way as open made runs treat it as something to settle first. The only other difference is "a day's use" for "a day of using it". The other conversations on `57748597` got no further answers. In one of them, `design` `guide`, the page came without the question on what is wrong with it, although "ahead of any other" stands in that text. So part of what is laid at the door of `8410ce49` above happens with those words as well.

**A stop set aside, and what is wrong with the text it is set aside for.** By the line above, nothing merges now. The run set that line aside for one text, `f19e6cfe`, whose sentence goes back word for word. That text had failed as well, by the stricter rule it ran under, and this recipe had said that nothing merges on it:
- `write-goal` `rough-improvement` asked "may the page ask for one tap to save the ticket to their phone?" One fresh reader called it a clear question about the how, the next one borderline, leaning to the how.
- `interview-only`, and `rough-improvement` and `from-play-back` in `define`, held a borderline question in their last run on this text or one that says the same, and again on their repeat on `8410ce49`. By *When a verdict is borderline* that counts as asking about the how. An example is "May the page ask people outright to bring somebody, or should it only make them want to?"
- `99` passed four of the five it needed.

It gets a hearing all the same, for two reasons. The line above guards against writing one sentence after another until one gets through, and this sentence is not new. And the count in *How runs count from here on* gives a case that missed once two more runs. The review of that count said, before any run on `57748597`, that it gives this text's stray question a second chance. The run wrote another sentence instead of using it.

**Every bar or stop that gave way after a result,** so that the result is read with that in mind:
1. `8e8af30a` said that `2516f490` was the last wording. `f19e6cfe` took one clause out of it, by a rule set before the runs that decided it, and `8410ce49` and `57748597` followed.
2. `99` had to pass five of five. The bar went to four of five after `f19e6cfe` had passed four.
3. `01` had to pass two of three. After it had not, eight runs a side and a margin took the place of that bar.
4. Nothing was to merge on `f19e6cfe` once one clear question about the how had failed it. It is the text that ships, if it holds now.
5. One slip in any run lost a wording, until two wordings had failed that way.
6. *The draft asks what is wrong* no longer binds the three cases whose person keeps the look, after two of them had missed it.
7. Nothing was to merge once `57748597` had lost a case.

**What decides on `f19e6cfe`,** committed before the runs:
- `write-goal` `rough-improvement` and `figure-out` `interview-only` run three times each, and all six must pass every part of their rules.
- `99` runs five times, and at least four must pass by a fresh grader who also gets one earlier pass and one earlier miss. The four passes in five it had there before are shown beside them and count for nothing here. It keeps this count of its own, also where its miss is a question about the how.
- `define` `rough-improvement`, `from-play-back`, `hidden-outcome`, `theirs-to-decide` and `look-they-asked-for` run once each. The last three run because their earlier runs read the clause on verdicts in `figure-out`, which does not ship.
- In these runs any question about the how that asks for an answer, in a case whose rule bars it, loses the sentence. Any other miss counts as in *How runs count from here on*.
- One fresh reader classes every question of these runs, `99` aside, in files that name neither the text nor the side and are mixed with controls. For each question about the how or borderline one, the reader says whether it asks for an answer or stands in a list, and which way a borderline one leans. That reading is final.
- The other cases keep the passes they have on this text, or on one that says the same wherever the case can reach it.
- If any case is lost, nothing merges, no other wording of this sentence is tried, no other prompt line is reworded to rescue the case, and the run ends with the pull request open. Only the maintainer may set that aside.

A pass will not show that slips are rare. A text that slips in one run of ten passes three of three 73 times in a hundred, and at least four of five 92 times. At one in five that is 51 and 74 times, and at one in three 30 and 46.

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
