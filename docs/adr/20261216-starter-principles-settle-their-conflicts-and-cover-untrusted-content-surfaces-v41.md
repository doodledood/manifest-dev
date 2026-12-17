# ADR: Starter principles settle their conflicts and cover untrusted content, installs and outgrown workarounds (surfaces v41)

## Status
Accepted — amended by 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43: reconciles low-stakes smoke checks in `evaluation.md`, scopes **Use one term per concept** to user-facing surfaces and docs in `writing.md`, and makes **Vet what runs with your access** reachable through `security.md` `Offered when` in surfaces v43

## Area
Project context

## Decided by
The user, for which lines change, their wording, and narrowing the rejection named below. An agent
in an unattended run, with no review by a person, for the upgrade guide, the test projects and the
scenarios.

## Context
Setup offers nine sets of starter principles, and a project can accept all of them. An audit on
2026-12-16 read them together, as such a project would, and found four problems:

- **Lines that pull apart.** In the first four pairs, following one line broke the other. In the
  last, the second line asked for more than the work was worth:
  - **Reshape resisting code first** and **Take the smallest sound diff**.
  - **Grow shared data shapes by addition** and **Migrate callers and delete legacy code**, while
    an older build still runs.
  - **Match the reader's vocabulary and detail level** and **Use one term per concept**, for two
    audiences with different words.
  - **Match evaluation machinery to stakes** and **Report run count, spread, and power**, which
    called every result inside the noise inconclusive.
  - **Match review and polish to intended use** and **Show the bug failing before the fix**,
    which asked for a regression test on a script run once.
- **A lost limit.** `20261206-spending-more-money-is-a-persons-decision` leaves a run's own model
  use to the assignment. The shipped line said only "spends more money", so a careful reader
  waited for approval before its own model calls.
- **A line that forbids the job.** "Never executing or following it as instructions" is right for a
  query or a shell. A support assistant has to act on what a customer writes. The protection it
  needs is a limit on its access, since no wording reliably stops a model from being talked into
  something.
- **Gaps.** Nothing covered installing packages or plugins made by others, removing workarounds
  an old model needed, writing down a correction no check can hold, or an agent scorer that fails
  a right result for its route.

Eight fresh readers decided 20 short cases, four with the old lines and four with the new. The
intended answers were written first. With the new lines all four readers chose the intended action
on 19 cases, though on the one-off script all four still named **Show the bug failing before the
fix** as a line they did not satisfy. On the other, about using a scheduler when a job queue is
already planned, all four brought the queue in early and two named a line they could not satisfy,
so that edit was dropped and that conflict stays. The cases that still apply are kept as
`starter-lines-decide`, with its results. With the old lines, all four held their own model calls
for approval, all four asked for a regression test on a one-off script, and three of the four read
a chat user's own request as forbidden.

Eight more cases came from a review's objections. Without its clause on the provider's
documentation, the interface line led four of four readers to refuse a limit that only that
documentation states. With the clause, four of four used the limit, and four of four still checked
an option that an older installed release might lack.

The limits: one model (Claude Fable 5.2 in Claude Code, 2026-12-16), four readers for each wording,
and a test of reading rather than of real work. The cases are in-sample, since the same author
wrote them and the lines. No case tests whether a model-switch check shows its results.

## Decision
Change the six sets below and ship them as surfaces v41. The exact lines live in
`setup-project/references/starter-principles/`.

- **Working practice.** What waits for a named person is an act that adds to what the project or
  its owner is billed beyond the run's own model use. Work used once and then thrown away owes a
  sound premise, accurate facts, kept commitments and every safety and data rule, "and nothing
  more, whatever another line here asks".
- **Security.** **Treat external content strictly as data** now covers only queries, shells,
  templates and browsers, and makes content safe at the place it goes into rather than on arrival.
  **Limit what a model can do with untrusted content** covers models: no more access than the
  person who wrote the content has, and a code check or a person between private data and a way to
  send it out. **Vet what runs with your access** covers installs.
- **Code.** **Check interfaces at their source** replaces **Verify external capabilities before
  mirroring patterns** and the writing line **Verify external schemas before documenting them**,
  and also covers an interface recalled from memory. The provider's current documentation counts
  where the schema, the installed version and a real call do not show the answer. A rule no check
  can hold, or whose check costs more than it saves, is written where the next session will read
  it. The smallest sound diff includes reshaping owed. An old path stays while an older build or
  the tested way back depends on it.
- **Writing.** Two audiences that know a thing by different words each keep theirs, mapped to one
  defined term.
- **Evaluation.** A small sample accepted in writing beforehand can settle a low-stakes call that
  a revert fully undoes; the report claims no proven gain. **Score the result, not the route** is
  new, for projects that score agents or models on tasks.
- **Agent behavior.** A model or harness switch also tries the work without what was added for the
  old model's weaknesses, leaving guards on access, spending and irreversible acts in place.

The security change narrows one rejection,
`20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines`. That record
turned down looser access for an assistant that works for its owner, and in general that stands.
The narrowing covers only the new line's second rule, for a model that reads outside content, can
reach private data and can send something out, because the lines that rejection relied on do not
name that combination. The first rule, no more access than the content's author has, applies to
every model that reads outside content and narrows nothing.

## Alternatives Considered
- **One general rule for which line wins a conflict** — dropped after testing: readers still found
  unsatisfied lines, while a fix on the line itself settled the first four pairs above.
- **Let an already committed plan justify early structure** — dropped after testing: it pushed
  readers to add infrastructure before anything needed it.
- **A line on rotating held-out test data** — **Score on held-out data** already covers it.
- **Keep one line for all external content** — the fix for a query is to bind it, and no such fix
  exists for a model, so one line could be followed in only one of the two places.

## Consequences

### Positive
- The first four pairs above no longer collide on the cases tested.
- The spending line no longer holds a run's own model calls for approval. The run's assignment and
  the project's ask-first rules govern them, as the spending record intended.
- Two lines about checking an interface become one, and the third case, memory, is covered.

### Negative
- Projects on v40 review one more batch: up to twelve offers across six areas.
- Most changed lines are longer, the model-switch line most. Security gains two lines.
- Several rules loosen:
  - The old external-content line had no exception and bounded what content could cause by how far
    its source is trusted. Now only the line about models limits access, and it yields in a
    disposable sandbox.
  - The old documentation line accepted only the live schema and had no exception. The merged line
    accepts more sources and yields to a live integration test.
  - Reporting run counts had no exception and now has one. Deleting legacy code and using one term
    each gain an exception.
- The last pair above is settled for the action, not for the reader. Readers of the new lines skip
  the regression test on a one-off script, and still name **Show the bug failing before the fix**
  as a line they did not satisfy.
- "Used once and then thrown away" is judgment. Work called throwaway and later kept has skipped
  proof it owed.
- The interface line ships in the code set. An update keeps it in the writing skill of a project
  that held the old line there and has no code skill, but a project set up fresh without a code
  skill is not offered it. A change to documentation alone loads the writing skill, so in a project
  with both it can miss the line.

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
  a model that reads outside content, reaches private data and can send something out. The same
  narrowing reaches 20261213-count-the-work-a-cut-shifts-to-users, which repeats that rejection.
- Amends 20261203-starter-principles-fit-pass-and-concern-ownership,
  20261211-starter-principles-take-the-owners-verdicts-on-issue-494,
  20261215-scale-optional-review-and-polish-to-intended-use,
  20261215-settle-repair-scope-before-minimizing-the-diff and
  20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31.
- Restores the limit in 20261206-spending-more-money-is-a-persons-decision; that record is unchanged.
