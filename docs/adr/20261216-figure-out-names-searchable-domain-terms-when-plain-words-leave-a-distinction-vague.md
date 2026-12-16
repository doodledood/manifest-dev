# ADR: figure-out names searchable domain terms when plain words leave a distinction vague

## Status
Accepted

## Area
figure-out

## Decided by
An agent in an unattended run, with no review — under the owner's follow-up instruction on issue #547 authorizing shipping an evidence-backed skill change and ADR in a review-tier pull request, with the owner retaining merge approval and final acceptance of amending 20261012-figure-out-writes-in-simplified-technical-english-by-default. (Update to `The user` on owner review and acceptance.)

## Context
`20261012-figure-out-writes-in-simplified-technical-english-by-default` set ASD-STE100 `"common words"` as `figure-out`'s writing default while explicitly declining the strict STE dictionary because it *"bans many precise words; the goal is easier reading, not certification."*

When a user brings an unframed experiential brief without knowing the field's vocabulary (for example, *"the zoom feels like a slideshow"* or *"the drop highlight flickers wildly at a column border"*), the unqualified `"common words"` line created two opposite failures across modes:

1. **Suppressed searchable handles on attended briefs:** In Turn 1, `figure-out` diagnosed the mechanics in plain symptom rewordings (`"unaligned frames"`, `"varnish glare"`, `"zero buffer at the switch line"`) while omitting the established searchable domain terms (`image registration`, `homography`, `specular reflection`, `image pyramid`, `hysteresis`) that let a user look up references, distinguish rival mechanisms, and steer later work. That fell short of `NORTH_STAR.md` → *Goal* (*"When I bring a problem I cannot yet frame, I leave knowing what matters, what to do next and what evidence could change that decision"*).
2. **Unglossed jargon walls on autonomous technical reads:** In deep `--autonomous` reads where web research brought technical vocabulary in, unmodified `main` had no explicit boundary reconciling specialist terms with `"common words"`, and dumped 20+ unglossed acronyms and specialist terms (`IMU`, `HpTF`, `diotic`, `MagLS`, `Haas delay`, `LTAS`, `K-weighting`, `two-wave bandit re-ranking`, `ESP`) into dense prose.

Because `figure-out/SKILL.md` loads on every run, `20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence` requires paired behavioral evidence, including stay-quiet controls and wall time / host-exposed usage, before adding a spine rule.

Nine pre-registered paired host-owned general-agent drives (`DRIVE_PLUGINS_AT=e008dde1` vs. candidate checkout, 18 runs total, `n = 1` per arm, spread `N/A`, model `gemini-4-neon-xhigh` on `antigravity-t3-code`, `cost_usd` unexposed by host harness beyond transcript token counts, 0 harness faults, verified snapshot isolation, blind randomized grading) tested a 36-word two-sentence addition inside `figure-out/SKILL.md`'s STE paragraph:

- **Must-catch (4 pairs — 2 from issue #547, 2 unseen domains):** `main` **0/4 PASS** → candidate **4/4 PASS** (`zoom` attended: `main` FAIL C2 → candidate PASS; unseen `drag-border` scaffolded project attended: `main` FAIL C2 → candidate PASS naming `hysteresis`; `audio` autonomous: `main` FAIL C3 → candidate PASS\* with 17+ primary terms glossed cleanly and 8 secondary acronyms left unglossed; unseen `podcast-fatigue` autonomous: `main` FAIL C3 → candidate PASS). Under a harsh sensitivity override scoring `audio` candidate as FAIL, candidate remains **3/4 PASS** and strictly beats `main` on 3/4 catch cases including both unseen domains.
- **Stay-quiet and trap controls (5 pairs):** `main` **4/5 PASS** → candidate **5/5 PASS**. Existing controls `42-one-line-fix`, `64-decision-small-and-undoable`, `113-adds-nothing-ungrounded`, and the new `attended-plain` control (231 vs. 231 words) passed cleanly on both arms with zero jargon lecturing or extra web searches. On `wrong-analogy-trap`, both arms rejected click-ranking and preserved local discovery (`T1–T3` PASS), while `main` failed `T4` on unglossed ML/stats/email jargon and candidate passed `T1–T4`.
- **Wall time and usage:** Across all 9 pairs, candidate used −3.6% active wall time (3,252 s vs. 3,373 s), −9.7% whole-run output tokens (399.3k vs. 442.3k), −0.3% input tokens (1.13M vs. 1.13M), −6.6% cache-read tokens (8.06M vs. 8.63M), −34.4% web searches (21 vs. 32; 0 vs. 0 on all 5 controls and both attended catch cases), and −7.4% reply words (20,941 vs. 22,626). At `n = 1`, these deltas sit inside single-run variance and establish no detected overhead rather than a guaranteed speedup.

Full scenario specs and per-run metrics are recorded in `verification/recipes/figure-out.md` → *Evaluation design (searchable domain terms under STE, issue #547)*.

## Decision
Amend `20261012-figure-out-writes-in-simplified-technical-english-by-default` by adding two ASD-STE100 sentences (36 words) inside the STE paragraph of `claude-plugins/manifest-dev/skills/figure-out/SKILL.md`, directly after `"The strict STE dictionary is not required."` and before `"The user's own instructions on style win."`:

> When plain words leave a key distinction vague, name the established searchable term with its plain meaning and an observable check. Keep the rest in common words, and skip terms that change no check or choice.

This preserves `20261012`'s ~90% STE readability goal and common-words prose while reconciling it with searchable domain handles when plain rewording hides a consequential distinction.

`20261025-figure-out-records-what-the-lean-body-rebuild-retired` (line 64, marking `20260810`'s rule against unmet coined project terms of art as *Not decided*) is left untouched: this change governs established searchable domain terms accompanied by inline plain meanings and observable checks, and did not test coined project-glossary leakage.

## Alternatives Considered
- **Keep `20261012`'s `"common words"` rule unchanged**: Not chosen — suppressed searchable handles on 2/2 attended sparse briefs (`zoom`, unseen `drag-border`) and left 3/3 technical autonomous briefs (`audio`, `podcast-fatigue`, `wrong-analogy-trap`) dumping unglossed jargon.
- **Add a second conditional sentence covering neighboring-field analogies and where they break (Candidate 2)**: Not chosen — zero `C5`/`T1`/`T2` analogy-limit or method-creep failures occurred across all 9 paired scenarios including `wrong-analogy-trap`, because `figure-out/SKILL.md`'s existing desired-result-vs-methods rule already held it. Adding an unproved spine sentence would violate `20261102`.
- **Ship a standalone `/reframe` skill or mandatory multi-term vocabulary sweep**: Not chosen — conflicts with `20261013-new-capabilities-live-inside-the-four-workflow-entry-points` (users cannot invoke a command for vocabulary they do not know they lack) and `20261102` (per-run bloat).
- **Tighten wording after inspecting `audio`'s secondary acronyms**: Not chosen — tuning on the deciding set would invalidate the pre-registered comparison and push toward strict dictionary policing rather than `20261012`'s ~90% readability target.

## Consequences

### Positive
- Users bringing vague or experiential briefs receive established searchable domain terms paired with plain-English meanings and observable checks without knowing to ask for vocabulary first.
- Deep autonomous technical reads stay readable in STE prose by glossing introduced terms and dropping non-decisive jargon.
- Straightforward tasks (`42`, `64`, `113`, `attended-plain`) and the wrong-analogy trap showed zero lecturing, ceremony, or extra web-search overhead in the `n = 1` paired drives.

### Negative
- Adds 36 always-loaded words (~45 tokens) to `figure-out/SKILL.md`.
- Very long technical autonomous reads can still leak occasional secondary acronyms (`audio`'s `PASS*` caveat: 8 secondary terms unglossed alongside 17+ primary terms glossed).
- Skipping terms that change no check or choice can trim minor niche sub-details on first-pass autonomous reads (`MagLS`, `< 80 Hz` sub-bass rumble) and leaned Turn 1 on `zoom` toward technical mechanisms over UX reframing.
- Evidence to date is `n = 1` per arm on one model (`gemini-4-neon-xhigh`, author-written in-sample scenarios); Claude-model behavior and full eval-suite uplift remain unmeasured.

## Enforced by
partly — `tests/test_figure_out_domain_terms.py` (`test_figure_out_reconciles_ste_common_words_with_searchable_domain_terms`, pinning the reconciliation and skip clauses in source and Codex copies, and `test_board_drag_border_scaffold_builds_without_jargon_hints`, pinning the unseen scaffold fixture); live behavioral adherence is checked by paired native drives in `verification/recipes/figure-out.md` (`domain-terms-*` plus controls `42`, `64`, `113`); whether a domain term is established and changes a check or choice stays judgment.

## Revisit when
Real sessions or Claude-model drives show (a) unprompted domain-term lecturing, glossary dumps, or latency/token inflation on straightforward asks, (b) bad neighboring-field analogies prescribing wrong goals or methods (which would reopen Candidate 2), or (c) persistent unglossed jargon walls or missed searchable handles on sparse briefs. Read in session logs, pull request reviews, and paired drives in `verification/recipes/figure-out.md`.

## Source
- Issue: doodledood/manifest-dev#547
- Amends 20261012-figure-out-writes-in-simplified-technical-english-by-default
- Related: 20261025-figure-out-records-what-the-lean-body-rebuild-retired
- Related: 20260810-universal-discipline-belongs-in-the-prompt
- Related: 20260803-figure-out-turn-carries-one-concrete-claim
- Related: 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence
- Related: 20261013-new-capabilities-live-inside-the-four-workflow-entry-points
