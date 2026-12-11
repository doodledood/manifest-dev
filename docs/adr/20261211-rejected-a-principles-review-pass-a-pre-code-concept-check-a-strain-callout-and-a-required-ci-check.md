# ADR: Rejected: a principles review pass, a pre-code concept check, a strain callout and a required CI check

## Status
Accepted

## Area
define / do

## Decided by
The user

## Context
Issue #509 proposed six levers to make runs keep to a project's written principles more often, from
a study of review passes and pull requests in a project using manifest-dev. The owner ruled on each
lever on the issue. Levers 1 and 5 were accepted, revised, into the review-layer rewrite tracked in
#492. Lever 4 was revised: its callout was turned down, and one clause in the shared authority rules
carries its concern. Four proposals were turned down. The reasons below are the ones the owner
accepted when ruling; they are recorded so a later run checks them before proposing the same thing
again.

## Decision
These proposals stay out:

- **A separate principles and design-fit review pass** (lever 2: `define/tasks/CODING.md` splitting
  `code-design`, `context-file-adherence` and the principles skills a diff touches into a pass of
  their own) — it prescribes how to review. The #492 rewrite removes `/define`'s pass-grouping rule
  instead and leaves the review's shape to the model. The concern behind the lever, that bundled
  advisory reviews miss principle departures, becomes a pre-registered drive in that rewrite: a
  planted departure that must be flagged at High, paired with a case that must stay quiet.
- **A three-question concept and owner check before coding** (lever 3, in `/define`) — it
  prescribes process, and the starter lines **Extend the existing concern owner**, **Keep
  caller-specific choices and vocabulary with the caller** and **Attack the premise** already ask
  these questions; the pull request for #508 widens the last two.
- **An "ADR under strain" callout and bypass count** (lever 4's form: a callout at the top of the
  pull request and in its debt, from `do/references/HARVEST.md` and `review-code`) — the owner chose
  one clause in the shared authority rules instead
  (20261211-guards-stacked-on-a-held-decision-make-the-case-to-raise-it): a change that adds another
  guard or exception to keep a held decision working is evidence the record could not weigh, so a
  run with no person present raises the record to the person who holds it. Every report already
  lists each held record a run raised right after the records it reopened, so the holder sees it
  with no new field.
- **A required CI check after a cleanup wave or a repeated principle finding** (lever 6, in
  `do/references/HARVEST.md`) — covered: `HARVEST.md` already loads when a run repairs a finding or
  receives a correction, turns corrections into checks across the whole repository, and takes
  "one-off: <why>" as a valid outcome. If real use shows runs still skipping checks after principle
  findings, the next step is to find which layer failed before adding text.

## Alternatives Considered
- **Accept any of them as proposed** — not chosen: each adds a prescribed step or a report field
  where an existing rule, a starter line or one clause already holds the concern, and prescribed
  method is paid for on every run.

## Consequences

### Positive
- Review shape, the thinking before code, and harvest stay stated as outcomes; no run carries a new
  step, section or counter.
- A held decision kept working by stacked guards reaches its holder through the raise every report
  already orders near the top.

### Negative
- A principle departure or a stacked guard that these covering parts miss goes unnamed until real
  use shows it.

## Enforced by
none — a rejection is checked by reading the records before proposing work, as the project's
conventions say; no test can tell a re-proposal from new work. The clause that replaces the callout
has its own checks, named in 20261211-guards-stacked-on-a-held-decision-make-the-case-to-raise-it.

## Revisit when
Real project use shows principle departures or stacked guards slipping past these covering parts;
read in `doodledood/manifest-dev` GitHub Issues and in adopting projects' review findings.

## Source
- Issue #509 and the owner's verdicts on it, 2026-12-11.
- Related: 20261211-guards-stacked-on-a-held-decision-make-the-case-to-raise-it
- Related: 20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines
