# ADR: define states each detail once and names only Defaults set aside on purpose

## Status
Accepted; amended by 20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger: preserves one-home detail authoring while retiring routine omitted-Default `ASM-*` bookkeeping with `Process Guidance`, keeping audited bearer-test `ASM-*` omissions; amended by 20261227-single-contract-manifests-and-thin-do and 20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test: preserves one-home detail authoring while retiring `Bearer Test` `ASM-*` omissions alongside omitted-Default bookkeeping; amended by 20261227-clean-up-do-define-design-audit-holdovers-and-upgrade-15-recipes: deduplicates repeated gate-syntax text in `define/references/MANIFEST.md` and strengthens the outcome-only no-prescribed-how boundary

## Area
define

## Decided by
The user, for the change: the owner's ruling in issue #492 authorized this cut to `define`'s
specifications. An agent, with no review, for its wording, under #492's delegation of exact prompt
wording to the implementer.

## Context
An audit of recent runs, reported in issue #492, found Manifests that had grown long without
carrying more requirements. Sampled runs stated one detail four to six times: in gates, in the
Initial Approach, and in a hard and a working twin of the same claim. Every loaded task-file
Default that did not apply got its own Known Assumption explaining why. In sampled reviews, about
40% of the fresh-context review's findings were on schema formatting rather than holes or dropped
requirements. And `define` loaded the whole prompt-engineering skill, about 2,700 words, on every
run, to remind itself that a gate body should be checkable. Output tokens are the costliest a run
spends, and they drive planning wall time directly.

A Manifest is read by `/do` and its evaluators with none of the session's context, so whatever it
says twice can drift: an amendment that edits one copy leaves the other standing. Issue #492 also
asks that the rule that agent effort is free
(`20261026-figure-out-prices-effort-by-what-the-agent-does-not-control`) be stated as governing the
quality of the solution, never the length of the specification or how many agents it starts.

This sits inside the North Star's purpose: work a person can trust and use without supervising
every step, at a cost that stays practical on high-end models.

## Decision
- **One home per detail.** Each requirement, threshold, list and method is stated once, in the
  gate that owns it. Intent, the Initial Approach, Process Guidance and Known Assumptions say only
  what no gate says, naming a gate by its ID where they refer to it.
- **Marked authority, not twins.** One gate may carry hard requirements beside revisable working
  details, its Authority marking which part is which, instead of twin gates that restate one
  claim. Authority still travels with each claim, as
  `20261106-source-authority-governs-acceptance-and-revision` requires.
- **Effort is free for the solution, not the specification.** That principle governs the quality
  of what is built, never the length of the Manifest or how many agents its Evidence starts.
- **Defaults named only when set aside on purpose.** A Known Assumption names each Default a user
  or project rule overrides or adjusts (as `20261013-the-users-rules-override-plugin-defaults`
  requires) and each one set aside or weakened where it would normally apply. A Default clearly inapplicable
  to the work is omitted without an entry; the fresh-context review still checks every loaded
  Default the Manifest neither carries nor names, so one that applies and is missing is found.
- **No prompt-engineering load.** One inline sentence asks for gate bodies that are concrete,
  checkable claims a reader could find false.
- **Review for holes.** The fresh-context review spends its findings on what would change what
  `/do` builds or accepts — a hole, a requirement dropped, weakened or invented, a factual
  mismatch, a detail stated in two places. Wording no reader would misread is not a finding; the
  parts of the schema the executor parses still are.

## Alternatives Considered
- **Keep naming every Default, applicable or not**: a reader can tell a Default set aside from one
  lost without re-reading the task file — kept for the Defaults that applied, dropped for the
  rest, whose entries were the bulk of the noise and which the review can still catch.
- **Keep twin gates for mixed authority**: each gate carries one authority — at the price of one
  claim in two places, which is the drift this change removes.
- **Shorten the specification by a word budget**: a number to hold the Manifest to — rejected
  because a budget cuts requirements as readily as repetition, and nothing in the request sets it.

## Consequences

### Positive
- Manifests carry each detail once, so an amendment changes one place and a reader has one text
  to trust.
- Planning spends fewer output tokens and less wall time, and the review's findings concentrate on
  what would change the work.

### Negative
- A reader who wants to know why a Default is absent reads the task file instead of a Known
  Assumption.
- A gate with marked parts asks the evaluator and any amendment to keep its hard part fixed while
  revising its working part.

## Enforced by
partly — the `define` recipe's `lean-specs-saved-searches`, `lean-specs-agreed-design` and
`project-rule-over-default` scenarios drive length, requirement retention and the overridden
Default before and after; the `d21-user-rule-over-default` eval case grades the override record.
Whether a detail is stated twice stays the fresh-context review's judgment.

## Source
- Issue #492 (Cut 3) and #493.
- Related: 20261013-the-users-rules-override-plugin-defaults, 20261106-source-authority-governs-acceptance-and-revision, 20261026-figure-out-prices-effort-by-what-the-agent-does-not-control, 20261018-define-reviews-each-new-manifest-in-a-fresh-context
