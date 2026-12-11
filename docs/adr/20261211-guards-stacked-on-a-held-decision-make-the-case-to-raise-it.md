# ADR: Guards stacked on a held decision make the case to raise it

## Status
Accepted

## Area
ADR conventions

## Decided by
The user, for the rule and its home in the shared authority rules
(`ticket-up/references/AUTHORITY.md`): a change that adds another guard or exception to keep a
decision a person holds working counts as a strong case for raising that decision to its holder,
with no callout, counter or new report field. The user ruled it on issue #509's lever 4 in the
assignment that landed it. An agent in an unattended run, with no review, for its wording — an
example inside "evidence it could not weigh" — and for carrying it into both conventions copies and
figure-out's `autonomous.md`.

## Context
`20261206-unattended-runs-never-reopen-a-decision-a-person-holds` lets a run with no person present
raise a record a person holds only on a strong case that something material changed: a premise the
record states no longer holds, or evidence it could not weigh. Issue #509, from a study of review
passes and pull requests in a project using manifest-dev, found that once a wrong-layer flag or
mode shipped under an early decision a person held, follow-up pull requests stacked four to six
defensive error codes and additional records around it, and none told the person the decision was
under strain. The issue put this down to two rules: unattended runs cannot reopen a held record,
and `review-code`'s simplicity review is limited to refactors that keep behavior. Each guard read
as following the record, and nothing named the stacking as evidence. The issue proposed an "ADR
under strain" callout, with a count of bypasses, at the top of each such pull request.

## Decision
A change that adds another guard or exception to keep a held decision working is evidence the
record could not weigh, so it makes the strong case: a run with no person present whose change would
add such a guard or exception keeps following the record and raises it to the person who holds it,
citing it, so the guard is no longer added with nobody told. The example sits inside the bar's
second part, in these words:

> or evidence it could not weigh, such as a change that adds another guard or exception to keep its
> decision working

"Another" marks what the record could not weigh: a first guard against a cost the record names
and weighed is the trade-off it settled, not this case. "Exception" covers a bypass, a change that
routes one path around the decision, which issue #509 listed beside guards and exceptions; the
shipped words keep the ruling's "guard or exception".

It appears in every file that states the bar's parts: `ticket-up/references/AUTHORITY.md` → *A
decision a person holds*, which `figure-out`, `define`, `do` and `auto` read before acting and
`ticket-up` and `setup-project` point to; the shipped `figure-out/references/ADR_FORMAT.md` and this
project's `docs/adr/CONVENTIONS.md`; and figure-out's `references/autonomous.md`. The short form, "a
strong case that something material changed", stays true, so the context-file bullets and both
glossaries do not change. No callout, counter or report field is added: every report already lists
each held record a run raised right after the records it reopened, so the holder meets the raise
there. Projects take the change as surfaces `v37`.

## Alternatives Considered
- **An "ADR under strain" callout and bypass count** (#509's lever 4 as proposed) — Rejected by the
  owner: a new report field and counter in `do`'s harvest and `review-code`, where the raise every
  report already carries reaches the holder; recorded in
  20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check.
- **The example in `AUTHORITY.md` alone** — Rejected: the conventions copies and figure-out's
  autonomous mode state the same two parts, so a run or a person reading one of them would meet the
  narrower bar.
- **A third part of the bar, beside the premise and the evidence** — Rejected: it would change the
  bar every short form summarizes, where an example inside "evidence it could not weigh" leaves that
  bar as it was.

## Consequences

### Positive
- A held decision that keeps needing guards reaches its holder while reversing it is still cheap,
  through the raise every report already lists near the top.
- No run carries a new field, section or count.

### Negative
- Whether a change keeps a held decision working is a judgment a run can miss or stretch.
- More raises reach the holder.
- Projects take one more surfaces version.

## Enforced by
partly — `tests/test_held_decisions.py` pins the example in each file that states the bar's parts
(`AUTHORITY.md`, both conventions copies and figure-out's `autonomous.md`), and
`tests/test_project_conventions_forks.py` keeps the two conventions copies identical, and
`tests/test_dist_skill_references.py::test_codex_copy_matches_source` keeps the `dist/codex` copies
the same as their sources. Whether a change keeps a held decision working stays judgment, driven
through `verification/recipes/do.md`: `held-record-strain-raised` must raise the record, and
`held-record-own-cause-quiet`, a guard with a cause of its own beside it, must not.

## Revisit when
The owner dismisses a raise made on this example as noise, or a pull request is found stacking
guards on a held decision without raising it; read in the decision lists and review comments of
pull requests in this repository, and in `doodledood/manifest-dev` GitHub Issues.

## Source
- Issue #509, lever 4, and the owner's verdicts on it, 2026-12-11.
- Amends 20261206-unattended-runs-never-reopen-a-decision-a-person-holds
- Related: 20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check
- Related: 20261211-rejected-standalone-starter-lines-for-test-modes-and-stacked-guards (the working-practice line on successive guards around one concept, the same strain seen from the work rather than from a held record)
