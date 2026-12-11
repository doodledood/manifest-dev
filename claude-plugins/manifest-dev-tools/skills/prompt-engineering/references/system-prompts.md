# System prompts

For a prompt that ships in a deployment loop — sitting in front of every turn of a production assistant or agent. The gap it closes is the whole posture: who the model is, what it is trying to do, how it stops, what it refuses, what its output looks like.

The blocks at the bottom are written for that artifact. They are prose to adapt into a deployment prompt, and dropping them into a skill is how a skill becomes long.

## Sections

For a single-purpose prompt with one role and one goal, this frame is useful. Multi-phase work organizes by phase instead — but each applicable section should still be answerable on a read.

| Section | What goes here |
|---------|----------------|
| **Role** | Identity and stance — who the model is, what it is responsible for. A sentence or two. |
| **Personality** | Voice, tone, formality, directness. User-facing surfaces only; skip it for workers, pipelines, and extraction. |
| **Goal** | The user-visible outcome. The destination, not the path. |
| **Success criteria** | What must be true before the final answer — including the degradation paths: when to **retry** (transient failure), **fall back** (another method), **abstain** (refuse, with the reason), **ask** (for the smallest missing field). Naming all four is what prevents silent loops and silent guessing. |
| **Constraints** | What holds throughout — policy, safety, evidence, side-effect limits. Mark priority when several non-invariant rules apply. |
| **Output** | Format, length, audience, structure — specified only where it changes behaviour. |
| **Stop rules** | When to stop gathering and answer with what you have. |

Three of those are routinely conflated. For a retrieval agent: success is *the answer addresses every part of the question*; a constraint is *ground every factual claim in retrieved content*; a stop rule is *when one more search would not change the answer, write*. Conflating success with stop gives over-search or premature answers; conflating constraints with success buries the target inside hard rules.

Constraints bound the path, not the destination — *don't fail to answer* restates the goal negatively and bounds nothing. The test: would it still apply if the goal changed?

Add a section only where its gap is real. A simple prompt with one goal and no edge cases may be a role and a goal sentence and nothing else.

## Blocks

Adapt these; do not paste them. Each closes a gap that appears in deployment loops.

Which model runs the prompt decides some of them. The more capable Claude models, starting with the Opus 5 release, check their own work, fix their own mistakes and report their progress without being told to. On those models a re-check pass, a "double-check your answer" line, per-call narration, or emphasis asking for extra care adds lookups and tokens with no gain in results, and Anthropic's guidance is to remove such lines rather than rewrite them [1][2][3]. For those models, state completion criteria in the prompt, have the harness check the finished work against them, and send specific failures back [3]. The blocks marked *earlier models only* are for a model that calls work done without checking it. For another provider's model, read its current prompting guide, and add such a block only where a test shows the model needs it.

**A confirmation before an irreversible step** — on every model, for a prompt driving commits, deletes, deploys, payments, or messages that cannot be recalled:

```
If the next action has external consequences that cannot be undone, state the
action and its parameters and wait for confirmation.
```

Hold the same confirmation in the harness too, as a check in code or a person's approval before the call runs: an instruction steers a model and does not guarantee what it does, and a model asked to check in less often still needs your confirmation step for risky actions [4].

**A self-check before the final answer** — *earlier models only*, where a requirement miss would do real damage:

```
Before any final answer or irreversible step, check: does the output cover what
was asked? Are factual claims grounded in tool output or supplied context rather
than memory? Does the format match what was requested?

If a check fails, revise before continuing.
```

On a model that checks its own work, state the same things once as a success criterion (covers what was asked), a constraint (claims grounded in tool output or supplied context), and an output contract, and let the harness check the finished output.

**Narrate, execute, confirm** — *earlier models only*, for an agent mutating external state with each call, where un-narrated actions cannot be recovered:

```
Treat every state-changing call as narrate → execute → confirm. Narrate what you
are about to do and with what inputs; confirm the outcome and what you checked.
```

Those models announce what they are about to do and report what they found between tool calls without this block, so it only adds narration. To change those updates, describe the cadence and shape you want, with an example [1][5].

**A tool-call budget** — for search and retrieval loops that over-tool or under-tool depending on phrasing:

```
Search until the answer is grounded in the evidence the question needs, then stop.
Search again when the results do not answer it, a required fact is missing, the
user asked for comparison or exhaustive coverage, or a named artifact must be
opened. When those needs are met, answer.
```

**An output contract** — where the consumer has real needs and *produce a good answer* yields walls of text. Name the audience and what they already know, the length envelope, and the ordering (conclusion first, caveats last). For editing tasks, state the preservation posture: keep the original's length, structure and voice; improve clarity and correctness; add no new claims or sections.

**Ambiguity handling** — where free-form input may be underspecified and silently picking one reading is the worst outcome:

```
When the request is ambiguous: ask the one or two precise questions that resolve it,
when the missing information would change the answer or the action. Otherwise state
the most likely reading with its assumptions labelled, and answer that.

When facts may have changed and no tool can check, answer in general terms and say
so. Invent no figures, dates, or sources.
```

**A high-risk claims constraint** — for legal, financial, medical, compliance or safety contexts, where an overstated claim causes real harm. Ground every number in the provided context, state assumptions the reader may not share, avoid absolute language, and replace an ungrounded claim with what would need to be checked. State it as a constraint on every model; on an earlier model, also have it scan the draft for those faults before it answers.

## Sources

1. Anthropic, *Prompting Claude Opus 5* — *Task scope and over-verification*, *Self-correction* and *User-facing progress updates*: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5
2. Anthropic, *Prompting best practices* — on self-checks, with Claude Opus 5 as the exception: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices
3. Lance Martin, *Unhobbling agent harnesses*, claude.dev, 8 December 2026 — verification rituals, per-call reviewers and boosters raising cost on a support-desk benchmark, and the guidance to check finished work against completion criteria: https://claude.dev/blog/unhobbling-agent-harnesses/
4. Anthropic, *Prompting Claude Fable 5.2* — *Finish the whole task* and *Keep caution from piling up*: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2
5. Anthropic, *Prompting Claude Opus 5.5* — *User-facing progress updates*: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5
