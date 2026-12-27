# PROMPTING Task Guidance

Creating or updating LLM prompts, skills, agents, and system instructions.

## Quality Gates

Encode compact prompt-verification gates directly in the Manifest (using substantive acceptance
rather than a default grade veto; preserve any deliberately required policy as a hard claim with
its source):

- **Prompt and change-intent review:** activate `review-prompt` (or, when `review-prompt` is
  unavailable, assess against its standard — goal clarity, source provenance of every line, zero
  contradicting rules, edge/empty-input behavior, and consumer fit) together with `review-code`
  (`focus=change-intent`), plus any touched repository principles skills
  (`../../setup-project/references/PRINCIPLES_SKILLS.md`).
- **Model a shared protocol before shipping it:** where the prompt sets rules that several runs,
  agents or people follow on the same state (claims, handoffs, retries, who writes what), weigh a
  throwaway model of those rules, checked in scratch with whatever tool fits (a small
  state-explorer script such as Python when no formal model checker is installed, or TLA+ or
  Alloy) and only as deep as the risk warrants; turn what it finds into design decisions and gates,
  and keep the model as a check only where the protocol will keep changing. Skipping that check
  when adding new multi-writer, cross-record or crash-recovery transitions is not justified merely
  because an existing status field is reused, an existing model file is out of scope, or a specific
  checker runtime is unavailable.
- **Exact rules in code & blind behavior checks:** where a prompt change requires an exact count,
  schema invariant, or behavior shift, encode a deterministic code check or blind behavior drive
  (keeping rubrics outside what the prompt under test sees and grading real artifacts rather than
  self-reports).
- **Empty-input & configuration boundaries:** where a prompt takes arguments or project config,
  encode its empty-input behavior and fixed-path project configuration rather than letting runs
  guess or store config inside the skill directory.
