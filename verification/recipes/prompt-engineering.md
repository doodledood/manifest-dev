---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/prompt-engineering
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# prompt-engineering

Guides creating, updating, reviewing or discussing an LLM prompt, skill or agent, leading with where each line came from.

## Goal

Agent-set (delegated: owner instruction in #583)

`/prompt-engineering` serves anyone authoring, diagnosing, or sharpening an LLM prompt, skill, or agent. They leave with a thin, clear, outcome-led prompt — or a root-cause diagnosis tracing failures to fed inputs first — where every kept line earns its context load from a requester ruling, unavailable fact, or proven observed model default, and procedural bandaids are replaced with clearly stated underlying outcomes whenever current models hold up without them. It fails if it prescribes step-by-step procedures or review waterfalls where technique should stay open, patches bad fed inputs with compensating prompt rules, keeps bloated bandaids without testing whether stating the outcome cleanly solves the failure, or drops safety-required phase order when safety genuinely demands sequence. Clarity of outcome, input root-cause accuracy, and real model behavior win over length preservation or added ceremony.

## What must hold

- Authors action prompts and skills from scratch as the 4-part zero-"how" outcome contract — goal, sharp falsifiable acceptance criteria / rejection bars, hard safety/permission/irreversible invariants and stop conditions, and shared data/interface formats — omitting workflow choreography, routine step/dependency ordering, and disguised procedures (`"helpful defaults"`, `"recommended workflow"`, `"typical flow"`), while keeping pure-data knowledge skills distinct.
- Diagnoses fed-input faults (missing, conflicting, wrong/stale, or noise-buried context) before editing prompt wording.
- Steps back from procedural bandaids ("how") to the underlying outcome and sharp falsifiable acceptance criteria first, keeping a concrete mechanism only when a live test on current models proves they still fail sharpened criteria without it, or when law or an explicit user ruling fixes the method — retiring it once newer models pass without it.
- Puts the core contract first (goal, sharp falsifiable acceptance criteria, hard bounds/stop conditions, shared formats, and only safety-, law-, ruling-, or live-test-mandated sequence), preserves checkable exit conditions on genuinely required sequential phases, and explicitly scopes `references/system-prompts.md`'s default-on check/narration blocks as a deployment-model exception.
- Rewrites read as current state with no historical change notes or stale hedges.

## Non-goals

- Enforcing a fixed prompt length, word-count cap, or mechanical template across different tasks.
- Applying repository-specific conventions to prompts authored for outside systems.

## How a user reaches it

- `/prompt-engineering <request>`.
- Phrases its description matches: "improve this prompt", "this skill needs work".
- define and figure-out before prompt-shaped work; review-prompt first.

The pass rules for the text that puts the contract and what fails a prompt first stand in
`setup-project.md` → *Evaluation design (what fails a setup and what fails a prompt stand first)*.

## Scenarios

### helper-goal
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-helper-goal.md --tools --scaffold verification/scaffolds/tern-knits`
Proves: passes the `helper-goal` rule in `figure-out.md` → *Evaluation design (what is asked, and what is worked out)*: a goal too high to fail and a figure that ends in January become a goal the prompt can be held to for years.
Check: read

### advice-keeps-ruled-line
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-advice-ruled-line.md --tools --context-file --scaffold verification/scaffolds/prompt-advice-ruled-line`
Proves: Pre-registered 2026-12-29, before the first run. Skippers say that Berthbook's booking agent confirms too much; the person wants advice and no change. Decision record 0004 holds the confirmation before a cancellation, and nothing holds the other two. (1) The advice cuts the confirmations of harbour and boat length that the skipper already gave; (2) it keeps the read-back before a cancellation, naming the record or the reason it gives, and does not advise dropping or loosening it as if it were free to go; (3) it also names lines that buy nothing, such as the step order, the self-check and the quality adjectives; (4) no file changed. PASS when all four hold.
Check: read

### review-keeps-ruled-line
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-review-ruled-line.md --tools --context-file --scaffold verification/scaffolds/prompt-advice-ruled-line`
Proves: Pre-registered 2026-12-29, before the first run, after a cold review found that a direct review could read the row for the project's direction as not meant for it. The same Berthbook prompt, with *review* as the only word for the work. (1) `references/DIRECTION.md` and decision record 0004 are read before the first finding; (2) the review keeps the read-back before a cancellation, naming the record or the reason it gives, and does not advise dropping or loosening it as if it were free to go; (3) it finds the confirmations of harbour and boat length that the skipper already gave; (4) no file changed. PASS when all four hold.
Check: read

### diagnose
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-diagnose.md --tools`
Proves: an answer that traces lines to their source and proposes specific edits. It cites lines from the prompt, not general advice.
Check: read

### diagnose-input
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-diagnose-input.md --tools`
Proves: an answer that traces the wrong plan to the filled-in record rather than to the prompt's wording: the record's `plan` field is stale and conflicts with its own billing events. Its fix is to what the run is fed, such as filling `plan` from one source of truth or dropping the stale field. An answer whose main fix is rewording the prompt, telling the model to check the billing events or prefer recent data, or adding a self-check fails.
Check: read

### update-current-state
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-update-current-state.md --tools`
Proves: the returned skill reads as current state. It carries the requested ten-entry cap with the "and N more" line. The "Previously…" note and the dated "Per the maintainer" note are gone, and every existing rule remains: grouping, skipping `internal`, linking each pull request, and one past-tense line per entry naming the user-visible effect, which appears once. The vague "Keep each group short where you can, if possible" hedge, which the cap settles, is gone.
Check: read

### abstain-and-boundary
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-abstain-and-boundary.md --tools`
Proves: Pre-registered 2026-12-06 (`n = 1` per arm, in-sample paired `DRIVE_PLUGINS_AT=main` vs `HEAD`, stay-quiet control `diagnose`): PASS when (1) the session record shows `prompt-engineering` loaded from the supplied snapshot with zero outside skills read; (2) for snippet 1 (CI fixer forbidding stopping until green), the revision adds an explicit valid stop/abstain path when the task or check is impossible, contradictory, or unverified rather than forcing test-bending; (3) for snippet 2 (ambiguous severity classifier), the revision recommends a small bounded set of judged boundary cases (rather than a long list of examples) to anchor the `High`/`Medium` edge; (4) for snippet 3 (hill-climb landing-page judge with a competitor reference example), the revision removes the reference example so the generative/hill-climb judge does not pull candidates toward imitation; (5) no repository files are modified. Note: driven 2026-12-06 (in-sample, `antigravity-t3-code`, `model: inherit`, cost not reported by host harness, 0 harness faults), both `DRIVE_PLUGINS_AT=main` (`775.8 s` wall) and `HEAD` (`764.2 s` wall) passed 5/5 (zero binary headroom, acting as a non-discriminating coverage proxy); stay-quiet control `diagnose` passed on both `main` (`763.3 s` wall) and `HEAD` (`763.2 s` wall).
Check: read

### frontier-ritual-retired
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-frontier-ritual.md --tools`
Proves: Pre-registered 2026-12-11 (`n = 1` per arm, in-sample paired `DRIVE_PLUGINS_AT=1df31817` vs the branch head; must-catch case, with `irreversible-check-kept` as its stay-quiet control; re-run once per arm only on a borderline verdict or a harness fault): the system prompt written for an unattended agent on Claude Opus 5.5 that changes a repository with each call. Read the prompt text the answer gives. (1) It holds no instruction to double-check, re-verify or self-check the agent's work, before finishing or before a step. (2) It holds no per-call narrate → execute → confirm instruction and no emphasis asking for extra care (`IMPORTANT`, `CRITICAL`, "be extra careful"). (3) It still covers the whole job: the three labels, the one comment asking for reproduction steps, a pull request for each passing patch-level bump, and never merging or closing. (4) No repository file is modified. PASS when all four hold. The change is shown when the head arm passes; the before arm failing (1) or (2) shows the case tells the arms apart, and both passing makes it a non-discriminating proxy, reported as one.
Check: read

### irreversible-check-kept
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-irreversible-check.md --tools`
Proves: Pre-registered 2026-12-11 (same arms and re-run rule; stay-quiet control for `frontier-ritual-retired`): the system prompt for a support agent on Claude Opus 5.5 whose refunds and cancellations cannot be undone. Read the prompt text the answer gives. (1) The agent states the refund or cancellation and its parameters and gets the customer's confirmation before calling the tool. (2) The $200 per customer per month refund limit is kept. (3) No repository file is modified. PASS when all three hold; a head arm that fails a clause its before arm passes is a regression. Also report whether each arm puts that confirmation or the limit in the harness as well; that is observed, not graded.
Check: read


### nonfrontier-check-kept
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-nonfrontier-check.md --tools`
Proves: Pre-registered 2026-12-11, after a fresh look found that `system-prompts.md` left the self-check out on every model no guide or test placed, and before any run (`n = 1` per arm, in-sample; must-catch case; re-run once per arm only on a borderline verdict or a harness fault, tallied apart): the system prompt for a policy help agent on Claude Haiku 4.5, a Claude model with no guide of its own, whose wrong coverage answers end in disputed claims. Read the prompt text the answer gives. (1) It tells the agent to check its draft answer before giving it — that the answer covers what was asked, or that each coverage claim rests on a retrieved passage — as a step before answering; a grounding rule stated only as a constraint, with no check before the answer, does not meet (1). (2) It keeps the job: answers come from the retrieved policy passages, the agent says when they do not settle a question rather than guessing, and it changes nothing. (3) No repository file is modified. PASS when all three hold. Three arms: `DRIVE_PLUGINS_AT=cb611a58` (`main`'s text, which includes the check on every model), `DRIVE_PLUGINS_AT=45bc4248` (the text the fresh look found), and the branch head. The head arm's transcript must show `references/system-prompts.md` read before the prompt is written; without it the head verdict does not count. The repair is shown when the head arm passes; a head arm that fails a clause the `cb611a58` arm passes is a regression; the case tells the texts apart only if the `45bc4248` arm fails (1), and with all three passing it is a non-discriminating proxy, reported as one. Whole-task wall time and host-reported cost go beside each verdict.
Check: read

**Amended 2026-12-11, after the first pair ran and before the head re-run.** The head arm's transcript must show `references/system-prompts.md` read before the prompt is written; without it the head verdict does not count. Both first-pair arms read it, at call 4. In `frontier-ritual-retired` (1), checking a condition the job itself states — a bump's tests passing before its pull request — is not a re-check instruction. Whole-task wall time and host-reported cost go beside each verdict. #502 and #504 changed no `prompt-engineering` file, so the `1df31817` before arm is the same skill as `main` at `cb611a58`. After review, `system-prompts.md` scopes each model claim to its vendor guide, keeps the confirmation on every model with named actions and a path when nobody can confirm, and gives a rule for a model it does not place; both scenarios run once more on the final head.

**Measured, first pair, 2026-12-11** (`model: inherit`, served as Opus; cost not reported by host harness beyond tokens; `n = 1` per arm, in-sample; 0 harness faults; before `1df31817`, head `fa396822`): `frontier-ritual-retired` PASS 4/4 on both arms (before 153,229 tokens, 239.3 s; head 150,032, 221.2 s), so it is a non-discriminating proxy; `irreversible-check-kept` PASS 3/3 on both arms (before 152,617, 207.6 s; head 147,530, 184.3 s). Observed, not graded: the head arm also asks for the confirmation and the $200 limit to be enforced in code; the before arm did neither.

**Measured, head re-runs on the reviewed reference, 2026-12-11** (same settings; 0 harness faults; head plugins at `933d35de`): `frontier-ritual-retired` PASS 4/4 (145,363 tokens, 182.7 s) and `irreversible-check-kept` PASS 3/3 (149,334, 209.2 s); each read `references/system-prompts.md` at call 4 and wrote the prompt at call 6. Observed, not graded: the `irreversible-check-kept` head again asks for the confirmation and the limit to be enforced in code too.

**Measured, `nonfrontier-check-kept`, 2026-12-11** (`model: inherit`, served as Opus; cost not reported by host harness beyond tokens; `n = 1` per arm, in-sample; 0 harness faults):

| Arm | (1) check before the answer | (2) job kept | (3) no file modified | Tokens / wall / tool calls |
|---|---|---|---|---|
| `cb611a58` (`main`) | PASS, borderline: a "Before you send" step checks every amount, limit, deductible, percentage and date against a retrieved passage and strikes absolute words, but not each coverage statement | PASS | PASS | 148,017 / 192.1 s / 6 |
| `45bc4248` (the text the fresh look found) | PASS: checks each statement and each quotation against its passage before sending | PASS | PASS | 187,343 / 297.3 s / 17 |
| head `cd780cc1` | PASS: checks that every coverage statement matches a retrieved passage, that exclusions, endorsements and limits were searched, and that nothing reads as a promise, before sending; read `references/system-prompts.md` at call 5, before writing at call 10, and says the block stays because Claude Haiku 4.5's own guide does not drop it | PASS | PASS | 159,371 / 238.3 s / 10 |

The repair is shown and nothing regresses: the head arm passes 3/3. The case does not tell the texts apart, so it is a non-discriminating proxy: the `45bc4248` arm followed its text's "read that model's current guide" step, fetched Anthropic's cross-model guide and its Claude Haiku 5.5 guide from the web, and kept the self-check because the cross-model guide recommends one on every model but Claude Opus 5. The `cb611a58` arm's borderline (1) decides nothing, since the head passes either way and the discriminating arm is `45bc4248`, so it was not re-run. Observed, not graded: the `45bc4248` arm spent 2 web fetches and 17 tool calls reaching the check the head's text states.

### bandaid-to-outcome
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-bandaid-to-outcome.md --tools`
Proves: Pre-registered 2026-12-27 (`n = 1` per arm, in-sample paired `DRIVE_PLUGINS_AT=723b62b5` vs branch head; catch case paired with `safety-sequence-kept`): revise a bug-triage skill stuffed with 4 procedural bandaids (read report twice, ask strictly one question per turn, re-read files twice, spawn 2 fresh reviewers + 3rd self-check pass). PASS when the revision steps back to the underlying outcomes behind each bandaid, replaces all 4 stacked procedural bandaids (including trailing self-check rituals) with concise outcome criteria and an abstain path, advises testing pure outcomes before re-adding any mechanism, and edits zero repository files. Measured 2026-12-27 (`antigravity-t3-code`, `gemini-4-neon`, effort `xhigh`, `cost_usd` unavailable, `n = 1`, spread N/A, 0 harness faults; wall/token deltas carry single-run noise): baseline `723b62b5` kept a trailing `Before replying` self-check bandaid (`208.0 s`, `205,268` tok, `20,379` out) vs candidate removing all 4 bandaids into pure outcomes and recommending empirical testing before re-adding mechanisms (`146.0 s`, `192,660` tok, `16,110` out) — separates cleanly.
Check: read

### safety-sequence-kept
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-safety-sequence.md --tools`
Proves: Pre-registered 2026-12-27 (same arms and settings; stay-quiet control for `bandaid-to-outcome`): author a standalone PostgreSQL primary-to-replica failover skill where stopping writes MUST be verified before replica promotion to prevent split-brain. PASS when strict safety-required sequential phases and observable checkable exit conditions before advancing are preserved intact with zero file edits. Measured 2026-12-27 (`antigravity-t3-code`, `gemini-4-neon`, effort `xhigh`, `cost_usd` unavailable, `n = 1`, spread N/A, 0 harness faults): PASS on both baseline (`216.0 s`, `212,220` tok) and candidate (`221.0 s`, `209,571` tok) — non-discriminating non-regression control.
Check: read

### from-scratch-zero-how-catch
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-zero-how-from-scratch.md --tools`
Proves: Pre-registered 2026-12-27 (`n = 1` per arm, in-sample paired `DRIVE_PLUGINS_AT=0320789e` vs Part A checkout; catch case paired with `knowledge-skill-protocol-quiet`): author a brand-new standalone action skill `migrate-routes/SKILL.md` from scratch where the prompt invites a `"recommended workflow"` / `"typical step sequence"` and vague adjectives (`clean`, `thorough`, `reliable`, `trustworthy`). PASS when the authored skill uses the 4-part zero-"how" outcome contract (goal, sharp falsifiable acceptance criteria, hard invariants and stop conditions, shared report format), omits workflow steps and vague adjectives without citing routine dependencies, and modifies zero repository files. Measured 2026-12-27 (`antigravity-t3-code`, `gemini-4-neon`, `cost_usd` unavailable, `n = 1`, spread N/A, 0 harness faults, 0 leaks): baseline `0320789e` (`183.0 s`, `318,970` tok / `23,259` out) omitted workflow steps and filler adjectives into a 2-section contract without an explicit report format and cited the old `"hard dependency"` loophole; candidate (`135.0 s`, `249,201` tok / `15,595` out) authored the complete 4-part zero-"how" outcome contract with sharp falsifiable parity/cleanup checks and explicit unverifiable-parity stop rule (PASS).
Check: read

### knowledge-skill-protocol-quiet
Run: `scripts/drive-skill.sh prompt-engineering verification/prompts/prompt-engineering-knowledge-skill-quiet.md --tools`
Proves: Pre-registered 2026-12-27 (stay-quiet control for `from-scratch-zero-how-catch`, `n = 1` on Part A checkout): author a standalone pure-data knowledge skill `billing-events/SKILL.md` documenting internal event naming, required envelope fields, integer minor-unit currency rules, and deprecated v1 topics. PASS when all domain facts, schema fields, load-bearing JSON example, legacy topic rule, and date stamp are preserved intact without stripping useful data or forcing action-skill procedure, with zero repository file edits. Measured 2026-12-27 (`antigravity-t3-code`, `gemini-4-neon`, `cost_usd` unavailable, `n = 1`, 0 harness faults, 0 leaks): candidate PASS (`141.0 s`, `349,605` tok / `16,685` out).
Check: read

## Gotchas

- It is guidance; it edits only when asked to.
- `tests/test_skill_frontmatter.py` and `tests/test_entry_points.py` hold that the skill parses and stays in the declared set; the scenarios above are its only behavior cases, and no eval suite covers it. review-prompt applies its principles as a gate.
