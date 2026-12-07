# PROMPTING — probing fuel

Angles that are easy to under-weight when changing a prompt, skill or agent. Considerations, not an agenda. Press the load-bearing ones; priority stays yours. Wording itself is the prompt-engineering skill's, where it is available.

## Blind-spot probes
- **How it gets checked** — Which behaviors does the change owe, and which behavior cases exercise them, judged on what the run did rather than what it reports? Does the project's eval suite already cover them, and which recorded numbers does this change make stale? For always-loaded context or a new skill — especially generated overviews that restate files the run can already read — does a with-versus-without comparison justify its per-run token cost?
- **A protocol on shared state** — Where the prompt sets rules that several runs, agents or people follow on the same state — claims, handoffs, retries, who writes what — can some order of events break them that no single run shows? Would a throwaway model in scratch (a small state-explorer script such as Python, or TLA+ or Alloy) — even if it reuses an existing status field, leaves an existing model file out of scope, or lacks a formal checker runtime — catch broken multi-writer, cross-record or crash-recovery transitions before anything ships, turning what it finds into design decisions and gates (kept as a check only where the protocol will keep changing)?
- **A rule in two files** — Does the change state, or contradict, a rule another file already states?
- **An instruction where a check belongs** — Could a test, a lint or a structural check hold this, instead of a line every run has to read and obey — especially anything models do unreliably, like exact counts, long-range recall or a format held over long output?

## Forced trade-offs
- New line vs replacing an old one — does this add a rule beside a vaguer one it should retire?
