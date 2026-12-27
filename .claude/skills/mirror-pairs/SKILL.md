---
name: mirror-pairs
description: 'The red-flag lists mirrored between figure-out''s and define''s task files, so a change to one side lands on the other. Use when editing a task file under figure-out/tasks/ or define/tasks/.'
user-invocable: true
metadata:
  internal: true
---

# Red-flag mirror pairs

figure-out's task files and define's task files are decoupled, so a red-flag list both need lives in both. Change one, change the other:

- `figure-out/tasks/CODING.md` (*The verification harness*'s fit-to-trust and observability-gap question; *Drivable and debuggable*; *Failure visibility*) ↔ `define/tasks/CODING.md` (*Verification-first observability (`Fit to trust`)*, substantive `review-code`, whole-tree checks). Design-time coding probes (*Shape before build*, *Already provided*, *Earned depth*, *A second shape*, *What the next agent copies*, *Design discipline*, *Recorded intent*, *Silent regression*, *Verification design*) stay in `figure-out/tasks/CODING.md` and `review-code` rather than stamped `PG-*` Defaults in `define/tasks/CODING.md`.
- `figure-out/tasks/FEATURE.md` (*Orphaned resources*, *Driven as the person*) ↔ `define/tasks/FEATURE.md` (*Behavioral exercise*, *Journeys driven as the person*, *Bounded growth*, saved-spec binding).
- `figure-out/tasks/BUG.md` (*The class, as wide as the evidence*) — pre-fix fault-class design lives in `figure-out/tasks/BUG.md` and `NORTH_STAR_FORMAT.md` (`v49`), while `define/tasks/BUG.md` encodes defect-specific symptoms, repro seams, `defect-class` repair completeness via `review-code`, and settled fault-class boundaries.
- `figure-out/tasks/DOCUMENT.md` (*One mode*, *A fact restated*, *The same fact twice*) ↔ `define/tasks/DOCUMENT.md` (`Register: docs`, `review-writing` `register=docs`, *Structure completeness*, *External consistency*, *Scope clarity*).
- `figure-out/tasks/DOCUMENT.md` and `WRITING.md` (*Sources in hand*) ↔ `define/tasks/PROSE_FLOOR.md` *Accuracy* gate; `figure-out/tasks/WRITING.md` (*The author's own point*, *Voice boundary and situational shift*) ↔ `define/tasks/WRITING.md` (`Register: voice`, `review-writing` `register=voice`, *Readability*) and `define/tasks/MARKETING.md` (*Capture durable choices as decision records* voice-rules Default).
- `figure-out/tasks/UI.md` (*Intended experience*, *Every state* — including first-use empty hiding dead chrome vs. filtered zero-results and user-uploaded media framing, *Slips, modes, and irreversible acts*, *Conceptual model and mapping*, *Who and where*, *Honest figures*, *First look* — including task-first content over competing chrome and non-primary destructive visual restraint) ↔ `define/tasks/UI.md` (rendered `review-design`, *Intended Experience & render setup*, *Reference fidelity*, non-binding `design` `Notes:` lead).
- `figure-out/tasks/PROMPTING.md` (*A protocol on shared state*; *A rule in two files*, including a contradicted one; *An instruction where a check belongs*) ↔ `define/tasks/PROMPTING.md` (`review-prompt` + `review-code` `focus=change-intent`, *Model a shared protocol before shipping it*, *Exact rules in code & blind behavior checks*, *Empty-input & configuration boundaries*).
- `figure-out/tasks/MEASURE.md` ↔ `define/tasks/MEASURE.md` (the measure proven then frozen and kept outside a candidate run's write access, noise floor and sample power for underpowered flat reads, fair comparison, unlike scenarios, a floor on attempts).
- `figure-out/tasks/PERF.md` ↔ `define/tasks/PERF.md` (limiter, bounded gain, verdict).
- `figure-out/tasks/HILLCLIMB.md` ↔ `define/tasks/HILLCLIMB.md` (quick or thorough, `Climb:` in `## 1. Intent`, the cheap check's conditions, what a round can afford — including scoring multi-step structural moves once coherent and starting from a distinct base on plateau — what the next round sees, a priority that moves, a judge that can be fooled — including human-caught misses joining a held-out check outside the proposer's reach — one primary with guards, no prototypes for a person to pick from unless asked; define alone keeps real use against prediction, a measure that could rise without the goal and getting past the nearest peak, which the model raises unprompted in figure-out). define's file states outcomes and the user's rulings, never steps (`docs/adr/20261107-climb-guidance-states-outcomes-and-rulings-not-steps.md`).
