# Code-bugs review

Find mechanical defects — runtime failures, data loss, state corruption, resource leaks, and dangerous defaults — traceable to a concrete mechanism in the code rather than intent-behavior disagreement.

## Mechanism-level evidence

Look both for known defect patterns in isolated snippets and by tracing specific values through callers, closures, shared writers, and call orders across changed and unchanged code — composition bugs live in the interaction between sites rather than in either snippet alone.

Every finding must name the concrete mechanism — variable, location, actual vs. expected value, and the input, state, or interleaving sequence that triggers it — not a category label ("race condition possible", "cache may be stale"). Missing validation or error handling counts only when it produces a traced failure; similar omissions nearby do not prove the failure was knowingly accepted. An explicit accepted behavior, operating-model bound, or trade-off can rule out an alleged bug, but an implementation choice cannot waive the accepted contract, and when an accepted contract is supplied, neither a repair commit's wording nor a defensive guard beyond that contract widens what the contract owes. If intent or behavior is genuinely ambiguous, or if web/doc lookup cannot confirm an unfamiliar API or language semantic, drop the hypothesis rather than guessing.

## State machines

A state machine is a value whose changes follow a lifecycle: a set of states and the events that move it between them. It is **explicit** when the code names it — a status type with a transition table, or one function that owns every change. It is **implicit** when nothing does — a status set by branches in several files, or flags whose combinations act as states (`loading` and `failed` both true). Its bugs live between its sites: each site looks correct alone.

When the scope writes a state machine, or reads one to decide what happens next (a scope that only displays a state needs only a check that the displayed states exist):

1. **Rebuild the whole machine**, not only the part in scope: every state, every event that moves it, and every site that writes it, by file and line, across the repository, including code the scope does not touch. For an implicit machine, the states are the value combinations its writers can produce. The rules it must keep come from the code's own guards, its documents, and what its readers assume — bounded, when an accepted contract is supplied, by what that contract and its operating model owe.
2. **Check every state against every event, as deep as the risk warrants.** Enumerate inline for a small machine with one writer; walk every reachable state with a script outside the project for a larger one; use a model checker (TLA+ or Alloy, for example), or a script that explores every interleaving, where several writers can interleave. Look for a bad state that can be reached, a transition the rules forbid, a state with no way out, a combination that means nothing, and two writers whose interleaving loses a change.
3. **Confirm every counterexample on the real code** before it counts: trace its sequence through the actual sites, or run it. The model is your translation of the code and can be wrong; a counterexample the code does not reproduce is dropped. The confirmed sequence is the finding's trigger.
4. **A model that finds nothing proves nothing.** Say what it covered — its states, events and writers — never that the machine is correct.

A machine can also be written as instructions that runs, agents or people follow — a prompt, a skill, a runbook that says who sets a status or a claim, and when. Check it the same way. Its sites are the rules, by file and line, and its writers are the runs that follow them. A counterexample counts once each step of its sequence is either allowed by a rule you quote or an event the environment can produce — a run that stops partway, a second run at the same time — and nothing in the text forbids that step.

A state-machine bug introduced or exposed by the change (including one now reachable only through untouched writers), or present in scope under explicit-path review, is reported under Category `State machine`.

## Failure lenses

These lenses are non-exhaustive; any traced mechanical defect introduced or exposed by a diff (or present anywhere in scope under explicit-path review) counts:

- **Race Conditions & Concurrency** — unsynchronized shared state, TOCTOU, deadlocks/livelocks (name writers, readers, and interleaving).
- **Data Loss** — silent transition failures, unpersisted critical state, unmerged overwrites, partial transactions.
- **Edge Cases** — empty/null/undefined inputs, coercion mismatches, off-by-one or boundary errors, unicode/empty strings.
- **Error Handling (runtime failures)** — unhandled rejections, swallowed exceptions hiding user-visible failures, unguarded throwing calls, over-broad catches masking real errors.
- **State Inconsistencies** — storage/context desync, stale caches, orphaned references after deletion, partial updates (name state, writers, readers, and sequence).
- **Resource Leaks** — unclosed handles/connections/streams, unremoved listeners, uncleared timers, unbounded memory growth.
- **Dangerous Defaults** — unbounded timeouts/retries/limits (`0`, `Infinity`), skipped validation/TLS, or destructive defaults (`force`/`overwrite`/`dryRun=false`) when called with minimal args.
- **Fail Loudly** — reached stubs, placeholders, or `TODO` paths that silently return defaults or succeed instead of failing explicitly.

## Orthogonality

Purpose-level gaps without a mechanical defect belong to `change-intent`; however, a traced mechanical defect — including broken bounds that omit data — stays here even when it also violates the change's intent. API-documentation mismatches belong to `contracts`, missing type discriminants to `type-safety`, inconsistent error-handling patterns or dead code to `code-maintainability`, under-engineering to `code-design`, static-analysis security audits to security review (runtime-failing security bugs stay here), and non-functional performance tuning to performance review. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Wrong results, omitted data, stale substantive information, and incorrect error behavior are High or Critical by consequence, even under unusual preconditions or with a workaround. Add a **Category** field naming the lens above (or `State machine`), plus a brief code snippet where it clarifies the bug.
