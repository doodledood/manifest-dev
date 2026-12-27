# System prompts

For a prompt that ships in a deployment loop — sitting in front of every turn of a production assistant or agent. The gap it closes is the whole posture: who the model is, what it is trying to do, how it stops, what it refuses, what its output looks like.

The blocks at the bottom are written for that artifact. They are prose to adapt into a deployment prompt, and dropping them into a skill is how a skill becomes long.

## Sections

For a single-purpose prompt with one role and one goal, this frame is useful. Multi-part work states each part's goal, sharp falsifiable acceptance criteria, and hard handoff invariants — organizing by phase only where safety, law, an explicit ruling, or a proven failure requires sequential phases — and each applicable section stays answerable on a read.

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

Adapt these; do not paste them. Each closes a gap that appears in deployment loops. The default-on self-check and narration blocks below are an explicit **deployment-model exception** scoped to deployment loops on non-frontier, unplaced, or vendor-guide-retaining models whose own guides have not dropped them; `SKILL.md`'s 4-part zero-"how" outcome contract remains the default for skills, agents, and deployment prompts on frontier models whose guides drop them.

Which model runs the prompt decides some of them, and the vendor's guide for that model, at the effort it will run, is the source. Leave the blocks marked *unless the model's guide drops it* out only on a model whose own guide says to remove such instructions, and include them everywhere else: Anthropic's guide for all its models still recommends a self-check and names Claude Opus 5 as the exception [2]. Claude Opus 5 checks its own work and fixes its own mistakes without being told to, and its guide says to remove verification and re-check instructions rather than rewrite them, since they cause over-verification [1][2]. Claude Opus 5.5's guide keeps the Opus 5 patterns as its starting point [5], and Anthropic measured a re-check line raising its cost about 23% with no gain [3], so leave the blocks out there too. Include them on every other model: Claude Sonnet 5.5, which can report a coding change done without running a check at `low` effort and whose guide adds a check paragraph for that case [6]; a Claude model whose own guide does not say; another provider's model, unless that model's own guide says to remove such instructions; and a prompt whose model is not yet chosen. The sources disagree on Claude Fable 5.2: its guide says nothing about checks and [2] names only Opus 5 as the exception, while [3] says models from the Opus 5 release on check their own work; include the blocks on Fable 5.2 until its guide says otherwise. When the request names no model, ask which where the answer changes the blocks, and otherwise say which model the prompt assumes. Where a block is left out, state completion criteria in the prompt, have the harness check the finished work against them, and send specific failures back [3].

**A confirmation before a risky or irreversible step** — on every model, for a prompt whose agent can take actions that are risky or cannot be undone, such as a deploy to production, a deletion, a payment, or a message that cannot be recalled. Name those actions in the prompt rather than a whole category: on simulated tasks with nobody there to approve, a rule naming "sending messages to people outside this conversation" made a model hold back about half of its routine requests to colleagues [4].

```
Before [the named actions], state the action and its parameters and wait for
confirmation. If no one can confirm during this run, leave the action undone and
report it with its parameters.
```

Hold the same confirmation in the harness too, as a check in code or a person's approval before the call runs: an instruction steers a model and does not guarantee what it does, and a model asked to check in less often still needs your confirmation step for risky or irreversible actions [4][5].

**A self-check before the final answer** — *unless the model's guide drops it*, and where a requirement miss would do real damage:

```
Before any final answer or irreversible step, check: does the output cover what
was asked? Are factual claims grounded in tool output or supplied context rather
than memory? Does the format match what was requested?

If a check fails, revise before continuing.
```

Where the model's guide drops this block, state the same things once as a success criterion (covers what was asked), a constraint (claims grounded in tool output or supplied context), and an output contract, and let the harness check the finished output.

**Narrate, execute, confirm** — *unless the model's guide drops it*, for an agent mutating external state with each call, where un-narrated actions cannot be recovered:

```
Treat every state-changing call as narrate → execute → confirm. Narrate what you
are about to do and with what inputs; confirm the outcome and what you checked.
```

Claude Opus 5 and Claude Opus 5.5 say what they are about to do and report what they found between tool calls without this block, so on them it only adds narration; to change those updates, describe the cadence and shape you want, with an example [1][5]. Claude Fable 5.2 can make its first tool call without saying what it is about to do; where a person follows the run, its guide adds a line asking for a statement of intent before the first call, brief updates and a closing recap [4]. On Claude Opus 5.5 and Claude Fable 5.2 those updates arrive as progress-update thinking blocks, whose text is empty unless the client asks for them with `display: "updates"` [4][5].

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

**A high-risk claims constraint** — for legal, financial, medical, compliance or safety contexts, where an overstated claim causes real harm. Ground every number in the provided context, state assumptions the reader may not share, avoid absolute language, and replace an ungrounded claim with what would need to be checked. State it as a constraint on every model; on a model that keeps the self-check, also have it scan the draft for those faults before it answers.

## Sources

1. Anthropic, *Prompting Claude Opus 5* — *Task scope and over-verification*, *Self-correction* and *User-facing progress updates*: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5
2. Anthropic, *Prompting best practices* — on self-checks, with Claude Opus 5 as the exception: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices
3. Lance Martin, *Unhobbling agent harnesses*, claude.dev, 8 December 2026 — verification rituals, per-call reviewers and boosters raising cost on a support-desk benchmark, and the guidance to check finished work against completion criteria: https://claude.dev/blog/unhobbling-agent-harnesses/
4. Anthropic, *Prompting Claude Fable 5.2* — *Finish the whole task*, *Approvals*, *Keep users informed during long turns* and *Keep caution from piling up*: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2
5. Anthropic, *Prompting Claude Opus 5.5* — *Unattended agentic runs* and *User-facing progress updates*: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5
6. Anthropic, *Prompting Claude Sonnet 5.5* — *Verification on coding tasks*: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-5
