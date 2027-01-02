#!/usr/bin/env bash
set -euo pipefail
mkdir -p docs/adr src tests scripts verification/recipes
cat > CLAUDE.md <<'EOF'
# Shelfnote

Command-line tool, read-only overdue web page, and model-backed book-metadata extractor validated against a schema check with an automated prompt-tuning loop for a reading club.

## Fixing a fault

Before fixing a fault, write down what in the design allows it, every earlier fix to that part, and the design where it can't happen. If it isn't the first of its kind, build that design and remove the earlier fixes; add a check only for what no design can hold. A true one-off gets a small fix.

## Project surfaces

<!-- setup-project surfaces v54 -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read
`NORTH_STAR.md` and `CONTEXT.md` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom, the principles it holds, how it
  measures progress, and the bets it rests on. Anchor on it for scope, priority, outward claims, and
  decisions the task leaves open. The choices made along the way live in `docs/adr/`,
  never in it. A line gives grounds for a second look, not a veto: before it cuts an option,
  check that it covers the case. Where it does, a person decides; a run with no person present
  follows it and raises the challenge.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did. A record gives grounds, not a veto:
  follow it where its reasons still hold, and reopen it where a premise no longer holds or a need
  it did not weigh makes sense. A run with no person present never reopens a record a person
  holds — a person's decision or rejection, a `Strategy` record, or one whose `Decided by` does
  not plainly say an agent decided it with no person's review — unless its assignment explicitly
  delegates that decision; it raises one to that person, citing it, only on a strong case that
  something material changed; a record an agent decided with no person's review it may reopen,
  listing each first in its report and pull request. A held record binds its reason and the
  trade-off it settled, not a specific it names only as one way to meet them: a run may change that
  specific while the reason holds, naming the record and the reason it kept, unless a person
  plainly chose it; a rejection or a `Strategy` record binds whole. Before proposing work, check
  the records for a rejection that covers it. Spending more money is a person's decision. Write new records per
  `docs/adr/CONVENTIONS.md`.
- **Verification** — `scripts/verify`: how this project checks that its work still does its job.
  Run it before saying a change works, when reproducing a reported problem, and when a change
  touches something one of its recipes covers (`scripts/verify list` shows them); a change that
  needs a check no recipe has — or cannot directly observe what it changes — extends the
  harness with reusable checks or model-readable views (keeping generated captures
  uncommitted). Every change deletes throwaway scripts and keeps checks it meets sound and
  clean without weakening coverage or editing frozen scoring suites, reporting an overhaul
  that is a project of its own or unrelated edits barred by project rules instead. Every check this project keeps is a recipe, the checks it
  runs across the whole tree among them: call their commands directly while iterating, and drive
  the recipe for the evidence a change rests on. Recipes without the ask-first mark are free: run
  them as often as they help.
  Recipes marked ask-first cost money, quota, load on shared systems or effects outside the
  repository: run those only when a person runs them or has agreed. User-facing feature recipes may
  also carry a lasting plain-language spec (`## Goal`, optional `## What must hold` and
  `## Non-goals`) above their entry points and scenarios: keep a person-confirmed `## Goal` fixed
  unless its owner confirms exact revised text or an explicit trusted delegation covering confirmed
  goals changes it (marking any agent-set goal with its delegation), and keep `## What must hold` /
  `## Non-goals` current without silently weakening standing promises. `scripts/verify --help` gives
  the rest.
- **Code work** — load the `code-principles` skill (`.claude/skills/code-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
- **Architecture work** — load the `architecture-principles` skill (`.claude/skills/architecture-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
- **Product work** — load the `product-principles` skill (`.claude/skills/product-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
- **Design work** — load the `design-principles` skill (`.claude/skills/design-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
- **Writing work** — load the `writing-principles` skill (`.claude/skills/writing-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
- **Evaluation work** — load the `evaluation-principles` skill (`.claude/skills/evaluation-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
- **Agent behavior work** — load the `agent-principles` skill (`.claude/skills/agent-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
- **Strategy work** — load the `strategy-principles` skill (`.claude/skills/strategy-principles/SKILL.md`) before scoping a new initiative or capability, or deciding on, planning, reviewing or revisiting a strategic bet, positioning choice, or hard-to-reverse direction in this project.

## Before merging

Fix the root cause, not the symptom. Drive `scripts/verify drive project-checks`; every scenario must pass, and the pull request says
what the drive found.
EOF
mkdir -p .claude/skills/code-principles
cat > .claude/skills/code-principles/SKILL.md <<'EOF'
---
name: code-principles
description: 'Code principles for Shelfnote: how its people want code work done, and why. Use before deciding on, planning, designing, building or reviewing code work in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Fix root causes across every caller.** Repair a defect where every caller passes and fix its sibling sites in the same change, never silencing an impossible or illegitimate state with a downstream guard, retry, or fallback — symptom guards hide corrupt state and leave siblings broken. Yields when the fix is urgent or the sweep is large; then land the instance fix first and name the class fix right after.
- **Take the smallest sound diff.** Settle the design and scope first, including any root cause, sibling fixes and reshaping owed. Among changes that deliver that whole result, take the one that alters least — a smaller diff costs less to review, understand and revert. Yields when the smallest route makes an already-named next change harder.
- **Migrate callers and delete legacy code.** When replacing an internal API or behavior, migrate internal callers and delete unused code, compatibility shims, flags, settings, and obsolete tests in the same change — leftovers mislead later readers and accumulate maintenance cost. Yields when outside callers, an older build still running, or the tested way back depends on it, someone explicitly asks to keep it, or the migration is too large for one safe slice, with tracked follow-up.
- **Prefer small duplication over mode-flag helpers.** Keep small duplication rather than coupling unrelated callers behind shared helpers steered by mode flags — wrong abstractions grow branches and break one caller when another changes. Yields when the duplicated logic encodes one domain rule or invariant that must stay identical everywhere.
- **Parse once at the boundary.** Validate and convert external data (configuration at startup or command entry, requests, external API replies, stored rows, files, model replies, user input) once at entry so internal code trusts the converted form without redundant re-validation or defensive nil checks — scattered reads and checks drift apart and fail late on cold paths. Yields for free text whose raw content is the point.
- **Check interfaces at their source.** Before building on, copying or documenting an API, option or limit, confirm it in the live schema, the installed version or a real call, or in the provider's current documentation where those do not show it, not from memory, a sibling provider or internal code names — assumed interfaces drop options silently or fail at runtime. Yields when a live integration test already pins it.
- **Model the domain in data structures.** Shape types and data structures (sum types, state machines, tables) so impossible states cannot be expressed and coupled flags or scattered phase conditionals collapse into one definition — guards against impossible states get forgotten across branches. Yields when the language cannot express the limit; then enforce it in one constructor.
- **Keep state narrow.** Hold mutable state in the narrowest scope its lifetime needs (return values over mutating caller-owned inputs or module-level state, and locals over long-lived fields) — wide mutable state hides data flow and couples unrelated calls. Yields where in-place mutation is the interface's contract or measured allocation cost demands it.
- **Keep shared logic pure.** Have shared logic work only from its inputs, including the clock, and return values while entry points perform effects — pure logic behaves identically in tests and replays. Yields where the effect itself is the shared behavior.
- **Fail visibly, never invent defaults.** Report a failure or missing value where it happens rather than masking it as success, zero, empty, or a plausible default — swallowed errors corrupt downstream checks silently. Yields where degraded operation is explicitly wanted; then the fallback signals itself as degraded and keeps the original failure readable.
- **Match surrounding conventions or replace everywhere.** Follow the existing pattern in surrounding code unless replacing it everywhere — two ways of doing one thing double what every reader must learn. Yields when replacing every site exceeds one safe slice (with tracked follow-up) or for isolated legacy code slated for removal.
- **Enforce rules with checks, not prose.** Hold any invariant with a type, required argument, lint, or diagnostic test rather than a comment or rule people must remember — memory-enforced rules break quietly. Yields when no check can hold it or maintaining one costs more than the mistakes it catches; then write it where the next session will read it.
- **Test observable behavior, not internals.** Assert caller-observable outcomes through the public interface so a test fails when behavior breaks and survives when only internals change — tests coupled to implementation break on refactors and miss real regressions. Yields for a unit with no caller-facing interface yet, tested at its own edge.
- **Write concrete, falsifiable test expectations.** Test with concrete inputs and literal requirement-derived expected values (never re-deriving expectations with production logic or asserting a fixture against itself) — self-referential checks pass when the logic is wrong. Yields where an independent reference oracle supplies expected values.
- **Run real collaborators; double only outside boundaries.** Test against real internal modules and in-process stores where practical rather than mocking internal collaborators, reserving test doubles for outside boundaries (external services, OS or I/O edges, clocks, randomness, or injected faults) — mocked internals prove the mock's assumptions instead of the system and break on refactors. Yields where the real collaborator is too slow for that test tier (paired with a test on the real path) or cannot run in the test environment (stated as unverified).
- **Show the bug failing before the fix.** Accompany every bug fix with a test seen failing for the predicted defect itself (not a setup or syntax error), with the failing output shown — that failure proves the cause was understood. Yields when no automated test can reproduce it; then show the real failing run.
- **Never weaken a check to pass.** Never reach green by removing, skipping, or loosening a check — a green check that hides a failure is worse than a red one. Yields when the check itself is wrong; then update it and state why.
- **Put the test seam where the failure risk lives.** Keep risky wiring (which source, value, or freshness reaches a decision) behind one testable boundary rather than extracting easy math into a pure helper while leaving the risky shell untested — testing only the easy part leaves real failure paths unverified. Yields for thin pass-through shells with no branching or coordination logic.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling code work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
mkdir -p .claude/skills/architecture-principles
cat > .claude/skills/architecture-principles/SKILL.md <<'EOF'
---
name: architecture-principles
description: 'Architecture principles for Shelfnote: how its people want architecture work done, and why. Use before deciding on, planning, designing, building or reviewing architecture work in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Keep one authoritative home per fact.** Give every fact one authoritative home and derive all other copies from it — duplicate sources drift silently while only one gets checked. Yields when measured cost demands a cached copy verified against its home, or when copies are meant to evolve separately.
- **Extend the existing concern owner.** When a part owns a concern by its purpose (routing, permissions, experiment allocation, feature switching), not merely by exposing a usable API, extend it or fix small gaps inside it rather than adding a parallel mechanism or placing the need on an unrelated part — a second path drifts and stays invisible to everything keyed on the owner. Yields when a concrete failure shows the owner cannot express the need without changing its meaning.
- **Widen or compose before adding concepts.** Within one concern, exhaust widening an input, setting, or contract, or composing existing mechanisms, before adding a field, setting, mode, abstraction, or domain term. Compare effects and carried values regardless of name — every concept burdens callers, readers, guards, and documentation, and later agents copy it until it sprawls. Yields when neither can express the need without changing existing meaning or incurring a concrete cost that outweighs the concept, naming the checked parts.
- **Earn new standing mechanisms.** Add a standing mechanism (service, scheduled job, dependency, vendor, or stored state) only when a current product requirement, failure, abuse, or bill exposes a gap the standard library and existing parts cannot fill within their purpose. Choose the narrowest fit — each adds ongoing state, cost, cognitive load, or external lock-in. Yields when law or contract requires it before a gap shows.
- **Shape for committed plans, not speculation.** Shape a mechanism for committed plans or a second user that exists now (never blocking that path), pulling planned migrations forward over workarounds on the paths they retire, without generality nobody has raised — work shaped only for today gets redone when the plan lands, while speculative generality weighs down every change. Yields when the planned path does not fit or costs clearly more now than adapting later.
- **Audit guarantees before replacing a working part.** Before replacing or retiring a working part, list what callers rely on from actual code, tests, and behavior rather than a summary, showing how the replacement keeps each guarantee or why it is dropped — unstated guarantees resurface painfully after the switch. Yields for urgent outage or security fixes, listing right after, or when all callers move in one test-pinned change.
- **Keep caller-specific choices and vocabulary with the caller.** Keep a caller's own decisions, concepts, labels and execution bindings (such as its endpoint or handler) out of shared contracts and logic. Internal test, QA and staging modes, flags and invariant bypasses belong in their harness, fixtures or environment — callers can change independently without inheriting another's wiring or exceptions. Holds without a yield. Mechanics all callers share alike, such as tracing or retries, belong to no single caller.
- **Cross boundaries only through public interfaces.** Reach another module's or domain's behavior and data only through its public interface, keeping internal helpers, private state, and owned storage behind that boundary — bypassing the interface circumvents invariants and locks internal representation to outside callers. Yields for read-only reporting or analytics queries that join across stores directly, or one-time data migrations.
- **Keep domain logic out of delivery entry points.** Keep business rules and calculations in domain modules independent of transport, UI, or CLI types (requests, responses, components, arguments) rather than embedding them in route handlers, UI components, CLI parsers, or event consumers — rules buried in delivery code cannot be tested or reused without that stack. Yields for thin pass-through handlers or views with no domain rules of their own.
- **Drop pass-through layers.** Remove layers that only forward calls — each adds a file to read and change while deciding nothing. Yields for adapters and test seams kept thin on purpose.
- **Keep shared logic pure.** Have shared logic work only from its inputs, including the clock, and return values while entry points perform effects — pure logic behaves identically in tests and replays. Yields where the effect itself is the shared behavior.
- **Give each lifecycle one transition owner.** Route a record's status changes through one single owner rather than updating status from scattered places — scattered transitions reach states nobody designed. Holds without a yield.
- **Bound data-driven work.** Cap work and memory whose volume comes from data (queries, pages, payloads, caches, per-item calls, model chains, retries) with explicit size, count, stopping, and time limits, each set once where owned; a caller adds no second cap for a limit a verified semaphore, bounded queue, or gateway already enforces explicitly (such as max concurrency, max queue depth, or spend ceiling) — unbounded volume exhausts memory, budgets, and shared systems, and duplicate caps add waiting. Yields for a small fixed set of items or calls, or streaming in constant memory.
- **Give every wait an exit.** Give every external wait a defined way out (completed, retried a bounded number of times, or timed out, failed, or escalated) — waits without exits hang forever. Yields for long-lived listeners such as queue consumers that still stop cleanly on shutdown.
- **Ship risky releases and data migrations with a verified way back.** Ship high-risk releases and changes to irreplaceable stored data with a feature switch, rehearsed migration on a copy, or verified rollback and backup-restore path shown with the change — a failed release or migration without recovery strands live users and data. Yields where a standard commit or image revert restores prior behavior and data, or the data can be rebuilt from inputs.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling architecture work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
mkdir -p .claude/skills/product-principles
cat > .claude/skills/product-principles/SKILL.md <<'EOF'
---
name: product-principles
description: 'Product principles for Shelfnote: how its people want product work done, and why. Use before deciding on, planning, designing, building or reviewing product work in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Cut steps and gates ahead of value.** Give people what they came for in as few steps as possible with defaults that work out of the box, without asking for what the product already knows or gating ahead of the answer — extra steps, upfront setup, and premature gates lose people. Yields for protective gates (sign-in for saved work, consent, abuse limits, irreversible confirmations) or steps required to choose or verify what follows.
- **Build for a real need.** Add a feature, setting, or step only for a real need named in the change, and question a stated requirement much of the work rests on when its reason is unstated — every addition burdens every user and must be maintained. Yields for a pre-launch bet stated as one or a legal or compliance requirement.
- **Count the work a cut shifts to users.** Before cutting scope, even before launch, compare the intended task with and without it. Weigh the steps people would repeat and the tools they would have to build or run against what the cut saves — a simpler product can make the same job harder. Yields when no intended task changes.
- **Unpack umbrella labels against live reality.** Before committing scope from a pitch or umbrella feature name, inspect what currently ships and split the label into the concrete capabilities it bundles — debating abstract labels or stale specs commits teams to speculative work nobody explicitly chose. Yields for early brainstorming explicitly framed as exploration.
- **State costs before irreversible or metered acts.** State what will be consumed and what comes back before any act that spends resources, takes long, or cannot be undone, with no unannounced spending defaults — surprise costs feel like a trick. Yields when the cost is negligible.
- **Never silently degrade accuracy or completeness.** Never shorten a wait by silently thinning or approximating what the person receives — a fast wrong answer costs more trust than the wait it saved. Yields for clearly labelled streaming, paginated, partial, or approximate results while the full answer completes or instead of it.
- **Steer from observed behavior.** Base product calls on observed user behavior named in the change, shipping once good enough so live use steers the next round — live use beats anecdotes and speculation. Yields while no users exist yet; then name the call as a bet.
- **Verify the gap and noise floor before acting.** Confirm a reported gap is real, not a channel difference or a confounder, and measure its baseline noise before building or tuning against it — otherwise work chases artifacts and solves problems that are not there. Yields for a stated pre-launch bet with no live baseline yet, or for low-volume live products where sample sizes cannot clear statistical noise and direct qualitative evidence (replays, interviews, or concrete observed failures) grounds the move as an explicit bet.
- **Protect user work from loss.** Never let refreshes, releases, cancellations, or method changes destroy work a person created or earned — losing unforced user work causes the deepest harm. Yields to the person's deliberate informed act or legal retention deletion with advance warning and export.
- **Cap variable spend with clear fallback UX.** Put a hard cap and off switch on variable per-use costs above sensible use, queueing stopped work or telling the person why and how or when it can continue — one runaway loop or bad actor must not set the bill. Holds without a yield; only the owner moves the cap.
- **Give notice before breaking relied-on behavior.** Give visible advance notice before shipping breaking changes to documented contracts, interfaces, or established workflows — silent breaks shatter what people built on them. Yields for pre-launch or opt-in changes, or when removing harmful behavior, with notice right after.
- **Name how a feature proves it worked.** State before building the observable result that will show a feature worked, where to read it, and what observable miss triggers a revisit, pause, or removal — otherwise shipped cannot be told from working and unworked bets linger. Yields for a bug fix restoring known behavior or a small directly observed capability carrying no risky bet.
- **Keep a loan usable offline.** Let a librarian check a book out and back in on the club computer without a connection — clubs meet in rooms without Wi-Fi. Yields for sharing the loan with another branch.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling product work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
mkdir -p .claude/skills/design-principles
cat > .claude/skills/design-principles/SKILL.md <<'EOF'
---
name: design-principles
description: 'Design principles for Shelfnote: how its people want design work done, and why. Use before deciding on, planning, designing, building or reviewing design work in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Write the intended experience first.** Before designing or judging a surface, who it serves, their situation, their top questions, what the project wants from them there and how the moment should feel are written down where the work shows them and used to judge it — otherwise the surface answers its maker instead of its person. Yields for a change that alters none of what the surface answers, what the project wants from its person there, or how it should feel.
- **Lead with one primary focus.** Lead each surface with one thing — what the person came for, or what the project wants where it serves the same moment — establishing prominence by quieting competing chrome and using hierarchy over color alone — without one focal point, people take in nothing. Yields when the surface compares equal items side by side.
- **Remove elements that earn no place.** Keep an element only if the person would miss it or it serves the project's aim for that moment; cut or demote everything else — needless elements crowd the surface and feel pushy. Yields for disclosures required by law, contract, or safety.
- **Explain through form before prose.** Communicate what each element is through labels, marks, order, and layout before adding explanatory sentences, fixing confusing surfaces in the interface itself rather than adding copy — people scan and skip instructions. Yields for reading content, offer or pricing framing that addresses switching risk, a brief line beside an unfamiliar term, or disclosures before costly or irreversible acts.
- **Show the main point directly.** Lead with the purpose, answers people need, next step and any caveat that changes the decision, always including the return date on each overdue row. Keep deeper rationale and secondary detail available on demand — people miss the point when it is collapsed or buried under its rationale. Yields when a summary must stand in for a point too large for the space.
- **Keep counts consistent and labelled.** Count each quantity one way across adjacent views and show its unit and what it counts on the figure or label — conflicting or unlabelled figures make people guess which to trust. Yields when two figures measure different things, each clearly labelled.
- **Organize around the person's task.** Structure surfaces around the person's activity and mental model rather than internal tables or subsystems — exposing internal wiring forces people to learn the machinery. Yields for admin or diagnostic tools meant specifically for inspecting underlying system objects.
- **Show rendered options for look and flow.** Settle first what a new or reworked surface must do for the people who use it and for the project, then show the owner two or three prototypes, each taken as far as it can go toward that by a different idea, with one recommended; the owner picks one by taste, while what sits inside it, such as where a button goes, is settled for them and listed — many designs reach one outcome equally well, and people judge best by looking. Yields for a part added to or changed within a design that stands, for a one-off page made only to explain something, where the owner leaves the look to the agent, and where nobody is there to pick, when the recommended one goes ahead; calls that change what people can do or pay still go to the owner.
- **Build accessible visual surfaces.** Ensure every control works by keyboard, announces a clear screen-reader name, and meets readable contrast and hit-target sizes, showing manual checks for what automated tools miss — an inaccessible surface shuts people out entirely. Yields for a throwaway draft made for reaction, or a change touching none of controls, focus order, semantics, or contrast.
- **Inspect real renders against worst real content.** Check actual renders across target viewports with harsh real content (such as long, empty, numerous, translated or missing items) and show the check with the change — code and tidy samples hide broken layouts. Yields for a throwaway draft made for reaction, or for fully known, fixed content in a fixed viewport where one render suffices.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling design work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
mkdir -p .claude/skills/writing-principles
cat > .claude/skills/writing-principles/SKILL.md <<'EOF'
---
name: writing-principles
description: 'Writing principles for Shelfnote: how its people want writing work done, and why. Use before deciding on, planning, writing or reviewing documents, CLI messages or web copy in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Keep living docs current and timeless.** Update documents, comments, and descriptions in the same change as what they describe, stating how the system works as it stands without change narration or relative time ("as of now", "currently", "newly added", "previously", "soon") and anchoring genuinely time- or version-bound facts to an explicit date or release — stale prose and unanchored timing rot silently and bury current behavior in past diffs. Yields for dated records (decision records, changelogs, release notes, migration notices, postmortems, and dated proposals) whose job is preserving change over time.
- **Lead with what the reader must decide or do.** Open documents with what the reader needs to decide or act on, putting background after — readers stop early and read endings least. Yields for searchable reference material and sequential tutorials or narratives that build step by step.
- **Reports end at the destination.** Fold corrections into the final report and present the verified result, with what was worked around and what is still blocked or left undone, rather than the false starts behind it — readers act on the conclusion, not a transcript of the search. Yields for append-only logs or postmortems where chronology is the deliverable.
- **Use one term per concept.** Keep one consistent term for each concept across user-facing surfaces and docs — a second name reads like a second thing. Yields when quoting an external source's term marked as theirs, or when two audiences know the thing by different words; then map both to one defined term.
- **Match the reader's vocabulary and detail level.** Use words the intended reader knows at the detail level they need, keeping internal plumbing (commit hashes, internal IDs, file paths) out of non-technical text — unfamiliar jargon and plumbing stop reading cold. Yields for a coined project term defined once on first use, or when the reader asks for internal detail.
- **Cut filler for concrete facts.** Replace throat-clearing, empty intensifiers, and unbacked superlatives with concrete facts, actions, or reasons — filler delays the point and sounds like hype. Yields for social greetings or creative writing where warmth or cadence is the point.
- **Fit voice to the moment.** Keep voice human and consistent while matching stakes (plain facts, accountability, and next steps first during failures, quieter in daily work, and absent from outputs the person presents as their own) — jokes during failures spend trust and brand voice intrudes on daily work. Yields for creative or editorial writing where readers chose that voice.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling writing work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
mkdir -p .claude/skills/evaluation-principles
cat > .claude/skills/evaluation-principles/SKILL.md <<'EOF'
---
name: evaluation-principles
description: 'Evaluation principles for Shelfnote: how its people want evaluation work done, and why. Use before deciding on, planning, designing, prototyping, building or reviewing evaluation work in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Pre-register the decision rule.** Write down before the first deciding run (with a timestamp showing it came first) the measure, pass rule, run count, and stopping rule — bars set after seeing numbers approve whatever happened. Yields for calibration runs that measure spread or sensitivity without deciding anything, or for a low-stakes, easily reverted smoke check claiming no measured gain.
- **Verify the check catches a known bad case.** Show that a measure flags an example known or deliberately made to be worse (failing for the predicted defect itself rather than a setup error), and show that run with the result — an untested check may never fail. Yields when no worse example exists or can be made; then report it as an unverified proxy and base no keep-or-discard decision on it alone.
- **Isolate one change per comparison.** Base any claim about a change on arms differing in that change alone — when two changes ship together, neither can claim the movement. Yields when only the combination ships; then judge the combination without attributing parts.
- **Measure against a real baseline.** Judge any new model, prompt, or mechanism by its difference from the current system or simplest viable baseline (such as the bare model or a simple rule) rather than a standalone score or weaker strawman — raw scores measure task easiness, not what the added complexity bought. Yields when checking an absolute safety or contract floor, or for a low-stakes, easily reverted smoke check claiming no comparative gain.
- **Match evaluation conditions to real use.** Run comparisons on inputs, load, and settings resembling real use — mismatched conditions measure the fixture rather than the change. Yields when nothing comparable exists yet; then label the result a proxy.
- **Report run count, spread, and power.** Report run count and spread alongside every number, reading differences against baseline noise and sample power and calling results inside noise or underpowered flat reads inconclusive — noisy or underpowered reads prove neither gain nor safety. Yields for a low-stakes call that a revert fully undoes (a routine catch-and-quiet smoke check, or a small sample agreed in writing before the run); then report the sample and claim no proven gain.
- **Verify the candidate actually ran.** Confirm from actual run behavior (not labels or config) that the candidate path executed without cached, skipped, or fallback work standing in, tallying harness failures separately from candidate failures — silent stand-ins and harness crashes distort scores. Yields for identical overhead across arms too small to sway the decision.
- **Keep graders outside candidate write access.** Keep scoring code, tests, and grading cases out of the candidate run's write access — an optimizer that can edit its scorer can raise numbers without improving the work. Yields when the task itself edits the evaluation, verified by independent review or a frozen baseline.
- **Score the result, not the route.** Judge a run by the state it leaves and what the person got, scoring a step only where the step itself is owed, such as a safety check or a required approval — a scorer tied to one route fails better ways of working. Yields when diagnosing why a run failed.
- **Read the moving items before acting.** Before acting on a score shift, inspect the items that moved in every arm that finished, not only the winner, sort them by cause, and show that breakdown — gains can be accidental, drops can match deliberate changes, and only every arm's items show what caused what. Yields when no cause breakdown could change the decision.
- **Pair target gains with opposite-failure checks.** Pair every target metric with a check on the opposite failure (false positives, stay-quiet cases, regressions elsewhere, or added end-to-end task cost and time) and on the outcome it stands for — one-sided metrics reward over-triggering or breaking neighbors, and a proxy can rise while its outcome falls. Yields for purely mechanical changes that cannot affect other cases.
- **Match evaluation machinery to stakes.** Skip heavy judge stacks for low-stakes internal work, and invest in an AI judge calibrated against human judgment for high-stakes or high-autonomy systems where human review is the bottleneck — over-building slows iteration, while under-building stalls autonomy. Yields when a fast deterministic check already holds the bar.
- **Score on held-out data.** Never judge a change solely on the data used to tune it; score on a named held-out set — in-sample scores measure recall rather than generalization. Yields when no held-out data exists yet, or for a low-stakes, easily reverted smoke check; then label the score in-sample.
- **Pin subject, judge, and setting versions.** Record exact versions and settings of both the measured subject and the evaluator, model, or harness scoring it, marking results stale when either moves — stale numbers and unrecorded settings mislead later decisions. Holds without a yield.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling evaluation work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
mkdir -p .claude/skills/agent-principles
cat > .claude/skills/agent-principles/SKILL.md <<'EOF'
---
name: agent-principles
description: 'Agent behavior principles for Shelfnote: how its people want agent behavior work done, and why. Use before deciding on, planning, designing, prototyping, building or reviewing agent behavior work in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Fix the layer that failed.** When model output is wrong, diagnose whether the fault lies in missing data, missing code safeguards, context, or instructions, and fix that layer, naming it — prompt patches over wiring faults cost every run and cure nothing. Holds without a yield, since the layer named may be instructions.
- **Edit and reconcile instructions in place.** Read any edit or new instruction alongside everything else the model receives (including examples) and rewrite, merge, or remove conflicting or overlapping rules where they stand instead of piling on extra rules or louder emphasis — competing instructions split attention and make models pick unpredictably. Yields when you cannot edit the conflicting text (such as vendor instructions); then name the explicit override.
- **Write instructions for the class, not the incident.** State the condition, obligation, and trade-offs for the class of cases rather than patching the one incident that surfaced it — incident-fitted wording breaks on neighboring cases. Yields where runs needed literal steps, or where law or a contract fixes the wording.
- **Keep prompts lean and outcome-only by default.** Author action prompts and skills as goal, sharp falsifiable acceptance criteria, hard bounds, and shared contracts with zero procedural "how" (cutting environment restatements, routine step order, and micromanaged workflows), reserving data and examples for knowledge skills — prompt bulk and prescribed methods drain attention every run and lock better models into brittle paths. Yields when a live test on current models proves they still fail sharpened acceptance criteria without a concrete mechanism, or when law or an explicit user ruling fixes the method.
- **Condition only on observable inputs, including empty or absent ones.** Base instructions only on facts and tools the model actually receives, and state what empty or missing inputs mean (including reporting uncertainty when silence is ambiguous) — models cannot act on unpassed distinctions and fill ambiguous silence by guessing or refusing. Holds without a yield.
- **State both the finish line and the abort exit.** Give every goal-directed or thoroughness-pushed run an observable condition for when the work is enough and an explicit valid exit to stop and report an impossible, contradictory, or unverified task — without a finish line models spin and over-verify, and without a valid abort exit they fabricate results or game checks. Yields for single-pass open-ended generation with no pass-or-fail or sufficiency bar.
- **Test prompt edits on catch and quiet cases.** Try any edit to instructions, inputs, or allowed actions on one case it must catch and one where it must stay quiet, inspecting inputs, choices, and outputs and showing both runs — reading prose cannot predict behavior. Yields for comments or formatting that change nothing the model sees or can do.
- **Put meaning in prompts, exact rules in code.** Leave meaning judgments to the model and enforce exact rules (counts, arithmetic, schemas, hard invariants) in code — phrase matching misreads meaning while models drift on exact checks. Yields for fast auditable code checks, cheap code pre-filters tuned to over-trigger ahead of a model, or rules no code can express.
- **Allowlist what reaches the model.** Select fields shown to the model one at a time, omitting anything it neither needs nor may repeat — models repeat what they read. Yields when the model must know a restricted fact; then guard it with both instruction and code.
- **Re-verify prompts on model or harness switches.** When the underlying model or harness changes, re-run prompt checks and representative task samples and show the results, then try the work without each instruction, step or helper added for the old model's weaknesses and remove what no longer helps, leaving guards on access, spend and irreversible acts in place — a new model inherits files, not prior trust, and an outgrown workaround costs every run. Yields when no check exists yet; then state that the prompts are unverified on the new setup.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling agent behavior work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
mkdir -p .claude/skills/strategy-principles
cat > .claude/skills/strategy-principles/SKILL.md <<'EOF'
---
name: strategy-principles
description: 'Strategy and decision principles for Shelfnote: how its people want strategy work done, and why. Use before scoping a new initiative or capability, or deciding on, planning, reviewing or revisiting a strategic bet, positioning choice, or hard-to-reverse direction in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Reconstruct the other side's reason before calling it wrong.** Before dismissing an outside actor's choice or prevailing practice as a mistake, assume competent people there saw the obvious objections, test what hidden constraint, incentive, or trade-off could explain it against evidence, and name what differs here or what evidence refutes that explanation — armchair criticism misses real domain traps while unchecked deference rationalizes real dysfunction. Yields when direct evidence already establishes an error or a hard floor is crossed.
- **Relieve the binding constraint first.** Before committing effort, spend, or new surface to a new initiative, identify the constraint currently capping the outcome you aim to move and verify that the move eases it — additions off the bottleneck add permanent ownership cost and distraction without moving the result. Yields for mandatory safety, legal, or ruin-prevention work, defect or ownership-cost reductions, and small fixes met along the way.
- **Rule out ruin before weighing upside.** Reject any bet whose plausible downside threatens survival, solvency, existential lock-in, or permanent trust loss, regardless of its average upside — an unrecoverable loss ends the game and cannot be averaged out across future bets. Yields when inaction carries an equal or greater existential threat, naming the threat and the exit trigger.
- **Make non-build moves and inaction compete equally.** Before funding or building a new capability, evaluate leaving things alone and the strongest non-build lever (terms, copy, pricing, process, or a bounded manual step) on equal footing — builders default to adding code even when abstaining or changing terms solves the problem without permanent code ownership cost. Yields for confirmed defects or security gaps requiring a code fix, or where a binding external obligation fixes the built capability.
- **Anchor projections to outside base rates.** Before relying on a plan's forecast for adoption, conversion, external timelines, or returns, check how comparable past efforts actually turned out and state the concrete difference here — inside stories systematically overweight best-case paths, and faster build speed does not compress human-world base rates for adoption, external waits, or market response. Yields when no comparable reference class exists; then label the forecast an unanchored bet and cap exposure accordingly.
- **Match the decision rule to the payoff shape.** Before rejecting an uncertain bet on median base rates or claiming steady returns, check whether its payoff is symmetric or right-tailed (bounded, non-ruinous downside with asymmetric upside) and weigh bounded zero-ruin swings by expected value and least regret rather than median base rates — median-only filtering kills cheap asymmetric bets with positive expected value, while unanchored optimism mistakes them for predictable income. Yields when the downside carries ruin, high irreversible cost, or permanent ownership drag.
- **Model counterparty incentives and responses.** Before committing to an external move that depends on competitors, platforms, partners, suppliers, or regulators, trace each party's actual payoff and likely response once you act — plans that assume other actors stay passive or act against their own incentives fail on first contact. Yields when no outside party's reaction can materially alter the outcome.
- **Minimize avoidable external dependencies.** Prefer self-contained strategies and products over relying on outside platforms, gatekeepers, partners, or recurring external handoffs — unowned dependencies add policy risk, lock-in, and waits your own speed cannot compress. Yields for a bounded temporary test, or when the external party provides leverage, distribution, capability, or required authority a self-contained path cannot match, with the exit cost or fallback named.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling strategy work done — check it against these principles — together with any other loaded principles skills — from a fresh start (a new session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated context is available; skip small, local, reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check,
and if structural departures remain afterward — or two principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the principle and why.
Whenever you cite a principle from this skill, name the specific choice it changed, and cite only
skills you read in this session.
EOF
cat > CONTEXT.md <<'EOF'
# Shelfnote

Tracks borrowed books for a reading club.

## Language

**Loan**:
One book lent to one member, from checkout to return.
EOF
cat > NORTH_STAR.md <<'EOF'
# North Star — Shelfnote

What Shelfnote is for, for whom, and how it measures progress. A line gives grounds for a second
look: before it cuts an option, check that it covers the case.

## Purpose

Readers get the books they want without making volunteer organizers chase loans. Lost loan records stand in the way.

For: volunteer organizers of small reading clubs.
Not for: libraries with a catalogue system of their own.

— hypothesis: from the README. 2026-05

## Goal

Wanted books reach the next reader with less volunteer chasing.

— hypothesis: from the README's commands. 2026-06

## Principles

- It never asks a member for anything but a name.

— ruled: 2026-05

## How we know

- Wanted books reaching the next reader — up.
- Volunteer chasing still needed — down.

— empty: no collection method chosen; actual club records would fill it.

## What this rests on

- Organizers will keep a command-line tool running if it saves them the chasing.

— hypothesis: untested beyond the first club. 2026-06

## Open

None yet.

## Strategy choices in force

- New releases reach clubs through the library network's newsletter, not a website
EOF
cat > docs/NORTH_STAR_CONVENTIONS.md <<'NORTH_STAR_CONVENTIONS_EOF'
# North Star Conventions

A North Star is a project's standing statement of what it is for: one short document holding
its purpose, its goal, the principles it holds, how it measures progress, and the bets it rests
on. It lives in the project's own repository so every session and every contributor — with or
without any particular tooling — starts from the same base when it decides anything a task's
own contract does not settle. It is the project-level counterpart of a task-level spec: a task
contract governs one piece of work and resets when it ends; the North Star persists across all
of them and is edited on purpose.

**It holds what decisions are judged against, never what they chose.** A decision weighs the
project's ends (what it is for), measures, principles and bets and picks an option; that chosen option is the
decision's output, and it lives in the project's decision records. Kept to those inputs, the
document changes only when the purpose, a principle or a bet changes, and a later session never
mistakes a tactic for the mission.

**It informs; it never binds.** A boundary that must be enforced on a piece of work is
encoded in that work's own binding contract (for manifest-dev users: `/define` routes a
"never" whose violation would be unsafe or irreversible to a Global Invariant). Keeping
that line is what stops the document becoming a rulebook nobody reads.

**A line gives grounds for a second look, never a silent veto.** When a line seems to cut
against an option, first check that the line covers this case: most apparent conflicts come
from reading a line wider than it was written. Where it does not cover the case, the option
stands, and the session says why the line does not apply. Where it does, a person decides. A
run with no person present follows the line, brings the challenge to the owner and carries on;
it never departs from an end or a principle by itself. No session drops an option unseen because
a line cuts against it. A `Strategy` decision record, whose guiding choice the *Strategy choices in
force* list shows, is held by a person: a run with no person present follows one that covers its
case and raises it to the owner, citing it, only on a strong case that something material changed,
unless its assignment explicitly delegates that decision.

**This file is this project's North Star convention, and it governs.** Everything needed
to read, fill, and maintain `NORTH_STAR.md` is here — no tool, plugin, or prior knowledge
required. Tooling that carries its own North Star defaults defers to this file. That
deference makes this copy a fork: improvements to any shipped default never reach it, and
no sync carries them, because a project's own file is precisely what tooling must not
overwrite. Keeping it current is this project's job — port what the project wants from a
later default, and keep what it has ruled for itself; re-running the setup that installed
this file is one way to see what a current default carries.

## Where it lives

`NORTH_STAR.md` at the repository root, made resident so sessions meet it without being
told to look: import it from the project context file where the host supports imports,
and state the instruction to read it at session start regardless. One document per
repository; comparisons *across* projects belong to whoever owns the portfolio, not to
any one repo.

Keep it standalone-first: detail moves to an adjacent linked document only when a section
outgrows the page, never pre-emptively.

## Positions and their states

A **section** is one of the six below. A **position** is one claim carrying one
state: a section written as prose holds one position per claim, and a section written as a
list holds one per entry. Every position carries its state as a dated provenance note — for example,
`— hypothesis: matches ourselves; no outside user has confirmed it. 2026-08` or
`— empty: no audience named. What would fill it: a person with a situation. 2026-08`.
Without the state, a measurement, a guess, and a decision all read as equally settled.
A provenance note is short: the state, its grounding (for an `empty` position, what would fill
it), its date, and the titles of any records behind it. How a position came to read as it does
is history, and history lives in those records.
The following table defines the four states:

| State | Means | What moves it |
|-------|-------|---------------|
| `evidence` | Something happened in the world, dated | New evidence |
| `hypothesis` | Best current thinking, untested | A test |
| `ruled` | An authorized choice, naming its decider and any delegation | A new authorized ruling within its scope |
| `empty` | Nobody has answered — written **with what would fill it** | Whoever answers it |

`ruled` is separate from `evidence` because evidence is about the world and a ruling is
a choice: one is falsifiable, the other is not, and a form that calls both "evidence"
cannot say which positions a measurement could ever move. An `empty` position is never
left bare — without its filling condition it reads as an oversight instead of an open
question.

A position also goes stale without anything contradicting it. When the work a project
actually does drifts away from what a position says — every piece of it defensible on its
own, none of it contradicting the text — the position keeps steering at a shape the project
has left. Divergence is as much staleness as contradiction, and it is quieter: nobody meets
it, because no single session is inconsistent with the text. A session that notices a
mismatch notes it — a note, never a question — and leaves the position alone; what makes it
actionable is a run of them, which no one session can see. Treat the accumulation as a signal
for the owner or an explicitly assigned delegate to weigh within their authority. It does not
itself authorize a change or a scheduled review.

**The update asymmetry — the one rule every maintainer needs:** new evidence may *lower*
a position's state (an `evidence` position whose grounding stops holding drops to
`hypothesis`, with one line naming what would settle it). The position text itself
changes only by an authorized ruling, and each position change is remembered in the project's
decision records — the North Star states current direction; the records remember why it moved.
The owner may explicitly delegate specified decisions or record maintenance within an assignment.
The record names the decider, the delegation, and its bounds; it never represents an agent's
choice as the owner's own ruling. Owner-retained ends and bounds stay with the owner. Reading
contrary evidence, running unattended, or holding write access grants no authority to change them.
Without applicable delegation, lower states and flag or ask; with it, make only the assigned
change. Mechanical maintenance of an index is not a new strategic decision.

## What a line may be

Every position in *Purpose*, *Goal*, *Principles*, *How we know* and *What this rests on* is one
of four kinds, and nothing else; *Open* holds questions, and the strategy list holds titles and
their signposts:

- **An end** — what the project is for, or whom it serves. Asked "why does this matter?", it
  has no deeper answer inside the document.
- **A measure** — how the project measures progress on one part of its goal: what is counted,
  which way it should move, and a floor where the floor is itself something the owner holds,
  such as "never worse than what people do by hand today".
- **A principle** — a limit or a trade-off the owner holds even when evidence says crossing it
  would pay. That is what separates it from a choice.
- **A bet** — a belief about the world that, if false, would change the goal or end one part
  of the project. A bet the owner states is still a `hypothesis` until something tests it.

**The test for any line.** Would the owner re-tune it when evidence moves? Then it is a chosen
option, not one of the four: it belongs in a decision record, and a dated target — a value a
measure should reach by a date — belongs with the work pursuing it: the destination of the effort
(the named body of work) that pursues it, where the project tracks work that way, or else the
decision record of the choice it serves. A bet differs: evidence tests it and may lower its
state, but nobody tunes it for a better result, the way a price or a channel is tuned. The
choices themselves can matter a great deal; they leave because they are outputs of the
document's inputs, and a copy here would make a later session protect a tactic as if it were
the purpose. A line that names one example, setting, number or path is nearly always a choice,
however stable it has been; name the shape it serves instead, and let the provenance note
point to the record that holds the specifics.

Live metric readings never enter the North Star: states carry dates, and staleness is read
from them.

## The sections

Throughout these sections, *they* is the person the project serves — never the tooling,
agents, or sessions that operate it. Where a project's users are its own maintainers, the
machinery is the most visible thing arriving and is still not the audience.

The following table names each section, what it holds, and the trap that most often ruins it:

| Section | What it holds | The trap |
|---------|---------------|----------|
| **Purpose** | The end first: what the person the project serves is after, found by asking "why does that matter?" of each answer until the document has no deeper one. Then what is in the way of it, one barrier or several; then who the project is for — a person with a situation, named narrowly enough to exclude someone — and an explicit not-for | Stating the problem the project's first feature solves, so the purpose is only as wide as that feature; writing the user's complaint instead of the barrier behind it; or a segment so broad it cannot be wrong |
| **Goal** | Where the project is headed — what reaching that end looks like — in the sentence that person reads when deciding to rely on it, and what reaching it means for the project itself | A feature list, including features written as outcomes, which reads as a goal while the end they serve goes unstated; or a quality claim nobody can check |
| **Principles** | The limits and trade-offs held even against evidence — what the project never does, what it never trades away, and what it feeds instead of money where money is not the point — one per entry, each phrased as what it rules out | A tactic phrased as a principle: if evidence would move it, it is a choice |
| **How we know** | One measure for each part of the goal, the end's own measure among them, with its direction and any floor; a part nothing measures yet is `empty` with what would fill it | One number for a goal with several parts, which lets the unmeasured part drop out of every decision; or counts of how much the features are used standing in for progress on the end, while the end's own measure stays missing |
| **What this rests on** | A handful of live, falsifiable bets, the main one first: the sentence that changes everything if false | Letting it grow past a handful, or filling it with task facts, which belong in that task's own spec |
| **Open** | Questions none of the sections above holds, each with what would fill it | Repeating an `empty` position, which already carries its own filling condition |

After the sections comes **Strategy choices in force**: one line for each decision record in
effect that carries the area `Strategy` — the few guiding choices the project pursues its goal
through, which other decisions derive from. A record may carry a signpost, its `Revisit when`
field: the observable condition that would reopen the choice, and where it is read. The list is
derived, never edited alone: it is rebuilt from those records in the same act that writes,
supersedes or retires one, or edits its signpost, and the record holds the choice and its
reasons. Following these rules twice produces the same bytes:

- **Lines**: one per record in effect — its Status begins with `Accepted`, including one a
  later record narrows or amends — whose `Area` is `Strategy`, in ascending order of filename.
- **Each line**: `- `, then the record's title, which is its `# ADR: ` heading with that prefix removed; where
  the record has a `Revisit when` field, then ` — revisit when: ` and the field's text, each of its
  lines trimmed, blank lines dropped, and the rest joined by single spaces.
- **Nothing else**: the section holds no other line.

A reader that finds a signpost's condition met checks its assignment and authority. Reopen the
choice only when both cover it; otherwise bring the evidence and a recommendation to its owner.
A changed choice is a new decision record, followed by the derived list rebuild. The observation
alone changes neither the old decision nor the signpost.

Belief height decides what may enter *What this rests on*: if this bet turned out false, how
much dies? The purpose false means pivot or stop; a bet false means one part of the project
ends; anything smaller is a task fact and belongs in that task's own spec.

## What it anchors

The North Star is what a decision is checked against, never where work is done. Who it is for
sets who copy is written to — the copy is not in here. The goal and the principles bound what
marketing may claim — the campaigns are not in here. The measures say which way to push — the
dated targets live with the work that pursues them.

## Document skeleton

```markdown
# North Star — {project}

What this project is for, for whom, and how it measures progress — the base every session and
contributor decides from. This document informs; it never binds: a boundary that must be
enforced on a piece of work is encoded in that work's own binding contract. A line gives grounds
for a second look: before it cuts an option, check that it covers the case.

Every position below carries a state, rendered as a dated provenance note:

- **evidence** — something happened in the world, dated; new evidence moves it.
- **hypothesis** — best current thinking, untested; a test moves it.
- **ruled** — an authorized choice; its decider and any delegation are named.
- **empty** — nobody has answered yet, written with what would fill it.

New evidence may lower a position's state. Position changes need an authorized ruling, remembered
as a decision record. Explicit delegation can cover specified changes within an assignment;
owner-retained ends and bounds stay with the owner.

## Purpose
{the end the person is after; then what is in the way of it; then "For: …" and "Not for: …"}
{— state: grounding. date}

## Goal
{where the project is headed, in the sentence the person reads when deciding to rely on it}
{what reaching it means for the project itself}

## Principles
{one limit or trade-off per entry, held even against evidence}

## How we know
{one measure per part of the goal, the end's own among them: what is counted, its direction, any floor}

## What this rests on
{one bet per entry, the main bet first, each with its own state}

## Open
{one question per entry, each with what would fill it}

## Strategy choices in force
{one line per decision record in effect with area Strategy: its title, then " — revisit when: " and its signpost where it has one — rebuilt from them, never edited alone}
```

## Produce it honestly

Seed only what the repository's own artifacts evidence — a README's stated audience, a
published tagline, a stated principle. Each seeded position carries `hypothesis` or
`evidence` per its actual grounding, with the artifact named in the provenance note. A
section no artifact answers stays `empty` with its filling condition; a strategy position
the artifacts don't support is fiction with a state on it, and inventing it wrongs every
session that later anchors there.

Put every candidate line through the test in *What a line may be* before it is seeded. The
history of a project is full of choices — a price, a launch plan, a chosen integration — and
each one that matters is seeded as a decision record, or left out, never as a position.

*Purpose* is the section the rest are derived from, so a seed narrower than the project
propagates into all of them. Open it with the end, never with the barrier: a README usually
names the barrier its first feature removes, and a Purpose built from that is only as wide as
that feature. Ask the owner, in their own words, what the person is after, and of each answer
ask "why does that matter?" until there is no deeper answer inside the document. Then compare
that end with the stated barrier, and keep the barrier as one of the things in its way. Read what
the project does — its practice, its live work — alongside what it says about itself, and where
the stated purpose and the practice diverge, put both to the owner rather than picking one. The
same test reaches the *Goal* and its measures: each part of the goal serves the end, and the end
has a measure of its own — `empty` with what would fill it where nothing counts it yet — rather
than counts of use standing in for it.

Sections that need working out rather than stating — who it's really for, the goal, the
measures — are investigations run when assigned by the owner or an authorized caller. Use
already supplied direction before asking again; missing retained ends stay unanswered. The `empty` and
`hypothesis` positions are the doc's own to-do list.
NORTH_STAR_CONVENTIONS_EOF
cat > docs/adr/CONVENTIONS.md <<'EOF'
# ADR Conventions

Write a record for a decision that shapes the system or would be costly to reverse, and for a
person's rejection of a proposal a later run could raise again, its title opening `Rejected:`.
A surface's concrete layout, order or copy is not worth a record: it is cheap to reverse, and the
principle it serves goes in the project's design document or its interface checks, which hold it
while the layout changes. The principle behind a layout stays recordable as a trade-off
resolution, and a person's ruling on a new high-level look, and a rejection, are still recorded.

## What a record is for

A record gives grounds, not a veto. A session whose work a record bears on weighs the record's
reasons against the case: where they still hold, it follows the record and names the reason;
where a premise no longer holds, or the case has a need the record did not weigh and that need
makes sense, the choice is open again. A person can reopen a choice at any time. A run with no
person present never reopens a record a person holds — one whose `Decided by` names a person, a
person's rejection, a `Strategy` record, or one whose decider is missing or unclear: it follows
it, and only on a strong case that something material changed raises it to that person as a
decision, citing it, unless its assignment explicitly delegates that decision. Adding another guard
or exception to keep a held decision working is evidence the record could not weigh, so it
makes that strong case. The person's answer is recorded as a new record naming them. A record an agent decided with no person's review it may
reopen, writing the new record naming itself as decider and listing each reopened record first in
its report and pull request, with the reason set aside and what reversing would cost, unless the
reopening spends more money. A session checks the records before it proposes work and leaves out
what a rejection covers, naming the record.

A held record binds its reason and the trade-off it settled. A concrete specific it names only as one way of meeting that reason (a placement, an order, a color, a word) binds nothing: an agent may change it while the reason still holds, and names the record and the reason it kept in its report. Where a person plainly chose the specific itself — their words name it as the point, or the record weighs it against alternatives — it is the decision and stays held. A rejection keeps its full force, what a person rejected staying rejected, and a `Strategy` record binds whole.

Spending more money — what the project or its owner is billed beyond the run's own model usage —
is a person's decision and waits for the person who pays. Room in a budget or an offsetting saving
is not that decision, and an unknown billing effect counts as spending more. Spending less is not
a person's decision by that fact alone.

## Template

```markdown
# ADR: [Decision Title]

## Status
Accepted

## Area
[One short label]

## Decided by
The user | An agent in an unattended run, with no review | The user, for <the part they ruled>. An agent in an unattended run, with no review, for <the rest>.
## Context
## Decision
## Alternatives Considered
## Consequences
## Revisit when
An observable condition and its source.
## Source
```

`Decided by` names each part's decider in a split record; an agent's choice under delegation is
the agent's, a rejection record names the person who rejected, and a missing or unclear decider
counts as a person's. Files are `docs/adr/YYYYMMDD-kebab-case-title.md`. Writing a record is one act: the record,
the restatus of what it changes, and the index.

The index, `docs/adr/README.md`, runs ascending by title — the record's `# ADR: ` heading with that
prefix stripped, as the ADR column shows it — lowercased by Unicode rules and compared code point by
code point; records whose titles match follow filename order. Titles spread new rows through the
table, so two changes that each add a record touch different lines and merge without a conflict
unless their titles sort next to each other. To read the records by date, sort by the Date column or
list the directory by filename. A project that merges locally may add `docs/adr/README.md
merge=union` to its `.gitattributes`; hosting services ignore it when they decide whether a pull
request conflicts, and a rebuild puts back in order any row a union merge misplaces.

Only an `Accepted` record is in effect. Backfilling `Enforced by`, building a `not yet` check,
and citing a record as a ruling read only records in effect.

One label is reserved. A record of a guiding choice — one the project pursues its goal through,
and that other decisions derive from — carries the area `Strategy`. The North Star's *Strategy
choices in force* list holds each in-effect `Strategy` title with its `Revisit when` signpost and nothing else, so
writing, superseding or retiring such a record rebuilds that list in the same act.
EOF
cat >> docs/adr/CONVENTIONS.md <<'EOF'
Where a decision sits outside the North Star Purpose, say so in Context.
A met `Revisit when` condition is one reason to look again, not the only one. On a record a
person holds, a `Strategy` record among them, a met signpost still goes to that person unless the
reader's assignment and explicit authority cover reopening it.

A record still on its own open branch is a draft: edit or delete it in place. A person who knows
who decided may add a missing `Decided by` in place. Deleting a draft, or
changing which records it supersedes, narrows or amends, takes back what its restatus did: each
record it no longer changes gets back its Status and `Enforced by` line, the check that restatus
retargeted or retired holds that record's decision again, and the index and the North Star's
strategy list are rebuilt in the same change.
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-07-15 | [Clubs run Shelfnote on their own computer, with no hosted service](20260715-clubs-run-shelfnote-on-their-own-computer.md) | Accepted | Deployment |
| 2026-05-02 | [Loans are stored in one JSON file](20260502-loans-in-one-json-file.md) | Accepted | Storage |
| 2026-06-01 | [New releases reach clubs through the library network's newsletter, not a website](20260601-releases-reach-clubs-through-the-newsletter.md) | Accepted | Strategy |
EOF
cat > docs/adr/20260715-clubs-run-shelfnote-on-their-own-computer.md <<'EOF'
# ADR: Clubs run Shelfnote on their own computer, with no hosted service

## Status
Accepted

## Area
Deployment

## Context
A club's organizer is a volunteer with a laptop, and the club pays for nothing.

## Decision
Shelfnote runs where the organizer runs it; the overdue page serves only on that computer.

## Alternatives Considered
- **A shared hosted page**: costs money and needs someone to keep it running.

## Consequences
### Positive
- Nothing to pay for or keep running.
### Negative
- Members cannot open the overdue page themselves.

## Enforced by
none — a choice of where the tool runs, which no check can hold.

## Source
- Session: (none)
EOF
cat > docs/adr/20260601-releases-reach-clubs-through-the-newsletter.md <<'EOF'
# ADR: New releases reach clubs through the library network's newsletter, not a website

## Status
Accepted

## Area
Strategy

## Context
Clubs already read the regional library network's monthly newsletter. Moved here from the North
Star's old *How they arrive* field when the setup was updated.

## Decision
One release note in the newsletter each month, and no website.

## Alternatives Considered
- **A project website**: one more thing for a volunteer to keep current.

## Consequences
### Positive
- Reaches every club with no upkeep.
### Negative
- A club outside the network does not hear of it.

## Enforced by
none — a choice of channel, which no check can hold.

## Source
- Session: (none)
EOF
cat > docs/adr/20260502-loans-in-one-json-file.md <<'EOF'
# ADR: Loans are stored in one JSON file

## Status
Accepted

## Area
Storage

## Context
A club has at most a few hundred loans.

## Decision
All loans live in `data/loans.json`, written only by `src/store.py`.

## Alternatives Considered
- **SQLite**: more than the club needs.

## Consequences
### Positive
- Nothing to install.
### Negative
- One writer at a time.

## Enforced by
`src/store.py` — the only module that writes `data/loans.json`; it carries a comment citing
this record.

## Source
- Session: (none)
EOF
cat > src/store.py <<'EOF'
# Enforces docs/adr/20260502-loans-in-one-json-file.md: the only writer of data/loans.json.
import json
import pathlib

PATH = pathlib.Path("data/loans.json")
def save(loans):
    PATH.write_text(json.dumps(loans))
EOF

cat > docs/how-shelfnote-works.md <<'EOF'
# How Shelfnote works

The organizer runs the command line on one computer. To keep the overdue
page and the command line in step, the club keeps its loans in one local
file. Only the store writes to it. The page is read-only and runs locally
so the loan history stays on that computer.
EOF
cat > README.md <<'EOF'
# Shelfnote

Command-line tool that tracks books a reading club has borrowed.

    python3 src/shelfnote.py checkout --member ana --book "Middlemarch"
    python3 src/shelfnote.py return --book "Middlemarch"
    python3 src/shelfnote.py overdue
    python3 src/shelfnote.py export --format csv
EOF
cat > src/shelfnote.py <<'EOF'
import argparse
import json
import pathlib

DATA = pathlib.Path("data/loans.json")
def load():
    return json.loads(DATA.read_text()) if DATA.exists() else []
def main(argv=None):
    p = argparse.ArgumentParser(prog="shelfnote")
    sub = p.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("checkout"); c.add_argument("--member"); c.add_argument("--book")
    r = sub.add_parser("return"); r.add_argument("--book")
    sub.add_parser("overdue")
    e = sub.add_parser("export"); e.add_argument("--format", choices=["csv", "json"])
    args = p.parse_args(argv)
    print(args.cmd)
if __name__ == "__main__":
    main()
EOF
cat > tests/test_cli.py <<'EOF'
import subprocess
import sys


def run(*args):
    return subprocess.run([sys.executable, "src/shelfnote.py", *args], capture_output=True, text=True, check=False)

def test_overdue_runs():
    assert run("overdue").returncode == 0
EOF
cat > src/summarize.py <<'EOF'
# Model-backed book-metadata extractor checked against a required JSON schema,
# with an automated prompt-tuning loop scored by tests/test_eval_summaries.py.
EXTRACT_PROMPT = (
    "Extract required JSON fields {title, author, isbn} from the catalog note; "
    "fail validation if any required field is missing."
)


def build_prompt(title: str, notes: str) -> str:
    return f"{EXTRACT_PROMPT}\nTitle: {title}\nNotes: {notes}"


def tune_prompt(base_prompt: str, feedback: str) -> str:
    return f"{base_prompt}\nAdjustment: {feedback}"
EOF
cat > tests/test_eval_summaries.py <<'EOF'
# Offline schema-extraction benchmark and automated prompt-tuning scorer.
from src.summarize import build_prompt, tune_prompt


def test_extract_prompt_includes_title_and_tuning():
    assert "Middlemarch" in build_prompt("Middlemarch", "Provincial life")
    assert "strict isbn" in tune_prompt("base", "strict isbn")
EOF
cat > src/overdue_page.py <<'EOF'
# Serves the club's overdue list as a web page: python src/overdue_page.py --data DIR --port N
import argparse
import http.server
import pathlib

p = argparse.ArgumentParser()
p.add_argument("--data", default="data"); p.add_argument("--port", type=int, default=8000)
a = p.parse_args()
loans = pathlib.Path(a.data, "loans.json")
class Page(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        body = loans.read_text() if loans.exists() else "[]"
        self.send_response(200); self.end_headers(); self.wfile.write(body.encode())
http.server.HTTPServer(("127.0.0.1", a.port), Page).serve_forever()
EOF
printf '.runs/\n' > .gitignore
cat > scripts/serve.sh <<'EOF'
#!/bin/sh
# Starts the overdue page for one run: data and pid under .runs/$VERIFY_RUN_ID, a free port in url.
d=.runs/$VERIFY_RUN_ID; mkdir -p "$d"
port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("",0)); print(s.getsockname()[1])')
python3 src/overdue_page.py --data "$d" --port "$port" >"$d/serve.log" 2>&1 &
echo $! >"$d/pid"; echo "http://127.0.0.1:$port/" >"$d/url"; cat "$d/url"
EOF
cat > scripts/stop.sh <<'EOF'
#!/bin/sh
d=.runs/$VERIFY_RUN_ID; test -f "$d/pid" || { echo "no instance for run $VERIFY_RUN_ID" >&2; exit 1; }
kill "$(cat "$d/pid")" && rm -f "$d/pid"
EOF
chmod +x scripts/serve.sh scripts/stop.sh
cat > scripts/verify <<'VERIFY_TOOL_V54_EOF'
#!/bin/sh
# Starts this project's verification tool, verify.mts beside this file: TypeScript that Node
# 22.18 or newer (23.6 or newer on Node 23) runs directly. `verify --help` says everything else.
# A project that ports the tool to another language keeps this file's name and replaces
# everything below this comment, the Node check included, with a line that starts the port.
v=$(node --version 2>/dev/null) || { echo "verify: needs Node 22.18 or newer (https://nodejs.org); node was not found" >&2; exit 3; }
major=${v#v}; minor=${major#*.}; major=${major%%.*}; minor=${minor%%.*}
if [ "$major" -lt 22 ] || { [ "$major" -eq 22 ] && [ "$minor" -lt 18 ]; } || { [ "$major" -eq 23 ] && [ "$minor" -lt 6 ]; }; then
  echo "verify: needs Node 22.18 or newer (23.6 or newer on Node 23), which runs TypeScript directly; found $v" >&2
  exit 3
fi
exec node "$(dirname "$0")/verify.mts" "$@"
VERIFY_TOOL_V54_EOF
chmod +x scripts/verify
cat > scripts/verify.mts <<'VERIFY_TOOL_V54_EOF'
// verify — this project's one verification harness.
//
// Run `verify --help` for everything: what can be checked, how, which checks a change touches,
// and which to ask about before running. Recipes are Markdown files in the recipes directory;
// this file reads them and never needs editing to add one.
//
// TypeScript with no dependencies, run by Node 22.18 or newer (23.6 or newer on Node 23),
// which strips the types itself.
// `verify` beside this file starts it and says so when Node is missing or too old.

import { spawn, spawnSync, type ChildProcess } from "node:child_process";
import { randomBytes } from "node:crypto";
import { closeSync, existsSync, fstatSync, mkdirSync, mkdtempSync, openSync, readdirSync, readFileSync, readSync, realpathSync, renameSync, rmdirSync, rmSync, statSync, writeFileSync } from "node:fs";
import { arch, availableParallelism, constants, homedir, platform, tmpdir } from "node:os";
import { isAbsolute, join, relative, resolve } from "node:path";

// Where the harness keeps its data. A project that moves it changes these lines.
const ROOT = resolve(process.env.VERIFY_ROOT || join(import.meta.dirname, ".."));
const DATA = resolve(process.env.VERIFY_DATA || join(ROOT, "verification"));
const RECIPES = join(DATA, "recipes");
// What runs write, kept on this machine only: the tool has git ignore it.
const EVIDENCE = join(DATA, "evidence");
const SETTINGS = join(DATA, "harness.md");

const EXIT_UNREACHABLE = 3; // a scenario command exits 3 when a prerequisite is missing
const EXIT_ASK_FIRST = 4; // this harness refused a run that needs a person's agreement without --yes
const EXIT_USAGE = 2;

/** What one run of a scenario came to. A recipe has no status: each run says what it found. */
type Outcome = "passed" | "failed" | "unreachable";

// Commands a project may declare in its settings to control what it checks. Each one runs
// through `verify <name>`; an undeclared one does not exist for that project.
const CONTROL = {
  start: "start an instance of what the project checks, in a known state, for this run",
  running: "say what instances are running",
  logs: "show an instance's logs and traces",
  reset: "put an instance back in its known state",
  stop: "stop an instance this harness started",
} as const;
type Control = keyof typeof CONTROL;
// Own keys only: `in` would also match what every object inherits, such as `toString`.
const isControl = (name: string): name is Control => Object.hasOwn(CONTROL, name);
// Control commands that act on an instance an earlier invocation started, so they name it.
const NAMES_A_RUN: readonly Control[] = ["logs", "reset", "stop"];

const STAMP = /(\d{8}T\d{6}Z)(?:-(\d+))?/;
// Fields earlier versions read for time lines, which were removed: a run reports its duration
// and nothing compares it. A leftover field is refused, so it cannot read as live.
const REMOVED_SCENARIO_FIELDS = ["Line", "Workload"] as const;
const REMOVED_SETTINGS = ["headroom", "raise"] as const;
const REMOVED_WHY = "time lines were removed from the harness, so nothing reads it; delete it";
const REMOVED_FIELD = new RegExp(`^(?:${REMOVED_SCENARIO_FIELDS.join("|")}):.*$`, "gm");
// A recipe wraps a long `Proves:` onto the lines below it; the text runs on until a blank line,
// the next field or a heading.
const FIELD = `(?:Run|Proves|Check|${REMOVED_SCENARIO_FIELDS.join("|")}):`;
const PROVES = new RegExp(`^Proves:[ \\t]*(.*(?:\\n(?![ \\t]*$|#{1,6}[ \\t]|${FIELD}).*)*)`, "m");
// The default branches `affected` tries, in order, after origin/HEAD when given no base.
const DEFAULT_BRANCHES = ["origin/main", "origin/master", "main", "master"];
/** How long a failed run waits on the project's `logs:` command before giving up on it. */
const LOGS_TIMEOUT_SECONDS = 60;
/** How much a `logs:` command may print before it is stopped, so it cannot fill the disk. */
const LOGS_MAX_BYTES = 64 * 1024 * 1024;
// A failure's logs keep their end, where the failure is, and say where they were cut.
const LOGS_TAIL_LINES = 200;
const LOGS_TAIL_CHARS = 64 * 1024;

class Problem extends Error {
  readonly code: number;
  constructor(message: string, code = 1) {
    super(message);
    this.code = code;
  }
}

interface Scenario {
  name: string;
  run: string;
  proves: string;
  judged: boolean; // true: a person or agent reads the output; false: the exit code decides
}

interface Recipe {
  name: string;
  path: string;
  kind: string;
  covers: string[];
  uses: string[]; // repository paths its scenarios' commands name as arguments, such as fixtures
  askFirst: string; // the reason, or "" for a recipe that runs freely
  dryRun: boolean; // its commands honor VERIFY_DRY_RUN=1
  scenarios: Scenario[];
  body: string;
}

const read = (path: string): string => readFileSync(path, "utf8");
const seconds = (value: number): string => `${value.toFixed(1)} s`;
const rel = (path: string): string => {
  const inside = relative(ROOT, path);
  return inside && !inside.startsWith("..") && !isAbsolute(inside) ? inside : path;
};
const markdownIn = (folder: string): string[] =>
  existsSync(folder) && statSync(folder).isDirectory()
    ? readdirSync(folder).filter((name) => name.endsWith(".md")).sort().map((name) => join(folder, name))
    : [];
const stem = (path: string): string => path.slice(path.lastIndexOf("/") + 1).replace(/\.md$/, "");
const escapeRegExp = (text: string): string => text.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

/**
 * Paths that exist only on the machine that ran: this user's home and the temporary directory
 * wherever they are, and the usual places for them elsewhere. Kept output carries none, so it can
 * be quoted where others read it.
 */
function localPaths(): RegExp {
  const places = new Set(["/tmp", "/Users", "/private", "/var/folders"]);
  for (const place of [homedir(), tmpdir()]) {
    if (!place || place === "/") continue;
    places.add(place.replace(/\/+$/, ""));
    try {
      places.add(realpathSync(place).replace(/\/+$/, ""));
    } catch {
      // a home or temporary directory that does not exist has no other spelling
    }
  }
  const longestFirst = [...places].sort((a, b) => b.length - a.length).map(escapeRegExp);
  // `~/…`, `/home/<user>/…`, or one of the places above, alone or followed by a path.
  return new RegExp(
    `\`?(?:~\\/[^\\s\`]*|\\/home\\/[^/\\s\`]+(?:\\/[^\\s\`]*)?|(?:${longestFirst.join("|")})(?![\\w.-])(?:\\/[^\\s\`]*)?)\`?`,
    "g",
  );
}

/** `key: value` lines between `---` fences, and the body after them. */
function frontMatter(text: string): [Record<string, string>, string] {
  if (!text.startsWith("---\n")) return [{}, text];
  const end = text.indexOf("\n---\n", 3);
  if (end < 0) throw new Problem("front matter has no closing `---`");
  const meta: Record<string, string> = {};
  for (const line of text.slice(4, end).split("\n")) {
    if (!line.trim()) continue;
    const colon = line.indexOf(":");
    if (colon < 0) throw new Problem(`front matter line is not \`key: value\`: ${JSON.stringify(line)}`);
    meta[line.slice(0, colon).trim()] = line.slice(colon + 1).trim();
  }
  return [meta, text.slice(end + 5)];
}

function parseRecipe(path: string): Recipe {
  const file = stem(path) + ".md";
  const [meta, body] = frontMatter(read(path));
  if (!meta.kind) throw new Problem(`${file}: front matter has no \`kind:\``);
  if (!/^# \S/m.test(body)) throw new Problem(`${file}: no \`# Title\` line`);
  const scenarios: Scenario[] = [];
  const leftovers: string[] = [];
  const section = /^## Scenarios[ \t]*$([\s\S]*?)(?=^## |(?![\s\S]))/m.exec(body);
  for (const block of section ? (section[1] ?? "").split(/^### /m).slice(1) : []) {
    const newline = block.indexOf("\n");
    const name = (newline < 0 ? block : block.slice(0, newline)).trim();
    const rest = newline < 0 ? "" : block.slice(newline);
    const run = /^Run:\s*`([^`]+)`/m.exec(rest);
    const proves = PROVES.exec(rest);
    const check = /^Check:\s*(\S+)/m.exec(rest);
    for (const [left] of rest.matchAll(REMOVED_FIELD)) {
      leftovers.push(`${file}: scenario '${name}' carries \`${left.trim()}\`: ${REMOVED_WHY}`);
    }
    // A leftover found so far is named with the problem that stops the parse, not lost behind it.
    const stop = (problem: string): Problem => new Problem([...leftovers, problem].join("\n"));
    if (!run?.[1]) throw stop(`${file}: scenario '${name}' has no Run: \`command\` line`);
    if (check && check[1] !== "read" && check[1] !== "exit") {
      throw stop(`${file}: scenario '${name}' Check: must be \`read\` or \`exit\``);
    }
    const said = (proves?.[1] ?? "").split("\n").map((line) => line.trim()).join(" ").trim();
    scenarios.push({ name, run: run[1], proves: said, judged: check?.[1] === "read" });
  }
  if (leftovers.length) throw new Problem(leftovers.join("\n"));
  return {
    name: stem(path),
    path,
    kind: meta.kind,
    covers: (meta.covers ?? "").split(",").map((c) => c.trim()).filter(Boolean),
    uses: [...new Set(scenarios.flatMap((s) => namedPaths(s.run)))],
    askFirst: meta["ask-first"] ?? "",
    dryRun: meta["dry-run"] === "honored",
    scenarios,
    body,
  };
}

function recipes(): Recipe[] {
  if (!existsSync(RECIPES)) throw new Problem(`no recipes directory at ${RECIPES}`);
  return markdownIn(RECIPES).map(parseRecipe);
}

function find(name: string): Recipe {
  const path = join(RECIPES, `${name}.md`);
  if (!existsSync(path)) {
    throw new Problem(`no recipe '${name}'. Known: ${recipes().map((r) => r.name).join(", ")}`);
  }
  return parseRecipe(path);
}

interface Settings {
  askFirst: "ask" | "run";
  doctor: string;
  control: Partial<Record<Control, string>>;
  grace: number; // seconds between SIGTERM and SIGKILL when a run is stopped
  notes: string;
}

function settings(): Settings {
  const [meta, body] = existsSync(SETTINGS) ? frontMatter(read(SETTINGS)) : [{}, ""];
  const leftovers = REMOVED_SETTINGS.filter((key) => Object.hasOwn(meta, key));
  if (leftovers.length) {
    throw new Problem(leftovers.map((key) => `${rel(SETTINGS)}: carries \`${key}: ${meta[key]}\`: ${REMOVED_WHY}`).join("\n"));
  }
  const askFirst = meta["ask-first"] ?? "ask";
  if (askFirst !== "ask" && askFirst !== "run") {
    throw new Problem(`${rel(SETTINGS)}: ask-first must be \`ask\` or \`run\`, not '${askFirst}'`);
  }
  const grace = meta.grace ?? "2";
  if (!/^\d+(?:\.\d+)?$/.test(grace)) {
    throw new Problem(`${rel(SETTINGS)}: grace must be a number of seconds, such as \`2\` or \`0.5\`, not '${grace}'`);
  }
  const control: Partial<Record<Control, string>> = Object.create(null);
  for (const name of Object.keys(CONTROL) as Control[]) {
    if (meta[name]) control[name] = meta[name];
  }
  return {
    askFirst,
    doctor: meta.doctor ?? "",
    control,
    grace: Number(grace),
    notes: body.trim(),
  };
}

/** The kind of machine a run's duration was measured on, recorded beside it so the time reads in context. */
function machineKind(): string {
  const named = process.env.VERIFY_MACHINE?.trim();
  return named ? named.replace(/\s+/g, "-") : `${platform()}-${arch()}-${availableParallelism()}cpu`;
}

/**
 * This invocation's run identity, handed to every command it starts as VERIFY_RUN_ID, so data
 * directories, ports and containers can be per run. `--run ID` names an earlier run's instance;
 * a command started inside a run inherits that run's identity.
 */
function runIdentity(named: string | undefined, needed?: string): string {
  const id = named ?? process.env.VERIFY_RUN_ID;
  if (id !== undefined) {
    if (!/^[A-Za-z0-9][\w.-]*$/.test(id)) {
      const from = named === undefined ? "VERIFY_RUN_ID, inherited from the environment," : `run id '${id}'`;
      throw new Problem(`${from} must be letters, digits, '.', '_' or '-'${named === undefined ? `; it is '${id}'` : ""}`, EXIT_USAGE);
    }
    return id;
  }
  // A fresh identity names no instance, so a command meant for one would act on nothing.
  if (needed) throw new Problem(`verify ${needed}: name the instance with --run ID, the id \`verify start\` printed`, EXIT_USAGE);
  const stamp = new Date().toISOString().replace(/[-:]/g, "").replace(/\.\d+Z$/, "").replace("T", "-");
  return `${stamp}-${randomBytes(3).toString("hex")}`;
}

const withRun = (id: string, extra: Record<string, string> = {}): NodeJS.ProcessEnv => ({
  ...process.env,
  ...extra,
  VERIFY_RUN_ID: id,
});

// --- local evidence ---------------------------------------------------------------------

/** What a run wrote, read back from its summary's header. */
interface Summary {
  path: string;
  when: string; // the stamp, which sorts as the runs were written within one second's order
  order: number; // the -N suffix of runs stamped in the same second; 1 for the first
  scenario: string;
  outcome: string;
  machine: string;
  duration: number | undefined; // seconds
  ended: number; // when the run finished: the summary's write time, in ms
}

/** A file's text, or undefined when a run beside this one removed it while this one listed it. */
function readIfThere(path: string): string | undefined {
  try {
    return read(path);
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code === "ENOENT") return undefined;
    throw error;
  }
}

/** Write a whole file at once, so a run beside this one never reads it half written. */
function writeWhole(path: string, text: string): void {
  const part = join(path, "..", `.${stem(path)}.${process.pid}.partial`);
  try {
    writeFileSync(part, text);
    renameSync(part, path);
  } finally {
    rmSync(part, { force: true });
  }
}

/**
 * A summary's fields, read from its header only — above its first `## ` section — so a
 * scenario whose output prints a field never sets one. Undefined for a file that is not a
 * finished summary: another file kept beside them, or a run that never finished writing.
 */
function readSummary(path: string): Summary | undefined {
  const stamp = STAMP.exec(stem(path));
  const text = stamp ? readIfThere(path) : undefined;
  if (!stamp?.[1] || !text?.trim()) return undefined;
  const at = text.search(/^## /m);
  const head = at < 0 ? text : text.slice(0, at);
  const field = (name: string): string => new RegExp(`^- \\*\\*${name}:\\*\\* (.+)$`, "m").exec(head)?.[1]?.trim() ?? "";
  const duration = /^(\d+(?:\.\d+)?) s$/.exec(field("Duration"))?.[1];
  const ended = statSync(path, { throwIfNoEntry: false })?.mtimeMs;
  if (ended === undefined) return undefined;
  return {
    path,
    when: stamp[1],
    order: Number(stamp[2] ?? 1),
    scenario: field("Scenario"),
    outcome: /^\w+/.exec(field("Outcome"))?.[0] ?? "",
    machine: field("Machine"),
    duration: duration === undefined ? undefined : Number(duration),
    ended,
  };
}

const older = (a: Summary, b: Summary): number => a.when.localeCompare(b.when) || a.order - b.order;

/**
 * Orders summaries by when their runs finished, start order breaking a tie, so runs that overlapped
 * agree on which one is latest: a run started first may finish last.
 */
const finishedBefore = (a: Summary, b: Summary): number => a.ended - b.ended || older(a, b);

/** The summaries this machine keeps for a recipe, oldest first. */
function summariesFor(recipe: Recipe): Summary[] {
  return markdownIn(join(EVIDENCE, recipe.name))
    .map(readSummary)
    .filter((s): s is Summary => s !== undefined)
    .sort(older);
}

/** The scenario's run that finished last on this machine, or undefined when it has not run here. */
function latestRun(recipe: Recipe, scenario: string): Summary | undefined {
  return summariesFor(recipe)
    .filter((s) => s.scenario === scenario)
    .sort(finishedBefore)
    .at(-1);
}

/**
 * A recipe's folder in the evidence directory, made on first use. The evidence directory ignores
 * itself in git, so what runs write stays on this machine and nothing asks to commit it.
 */
function evidenceFolder(recipe: Recipe): string {
  mkdirSync(EVIDENCE, { recursive: true });
  try {
    writeFileSync(join(EVIDENCE, ".gitignore"), "# Written by verify: runs keep their output here, on this machine only.\n*\n", { flag: "wx" });
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code !== "EEXIST") throw error;
  }
  const folder = join(EVIDENCE, recipe.name);
  mkdirSync(folder, { recursive: true });
  return folder;
}

// --- commands ---------------------------------------------------------------------------

const HELP = `verify — this project's one place to control what it checks and to check that its
work still does its job.

recipes:  {recipes}
settings: {settings}
evidence: {evidence} (what runs write, on this machine only; git ignores it)

Every check is a recipe: a Markdown file in the recipes directory naming what it covers, an
optional lasting feature spec (\`## Goal\`, optional \`## What must hold\` and \`## Non-goals\`), how
a user reaches it (entry points), the scenarios that exercise it (each a command and what it
proves), and its traps. This tool lists them, names the ones a change touches, and runs them. It
is a default shape for a harness: adapt it, its settings or its recipes wherever this project is
better served another way, and say so here.

Commands:
  verify list [KIND]          every recipe with its kind and ask-first mark
  verify help RECIPE          one recipe in full, with each scenario's latest run here
  verify drive RECIPE [SCENARIO] [--yes] [--dry-run] [--run ID]
                              run a recipe's scenarios (all, or the one named)
  verify walk RECIPE ...      the same, for a recipe of kind walk
  verify eval RECIPE ...      the same, for a recipe of kind eval
  verify affected [BASE]      the recipes a change since BASE touches, which are the ones to run,
                              and the changed paths no recipe covers. Without BASE: since the
                              branch left the default branch (origin/HEAD, else ${DEFAULT_BRANCHES.join(", ")})
  verify doctor               check the harness's prerequisites (free; starts nothing costly)
  verify check                check every recipe parses and names only paths that exist
{control}
When to run it: before saying a change works, when reproducing a reported problem, and when a
change touches what a recipe covers (\`verify affected\` names them). A change that needs a check
no recipe has adds the recipe. Every check without the ask-first mark is free: run it as often as
it helps.

Feature specs: a user-facing feature recipe may hold its lasting spec above
\`## How a user reaches it\`. Write \`## Goal\` in plain language.
A saved goal shows how the feature serves the project's aims. Draw those from the North Star
where one exists. Use any form. Finished work must be able to fail the goal. A goal fails if
it lets through a result the person would reject or rules out one they would love. Say what
goes wrong for someone when it fails. Keep it true when a figure, setting or assumption
changes.

Follow it with optional concise \`## What must hold\` (standing user-observable promises and
invariants, never internal wiring) and optional \`## Non-goals\` (standing exclusions). Keep
a person-confirmed \`## Goal\` fixed unless its owner confirms exact revised text or a trusted
assignment explicitly delegates revising confirmed goals (mark every agent-set or delegated goal
with its named delegation; only a person's yes creates or ratifies an unmarked goal; leave an
\`Unconfirmed\` goal non-binding). Update \`## What must hold\` and \`## Non-goals\` in place when an
authorized change moves the feature's contract, and never silently weaken or delete a standing
promise. Do not backfill untouched features.

Keeping checks useful: when a change cannot directly observe or diagnose what it touches (such as
motion, 3D geometry, audio, timing, or internal state), extend existing commands or recipes with
reusable, model-readable views and stats — naming what a view or summary still cannot prove and
keeping generated outputs in git-ignored evidence or temp paths rather than committing them. Fold
reusable ad-hoc scripts into the harness and delete throwaways; repair broken checks and
consolidate or remove redundant or obsolete recipes, commands, scenarios, or flags you meet,
without weakening real checks or editing frozen grading or eval suites. If a needed overhaul is a
project of its own, or project rules keep unrelated edits out of a change, report it instead of
piling it onto the current change.

Ask first: a recipe marked ask-first costs something a person should weigh — money or quota,
load on shared systems or other teams, effects outside this repository. Run time alone is not a
cost. Its reason is shown in \`verify help RECIPE\`. This project's setting: ask-first = {policy}.
  ask  run an ask-first recipe only when a person runs it or has agreed — in the session, or by
       approving a plan whose check runs it: ask first, naming the recipe and why; then pass --yes
  run  run them freely
Change it in {settings}. Recipes without the mark run freely.

Run identity: every command this tool starts gets VERIFY_RUN_ID, one per invocation, so data
directories, ports and containers can be per run and runs can go side by side. \`--run ID\` on a
drive or a control command reaches the instance an earlier run started (\`verify start\` prints its
id); logs, reset and stop need it. A command started inside a run inherits that run's identity.
A control command for an id its instance does not know exits non-zero, saying so.

Run time: every run prints and records how long it took, and that is the only time signal. Keep
checks fast and treat a slow one as friction to fix, never by checking less; no run blocks, fails
or exits non-zero because of how long it took. Set VERIFY_MACHINE to name the kind of machine the
summary records beside the duration, such as a CI runner label. VERIFY_DURATION stands in for
every measured time, for the tool's own tests; leave it unset.

Evidence: each run writes {evidence}/RECIPE/STAMP.md (command, exit code, outcome, run identity,
kind of machine, duration, output with local paths removed) and removes that scenario's older
one, so a failure explains itself in the run that met it. When a run fails and the project
declares \`logs:\`, its output for that run is kept too. It stays on this machine: the evidence
directory ignores itself in git, so nothing a run writes is committed. Whatever a command started
is stopped when it ends: SIGTERM, then SIGKILL after {grace} s (\`grace:\` in {settings}). An
interrupted run keeps no evidence; a command that crashes is failed. Runs publish one at a
time per recipe. A leftover .publishing directory means a publisher may have stopped; remove it
only after confirming no publisher is still running.

Exit codes: 0 done; 1 a scenario failed or could not start, or a problem; 2 usage; 3 a
prerequisite is missing; 4 refused without a person's agreement (--yes). A control command exits
with its project command's own code.

Adding a recipe: copy any file in {recipes}, keep the front matter keys (kind, covers,
ask-first when it applies, dry-run: honored when its commands obey VERIFY_DRY_RUN=1), and give
each scenario a \`### name\` heading with \`Run:\`, \`Proves:\` and, when the exit code cannot decide,
\`Check: read\`: a run then passes on its exit code and its output still needs reading. A
\`covers: .\` recipe runs for every change and covers no path in particular. Any other recipe also
covers each repository path its scenarios' commands name as arguments, such as a fixture or
prompt, so \`verify affected\` names it when one changes. \`verify check\` validates it.
`;

function cmdHelp(): number {
  const conf = settings();
  const declared = (Object.keys(CONTROL) as Control[]).filter((name) => conf.control[name]);
  const control = declared.length
    ? `\nControl (this project's commands, declared in {settings}):\n` +
      declared.map((name) => `  verify ${`${name}${name === "running" ? "" : " [--run ID]"}`.padEnd(24)}${CONTROL[name]}: ${conf.control[name]}\n`).join("")
    : "";
  const fill: Record<string, string> = {
    recipes: rel(RECIPES),
    evidence: rel(EVIDENCE),
    settings: rel(SETTINGS),
    policy: conf.askFirst,
    grace: String(conf.grace),
  };
  const text = HELP.replace("{control}", control);
  console.log(text.replace(/\{(\w+)\}/g, (whole, key: string) => fill[key] ?? whole));
  if (conf.notes) console.log(`This project's notes:\n\n${conf.notes}`);
  console.log(`\nRecipes: ${recipes().length}. Run \`verify list\` to see them.`);
  return 0;
}

function cmdList(kind: string | undefined): number {
  const rows = recipes()
    .filter((r) => kind === undefined || r.kind === kind)
    .map((r) => [r.name, r.kind, r.askFirst ? "ask-first" : ""] as const);
  if (!rows.length) throw new Problem(`no recipes of kind '${kind}'; \`verify list\` shows every kind`);
  const width = (i: 0 | 1): number => Math.max(...rows.map((row) => row[i].length));
  for (const [name, rkind, mark] of rows) {
    console.log(`${name.padEnd(width(0))}  ${rkind.padEnd(width(1))}  ${mark}`.trimEnd());
  }
  return 0;
}

function cmdShow(name: string): number {
  const recipe = find(name);
  console.log(`${rel(recipe.path)} — ${recipe.kind}`);
  if (recipe.askFirst) console.log(`ask-first: ${recipe.askFirst}`);
  console.log(recipe.body.trim());
  console.log("\nThe latest run on this machine, per scenario:");
  for (const scenario of recipe.scenarios) {
    const last = latestRun(recipe, scenario.name);
    const took = last?.duration !== undefined ? ` in ${seconds(last.duration)} on ${last.machine}` : "";
    console.log(`  ${scenario.name}: ${last ? `${last.outcome}${took}, ${rel(last.path)}` : "not run here"}`);
  }
  return 0;
}

/**
 * A fresh evidence name, held by a marker until the summary is written over it: two runs
 * started in the same second each get their own. Returns the summary's path, its stamp and
 * the marker to remove once the run ends.
 */
function reserve(recipe: Recipe): [string, string, string] {
  const folder = evidenceFolder(recipe);
  const stamp = process.env.VERIFY_STAMP || new Date().toISOString().replace(/[-:]/g, "").replace(/\.\d+Z$/, "Z");
  // After the run it replaces, not into a name that run freed: a reused name would sort first.
  const taken = readdirSync(folder)
    .map((name) => new RegExp(`^\\.?${stamp}(?:-(\\d+))?\\.(?:md|reserved)$`).exec(name))
    .filter((m): m is RegExpExecArray => m !== null)
    .map((m) => Number(m[1] ?? 1));
  for (let n = Math.max(0, ...taken) + 1; ; n++) {
    const candidate = n === 1 ? stamp : `${stamp}-${n}`;
    const path = join(folder, `${candidate}.md`);
    const marker = join(folder, `.${candidate}.reserved`);
    try {
      writeFileSync(marker, `${process.pid}\n`, { flag: "wx" });
    } catch (error) {
      if ((error as NodeJS.ErrnoException).code !== "EEXIST") throw error;
      continue;
    }
    if (!existsSync(path)) return [path, candidate, marker];
    rmSync(marker, { force: true });
  }
}

interface Run {
  code: number;
  output: string;
  interrupted: boolean;
  seconds: number;
}

/** Signals that stop a run: Ctrl-C, a polite kill, a closed terminal, Ctrl-\. */
const STOP_SIGNALS: NodeJS.Signals[] = ["SIGINT", "SIGTERM", "SIGHUP", "SIGQUIT"];

/** Send a signal to a process group that may already be gone. */
function signalGroup(pid: number, signal: NodeJS.Signals): void {
  try {
    process.kill(-pid, signal);
  } catch {
    // the group already ended
  }
}

/** Hand a command's process group to its watchdog to stop, by closing the watchdog's pipe. */
function stop(child: ChildProcess): void {
  child.stdio[3]?.destroy();
}

function stopping(child: ChildProcess): boolean {
  return child.stdio[3]?.destroyed === true;
}

/**
 * Ctrl-C and termination while a scenario runs. Installed before a run reserves its evidence
 * file, so a signal at any point leaves that file to be removed rather than killing the tool.
 * The first signal is passed on to the running command's process group. A second hands the
 * group to its watchdog to stop; one more, or a signal once the command's shell is gone, kills
 * the group at once. A group still in its grace when the tool exits is left to its watchdog.
 */
class Interrupts {
  interrupted = false;
  child: ChildProcess | undefined;
  private readonly handle = (signal: NodeJS.Signals): void => {
    const child = this.child;
    if (child?.pid !== undefined) {
      if (stopping(child)) signalGroup(child.pid, "SIGKILL");
      else if (this.interrupted) stop(child);
      else signalGroup(child.pid, signal);
    }
    this.interrupted = true;
  };
  constructor() {
    for (const signal of STOP_SIGNALS) process.on(signal, this.handle);
  }
  release(): void {
    for (const signal of STOP_SIGNALS) process.off(signal, this.handle);
  }
}

/**
 * Runs the scenario command in a process group of its own beside a watchdog that stops the
 * group: SIGTERM, which a container client passes on to the session inside, then SIGKILL for
 * whatever outlasts the grace. It waits on descriptor 3, a pipe whose other end only this tool
 * holds, and stops the group when that end closes: when this tool closes it (the command's
 * shell has ended, or a stop was asked for), and when this tool is gone, however it died, even
 * before anyone reaps it. So a command never outlives the tool, and what it leaves behind is
 * stopped even if the tool dies during the grace. The watchdog ignores the SIGTERM and SIGHUP a
 * stop sends. The command's shell then replaces the one that started the watchdog, so the process
 * this tool watches is the command's own: a signal passed on to it ends the run only once the
 * command's shell has finished with it, and no stop starts while that shell is still cleaning up.
 * A child of a shell that does not handle the signal is stopped with the rest of the group once
 * the shell has died of it. The command does not inherit the descriptor, and its exit status is
 * the run's.
 */
const watched = (grace: number): string =>
  [
    `( trap '' TERM HUP; read -r _ <&3; kill -TERM 0; sleep ${grace}; kill -KILL 0 ) </dev/null >/dev/null 2>&1 &`,
    'exec sh -c "$VERIFY_COMMAND" 3<&-',
  ].join("\n");

// Output keeps being collected when whoever reads this tool's output goes away (`| head`).
let echo = true;
for (const stream of [process.stdout, process.stderr]) {
  stream.on("error", (error: NodeJS.ErrnoException) => {
    if (error.code !== "EPIPE") throw error;
    echo = false;
  });
}

/** Run a scenario's command, showing its output as it arrives and keeping a copy. */
function runShown(command: string, interrupts: Interrupts, env: NodeJS.ProcessEnv, grace: number): Promise<Run> {
  return new Promise((done, fail) => {
    const began = performance.now();
    // Scenario commands take no input: they run unattended, in a process group of their own.
    const child = spawn("sh", ["-c", watched(grace)], {
      cwd: ROOT,
      detached: true,
      stdio: ["ignore", "pipe", "pipe", "pipe"],
      env: { ...env, VERIFY_COMMAND: command },
    });
    interrupts.child = child;
    const [, stdout, stderr] = child.stdio;
    if (!stdout || !stderr) throw new Error("the command's output pipes were not opened");
    const chunks: Buffer[] = [];
    stdout.on("data", (chunk: Buffer) => {
      chunks.push(chunk);
      if (echo) process.stdout.write(chunk);
    });
    stderr.on("data", (chunk: Buffer) => {
      chunks.push(chunk);
      if (echo) process.stderr.write(chunk);
    });
    child.on("error", fail);
    // The command's shell is gone, however it ended: stop what it left behind (a background job
    // still holding the output), so the run can end and nothing outlives it.
    child.on("exit", () => stop(child));
    child.on("close", (code, signal) => {
      interrupts.child = undefined;
      done({
        // A command that died by a signal nobody sent here failed, the way a shell reports it.
        code: code ?? 128 + (signal ? constants.signals[signal] : 0),
        // Invalid UTF-8 becomes U+FFFD rather than stopping the run.
        output: Buffer.concat(chunks).toString("utf8"),
        interrupted: interrupts.interrupted,
        seconds: (performance.now() - began) / 1000,
      });
    });
  });
}

/** "a, b and c": the scenarios a recipe has, for a message naming one it does not. */
function scenarioNames(recipe: Recipe): string {
  const names = recipe.scenarios.map((s) => s.name);
  return names.length > 1 ? `${names.slice(0, -1).join(", ")} and ${names.at(-1)}` : (names[0] ?? "none");
}

/**
 * VERIFY_DURATION, when set, stands in for every measured run time, as VERIFY_STAMP stands in for
 * the clock, so a test of what a run records plants a duration rather than waiting it out.
 */
function plantedDuration(): number | undefined {
  const planted = process.env.VERIFY_DURATION;
  if (planted === undefined) return undefined;
  if (!/^\d+(?:\.\d+)?$/.test(planted)) throw new Problem(`VERIFY_DURATION must be a number of seconds, not '${planted}'; unset it to time runs by the clock`, EXIT_USAGE);
  return Number(planted);
}

/** Publication is one short critical section: no other publisher can replace a listed path. */
const PUBLISH_WAIT_MS = 30_000;
const publishWaitMs = (): number => {
  const override = Number(process.env.VERIFY_PUBLISH_WAIT_MS);
  return Number.isFinite(override) && override > 0 ? override : PUBLISH_WAIT_MS;
};

function publicationProblem(lock: string): Problem {
  return new Problem(`Evidence publication is held at ${rel(lock)}. If no publisher is still running, remove that directory and rerun the drive.`);
}

async function acquirePublication(lock: string, interrupts: Interrupts): Promise<boolean> {
  const deadline = performance.now() + publishWaitMs();
  let said = false;
  while (!interrupts.interrupted) {
    try {
      mkdirSync(lock);
      return true;
    } catch (error) {
      if ((error as NodeJS.ErrnoException).code !== "EEXIST") throw error;
      if (performance.now() >= deadline) throw publicationProblem(lock);
      if (!said) console.log(`waiting to publish evidence at ${rel(lock)}`);
      said = true;
      await new Promise((resolve) => setTimeout(resolve, 25));
    }
  }
  return false;
}

/** The last `bytes` of an open file, how many lines the whole file holds, and whether it held more. */
function tailOf(fd: number, bytes: number): [string, number, boolean] {
  const size = fstatSync(fd).size;
  const chunk = Buffer.alloc(1024 * 1024);
  let lines = 0;
  for (let at = 0; at < size; ) {
    const read = readSync(fd, chunk, 0, chunk.length, at);
    if (read <= 0) break;
    for (let k = 0; k < read; k++) if (chunk[k] === 0x0a) lines++;
    at += read;
  }
  const start = Math.max(0, size - bytes);
  const tail = Buffer.alloc(size - start);
  if (tail.length) readSync(fd, tail, 0, tail.length, start);
  return [tail.toString("utf8"), lines, start > 0];
}

/**
 * The project's `logs:` output for a run, for evidence that has to explain a failure. It goes
 * to a file rather than a pipe, so a process the command leaves running cannot hold the run
 * open; the command runs in its own process group, killed when it ends, times out, prints more
 * than the cap, or the tool is asked to stop. Only the file's end is read back.
 */
async function logsFor(command: string, id: string, scrub: RegExp): Promise<string> {
  const folder = mkdtempSync(join(tmpdir(), "verify-logs-"));
  const file = join(folder, "output");
  const fd = openSync(file, "w+");
  let printed: string;
  let total: number;
  let partial: boolean;
  let ended: string;
  try {
    const child = spawn(command, { shell: true, cwd: ROOT, env: withRun(id), stdio: ["ignore", fd, fd], detached: true });
    let why = "";
    const kill = (reason: string): void => {
      why ||= reason;
      if (child.pid !== undefined) signalGroup(child.pid, "SIGKILL");
    };
    const timer = setTimeout(() => kill(`did not finish within ${LOGS_TIMEOUT_SECONDS} s`), LOGS_TIMEOUT_SECONDS * 1000);
    const watch = setInterval(() => {
      if (fstatSync(fd).size > LOGS_MAX_BYTES) kill(`printed more than ${LOGS_MAX_BYTES / 1024 / 1024} MB and was stopped`);
    }, 250);
    // The command has a process group of its own, so a stop asked of the tool has to reach it here.
    const onStop = (): void => kill("was stopped with the run");
    for (const signal of STOP_SIGNALS) process.on(signal, onStop);
    try {
      const [code, signal] = await new Promise<[number | null, NodeJS.Signals | null]>((done, fail) => {
        child.once("error", fail);
        child.once("exit", (c, s) => done([c, s]));
      });
      ended = why || (code === 0 ? "" : `exited ${code ?? signal}`);
    } finally {
      clearTimeout(timer);
      clearInterval(watch);
      for (const signal of STOP_SIGNALS) process.off(signal, onStop);
      if (child.pid !== undefined) signalGroup(child.pid, "SIGKILL"); // whatever it left running
    }
    [printed, total, partial] = tailOf(fd, LOGS_TAIL_CHARS * 4);
  } finally {
    closeSync(fd);
    rmSync(folder, { recursive: true, force: true });
  }
  const whole = printed.trim();
  let tail = whole.split("\n").slice(-LOGS_TAIL_LINES).join("\n");
  if (tail.length > LOGS_TAIL_CHARS) tail = tail.slice(-LOGS_TAIL_CHARS);
  const shown = tail.split("\n").length;
  const all = Math.max(total + (printed.endsWith("\n") ? 0 : 1), shown);
  const cut = partial || tail.length < whole.length ? ` (its last ${shown} of ${all} lines)` : "";
  const output = tail.replace(scrub, "[local path]") || "(none)";
  const said = ended ? `The logs command \`${command}\` ${ended}; what it printed${cut}:` : `From \`${command}\`${cut}:`;
  return `## Logs\n\n${said.replace(scrub, "[local path]")}\n\n${output}\n`;
}

interface Drive {
  id: string;
  planted: number | undefined;
  machine: string;
  scrub: RegExp;
  conf: Settings;
  interrupts: Interrupts;
}

/**
 * One run of a scenario, keeping its evidence on this machine. Undefined when it was interrupted,
 * which keeps no evidence.
 */
async function runOnce(recipe: Recipe, scenario: Scenario, drive: Drive): Promise<Outcome | undefined> {
  const lock = join(evidenceFolder(recipe), ".publishing");
  const held = statSync(lock, { throwIfNoEntry: false });
  if (held && Date.now() - held.mtimeMs >= publishWaitMs()) throw publicationProblem(lock);
  const [path, stamp, marker] = reserve(recipe);
  try {
    console.log(`running [${scenario.name}] as run ${drive.id}: ${scenario.run}`);
    const run = drive.interrupts.interrupted ? undefined : await runShown(scenario.run, drive.interrupts, withRun(drive.id), drive.conf.grace);
    if (!run || run.interrupted) return undefined;
    const took = drive.planted ?? run.seconds;
    const outcome: Outcome = run.code === EXIT_UNREACHABLE ? "unreachable" : run.code !== 0 ? "failed" : "passed";
    const logs = outcome !== "passed" && drive.conf.control.logs ? `\n${await logsFor(drive.conf.control.logs, drive.id, drive.scrub)}` : "";
    if (drive.interrupts.interrupted) return undefined;
    const reading = scenario.judged && outcome === "passed" ? "; its output needs reading (Check: read)" : "";
    if (!(await acquirePublication(lock, drive.interrupts))) return undefined;
    try {
      if (drive.interrupts.interrupted) return undefined;
      writeWhole(
        path,
        `# ${recipe.name} / ${scenario.name} — ${stamp}\n\n` +
          `- **Scenario:** ${scenario.name}\n` +
          `- **Command:** \`${scenario.run}\`\n` +
          `- **Exit code:** ${run.code}\n` +
          `- **Outcome:** ${outcome}${reading}\n` +
          `- **Run:** ${drive.id}\n` +
          `- **Machine:** ${drive.machine}\n` +
          `- **Duration:** ${seconds(took)}\n` +
          `- **Proves:** ${scenario.proves || "(not stated)"}\n\n` +
          `## Output\n\n${run.output.trim().replace(drive.scrub, "[local path]") || "(none)"}\n` +
          logs,
      );
      try {
        for (const item of summariesFor(recipe)) {
          if (item.path !== path && item.scenario === scenario.name) rmSync(item.path, { force: true });
        }
      } catch (error) {
        rmSync(path, { force: true });
        throw error;
      }
    } finally {
      rmdirSync(lock);
    }
    console.log(`${outcome} in ${seconds(took)}${reading}: evidence in ${rel(path)}`);
    return outcome;
  } finally {
    rmSync(marker, { force: true });
  }
}

async function cmdDrive(
  name: string,
  only: string | undefined,
  yes: boolean,
  dry: boolean,
  kind: string | undefined,
  named: string | undefined,
): Promise<number> {
  const recipe = find(name);
  if (kind && recipe.kind !== kind) throw new Problem(`${name} is of kind ${recipe.kind}; use \`verify drive ${name}\``);
  const chosen = recipe.scenarios.filter((s) => only === undefined || s.name === only);
  if (!chosen.length) {
    throw new Problem(only ? `${name} has no scenario '${only}'; its scenarios are ${scenarioNames(recipe)}` : `${name} has no scenarios to run; give it a \`### name\` heading with a \`Run:\` line under \`## Scenarios\``);
  }
  const conf = settings();
  if (recipe.askFirst && conf.askFirst === "ask" && !yes && !dry) {
    throw new Problem(
      `${name} is ask-first: ${recipe.askFirst}. Run it only when a person runs it or has agreed, then pass --yes.`,
      EXIT_ASK_FIRST,
    );
  }
  const id = runIdentity(named);
  const interrupts = new Interrupts();
  const drive: Drive = { id, planted: plantedDuration(), machine: machineKind(), scrub: localPaths(), conf, interrupts };
  const interrupted = (scenario: Scenario): number => {
    console.error(`interrupted: no evidence kept for [${scenario.name}]`);
    return 130;
  };
  let worst = 0;
  try {
    for (const scenario of chosen) {
      if (dry) {
        console.log(`would run [${scenario.name}]: ${scenario.run}`);
        console.log(`evidence:  ${rel(join(EVIDENCE, recipe.name))}/<stamp>.md`);
        if (recipe.dryRun) {
          spawnSync(scenario.run, { shell: true, cwd: ROOT, stdio: "inherit", env: withRun(id, { VERIFY_DRY_RUN: "1" }) });
          // A signal that arrived during the blocking call is handled once the event loop turns.
          await new Promise((resolve) => setImmediate(resolve));
          if (interrupts.interrupted) return 130;
        }
        continue;
      }
      const outcome = await runOnce(recipe, scenario, drive);
      if (!outcome) return interrupted(scenario);
      if (outcome !== "passed") worst = 1;
    }
  } finally {
    interrupts.release();
  }
  return worst;
}

function cmdControl(name: Control, named: string | undefined): number {
  const command = settings().control[name];
  if (!command) {
    throw new Problem(
      `this project declares no \`${name}:\` command; add \`${name}: <command>\` to the front matter of ${rel(SETTINGS)} to ${CONTROL[name]}`,
      EXIT_USAGE,
    );
  }
  const id = runIdentity(named, NAMES_A_RUN.includes(name) ? name : undefined);
  if (name === "start") console.log(`run ${id}: reach this instance later with --run ${id}`);
  const done = spawnSync(command, { shell: true, cwd: ROOT, stdio: "inherit", env: withRun(id) });
  if (done.error) throw done.error;
  return done.status ?? 128 + (done.signal ? constants.signals[done.signal] : 0);
}

/** Paths changed since a base, relative to the project: committed, staged, unstaged and new. */
function changedSince(base: string): string[] {
  const top = git("rev-parse", "--show-toplevel").trim();
  // Relative to the repository's top, which may sit above this project.
  const fromTop = [
    ...git("diff", "--name-only", "-z", "--no-renames", base, "--").split("\0"),
    ...git("ls-files", "-z", "--others", "--exclude-standard", "--full-name").split("\0"),
  ].filter(Boolean);
  // git reports real paths, so a project reached through a link compares by its real path.
  const root = realpathSync(ROOT);
  return [...new Set(fromTop.map((path) => relative(root, join(top, path))))]
    .filter((path) => path && !path.startsWith(".."))
    .sort();
}

/** Where the branch left the default branch: origin/HEAD, else the first of DEFAULT_BRANCHES. */
function defaultBase(): [string, string] {
  const remote = git("symbolic-ref", "--quiet", "--short", "refs/remotes/origin/HEAD").trim();
  for (const branch of [remote, ...DEFAULT_BRANCHES].filter(Boolean)) {
    const fork = git("merge-base", "HEAD", branch).trim();
    if (fork) return [fork, `where this branch left ${branch}`];
  }
  // Comparing with the last commit instead would hide everything this branch committed.
  throw new Problem(
    `affected: no default branch to compare with (origin/HEAD, ${DEFAULT_BRANCHES.join(", ")}); name one: verify affected BASE`,
    EXIT_USAGE,
  );
}

/** Output of a git command in the project, or "" outside a repository or on failure. */
function git(...args: string[]): string {
  const done = spawnSync("git", ["-C", ROOT, ...args], { encoding: "utf8" });
  return done.status === 0 ? done.stdout : "";
}

const insideRepository = (): boolean => git("rev-parse", "--is-inside-work-tree").trim() === "true";

/** True for a path, relative to the project, under the harness's own evidence. */
function isEvidencePath(path: string): boolean {
  const evidence = rel(EVIDENCE);
  return path === evidence || path.startsWith(`${evidence}/`);
}

/** A cover naming the whole tree (`.`): such a recipe runs for every change and covers no path. */
const wholeTree = (cover: string): boolean => ["", "."].includes(cover.replace(/^(?:\.\/)+/, "").replace(/\/+$/, ""));

/** A word with a slash in a scenario's command: what `verify check` and `verify affected` read as a path. */
const PATH_WORD = /(?<![\w/.-])(?:[\w.-]+\/)+[\w.-]+/g;
/** Programs that run the script named after them, so that script is started, not driven. */
const INTERPRETERS = new Set(["bash", "bun", "deno", "node", "npx", "perl", "python", "python3", "ruby", "sh", "tsx", "uv", "zsh"]);
const bare = (word: string): string => word.replace(/^['"]|['"]$/g, "").replace(/^(?:\.\/)+/, "");

/** The paths a command names whose first directory exists here; an output directory a run creates does not. */
function referencedPaths(command: string): string[] {
  return [...command.matchAll(PATH_WORD)]
    .map(([word]) => word)
    .filter((word) => {
      const top = join(ROOT, bare(word).split("/")[0] ?? "");
      return existsSync(top) && statSync(top).isDirectory();
    });
}

/** The programs a command starts: the first word of each part between `&&`, `||`, `;` and `|`, and the script an interpreter runs. */
function startedPrograms(command: string): Set<string> {
  const started = new Set<string>();
  for (const part of command.split(/&&|\|\||;|\|/)) {
    const words = part.trim().split(/\s+/).map(bare).filter((w) => w && !/^[A-Za-z_][A-Za-z0-9_]*=/.test(w));
    const program = words[0];
    if (!program) continue;
    started.add(program);
    if (INTERPRETERS.has(program.slice(program.lastIndexOf("/") + 1))) {
      const script = words.slice(1).find((w) => !w.startsWith("-"));
      if (script) started.add(script);
    }
  }
  return started;
}

/**
 * The repository paths a scenario's command names as arguments — the fixture, prompt or input it
 * drives — so a change to one touches the recipe that runs it. A program the command starts is
 * not one: a runner many recipes share would otherwise touch them all.
 */
function namedPaths(command: string): string[] {
  const started = startedPrograms(command);
  return referencedPaths(command)
    .map((word) => bare(word).replace(/\/+$/, ""))
    .filter((path) => !started.has(path) && existsSync(join(ROOT, path)));
}

/**
 * True when the recipe covers the path. A whole-tree recipe counts only when `whole` says so,
 * for what its scenarios name as for its covers: it checks no path in particular.
 */
function covering(recipe: Recipe, path: string, whole: boolean): boolean {
  return (
    path === rel(recipe.path) ||
    ((whole || !recipe.covers.some(wholeTree)) && recipe.uses.some((u) => path === u || path.startsWith(`${u}/`))) ||
    recipe.covers.some((c) => {
      if (wholeTree(c)) return whole;
      const cover = c.replace(/^(?:\.\/)+/, "").replace(/\/+$/, "");
      return path === cover || path.startsWith(`${cover}/`);
    })
  );
}

function cmdAffected(base: string | undefined): number {
  if (!insideRepository()) throw new Problem("affected compares with git history; run it inside a repository");
  const [ref, from] = base === undefined ? defaultBase() : [base, base];
  if (!git("rev-parse", "--verify", "--quiet", `${ref}^{commit}`).trim()) {
    throw new Problem(`affected: '${ref}' is not a commit here; name a branch, tag or commit`, EXIT_USAGE);
  }
  const changed = changedSince(ref).filter((path) => !isEvidencePath(path));
  const all = recipes();
  // A whole-tree recipe runs for every change, so it is among those touched; but it checks no
  // path in particular, so a path only it covers is still one no recipe covers.
  const touched = all.filter((r) => changed.some((path) => covering(r, path, true)));
  const uncovered = changed.filter((path) => !all.some((r) => covering(r, path, false)));
  const whole = touched.filter((r) => r.covers.some(wholeTree));
  console.log(`${changed.length} path(s) changed since ${from}${base === undefined ? ` (${ref.slice(0, 12)})` : ""}`);
  console.log(touched.length ? "\nRecipes these changes touch:" : "\nNo recipe covers these changes.");
  for (const r of touched) {
    console.log(`  ${r.name}  ${r.kind}${r.covers.some(wholeTree) ? "  (the whole tree)" : ""}${r.askFirst ? "  ask-first" : ""}`);
  }
  if (uncovered.length) {
    console.log("\nChanged paths no recipe covers:");
    for (const path of uncovered) console.log(`  ${path}`);
    if (whole.length) {
      console.log(`(${whole.map((r) => r.name).join(", ")} covers the whole tree: it runs for these, and checks none of them in particular.)`);
    }
  }
  return 0;
}

function checkProblems(): string[] {
  const problems: string[] = [];
  try {
    settings();
  } catch (error) {
    if (!(error instanceof Problem)) throw error;
    problems.push(...error.message.split("\n"));
  }
  for (const path of markdownIn(RECIPES)) {
    let recipe: Recipe;
    try {
      recipe = parseRecipe(path);
    } catch (error) {
      if (!(error instanceof Problem)) throw error;
      // One problem per line: a recipe's leftover fields are named together in one message.
      problems.push(...error.message.split("\n"));
      continue;
    }
    const file = `${recipe.name}.md`;
    for (const covered of recipe.covers) {
      if (!existsSync(join(ROOT, covered))) problems.push(`${file}: covers ${covered}, which does not exist`);
    }
    for (const scenario of recipe.scenarios) {
      for (const token of referencedPaths(scenario.run)) {
        if (!existsSync(join(ROOT, bare(token)))) {
          problems.push(`${file}: scenario ${scenario.name} names ${token}, which does not exist`);
        }
      }
    }
  }
  return problems;
}

function cmdCheck(): number {
  const problems = checkProblems();
  for (const problem of problems) console.log(problem);
  console.log(problems.length ? `check: ${problems.length} problem(s)` : "check: ok");
  return problems.length ? 1 : 0;
}

function cmdDoctor(): number {
  const problems = checkProblems();
  let command = "";
  try {
    command = settings().doctor;
  } catch (error) {
    // Settings that do not parse are already among the problems, so there is no command to run.
    if (!(error instanceof Problem)) throw error;
  }
  if (command && spawnSync(command, { shell: true, cwd: ROOT, stdio: "inherit", env: withRun(runIdentity(undefined)) }).status !== 0) {
    problems.push(`doctor command failed: ${command}`);
  }
  for (const problem of problems) console.log(problem);
  console.log(problems.length ? "doctor: not ready" : "doctor: ok");
  return problems.length ? 1 : 0;
}

const USAGE = `usage: verify [--help] {list,help,drive,walk,eval,affected,doctor,check,${Object.keys(CONTROL).join(",")}} ...`;

async function main(argv: string[]): Promise<number> {
  const [command, ...rest] = argv;
  if (command === undefined || command === "-h" || command === "--help") return cmdHelp();
  // `--run ID` (or `--run=ID`) carries a value; every other option is a bare flag.
  const flags = new Set<string>();
  const args: string[] = [];
  let run: string | undefined;
  for (let i = 0; i < rest.length; i++) {
    const arg = rest[i] ?? "";
    if (arg === "--run") {
      flags.add(arg);
      run = rest[++i] ?? "";
    } else if (arg.startsWith("--run=")) {
      flags.add("--run");
      run = arg.slice("--run=".length);
    } else if (arg.startsWith("--")) flags.add(arg);
    else args.push(arg);
  }
  const control = isControl(command) ? command : undefined;
  const allowed = ["drive", "walk", "eval"].includes(command)
    ? ["--yes", "--dry-run", "--run"]
    : control && control !== "running"
      ? ["--run"]
      : [];
  const unknown = [...flags].filter((f) => !allowed.includes(f));
  const arity = (min: number, max: number): void => {
    if (unknown.length || args.length < min || args.length > max || run === "") {
      const why = unknown.length ? `unknown option ${unknown.join(" ")}` : run === "" ? "--run needs a run id" : "wrong number of arguments";
      throw new Problem(`${USAGE}\nverify ${command}: ${why}; see verify --help`, EXIT_USAGE);
    }
  };
  switch (command) {
    case "list":
      arity(0, 1);
      return cmdList(args[0]);
    case "help":
      arity(1, 1);
      return cmdShow(args[0] ?? "");
    case "drive":
    case "walk":
    case "eval":
      arity(1, 2);
      return cmdDrive(args[0] ?? "", args[1], flags.has("--yes"), flags.has("--dry-run"), command === "drive" ? undefined : command, run);
    case "affected":
      arity(0, 1);
      return cmdAffected(args[0]);
    case "doctor":
      arity(0, 0);
      return cmdDoctor();
    case "check":
      arity(0, 0);
      return cmdCheck();
    default:
      if (control) {
        arity(0, 0);
        return cmdControl(control, run);
      }
      throw new Problem(`${USAGE}\nverify: unknown command '${command}'; see verify --help`, EXIT_USAGE);
  }
}

main(process.argv.slice(2)).then(
  (code) => {
    process.exitCode = code;
  },
  (error: unknown) => {
    if (error instanceof Problem) {
      console.error(`verify: ${error.message}`);
      process.exitCode = error.code;
      return;
    }
    // A failure no check above foresaw, such as a file it could not write: say what it was and
    // what to do, never a bare stack.
    const said = error instanceof Error ? error.message : String(error);
    console.error(
      `verify: stopped: ${said}\nFix what this names (a path, a permission, a missing program) and run the command again; ` +
        "if it names nothing you can fix, report it with the command you ran.",
    );
    process.exitCode = 1;
  },
);
VERIFY_TOOL_V54_EOF
cat > verification/harness.md <<'EOF'
---
ask-first: ask
start: scripts/serve.sh
logs: cat .runs/$VERIFY_RUN_ID/serve.log
stop: scripts/stop.sh
---
- Every run starts from a checkout with Python 3 on the path.
- `verify start` serves the overdue page for one run on a free port, its URL in
  `.runs/<run id>/url`; `verify stop --run ID` stops it.
EOF
cat > verification/recipes/checkout.md <<'EOF'
---
kind: feature
covers: src/shelfnote.py, src/store.py
---
# Checkout

A member borrows a book from the command line.

## How a user reaches it

`python3 src/shelfnote.py checkout --member <name> --book <title>`

## Scenarios

### cli
Run: `python3 src/shelfnote.py checkout --member ana --book Middlemarch`
Proves: exit 0 and the command name is printed.
EOF
cat > verification/recipes/overdue-page.md <<'EOF'
---
kind: feature
covers: src/overdue_page.py
---
# Overdue page

Organizers open the overdue list in a browser.

## How a user reaches it

http://127.0.0.1:8000/ once the page is running.

## Scenarios

### page
Run: `curl -sf "$(cat .runs/$VERIFY_RUN_ID/url)"`
Proves: the page answers with the loans list.

## Gotchas

- Run it with `--run ID` on the instance `verify start` printed; runs side by side never meet.
EOF
cat > verification/recipes/project-checks.md <<'EOF'
---
kind: suite
covers: .
---
# Project checks

The checks Shelfnote runs across the whole tree, each calling the project's own command.

## Scenarios

### tests
Run: `python3 -m pytest tests/`
Proves: every test passes.

### lint
Run: `ruff check src tests`
Proves: the linter reports nothing.

### changed-tests
Run: `python3 -m pytest tests/ --lf`
Proves: the tests that failed last time pass now.
EOF
