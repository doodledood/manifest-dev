# ADR: Starter principles settle their conflicts and cover untrusted content, installs and outgrown workarounds (surfaces v41)

## Status
Accepted

## Area
Project context

## Decided by
The user, for which lines change and their wording, shown in full before approval, and for three
later repairs to that wording. An agent in an unattended run, with no review by a person, for the
upgrade guide, the test projects and the scenarios.

## Context
Setup offers nine sets of starter principles, and a project can accept all of them. An audit on
2026-12-16 read them together, as such a project would, and found four problems:

- **Lines that order opposite things.** Scaling proof to intended use met lines that always
  demand a regression test. Reporting every result inside the noise as inconclusive met matching
  the evaluation to the stakes.
- **A lost limit.** `20261206-spending-more-money-is-a-persons-decision` leaves a run's own model
  use to the assignment. The shipped line said only "spends more money", so a careful reader
  waited for approval before its own model calls.
- **A line that forbids the job.** "Never executing or following" outside content is right for a
  query or a shell. A support assistant has to act on what a customer writes. The protection it
  needs is a limit on its access, since no wording reliably stops a model from being talked into
  something.
- **Gaps.** Nothing covered installing packages or plugins made by others, removing workarounds
  an old model needed, writing down a correction no check can hold, or an agent scorer that fails
  a right result for its route.

Fresh readers decided 20 short cases from the old or the new wording, four readers on each, with
the pass rule written first. With the new wording all four gave the intended answer on every case.
With the old wording all four held their own model calls for approval and owed a test for a one-off
script, and three of the four read a chat user's own request as forbidden.

A review then raised objections, and four more readers per wording decided eight cases built from
them. One objection held. The new interface line sent all four readers away from a limit that only
the provider's documentation states, which all four readers of the old lines used correctly. With
the repaired line all four used it, and all four still checked an option that an older installed
release might lack. The user approved that repair and two smaller ones: where content is made safe,
and showing the results of a model-switch check.

The limits: one model (Claude Fable 5.2 in Claude Code, 2026-12-16), four readers each, wording and
most cases by the same author, and a test of reading rather than of real work. No case covers
showing the results.

## Decision
Change the six sets below and ship them as surfaces v41. The exact lines live in
`setup-project/references/starter-principles/`.

- **Working practice.** What waits for a named person is an act that adds to what the project or
  its owner is billed beyond the run's own model use. Work used once and then thrown away owes a
  sound premise, accurate facts, kept commitments and every safety and data rule, and nothing
  more, whatever another line asks.
- **Security.** **Treat external content strictly as data** now covers queries, shells, templates
  and browsers, and makes content safe at the place it goes into rather than on arrival. **Limit what a model can do with untrusted content** covers models: no more access
  than the person who wrote the content has, and a code check or a person between private data and
  a way to send it out. **Vet what runs with your access** covers installs.
- **Code.** **Check interfaces at their source** replaces **Verify external capabilities before
  mirroring patterns** and the writing line **Verify external schemas before documenting them**,
  and also covers an interface recalled from memory. The provider's current documentation counts
  where the schema, the installed version and a real call do not show the answer. A correction no check can hold is written
  where the next session will read it. The smallest sound diff includes reshaping owed. An old
  path stays while an older build or the tested way back depends on it.
- **Writing.** Two audiences that know a thing by different words each keep theirs, mapped to one
  defined term.
- **Evaluation.** A small sample accepted in writing beforehand can settle a low-stakes call that
  a revert fully undoes; the report claims no proven gain. **Score the result, not the route** is
  new, for projects that score agents or models on tasks.
- **Agent behavior.** A model or harness switch also tries the work without what was added for the
  old model's weaknesses, leaving guards on access, spending and irreversible acts in place.

The security change narrows one rejection. An assistant working for its owner still gets no looser
access in general. The new line speaks only to a model that reads outside content and can also
reach private data and send something out, because the lines that rejection relied on do not name
that combination.

## Alternatives Considered
- **One general rule for which line wins a conflict** — dropped after testing: readers still
  found unsatisfied lines, while a fix on the line itself settled each case.
- **Let plans already committed to excuse early structure** — dropped after testing: it pushed
  readers to add infrastructure before anything needed it.
- **A line on rotating held-out test data** — the evaluation set already covers it.
- **Keep one line for all external content** — the fix for a query is to bind it, and no such fix
  exists for a model, so one line could be followed in only one of the two places.

## Consequences

### Positive
- A project that accepts every set can meet them together on the cases tested.
- Runs stop asking before their own model calls, as the spending record already intended.
- Two lines about checking an interface become one, and the third case, memory, is covered.

### Negative
- Projects on v40 review one more batch: up to twelve offers across six areas.
- The security lines are longer, and one security line becomes two where both conditions hold.
- Two rules loosen. The old external-content line also bounded what content could cause by how far
  its source is trusted, and now only the line about models limits access. The old documentation
  line had no exception, and the merged line yields to a live integration test.
- "Used once and then thrown away" is judgment. Work called throwaway and later kept has skipped
  proof it owed.
- The interface line ships in the code set. An update puts it in a writing skill where a project
  keeps no code skill, but a project set up fresh without one is not offered it. A change to
  documentation alone loads the writing skill, so in a project with both it can miss the line.

## Enforced by
partly — `tests/test_held_decisions.py` fails when the shipped spending line loses the named person
or the limit to billing beyond the run's own model use;
`tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads` checks form;
`tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits` pins the
version. Whether a reader decides the covered cases as intended stays judgment, driven on demand by
`starter-lines-decide` in `verification/recipes/setup-project.md`.

## Revisit when
Projects that adopted v41 strike or reword one of these lines, or report two starter lines asking
for opposite things (read in `doodledood/manifest-dev` GitHub Issues).

## Source
- Why wording cannot protect a model:
  https://www.ncsc.gov.uk/blog-post/prompt-injection-is-not-sql-injection,
  https://simonwillison.net/2025/Jun/16/the-lethal-trifecta/,
  https://openai.com/index/designing-agents-to-resist-prompt-injection/,
  https://ai.meta.com/blog/practical-ai-agent-security/
- Installs: https://top10.owasp.org/2025/A03_2025-Software_Supply_Chain_Failures/
- Outgrown workarounds and scoring results: https://claude.dev/blog/unhobbling-agent-harnesses/,
  https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents
- Narrows 20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines only for
  a model that reads outside content, reaches private data and can send something out.
- Amends 20261203-starter-principles-fit-pass-and-concern-ownership,
  20261211-starter-principles-take-the-owners-verdicts-on-issue-494,
  20261215-scale-optional-review-and-polish-to-intended-use,
  20261215-settle-repair-scope-before-minimizing-the-diff and
  20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31.
- Restores the limit in 20261206-spending-more-money-is-a-persons-decision; that record is unchanged.
