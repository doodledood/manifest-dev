# State-machine review

Standards for rebuilding and checking explicit, implicit, and instruction-based state machines whose bugs live across separate writers.

## State machines

A state machine is a value whose changes follow a lifecycle: a set of states and the events that move it between them. It is **explicit** when the code names it — a status type with a transition table, or one function that owns every change. It is **implicit** when nothing does — a status set by branches in several files, or flags whose combinations act as states (`loading` and `failed` both true). Its bugs live between its sites: each site looks correct alone.

When the scope writes a state machine, or reads one to decide what happens next (a scope that only displays a state needs only a check that the displayed states exist):

1. **Rebuild the whole machine**, not only the part in scope: every state, every event that moves it, and every site that writes it, by file and line, across the repository, including code the scope does not touch. For an implicit machine, the states are the value combinations its writers can produce. The rules it must keep come from the code's own guards, its documents, and what its readers assume — bounded, when an accepted contract is supplied, by what that contract and its operating model owe.
2. **Check every state against every event, as deep as the risk warrants.** Enumerate inline for a small machine with one writer; walk every reachable state with a script outside the project for a larger one; use a model checker (TLA+ or Alloy, for example), or a script that explores every interleaving, where several writers can interleave. Look for a bad state that can be reached, a transition the rules forbid, a state with no way out, a combination that means nothing, and two writers whose interleaving loses a change.
3. **Confirm every counterexample on the real code** before it counts: trace its sequence through the actual sites, or run it. The model is your translation of the code and can be wrong; a counterexample the code does not reproduce is dropped. The confirmed sequence is the finding's trigger.
4. **A model that finds nothing proves nothing.** Say what it covered — its states, events and writers — never that the machine is correct.

A machine can also be written as instructions that runs, agents or people follow — a prompt, a skill, a runbook that says who sets a status or a claim, and when. Check it the same way. Its sites are the rules, by file and line, and its writers are the runs that follow them. A counterexample counts once each step of its sequence is either allowed by a rule you quote or an event the environment can produce — a run that stops partway, a second run at the same time — and nothing in the text forbids that step.

A state-machine bug introduced or exposed by the change (including one now reachable only through untouched writers), or present in scope under explicit-path review, is reported under Category `State machine`.
