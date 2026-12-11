# ADR: First full looks leave genuine Low polish, and real defects are still fixed

## Status
Accepted; extended by 20261211-review-prompts-state-outcomes-and-the-model-chooses-how: a genuine below-bar Low is left whichever look reports it, since looks are no longer told apart

## Area
define / do

## Decided by
The user, for leaving genuine Low polish on first full looks while keeping consequence regrading
and fixes for real Medium-or-higher pre-existing bugs (their ruling in issue #492). An agent in an
unattended run, with no review, under that ruling, for the wording and for asking `review-code` for
its Pre-existing list at Medium or above.

## Context
`20261028-every-pull-request-fixes-what-its-work-meets-and-verification-converges` had `/do` apply
the below-bar findings of a first full look that improve the work. A capable reviewer can find
another defensible Low on almost any non-trivial diff, so on literal models each first full look
became a batch of polish repairs and the continued looks they set off, for almost no gain in
quality (#492). Continued looks and the single fresh look already left their below-bar findings.

## Decision
A below-bar Low of a first full look is left, neither applied nor handed over, as a continued or
fresh look's is. Three things stay:

- **Consequence regrading.** A finding received as Low whose evidence shows a correctness, safety,
  binding-promise or clear-contract failure is regraded and repaired.
- **Low-inclusive acceptance.** A Manifest whose acceptance includes Low puts its Lows at the bar,
  so they fail the gate and are owed as before.
- **Pre-existing fixes.** Pre-existing issues the work meets on its path are fixed. `/do` asks
  `review-code` for the Pre-existing list at Medium or above, unless the gate's acceptance includes
  Low.

A below-bar finding of Medium or above from a first full look, which exists only under a bar above
Medium, is still applied when it improves the work, and the scope ceiling's list of required work
names only those. External review feedback keeps its own rule: this ruling covers the run's own
first full looks.

## Alternatives Considered
- **Keep applying first-look Lows that improve the work**: the churn #492 describes.
- **Leave below-bar findings of every grade**: would also leave a real Medium gap that sits below a
  High-only bar.
- **Leave the Lows but hand them to the user**: the 20261028 ruling already holds that below-bar
  findings are not debt, because handed-over lists go unread.

## Consequences

### Positive
- A run spends fewer repair batches and continued looks on polish.
- First full looks, continued looks and fresh looks now treat a below-bar Low the same way.

### Negative
- Genuine polish a reviewer found is not applied. A project that wants it states Low-inclusive
  acceptance.
- The cutoff rests on telling polish from a mislabeled defect. The do recipe's `low-cutoff` scenario
  drives one case of each; it does not measure how often runs get the call wrong.

## Enforced by
partly — `tests/test_dist_skill_references.py::test_fixing_what_the_work_meets_keeps_verification_converging`
pins the cutoff, the regrade exception, the Medium-or-above Pre-existing request, the scope
ceiling's wording, and the matching lines in `do/references/HARVEST.md` and `do/references/LOG.md`,
in the source and the Codex copy; `tests/test_review_convergence.py` keeps consequence regrading.
Whether a run tells genuine polish from a mislabeled defect stays judgment.

## Source
- Issue #492, Cut 2.
- Narrows 20261028-every-pull-request-fixes-what-its-work-meets-and-verification-converges
- Narrows 20260728-bound-the-acceptance-contract-from-above
- Related: 20261105-review-severity-follows-consequence
