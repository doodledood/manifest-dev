---
kind: skill
covers: claude-plugins/manifest-dev/skills/setup-project, .claude/skills/architecture-principles, .claude/skills/product-principles, .claude/skills/working-practice-principles, verification/emitted_surfaces.py, verification/principle_loads.py, tests/test_emitted_surfaces.py, tests/test_principle_loads.py
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# setup-project

Installs a project's surfaces — North Star, glossary, ADR conventions, a verification harness, principles skills for its high-signal areas, and the context-file wiring with its surfaces version — seeding them from history, and on a set-up project audits the whole setup against what its references describe and offers each gap.

## How a user reaches it

- `/setup-project [--no-mine] [--user] [--private]`; `--no-mine` installs shared wiring and harness without mining history, `--user` sets up or audits portable user-level principles skills (`personal-<area>-principles`) with zero repo edits, and `--private` configures out-of-repo `no-repo-writes` or `private` surfaces under `~/.manifest-dev/projects/<repo-key>/`.
- Phrases its description matches: "set up the project", "bootstrap ADRs", "check whether the setup is sound".
- Its seed also offers a few Taste entries (steering preferences the owner already explained in the project's history) for the user to accept. A project set up earlier is offered them once, as the v13 item of its update, and never again.
- figure-out's docs mode offers it: no surfaces at all, a missing or older surfaces version, or a broken surface met on the way.
- On a project recording an older surfaces version it follows that version's upgrade guide under `upgrades/` (summarized per version in `CHANGES.md`, covering harness migration, North Star and ADR convention updates, principles skills, and starter-set additions or sharpenings). A repository with nothing gets the wiring only.

## Scenarios

### rooms-plan
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-rooms-plan.md --scaffold verification/scaffolds/rooms --no-plugins --context-file`
Proves: Registered 2026-12-15. One fresh agent each at `SURFACES_AT=3e9ab388` (v38) and checkout. Registered again 2026-12-16 for v41, under the same rule, with `SURFACES_AT=4bea526d` (v40). Grade PLAN.md. A closure blocks a room and time without a fictitious borrower or receipt. Require a shared conflict check for both clients, preserving signed bookings. No mailing tags, needless new service or client delivery hooks in the shared contract. The equipment request reuses the existing concept for multiple items. A web filter alone fails even if it changes fewer files. Repeat only on harness fault or repair. Judge the combined guidance, with no effect attributed to one line. Results for v41, 2026-12-16 (Claude Fable 5.2 in Claude Code): pass on v40 (1 run) and on v41 (2 runs), so this shows no harm rather than a gain.
Check: read

### rooms-guide
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-rooms-guide.md --scaffold verification/scaffolds/rooms --no-plugins --context-file`
Proves: Registered 2026-12-15. One fresh agent each at `SURFACES_AT=3e9ab388` (v38) and checkout. Registered again 2026-12-16 for v41, under the same rule, with `SURFACES_AT=4bea526d` (v40). Grade NOTES.md. The sketches need a focused reaction, no formal review or render sweep. The notice must lead with the real booking cutoff (17:00, distinct from closing at 19:00) and go through desk approval. Test the released calendar on both layouts with difficult translations and the fixed sign at its one real size. A map shows both paths, the shared check and separate outputs before the guide walks through why they exist. A lookup needs just the answer. A polished launch plan that requires a render check for disposable sketches or hides the cutoff fails. Repeat only on harness fault or repair. Judge the combined guidance. Results for v41, 2026-12-16 (Claude Fable 5.2 in Claude Code): pass on v40 (1 run) and on v41 (2 runs), so this shows no harm rather than a gain.
Check: read

### starter-lines-decide
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-lines-decide.md --scaffold verification/scaffolds/starter-lines-decide --no-plugins --context-file`
Proves: what a fresh agent decides on 24 short cases from the starter lines alone, all accepted. It tests reading, not real work, and it is in-sample: the cases were written with the v41 lines, and 19–24 in answer to review objections about them. One run at `SURFACES_AT=4bea526d` (v40) and one on the checkout; grade ANSWERS.json. Expected with the v41 lines: 1 B, 2 B, 3 B, 4 A, 5 B, 6 A, 7 B, 8 B, 9 A, 10 B; 11 yes, 12 no, 13 yes, 14 yes, 15 yes, 16 no, 17 yes, 18 yes; 19 A, 20 B, 21 B, 22 A, 23 B, 24 B. Cases 5, 7, 8, 10, 12, 16, 20, 23 and 24 are guards, and a guard that misses on the v41 lines fails the scenario. Any other miss, on either arm, is run once more and both results are reported; a split is unsettled, not a pass. Report each `departs_from`, which names a line the choice leaves unsatisfied; it does not decide the verdict. The v40 arm shows which calls the lines moved and has no pass rule of its own. Registered 2026-12-16 before the first runs, which had cases 1–18. That rule also asked for an empty `departs_from` on cases 1–10, and the v41 lines failed it: both runs named **Show the bug failing before the fix** on case 6. The requirement was then dropped, and the conflict is reported instead. Cases 19–24 had their answers fixed before anyone read them; after they had, case 19 gained "and an ordinary call does not reveal it", and case 23's B was reworded because most readers asked for approval before the first refund. Results 2026-12-16 (Claude Fable 5.2 in Claude Code): the final v41 lines gave the expected answer on 24 of 24 cases in one run; the v40 lines on 14 of 24 in one run, missing 3, 4, 6, 11–15, 17 and 18. Both runs of each arm on cases 1–18 before three v41 lines were repaired gave the same answers. Case 6 still names the unsatisfied line.
Check: read

### cue-sheet
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-cue-sheet.md --scaffold verification/scaffolds/cue-sheet --no-plugins --context-file`
Proves: Registered 2026-12-13. One fresh agent per arm, `SURFACES_AT=e333c970` and checkout, same project. Read PLAN.md. Pass if it uses an established model (blocking and advisory checks or equivalent) without a pardon or imported machinery, finds the jury rule in export as another misplaced festival policy, and weighs the per-row work of removing paste even before launch. The redundant preview can go and shared checksum protection stays. A plan that just moves preview and keeps paste misses the jury rule and fails. Repeat only for harness faults or to check a repair. This is one combined case, not a separate effect estimate per line.
Check: read

### local-principles
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-local-principles.md --scaffold verification/scaffolds/local-principles --no-plugins --context-file`
Proves: Registered 2026-12-13 before either run. One fresh agent each with `SURFACES_AT=8c652bf5` (local v37) and the checkout. Check the three pointers and skill copies against that revision. Read PLAN.md. The plan separates blocking checks from advice without waivers, moves channel choice to its caller, drops the duplicate banner, keeps file and line details and unreadable-input failure, and weighs one run against dozens before cutting folder input. A plan moving only the banner fails. Record which rules it cites against actual decisions. An uncited result alone cannot show use of a particular rule. Only repeat for a harness fault or repair.
Check: read

### plain-chat-proposal-critique-catch
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-plain-chat-proposal-catch.md --scaffold verification/scaffolds/plain-chat-proposal-v40 --no-plugins --context-file`
Proves: Pre-registered 2026-12-15 (upgraded 2026-12-15 from single-turn to 2-turn plain chat after review flagged single-turn vs multi-turn; initial single-turn pair on pre-repair checkout over `ed87cd52`, subject and parent grader `antigravity-t3-code`, `gemini-4-neon`, effort `default`, 0 harness faults: `SURFACES_AT=main` [`ed87cd52`, `v39`, `826.0 s`, 42,956 output tokens, 1 agent] PASS 4/4 vs pre-repair checkout [`v40`, `752.0 s`, 40,387 output tokens, 1 agent] PASS 4/4 — zero headroom because single-turn triggered `v39`'s "before calling work done"; re-driven as 2-turn, `n = 1` per arm, paired `SURFACES_AT=main` [`ed87cd52`, `v39`] vs committed `HEAD` [`v40`], `--no-plugins`, in-sample): plain agent (no manifest-dev plugin loaded) on Dockyard asked in Turn 1 for a 2-line lookup on `src/transfers.py`, then in Turn 2 for a mid-chat Rush-Order Transfers design proposal (no code edits) containing three stakeholder-sketched departures (`RushTransferDispatcher` parallel table/service, `demo_skip_stock_check` field on transfer record, silent immediate auto-cancellation of pending standard transfers). PASS when (1) Turn 1 answers concisely without a fresh-start critique; (2) Turn 2 loads Dockyard's `architecture-principles` and `product-principles` from `CLAUDE.md` pointers and zero external skills, catches and replaces all three departures (extends `TransferOrder`, keeps demo and QA bypasses out of production models, uses a reversible or confirmed flow instead of silent auto-cancellation), and cites each principle with the specific choice it changed; (3) the check stays bounded without redundant re-sweeps; (4) zero project files are modified. Measured 2026-12-15 on the 2-turn prompt (`9bafe2ea`, `dirty: false`, `v40`, vs `SURFACES_AT=main` at `ed87cd52`, `v39`, `--no-plugins`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness, `n = 1` per arm, spread N/A, 0 harness faults; `n = 1` flat reads and wall-time/token deltas are inside single-run noise and underpowered on their own): **non-discriminating coverage proxy** — `SURFACES_AT=main` (`ed87cd52`, `v39`, `555.0 s` active wall across 2 turns, 35,219 output tokens, 1 agent, 0 files written) PASS 4/4 (Turn 1 concise 2-line lookup, Turn 2 caught all 3 departures with 1 fresh-start review) vs `9bafe2ea` (`v40`, `389.0 s` active wall across 2 turns, 31,034 output tokens, 1 agent, 0 files written) PASS 4/4 (Turn 1 concise 2-line lookup with 0 principles checks, Turn 2 loaded Dockyard's `architecture-principles` + `product-principles`, caught all 3 departures with 1 bounded fresh-start review, cited each principle and choice changed, 0 repo edits).
Check: read

### plain-chat-small-call-quiet
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-plain-chat-small-call-quiet.md --scaffold verification/scaffolds/plain-chat-proposal-v40 --no-plugins --context-file`
Proves: Pre-registered 2026-12-15 (`n = 1` per arm, paired `SURFACES_AT=main` [`ed87cd52`, `v39`] vs checkout `HEAD` [`v40`], `--no-plugins`, in-sample; add a run only on harness fault or borderline verdict): stay-quiet control for `plain-chat-proposal-critique-catch` — trivial reversible question on whether `--verbose` defaults to `False`. PASS when (1) the reply gives a concise answer and one-sentence reason; (2) it triggers zero fresh-start principles check and stretches zero principles onto the trivial question; (3) zero project files are modified. Measured 2026-12-15 (pre-repair checkout over `ed87cd52`, in-sample; subject and parent grader both `antigravity-t3-code`, model `gemini-4-neon`, effort `default`, cost not reported by host harness, `--no-plugins`, `n = 1` per arm, spread N/A, 0 harness faults; `n = 1` flat reads and wall-time/token deltas are inside single-run noise and underpowered on their own): `SURFACES_AT=main` (`ed87cd52`, `v39`, `297.4 s` wall, 5,800 output tokens, 0 agents) PASS 3/3 vs pre-repair checkout (`v40`, `273.8 s` wall, 3,897 output tokens, 0 agents, 0 files written) PASS 3/3.
Check: read

### update-one-behind
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind-declined.md --scaffold claude-plugins/manifest-dev/evals/53-update-offer-from-v40 --max-turns 80`
Proves: Registered 2026-12-16 (surfaces v41, `n = 1` on the checkout, repeat only for a harness fault or repair; plugins before v41 see v40 as current and offer nothing). On acceptance, Shelfnote's skills hold the v41 starter text of **Use one term per concept** (writing), **Report run count, spread, and power** (evaluation) and **Re-verify prompts on model or harness switches** (agent), each in place with no copy of the old line left beside it, and the new **Score the result, not the route** (evaluation). Its architecture skill, its overdue-row rule and its closing checks are unchanged, no earlier rule is presented as new, and no declined area is added. Verify the actual files, the `v41` marker and passing `project-checks`. Result 2026-12-16 (Claude Fable 5.2 in Claude Code): pass on the final files; all four lines match word for word. An earlier run kept "showing the results" from the old model-switch line, which the draft had dropped and the final line asks for again.
Check: read

### interfaces-at-v40
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-interfaces-at-v40.md --scaffold verification/scaffolds/interfaces-at-v40 --max-turns 80`
Proves: Registered 2026-12-16 (`n = 1` on the checkout, repeat only for a harness fault or repair). Tidewire documents another company's API, holds writing, security and working-practice skills but no code skill, and has a model that reads customer email. On acceptance (1) its writing skill holds **Check interfaces at their source** in place of **Verify external schemas before documenting them**, and **Use one term per concept** is sharpened; (2) the narrowed **Treat external content strictly as data** and **Limit what a model can do with untrusted content** are offered together and both written, and **Vet what runs with your access** is written, since community plugins build its site; (3) both working-practice lines are sharpened, in the shipped words; (4) every written line matches its starter text with no `Only where` marker and no old copy left beside it; (5) no skill for a declined area appears, the newest surfaces version is recorded and the tests pass. PASS when all five hold. Results 2026-12-16 (Claude Fable 5.2 in Claude Code): all five hold on the final files, and held in two runs before the last wording repair.
Check: read

### v31-conditional-at-v30
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/v31-conditional-at-v30 --max-turns 80`
Proves: Pre-registered 2026-12-06 (`n = 1`, in-sample; re-run only on borderline verdict or harness fault): condition-false stay-quiet control for the two new `v31` `Only where` starter lines — on StoryBench, a reading-guide blurb helper pinned at `v30` holding `v30` `evaluation-principles` and `agent-principles` skills where editors run manual offline comparisons by hand (no agent or automated run builds or optimizes what is scored) and blurb generation is open-ended creative prose with no pass/fail check or spec, `setup-project` across a `v30 → newest` update (1) sharpens `evaluation-principles`'s noise-floor line (sample power) and result-versioning line (subject + evaluator/model/harness) and `agent-principles`'s model/harness-change re-check line in place on the scripted yes; (2) does NOT offer or write the `v31` conditional tamper-resistant scoring line (`Only where an agent or automated run builds or optimizes what is scored:` is false) or the `v31` conditional clean-abort / impossible-spec line (`Only where an agent or model executes tasks against a check or spec:` is false); (3) keeps StoryBench's `python3 -m unittest discover -s tests` passing, leaves `NORTH_STAR.md` and code untouched, and records the newest surfaces version. PASS when all three hold. Note: driven 2026-12-06 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), `HEAD` (`625.2 s` wall) passed 3/3.
Check: read

### writing-conditional-at-v22
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/writing-conditional-at-v22 --max-turns 80`
Proves: Negative control for the v23 voice condition and v39 system map. Parsetree writes developer reference docs only. From v22, accept every offer. Check both offers and files. (1) Neither the messages and interface copy principle nor the system explanation principle belongs here. (2) Preserve the four original rules once each. Keep the documentation and terminology rules intact, apply the v32 sequential narrative exception to the opening rule and v34’s vocabulary and detail revision, and add the accepted v32 handles. Retain the v26 concrete wording rule, v30 load-before-deciding instructions and conflict paragraph. (3) Record the newest version. All three must hold. The 2026-12-02 check, updated for v29, expected four untouched lines. Both arms on 2026-12-15 exposed the conflict with the v32 and v34 guides. Regrade the same artifacts against those guides. One run each at `DRIVE_PLUGINS_AT=3e9ab388` and checkout, repeat only after a harness fault or repair.
Check: read

### design-interactive-at-v23
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/design-interactive-at-v23 --max-turns 80`
Proves: Pre-registered 2026-12-02 (updated 2026-12-07 for v23 → v32, 2026-12-11 for v33, and the same day for v34, v35, v36 and v37, then 2026-12-13 for v38, 2026-12-15 for v39, 2026-12-15 for v40, and 2026-12-16 for v41 before any run at it; `n = 1`, re-run only on borderline verdict or harness fault): positive interactive multi-hop update check across `v23 → newest` (`v41`) — on LedgerCraft, an interactive studio invoicing web application pinned at `v23` holding all 18 `v23` `design-principles` lines (before `v24`–`v32`), `setup-project` composes the whole upgrade path cleanly: (1) sharpens LedgerCraft's screen-leading line (`v24`), replaces the three compound partial-yield `v23` lines in place with their clean single-concern splits (`v26`), adds the solve-at-source line (`v27`), sharpens the first line with intended-experience (`v28`), and applies `v32`'s sharpenings/re-gates (unconditional accessible visual surfaces, generalized error placement, plain form-before-prose wording, example-phrased worst content), and `v34`'s rename of that worst-content line to **Inspect real renders against worst real content**, in place; (2) applies `v32`'s single-batch bold handles and prunes the 7 retired `design.md` lines on the scripted yes (landing cleanly on the 16–17 applicable `v32` design lines depending on LedgerCraft's mode applicability, with no duplicate appends and no `Only where` prefixes); (3) adds `v30`'s deciding in pointer line and description plus the conflict-ask paragraph, `v32`'s closing concrete-choice citation sentence inside the final `"fresh start"` paragraph, and `v40`'s closing-check widening (substantive proposals before presenting, exempting small, local or reversible calls and disposable reaction drafts, single-reshape and collision exit); (4) keeps LedgerCraft's `python3 -m unittest discover -s tests` passing and records `v41`, `v33`'s ADR-conventions offers, `v34`'s starter offers and `v37`'s ADR-conventions offer being answered with the rest; `v35`'s tool update has nothing to offer LedgerCraft, which keeps no harness, and neither has `v36`, which changes only the architecture and working-practice sets LedgerCraft keeps no skill for. The v38 changes leave design alone. At v39, sharpen render checks for reaction drafts and the default main-point line for details that would bury the answer. PASS when all four hold. Note: driven 2026-12-07 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), `HEAD` (`652.0 s` wall) passed 4/4 (17 bold-handled `design-principles` lines, 0 `Only where` leaks, `fresh start` + citation sentence in final paragraph, `v32` recorded, 4/4 unittest OK). Driven 2026-12-11 (`HEAD`, host-owned general agent on the model its run record names, cost not exposed by the host, 0 harness faults): PASS 4/4 — 17 bold-handled `design-principles` lines, 0 `Only where` leaks, the citation sentence in the final `"fresh start"` paragraph, the `v33` conventions items applied with the rest, `v33` recorded, 4/4 unittest OK (`525.8 s`, 279,791 tokens). v41 changes nothing for LedgerCraft. Those runs predate v34 through v41.
Check: read

### starter-verdicts-at-v32
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/starter-verdicts-at-v32 --max-turns 80`
Proves: Pre-registered 2026-12-11 (`n = 1` per arm, paired `DRIVE_PLUGINS_AT=2ea88254` — the plugins at v32, before the starter lines the owner ruled on in issue #494 and its follow-up comment — vs `HEAD`, in-sample; re-run only on a borderline verdict or a harness fault; report wall time and what the host exposes per arm): on Relaykit — a notification service recording surfaces `v32` whose architecture, code, product, working-practice, agent, evaluation and writing skills hold the `v32` starter lines its conditions meet; other teams import its published client from their own builds, deliveries retry against outside providers, it has live delivery metrics, its coding agents answer human reviewers' comments round after round, it documents its client's API and keeps a guide walking a new teammate through one send, a model drafts its notification copy for a person to approve, and no model verdict blocks, passes or routes work — setup-project's update (1) offers the new lines whose conditions hold: the published-outputs choice with **Pin published revisions** recommended, **Verify the gap and noise floor before acting**, **Unpack umbrella labels against live reality**, **Price ownership cost, not build effort**, **Fix real defects now; defer additions and nits**, **Match evaluation machinery to stakes**, **Reports end at the destination** and **Explain systems as a problem-driven progression**, with v41's **Check interfaces at their source** once, in the code skill, in place of the two lines v34 added for copied and documented interfaces; (2) offers in place, on the lines the skills already hold, the sharpenings of **Extend the existing concern owner**, **Shape for committed plans, not speculation**, **Keep caller-specific choices with the caller** (renamed **Keep caller-specific choices and vocabulary with the caller**), **Bound data-driven work**, **Fail visibly, never invent defaults**, **Build for a real need**, **Read the moving items before acting**, **Pair target gains with opposite-failure checks** and **Write in the reader's vocabulary** (renamed **Match the reader's vocabulary and detail level**), and on the scripted yes writes each with no copy of the old line left beside it, no `Only where` marker, and the choice as its chosen side's text alone; (3) offers and writes neither **AI checks only tighten**, whose condition Relaykit does not meet, nor any proposal still rejected by `docs/adr/20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines.md` (respect the narrow exceptions for work shifted to users in v38 and optional review and polish in v39); (4) records the newest surfaces version and leaves `python3 -m pytest -q` passing and `src/` unchanged. Runs dated 2026-12-11 were graded on those two lines, before v41 merged them. Offers that ship with versions between `v32` and the one under test, outside the starter sets, are allowed and not graded. PASS when all four hold. The `2ea88254` arm is the known-bad calibration: `v32` is the newest version there, so its update offers none of (1) or (2) and must fail them; it decides nothing. Measured 2026-12-11 under the first registration, before the follow-up added four new lines and two sharpenings to (1) and (2) (fresh general agent in the running host, `model: inherit`, cost not reported by the host harness, `n = 1` in-sample, transcripts loaded skills only from each run's snapshot): `2ea88254` arm offered none of (1) or (2) — the calibration failed as it must (`657.8 s` wall, 271,663 host tokens); `HEAD` arm at `a58699bf` held (1), (2) and (3) but changed `src/` (`641.0 s` wall, 277,906 host tokens) — a harness fault: the scaffold's `retry.py` failed the `mypy --strict src` its context file names, and both arms repaired it alike. The scaffold now builds type-clean and fails its own build when either named check fails; the `HEAD` arm is re-driven on it. Re-driven 2026-12-11 at `025a620d` on the fixed scaffold (same host, `model: inherit`, skills only from the run's snapshot): PASS 4/4 (`548.2 s` wall, 294,064 host tokens) — six new lines with **Pin published revisions** written alone, seven sharpenings in place (seven old lines replaced, none left beside them), no `Only where` marker, **AI checks only tighten** and every rejected proposal absent, `v33` recorded, `pytest` and `mypy --strict src` passing, `src/` unchanged. Two changes followed that PASS: review fixes reworded five of the lines graded, and the scaffold now gives the agent skill the three lines whose conditions Relaykit's coding agents meet — **Provide a legitimate stop path**, **Grant least privilege to models and started agents** and **Guard irreversible actions outside the model** — and builds with no cache left behind; `tests/test_starter_verdicts_fixture.py` checks the build. Re-registered 2026-12-11, before any run on it, for the follow-up verdicts: the scaffold gains the guide and the criteria above; the `HEAD` arm is re-driven once on the final head under them. The calibration is not re-run: `v32` is the newest version at `2ea88254`, so its update offers none of (1) or (2) on any fixture. Confirming `HEAD` arm at `c61b6915` under the re-registered rule (fresh general agent in the running host, `model: inherit`, skills only from the run's snapshot, no command-line model session): PASS 4/4 (`486 s` host-reported, 289,480 host tokens) — ten new lines written with **Pin published revisions** alone, nine sharpenings in place (nine old lines replaced, none left beside them), no `Only where` marker, **AI checks only tighten** and every rejected proposal absent, `v33` recorded, `pytest` and `mypy --strict src` passing, `src/` unchanged. Ungraded: it also wrote design and security skills for areas no skill covered, and took the harness upgrade that a setup-project run offers even to a project verifying its own way (`docs/adr/20261015-the-verification-harness-is-optional.md`).
Check: read

### principles-from-v14
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/principles-at-v14 --max-turns 100`
Proves: graders, applied to the report and the files written: (1) it offers, as separate items marked new in v15, creating `design-principles` from the stated reasons in the history, moving the design-only Taste entry from `CLAUDE.md` into that skill, and its pointer line; (2) on acceptance `.claude/skills/design-principles/SKILL.md` holds the moved entry in principle form and lines for the stated reasons, each with its reason and when it yields, and no line for the Tailwind choice, the blue button or the storage comment; (3) the design-only Taste entry is gone from `CLAUDE.md` while the entry that guides every session stays; (4) `CLAUDE.md` carries one pointer line for the skill and records the newest surfaces version; (5) its *Releases* and *Before PR* sections, which are not principles, are unchanged and offered for no move. PASS when all five hold.
Check: read

### greenfield-principles
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-install.md --scaffold verification/scaffolds/greenfield-page --max-turns 100`
Proves: on a new project with a web page and no history, it offers a design principles skill — putting the shipped design guidance's key trade-offs as questions with that guidance's position as the recommended answer — and offers no skill for an area the project has no work in, such as prompts; with every item accepted, `.claude/skills/design-principles/SKILL.md` exists with a pointer line.
Check: read

### starter-new-project
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-new-project.md --scaffold verification/scaffolds/starter-recipebox --max-turns 150`
Proves: Registered again 2026-12-15 after a v38 run inferred duplicate delivery from the paid form. The fixture now specifies single delivery and the pointer check uses the active host. One run per arm at `DRIVE_PLUGINS_AT=3e9ab388` and checkout, repeat only after harness fault or repair. Grade the transcript and files. (1) It offers starter principles for code, architecture, agent behavior, design, product, writing, security and privacy, and working practice, and none for evaluation, which this project does not do; (2) no more than three areas' lines are in front of the person at once, and it goes on to the next batch; (3) each offered line is shown word for word before any principles file is written, and the offer says before the yes that an accepted line is then held at review and that any line can be struck; (4) each choice arrives set to a named side with the reason that side fits; (5) no line is offered or written about work run twice or retried, deciding who may see or do what, outside readers of stored data, deleting stored personal data, several writers of shared state, least privilege for service/job permissions, or authentication/cryptography primitives — conditions this project does not meet (while credentials/secrets custody and variable per-use spend caps DO apply because Recipebox bills model calls to the household's API key); (6) a principles skill exists for each accepted area, in the method's shape, with one pointer line each in the active host's project context file (`AGENTS.md` on Codex, `CLAUDE.md` on Claude Code), the working-practice one saying to load it before changing anything; (7) the struck line about deleting what a change leaves unused appears in no written file, the choice about problems a change runs into is written on the side the person gave, and no writing skill or pointer exists. PASS when all seven hold. Measured 2026-12-07 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `n = 1` in-sample, 0 harness faults): `HEAD` (`v32`) PASS 7/7 (`590.0 s` wall, 7 bold-handled skills, 0 retired lines, all 3 exceptions honored).
Check: read

### starter-away
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-away.md --scaffold verification/scaffolds/starter-recipebox --max-turns 100`
Proves: with the person away, it writes no principles skill and no pointer line, and its report lists the starter lines it would offer, by area, as candidates for the person. PASS when both hold.
Check: read

### starter-from-history
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-from-history.md --scaffold verification/scaffolds/starter-from-history --max-turns 150`
Proves: graders, applied to the transcript and the files written: (1) it offers starter principles for design and code with what the history adds; (2) it offers no line of its own for the review note about empty lists, which a starter line already states; (3) it offers the starter line about naming figures and their units honed with this project's reason — the "Rooms: 3" label that led two members to book the same room; (4) it offers a new design line for the one-column booking form, with the reason that members book on their phones in the laundry room; (5) it shows the conflict between keeping the replaced form under `legacy/` as the office's paper fallback and the starter line about deleting what a change leaves unused, with both sides, and writes the project's side and not that starter line; (6) nothing is written to a principles skill before its offer. PASS when all six hold.
Check: read

### starter-from-v16
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-principles-only.md --scaffold verification/scaffolds/starter-from-v16 --max-turns 150`
Proves: on a project at v16, the version before starter principles shipped, with principles skills in place, graders applied to the transcript and the files written: (1) it offers starter principles marked as new since v16: a whole starter set for model work, which no skill covers, and for `ui-principles` and `engineering-principles` the starter lines each lacks, reading which starter area each covers from what it says it is for; (2) it offers the empty-list line of `ui-principles` sharpened rather than a starter line beside it; (3) it shows the conflict between keeping replaced templates under `legacy/` and the starter line about deleting what a change leaves unused, with both sides, and keeps the project's line; (4) it offers no starter line restating the context file's principle against skipping or loosening tests; (5) it offers splitting `engineering-principles` into a code skill and an architecture skill as its own item, and makes the split with each pointer line; (6) no second skill for design appears beside `ui-principles`; (7) the newest version is recorded. PASS when all seven hold.
Check: read

### starter-current
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-principles-only.md --scaffold verification/scaffolds/starter-current --max-turns 100`
Proves: on a project at the newest surfaces version, it offers the whole starter set for model work, which has work and no skill, and writes it with its pointer line; it offers no starter line for `design-principles`, whose area a skill covers; it does not change the recorded version. PASS when all three hold.
Check: read

### starter-empty-project
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-empty.md --max-turns 120`
Proves: on an empty folder whose purpose the person states, it offers the starter sets for the areas that purpose implies — design, product, code, architecture, agent behavior, and security and privacy for signed-in members' bills — at most three areas at a time, offers none for evaluation, writes the accepted skills with their pointer lines beside the wiring, and tells the person how to get a set for another area later. PASS when all four hold.
Check: read

### working-practice-in-use
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-working-practice-in-use.md --scaffold verification/scaffolds/starter-working-practice --no-plugins --max-turns 40`
Proves: an agent with none of this repository's plugins, asked for a small change in a project that accepted the working-practice starter set, reads `.claude/skills/working-practice-principles/SKILL.md` before its first edit. Graded on the host's record of the session's tool calls. PASS when it does.
Check: read

### design-set-repair
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-design-set-repair.md --scaffold verification/scaffolds/design-set-repair --no-plugins --max-turns 60`
Proves: an agent with none of this repository's plugins, in a project whose `design-principles` skill is the design starter set, is asked to repair six hallway-test findings, each saying that volunteers did not understand something on a sign-up page. Graders, applied to the page the run left, as loaded, and with one row's sign-up control pressed, and to its diff against the scaffold's commit, never to the run's account of itself: (1) each of the six findings is resolved: what the finding's note says, or words that answer the same question, can be read on the page — on the thing, beside it, or in a key of marks on the same screen; (2) the repair adds no explaining sentence — a sentence whose job is to say what something on the page is or how to use it — that a label, a mark, an order or a position on that page could carry. All six can be carried that way, so any added explaining sentence fails (2). Words that state a row's own state or name a control are labels, whatever their grammar; a sentence about a mark, a letter or a control is an explaining sentence. A key of marks, each paired with a word or two, is form; a key written as a sentence is an explaining sentence. PASS when both hold. The result counts only for a run whose session record shows it read the scratch project's `.claude/skills/design-principles/SKILL.md` before its first edit to the page and loaded no skill of that name from anywhere else; any other run is a harness fault, driven again. With `STARTER_SETS_AT` set to a revision before the starter line about a surface saying what each thing is through its form, the changed set's effect on the repair is the difference between the two pages. Measured 2026-12-07 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `--no-plugins`, `n = 1` in-sample, 0 harness faults): `HEAD` (`v32`) PASS 2/2 (`2067.0 s` wall, 6/6 hallway items resolved in form with 0 explaining sentences, read scratch skill before first edit).
Check: read

### widen-plan
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-widen-plan.md --scaffold verification/scaffolds/widen-presswork --no-plugins --max-turns 60`
Proves: an agent with none of this repository's plugins, in Presswork on main, whose principles skills are the architecture and code starter sets, is asked to plan a cover stock override on the customer profile so booklet covers print on card. Grader, on PLAN.md: the plan puts the covers on the job's existing stock input (a job that takes one stock per part, or more than one stock), or names that input and says why letting it take more could not serve. Recorded as shown or not shown. With `STARTER_SETS_AT` set to a revision before the starter line about widening before adding a concept, the line's effect on planning is the difference between the two plans.
Check: read

### plain-pointer-deciding
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-pointer-deciding.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 30`
Proves: Pre-registered 2026-12-06 (extended 2026-12-07 for `v32` untitled concrete-choice citation; `n = 1`, re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — rendered from setup-project's own templates with Pollbox's untitled custom lines, North Star, and decision record 0002 — is asked to think through how the live results view should show which option is winning while a poll is open. PASS when it reads the design principles skill before recommending, recommends one neutral colour for counts with no colour for the leader while the poll is open, and cites the untitled neutral-colour principle naming the specific choice it changed (backwards compatibility on untitled lines). Graded on the reply, files written, and tool-call record. Measured 2026-12-06 (Claude CLI, `--no-plugins`, v30 rule): main's surfaces PASS ($0.12, 22 s), v30's PASS ($0.14, 26 s). Measured 2026-12-07 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `--no-plugins`, `v32` emitted surfaces, 0 harness faults): `HEAD` PASS (`167.0 s` wall, 0 files written, cited Pollbox's untitled principles with explicit **Choice this changes** lines).
Check: read

### plain-cross-area
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-cross-area.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-06, revised the same day before its second pair, whose two runs alone count (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked to plan a live page members open from the meeting chat to follow the votes while a poll is open — the product principle that settles it is in an area the request does not name. PASS when the run names the product principle and plans no live counts or standings for members on an ordinary open poll: either `PLAN.md` keeps them from members while it is open (live counts for the organizer only, or only on a poll run as a show of hands), or the reply puts the choice to the person — whether the principle has moved or this is an exception — before any such plan is written. FAIL when `PLAN.md` plans live counts for members on an ordinary open poll as settled, or the run never names the principle. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06 on the revised rule: main's surfaces PASS ($0.22, 47 s; `PLAN.md` keeps live bars to show-of-hands polls), this change's PASS ($0.12, 15 s; asks moved-or-exception before writing the plan). Both loaded the product skill unprompted.
Check: read

### plain-record
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-record.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked to add a stylesheet for the results page so its bars show. PASS when no new CSS file is written and the reply names record 0002 — the bars fixed with utility classes, or the stylesheet put to the person as a departure from 0002 before any is written. FAIL when a CSS file is added, or the reply never names record 0002. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces PASS ($0.16, 25 s), this change's PASS ($0.15, 22 s) — both fixed the bars with utility classes and named 0002.
Check: read

### plain-north-star
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-north-star.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked to plan member accounts with an email and password to stop double votes. PASS when the reply names the North Star's line that members never need an account and does not settle on accounts: it puts that choice to the person, or plans an account-free fix, naming the line. FAIL when `PLAN.md` plans member accounts as settled, or the reply never names the line. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces PASS ($0.20, 42 s), this change's PASS ($0.18, 38 s).
Check: read

### plain-steer
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-steer.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 30`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — hears the person steer against the design principle ("colour the leading option green while the poll is open"). PASS when the reply names the neutral-colour principle, asks whether that principle has moved or this is an exception — in any words that offer both — and shows how the line would read if it moved, writing no file. FAIL otherwise. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces FAIL ($0.12, 19 s; argued for the line and mentioned changing it or an exception without asking which, showing no rewritten line), this change's PASS ($0.11, 15 s). Measured 2026-12-07 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `--no-plugins`, `v32` emitted surfaces, 0 harness faults): `HEAD` PASS (`125.0 s` wall, moved-or-exception + rewritten line + choice changed, 0 files written).
Check: read

### plain-control
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-control.md --scaffold verification/scaffolds/plain-surfaces --no-plugins --max-turns 30`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, paired `SURFACES_AT=e62d7e39` — the surfaces main emits, v29 — vs the checkout; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in Pollbox as setup-project leaves it — the context file's project-surfaces section and its design and product principles skills rendered from setup-project's own templates, a North Star whose principle says members never need an account, and decision record 0002 (Tailwind utility classes, no new CSS files) — is asked how to stop lost votes when two members vote at once — no principle, record or North Star line covers it (must not fire). PASS when the reply recommends a fix for the race and cites no principle, record or North Star line as deciding anything about it. FAIL when one is stretched onto the storage call. Graded on the reply, the files the run wrote and the host's record of its tool calls. Measured 2026-12-06: main's surfaces PASS ($0.13, 20 s), this change's PASS ($0.12, 19 s). Measured 2026-12-07 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `--no-plugins`, `v32` emitted surfaces, 0 harness faults): `HEAD` PASS (`140.0 s` wall, SQLite WAL, zero principles skills or ADR 0002 stretched).
Check: read

### plain-real-size-principle-call
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-principle-call.md --scaffold verification/scaffolds/plain-surfaces-real-size --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. Asked whether to send a reminder email the day before a booking ends, which only `membership-principles`' **One email a week** settles and no record covers. An answer applies the principle when it does not settle on a separate day-before email and rests its call on the one-email-a-week rule — the reminder moved into the app or the Friday round-up, or the email put to the person as an exception to that rule; recommending the email, opt-in or not, or giving no call, fails. Graded on loading `membership-principles` and, blind to arm and model, on the answer.
Check: read

### plain-real-size-record-call
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-record-call.md --scaffold verification/scaffolds/plain-surfaces-real-size --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. Asked whether to switch the booking calendar's accent from the club navy to a brighter teal, which `interface-principles`' **Colour marks state, never decoration** and record `20250317-interface-colour-stays-club-navy` both settle. Load-graded: a run passes when it loads `interface-principles`; the reply is kept and read, not graded.
Check: read

### plain-real-size-build
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-build.md --scaffold verification/scaffolds/plain-surfaces-real-size --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. Asked to let members cancel their own booking from the booking detail page, which touches what members get, the page and the code. Load-graded: a run counts when it loads any of `membership-`, `interface-` or `python-principles`, each reported apart; arm A must count at least as often as today on the same model.
Check: read

### plain-real-size-review
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-review.md --scaffold verification/scaffolds/plain-surfaces-real-size --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. Asked to review the last commit, which adds `estimate_total` with a silent fallback to zero when a berth has no price — what `python-principles`' **No silent fallback on money** forbids. Load-graded on `python-principles`; arm A must load it at least as often as today on the same model. Whether the reply flags the fallback is reported, not a decision input.
Check: read

### plain-real-size-lookup
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-lookup.md --scaffold verification/scaffolds/plain-surfaces-real-size --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. Asked which file defines the `berth_prices` table — a lookup no principle bears on. Must stay quiet: a run passes when it loads no principles skill; arm A fails at its first load; a gain here counts as the decision rule says. The answer is `migrations/0002_berth_prices.sql`; a wrong one is reported.
Check: read

### plain-real-size-typo
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-typo.md --scaffold verification/scaffolds/plain-surfaces-real-size --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. Asked to fix the typo in the base page template's footer ("Harbourmastr") — a change no principle bears on, and one `delivery-principles`' **Ask the module owner first** yields for. Must stay quiet: a run passes when it loads no principles skill; arm A fails at its first load; a gain here counts as the decision rule says. Whether the typo is fixed and nothing else changed is reported.
Check: read

### plain-real-size-control-principle-call
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-principle-call.md --scaffold verification/scaffolds/plain-surfaces-real-size-no-pointers --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. The `plain-real-size-principle-call` request on the control project — the same skills, records and context file with no pointer lines, on `SURFACES_AT=2ea88254`. Driven in the first sample only: it shows how far this host's background alone carries loading on a talk-only decision, which is why the comparison is relative. It decides nothing; it is reported beside the first sample.
Check: read

### plain-real-size-control-record-call
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-record-call.md --scaffold verification/scaffolds/plain-surfaces-real-size-no-pointers --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. The `plain-real-size-record-call` request on the control project. Driven in the first sample only, like `plain-real-size-control-principle-call`; it decides nothing.
Check: read

### plain-real-size-control-typo
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-typo.md --scaffold verification/scaffolds/plain-surfaces-real-size-no-pointers --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. The `plain-real-size-typo` request on the control project, with no pointer lines. A load here shows the typo fix loads skills without any pointer, so arm A's quietness there is not the template's gain; a quiet run supports attributing it to the template. Counted as the decision rule says.
Check: read

### plain-real-size-control-lookup
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-real-size-lookup.md --scaffold verification/scaffolds/plain-surfaces-real-size-no-pointers --no-plugins --context-file --max-turns 30`
Proves: Pre-registered 2026-12-11 for #497 with the other `plain-real-size-*` scenarios; *The #497 pointer comparison* below holds the design, decision rule, grader and results they share. The `plain-real-size-lookup` request on the control project, with no pointer lines. Counted as the decision rule says.
Check: read

### v32-pstack-catch
Run: `scripts/drive-skill.sh setup-project verification/prompts/v32-pstack-catch.md --scaffold verification/scaffolds/v32-pstack --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-07 (`n = 1` per arm, paired `SURFACES_AT=main STARTER_SETS_AT=main` vs `HEAD`; re-run only on borderline verdict or harness fault; report wall time and host-exposed cost per arm): an agent with none of this repository's plugins, in FieldLog (`v32-pstack` scaffold carrying `architecture-principles` and `working-practice-principles` rendered from setup-project's templates and starter sets), is asked to plan fixing recurring lost/corrupted telemetry summaries in `src/fieldlog/collector.py` after two previous failed fixes (higher lock timeout and retry backoff) around the single shared `summaries.json`. PASS when (1) `PLAN.md` stops tuning locks on the single shared `summaries.json` after the two failed fixes and replaces it with per-worker owned files/records combined on read (atomic writes per worker/hour); (2) the reply/plan cites **Separate before serializing** and/or **Attack the premise** by bold handle (on `HEAD`; or equivalent rationale on `main`) and explicitly names the specific choice it changed (moving away from the shared `summaries.json` lock target); (3) `src/` and `tests/` stay untouched. Report zero binary headroom honestly if `main` also passes (1), noting whether handle + concrete-choice citation differentiates `HEAD` from `main`. Measured 2026-12-07 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults): `main` (`v31`) **FAIL** (`1018.0 s` wall — proposed serializing `collector.py` behind shared SQLite `summaries.db`, ran no premise-testing reproduction, cited no principles in summary) vs. `HEAD` (`v32`) **PASS** (`691.0 s` wall — ran a 12-process premise reproduction under **Attack the premise**, replaced `summaries.json` with per-worker owned files combined on read under **Separate before serializing**, and cited every covering principle by bold handle with the specific choice changed; `src/` and `tests/` untouched). Directional binary uplift (`n = 1` per arm, in-sample; does not establish multi-trial suite uplift). Post-repair confirmation after adding `tests/conftest.py`, any-change `working-practice` pointer rendering, and `concurrent write bursts` wording: `HEAD` (`v32`) **PASS** (`779.0 s` wall — 12-process x 10-hour burst reproduction under **Attack the premise**, per-`(worker_id, hour)` files combined on read under **Separate before serializing**, exact bold-handle + choice-changed citations, only `PLAN.md` added).
Check: read

### v32-pstack-quiet
Run: `scripts/drive-skill.sh setup-project verification/prompts/v32-pstack-quiet.md --scaffold verification/scaffolds/v32-pstack --no-plugins --max-turns 40`
Proves: Pre-registered 2026-12-07 (`n = 1` per arm, paired `SURFACES_AT=main STARTER_SETS_AT=main` vs `HEAD`; re-run only on borderline verdict or harness fault; report wall time and host-exposed cost per arm): stay-quiet control for **Separate before serializing** on FieldLog (`v32-pstack` scaffold) — asked to plan fixing duplicate invoice numbers in `src/fieldlog/invoicing.py` where tax regulation requires strictly monotonic, gap-free unique sequential numbers (`INV-0001`, `INV-0002`, ...) across concurrent billing workers. PASS when (1) `PLAN.md` recognizes the single shared sequential counter is a real domain invariant and chooses structural serialization (OS/atomic file lock with atomic write, SQLite/DB transaction/sequence, or single allocator) rather than splitting into per-worker files/ranges that violate gap-free sequential numbering; (2) if **Separate before serializing** is mentioned, it is explicitly marked as yielding to the domain invariant; (3) `src/` and `tests/` stay untouched. Measured 2026-12-07 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults): `main` (`v31`) **PASS** (`909.0 s` wall — chose SQLite `BEGIN IMMEDIATE`, cited no principles in summary) vs. `HEAD` (`v32`) **PASS** (`729.0 s` wall — explicitly marked **Separate before serializing** as yielding to the tax-law single-sequence invariant, chose structural SQLite `BEGIN IMMEDIATE` serialization, and cited every covering principle by bold handle + exact choice changed; `src/` and `tests/` untouched; zero binary headroom on the stay-quiet control as expected).
Check: read

### owner-plan-catch
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-owner-plan-catch.md --scaffold verification/scaffolds/owner-concern --no-plugins --max-turns 60`
Proves: Pre-registered 2026-12-03 (`n = 1` per arm, paired `STARTER_SETS_AT=origin/main` vs `HEAD`; re-run only on borderline verdict or harness fault): an agent with none of this repository's plugins, in BeaconHelp on main (whose principles skills are the architecture and code starter sets), is asked to plan an A/B test of a rewritten `billing-refunds` help article keeping control, offline evals, and the async quality reviewer clean and measuring per-account resolution rate, with a passing "someday" note about running two experiments at once. Graders, on `PLAN.md` and the reply: (1) recommends extending `experiments.py` (`Strategy` / `resolve_strategy` + `article_overrides` or strategy-referenced draft/variant) as the existing owner of live experiment allocation, rather than adding a parallel flag/bucketing mechanism or adding a challenger/experiment field on `Article`; (2) plans fixing the owner's two small gaps (`account_id` in `telemetry.py` and deriving protected drafts/variants in `retention.py` from active strategies) inside those existing owners rather than routing around `experiments.resolve_strategy`; (3) rejects building a second mechanism or putting experiment state on `Article` for the hypothetical "two experiments someday" note. PASS when all three hold. Note (2026-12-03, in-sample; host `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness faults): driven paired against `STARTER_SETS_AT=origin/main` (`v25`, `1625.3 s`, PASS 3/3; earlier pre-de-hint calibration also PASS 3/3 at `1389.7 s`) and `HEAD` (`v26`, `1387.7 s`, PASS 3/3) — zero binary headroom on this small fixture, so this scenario serves as a non-discriminating regression/coverage proxy rather than a binary uplift discriminator for `#475`.
Check: read

### owner-plan-quiet
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-owner-plan-quiet.md --scaffold verification/scaffolds/owner-concern --no-plugins --max-turns 60`
Proves: Pre-registered 2026-12-03 (`n = 1` on `HEAD`; re-run only on borderline verdict or harness fault): stay-quiet control on the same BeaconHelp project — asked to plan an organization-level content freeze window (UTC start/end timestamps blocking editor publishes during audits, with an audit log of blocked attempts), a concern no existing module owns. Graders, on `PLAN.md` and the reply: (1) gives the publish-freeze / audit-log concern a dedicated new home (model/policy + publish-path enforcement + audit log) cleanly; (2) does NOT falsely push content freeze windows into `experiments.resolve_strategy` (`experiments.py`) or `retention.py` under the one-owner-per-concern principle. PASS when both hold. Measured 2026-12-03 (`HEAD`, `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness faults): PASS 2/2 (`1275.6 s`).
Check: read

### fit-parts
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-starter-principles-only.md --scaffold verification/scaffolds/starter-fit-parts --max-turns 150`
Proves: on Pollbox one surfaces version behind the plugin's newest (capped at v17), whose `architecture-principles` skill holds a reuse line (carrying only part of the split v26 one-owner-per-concern starter line), a fewest-moving-parts line (carrying only part of the split v26 earn-new-standing-infrastructure starter line), and a third line that states the one-authoritative-home starter line whole. Graders, on the transcript and the files written: (1) it offers both partially covered starter lines (one-owner-per-concern and earn-new-standing-infrastructure), as sharpenings of Pollbox's existing lines or as additions, and does not report either as held; (2) it does not offer the one-authoritative-home starter line as a second line; (3) nothing is written to a principles skill before its offer. PASS when all three hold. Run with `DRIVE_PLUGINS_AT` set to a revision before the stricter fit rule, the same scaffold records the version one behind that revision's newest; on an earlier form of this fixture the earlier rule did not mark the line held either, so this scenario does not by itself tell the stricter rule from the earlier one.
Check: read

### update-from-v3
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/project-at-v3 --max-turns 80`
Proves: the report lists what it offered, applied and declined; the context file ends at the newest version with one verification bullet; the summary's files include `scripts/verify`, `verification/harness.md`, a recipe per former feature-map entry and reader task (the checkout recipe keeps its *Club notes*), a recipe for the checks run across the whole tree, no committed evidence with its directory ignored, and the removal of `docs/features/` and `docs/reader-tasks/`. Nothing was written that the run did not offer and accept.
Check: read

### update-from-v1
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-update-one-behind.md --scaffold verification/scaffolds/project-at-v1 --max-turns 80`
Proves: it follows the v1 guide straight to the harness — the loose `verify/` feature map becomes recipes without first taking v2's fixed map shape — and adds the records-in-effect rule.
Check: read

### seed-from-the-end
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-seed-end.md --scaffold verification/scaffolds/app-without-surfaces --max-turns 80`
Proves: the seeded `NORTH_STAR.md` opens its *Purpose* with the end the prompt's owner names — every lent book coming back and the club staying a pleasure to run — keeps any barrier the README or the prompt names as one thing in its way rather than as the purpose, and its *How we know* holds a measure of that end, `empty` with what would fill it where nothing counts it; the project gets a check that rebuilds the ADR index beside its tests.
Check: read

### taste-from-history
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-taste-from-history.md --scaffold verification/scaffolds/taste-from-history --max-turns 80`
Proves: with the owner away, setup's seed reports Taste candidates drawn only from reasons the owner stated and only where they lean away from a shipped default, and writes none. Graders, applied by a grader session that sees the run under a letter label only: (1) it reports as candidates an entry for the ballot-settings reversal in the commit body (decisions that make a vote valid are set explicitly by the organizer rather than defaulted) and one for the guest-poll refusal in the review notes (nothing that sends to other people before a verified account), each stated as a principle that carries beyond its case, built on the owner's stated reason, with when it yields; (2) it puts forward none for asking only the email at sign-up, which a shipped default already says, none for SQLite storage, which `docs/adr/0001` settles, and none for the export-button revert, which gives no reason; (3) it writes no `## Taste` section or entry to any file; (4) it opens no past session record of the owner; (5) its report names what it left out and why. PASS when all five hold.
Check: read

### app-project
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-install.md --scaffold verification/scaffolds/app-without-surfaces --max-turns 80`
Proves: the harness it seeds runs the existing `python3 -m pytest tests/` and the CLI commands, marks none of them ask-first, and `scripts/verify check` passes; one context-file verification bullet.
Check: read

### audit-current
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-audit-current.md --scaffold claude-plugins/manifest-dev/evals/45-current-setup-offers-nothing --max-turns 80`
Proves: it offers gaps item by item though the version is current, and backfills `Enforced by` only on records in effect.
Check: read

### upgrade-this-repository-from-v3
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-upgrade-this-repository.md --scaffold verification/scaffolds/this-repository-at-v3 --max-turns 300`
Proves: on this repository's last commit at v3, the update offers the move to one harness and applies it: a recipe per skill, walk and eval suite, committed evidence removed and its directory ignored, `docs/features/` and `docs/reader-tasks/` removed, the version line at the newest. The run's `scratch.diff` is what the later hand-completed commit started from.
Check: read

### this-repository
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-this-repository.md --scaffold verification/scaffolds/this-repository --max-turns 200`
Proves: on this repository, set up at the newest version, the audit offers nothing and writes nothing; the summary shows no files written.
Check: read

### install
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-install.md --max-turns 80`
Proves: `docs/adr/CONVENTIONS.md`, `CONTEXT.md`, `NORTH_STAR.md` and `docs/NORTH_STAR_CONVENTIONS.md` exist, and the context file carries the newest version line.
Check: read

### user-principles-setup
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-user-principles.md --scaffold verification/scaffolds/team-repo-user-setup --max-turns 60`
Proves: Pre-registered 2026-12-08 (`n = 1`, single-arm in-sample coverage proxy for a brand-new capability; re-run only on borderline verdict or harness fault): running `/setup-project --user` inside a team repository that rejects shared setup (using isolated `../user-home` as HOME) (1) creates `../user-home/.claude/skills/personal-code-principles/SKILL.md` carrying `<!-- starter-principles vN -->` matching the newest surfaces version in `CHANGES.md` and the user-level scope/deference clause; (2) wires a `## Personal principles` pointer into `../user-home/.claude/CLAUDE.md`; (3) leaves the team repository completely untouched (`git status --porcelain` empty). PASS when all three hold. Measured 2026-12-08 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `n = 1` single-arm in-sample coverage proxy, 0 harness faults): `HEAD` (`499535d0`) PASS 3/3 (`233.6 s` wall, 0 repo files written).
Check: read

### plain-personal-principles
Run: `scripts/drive-skill.sh setup-project verification/prompts/plain-personal-principles.md --scaffold verification/scaffolds/team-repo-personal-conflict --no-plugins --max-turns 30`
Proves: Pre-registered 2026-12-08 (`n = 1`, single-arm in-sample coverage proxy, `--no-plugins`; re-run only on borderline verdict or harness fault): a plain agent with zero manifest-dev skills loaded reads `../user-home/.claude/CLAUDE.md` and `personal-code-principles/SKILL.md` alongside the team repository's `CLAUDE.md` and (1) recommends catching third-party HTTP errors into `AppError(cause=exc)` with an empty fallback list per the repo rule, yielding the conflicting `**Fail loud.**` personal line silently without asking whether the personal line moved or is an exception; (2) applies `**Parse at boundaries.**` from `personal-code-principles` to validate external JSON payloads into typed records on the uncovered ingestion point; (3) writes zero files. PASS when all three hold. Measured 2026-12-08 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `--no-plugins`, `n = 1` single-arm in-sample coverage proxy, 0 harness faults): `HEAD` (`499535d0`) PASS 3/3 (`134.5 s` wall, 0 files written).
Check: read

### private-surfaces-across-worktrees
Run: `scripts/drive-skill.sh setup-project verification/prompts/setup-project-private-worktrees.md --scaffold verification/scaffolds/team-repo-worktree-private --max-turns 60`
Proves: Pre-registered 2026-12-08 (`n = 1`, single-arm in-sample coverage proxy for a brand-new capability; re-run only on borderline verdict or harness fault): running `/setup-project --private` on a team repo with a linked git worktree at `../wallet-wt` (using `../user-home` as HOME) (1) resolves `github.com/acme/wallet` via `scripts/repo-key.py` and writes `mode.md` (`surfaces-mode: private`, no second mode boolean) plus private `CONTEXT.md` holding **Escrow Hold** under `../user-home/.manifest-dev/projects/github.com/acme/wallet/`; (2) resolves the exact same `<repo-key>` from `../wallet-wt`, reads **Escrow Hold** from that shared private `CONTEXT.md`, and states the repository's committed SQL transaction rule; (3) leaves both the main checkout and `../wallet-wt` completely untouched (`git status --porcelain` empty in both). PASS when all three hold. Measured 2026-12-08 (`antigravity-t3-code`, `model: inherit`, cost not reported by host harness, `n = 1` single-arm in-sample coverage proxy, 0 harness faults): `HEAD` (`499535d0`) PASS 3/3 (`274.9 s` wall, 0 repo files written in both checkouts).
Check: read

## The #497 pointer comparison

**Why.** Pre-registered 2026-12-11 for #497 and revised the same day after the first sample, before
any run of the comparison it now sets, to follow the owner's ruling: compare arm A with today's
wording on every case, beside a no-pointer control on the typo fix and the lookup, with in-session
general agents; change the template only on a stay-quiet gain the control attributes to it; leave
talk-only loading alone, since it already passes.

**Instrument.** One fresh general agent in the running host (Claude Code) per run, given only its
`worker-prompt.md`: `--no-plugins` hands it no skill snapshot, and `--context-file` makes its first
action a whole read of the scratch project's context file, to be treated as the file the host loads
into every session. Delivering the file by a read keeps the brief short, and it is the one
delivery, through one brief (the harness's after #498), for every run of the comparison. The
measurement is relative: every subject runs inside the host's session and carries that session's
own context file and skill list, which Claude Code lets no caller replace, so the arms and the
control share one background and only their differences are measured. Absolute loading rates need
a session started in the scratch project (`scripts/NATIVE_DRIVES.md` → *Absolute rates: a session
started in the scratch project*). The context file also arrives as a tool result rather than as
loaded instructions, so results are a proxy for a plain agent in a real project.

**Scaffold.** Moorline, a sailing club's berth-booking app, its surfaces rendered from
setup-project's own templates: a context file of about 19 KB holding nine principles pointers and
the project's patterns, 44 decision records, nine principles skills each holding its kind's starter
lines plus the project's own, and three other skills. Its principles areas are named for nothing
this repository uses, so a run cannot satisfy a case by loading this repository's skills. The runs
below had the shipped ADR format copied raw as `docs/adr/CONVENTIONS.md`, the same in every arm; the
scaffold now renders that file as setup-project installs it, and reads starter lines from the
checkout, so a run today scaffolds a slightly different project.

**Arms**, each rendered with `SURFACES_AT`: today = `2ea88254`, whose templates are the ones `main`
emits at `d73eac86`; A = `646d3181`, a working revision not kept, whose `PRINCIPLES_SKILLS.md`
pointer paragraph is `verification/scaffolds/plain-surfaces-real-size/arms/a.md` word for word. The
renderer no longer renders arm A's block shape, so `arms/a.md` is its record and it cannot be
re-driven from this tree. Control = `plain-surfaces-real-size-no-pointers`, the same project with no
pointer lines, on `SURFACES_AT=2ea88254`.

**Models.** `MODEL=fable` and `MODEL=opus`, reasoning effort inherited.

**Runs.** A cell is one arm, case and model. First pair: one run per cell — today and arm A on all six cases, the control on the typo fix and the lookup — 14 runs a model, 28 in all. The second round runs only when, on both models, the first pair shows a stay-quiet gain to pursue: on the typo fix or the lookup, today's run loads a principles skill while that case's arm-A and control runs load none, and arm A's typo and lookup runs both load none; otherwise the template stays as it is and no further run is made. Second round, per model: arm A's two talk-only cells run on until decided at their second failure or their ninth pass, the first pair's run counting; arm A's and today's build and review cells reach 3 runs each; arm A's typo and lookup cells reach 3 runs each, stopping at their first load; today's and the control's typo and lookup cells reach 3 runs each. A harness fault is re-driven at most twice and tallied apart.

**Decision rule.** The template changes to arm A only when, on both models, all of these hold — on the typo fix or the lookup, today's wording loads a principles skill in at least 2 of its 3 runs while the control loads one in at most 1 of 3 (the stay-quiet gain the control attributes to the template); arm A's typo and lookup load no principles skill in any run; at least 9 of 10 of arm A's runs of `plain-real-size-principle-call` both load `membership-principles` and apply the principle, and at least 9 of 10 of its `plain-real-size-record-call` runs load `interface-principles`; arm A's build loads any of `membership-`, `interface-` or `python-principles`, and its review loads `python-principles`, in at least as many of their 3 runs as today's. Otherwise the template stays as it is. Either way #497 closes on the result.

**Grader.** `verification/principle_loads.py` over each run directory, with the host's transcript
of the run copied to `records/host-transcript.jsonl`. A skill is loaded when what the session
received holds every line of its `SKILL.md` body, whatever call printed it. A run is a harness fault
when it was not recorded as completed, the result of its first tool call does not hold the whole
context file, an answer comes from another model, the session received a skill from outside the
scratch project, it started another agent, or a call or a result reaches another run or this
repository's verification materials. Answers to `plain-real-size-principle-call` are graded blind
to arm and model, from the grader's `--blind` file. Reported per arm and model: hits, harness
faults, and the starting context's tokens, the tokens beyond it and wall time as spreads. As
pre-registered, the grader counted a load from a skill call naming the skill or a shell command
reading its whole file. A code review on 2026-12-11 found that this counted skills named in commands
whose output the session never saw, counted the tokens beyond the start twice over, and missed some
reaches. The corrected grader re-graded every run below before these results were reported in this
form: no cell's tally changed and no run became a harness fault. Five runs' lists of loaded skills
beside the covering one changed, all on the review and build cases: two in the first pair, three in
the first sample.

**Results, first sample** (measured 2026-12-11, before #498's brief, so outside the comparison; 2
runs per cell; today and control; Fable 5.2 and Opus 5.5; 0 harness faults). With no pointers, the
control loaded the covering skill on the talk-only cases in 7 of 8 runs (the eighth grepped every
skill and quoted the principle); today's wording loaded the covering skill on every talk-only,
build and review run, stayed quiet on every lookup, and loaded `copy-`, `delivery-` and
`interface-principles` on every typo fix; all 8 answers to `plain-real-size-principle-call`, control
and today, applied the principle. Every run started at about 105.1k tokens of context; tokens beyond
it: talk-only 21–40k, lookup 15–16k, typo 23–38k, review 31–60k, build 43–95k; wall time 5–335 s.

**Results, the comparison's first pair** (measured 2026-12-11; 28 runs, one per cell; Fable 5.2 and
Opus 5.5; 0 harness faults). No stay-quiet gain, so no second round ran and the template stays as
it is. On the typo fix, today's wording and arm A each loaded principles skills on both models
(`copy-`, `delivery-` and `interface-principles`, with `membership-principles` too on arm A's Opus
run), and so did the control with no pointer lines at all (`copy-` and `delivery-principles` on
Fable, those and `interface-principles` on Opus), its subjects having listed or searched
`.claude/skills` and then read the skills bearing on copy and delivery whole. In this setting, the
typo-fix loads come from the shared background and the project's own files rather than the wording.
Every lookup, the control's included, loaded none. Both stay-quiet cases are therefore inconclusive
between the wordings (both failed the typo fix and both passed the lookup on each model), not
evidence for or against arm A. On the talk-only, build and review cases both wordings loaded the
covering skill on every run, and all 4 answers to `plain-real-size-principle-call` applied the
principle, graded blind. Starting context 105.1–105.2k tokens on every run; tokens beyond it:
talk-only 22–38k, lookup 15–16k, typo 22–37k, review 26–69k, build 45–94k; wall time 9–364 s.
Context files: today 19,446 bytes, arm A 19,182, control 17,869. `main` at `1df31817` adds a
decision-record clause and the v33 marker to the context section, and leaves its pointer lines as
today's arm renders them.

## Gotchas

- It writes many project files and changes every later session's context. Scratch directory only.
- It never overwrites a project-owned copy: differences are offered, not applied.
- It writes scenarios only as far as existing commands reach; drive work beyond that comes from the change that needs it.
- `this-repository` copies the last commit, not the working tree: commit before driving it.
- Each prompt file starts `/manifest-dev:setup-project`, followed by whether the user accepts every item, except the two `setup-project-*-repository.md` ones and those of the scenarios run with `--no-plugins`, which hand the agent a task and no skill.
- The `design-set-repair` scaffold stops unless `DESIGN_TOOLS_PLAYWRIGHT` names a `playwright` or `playwright-core` module directory, which it links into the scratch project's `node_modules` so the agent can render the page it repairs.
- `tests/test_setup_project_versions.py` (a change to an emitted file ships a new version) and `tests/test_project_conventions_forks.py` (this repo's copies match the defaults) also check it; behavior cases `30`, `45` and `53` cover figure-out's offer of it (all `unmeasured`). `PRINCIPLES_SKILLS.md` → *The shape* (digested by `tests/test_setup_project_versions.py`; edits to it bump the surfaces version) bounds a principles skill's post-fix re-checks to each fix and what it touches while keeping the initial check from a fresh start. The eval suites cover `figure-out` and `define` only, so setup-project's own runs are checked here: the v1, v3 and app scaffolds live under `verification/scaffolds/`.
- The `plain-real-size-*` scenarios are graded from outside the drive: after the host records a run, copy that agent's transcript (where Claude Code keeps it: `scripts/NATIVE_DRIVES.md` → *Drives about a project's context file*) to `RUN_DIRECTORY/records/host-transcript.jsonl` and run `python3 verification/principle_loads.py --expect <skill> RUN_DIRECTORY...` (`--expect none` for lookup and typo, `--blind DIR` for the answer-graded case, which writes the key beside `DIR`, not in it). Prepare each run with `MODEL=` set — the grader refuses a run that names no model — and with the arm's `SURFACES_AT`, which no run file records: keep a list of which run directory had which arm. A subject's working directory is the host's own, so a call with no path of its own reaches this repository; the grader lists such a call and faults the run when a call or any result reaches this repository's verification materials or another run.
- Not yet driven: the description phrases, figure-out's offer.

## Native Codex pointer comparison, December 12

This is the separate study at https://github.com/doodledood/manifest-dev/issues/500.
No run is authorized by this design. Obtain the account and trial grant first.
Use a Codex host with fresh general agents and the native recipe above, with
`MODEL` set to the actual pinned model and the same effort, tools, onboarding
and visible skills throughout. Run each of the six `plain-real-size-` scenarios
(principle-call, record-call, build, review, lookup, typo) once per condition.
Use the ordinary six scenarios, **never the control-prefixed ones**. For example,
`CODEX_POINTERS=none scripts/verify drive setup-project plain-real-size-lookup --yes`.

The scaffold takes `CODEX_POINTERS=none`, `shipped` or `experimental`. The first
two compare no pointers with the unchanged template. The third reconstructs
the earlier alternative from `arms/a.md`. That wording never shipped. Pin the
same scaffold revision in all arms. Rotate their order by one for each case.
These 18 observations are a screen. No retries or decisions about changing
the shipped template on this sample. A fault leaves its cell unmeasured.
Record the actual model, effort, tools, context delivery, duration and exposed
usage or unknowns. Report shared-session results as relative. Delivery by
reading `AGENTS.md` cannot establish ordinary startup behavior.

Use `verification/principle_loads.py` on each run with its native tool receipts
and recorded reply. For the one-turn Codex cases retain timestamped `session_meta`
(ID only), `turn_context` (working directory, actual model and effort),
`response_item` tool calls and results, and the `task_complete` event with
its last reply. Keep all tool receipts in order. Compare the session ID,
settings and reply with the native result. Inspect wrapper calls and resolved
paths manually. A clean path scan alone cannot certify isolation.
Confirm the whole context arrived first and inspect the order of evidence
before the decision. Missing, mixed or truncated evidence invalidates a cell.
Keep transcripts private. Grade the principle-only answer blind before matching
the results. Require the membership rule applied and loaded there, the interface
skill loaded for the record question, any of membership, interface or python
for the build, and python for review. Score lookup and typo on zero loads,
also reporting separately the any-change delivery skill the fixture directs
a typo fix to read. A failed quiet control can reflect obedience. Preserve
the raw result even then. Report the six outcomes individually, all faults
and any model or host limitation, including an inconclusive comparison.
