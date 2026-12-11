# LLM coding capabilities: implications for workflow design

Evidence reviewed: 2026-12-11.

This note informs workflow design for coding agents built on large language models (LLMs).
It does not set universal limits on what an agent can do. Findings depend on the model,
task, tools, instructions, and surrounding workflow. Keep those conditions attached when
drawing conclusions.

## What the sources support

**A workaround can outlive the limitation it addressed.** In its long-running application
experiments, Anthropic used context resets with Sonnet 4.5, then removed them when Opus 4.5
largely stopped the premature wrapping-up behavior those resets addressed. The same report
retained separate evaluation to address weak self-assessment. A model change can retire one
mechanism while leaving another useful.
[Source: Harness design for long-running application development, March 2026](https://www.anthropic.com/research/harness-design-long-running-apps)

**Context guidance needs the model and task attached.** Anthropic's context-engineering
guidance recommends retrieving information as needed and preserving relevant state across
long tasks. It describes degradation as a gradient that varies by model. Our inference is
that selective loading and recoverable progress are useful design options; this evidence
does not establish a universal limit on files, variables, or usable context percentage.
[Source: Effective context engineering for AI agents, September 2025](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents)

**Completion needs evidence from the work.** In Anthropic's multi-session web-app experiments,
agents sometimes left undocumented partial work or reported completion before the requested
behavior worked. Progress records, incremental implementation, and exercising the running
application helped in that setup. These observations do not establish a success rate for all
coding agents.
[Source: Effective harnesses for long-running agents, November 2025](https://www.anthropic.com/research/effective-harnesses-for-long-running-agents)

**Separate agents have both benefits and costs.** Anthropic reports enterprise cases where
folding specialists into one agent with skills improved results and reduced handoffs. It
also describes uses for separate contexts: parallel work, context isolation, verification,
and permission boundaries. We take this as support for choosing boundaries around the work
and information needed, rather than assigning one agent to every named role.
[Source: When to fold subagents into your main agent loop, October 2026](https://claude.com/resources/articles/building-agents-when-to-fold-subagents-into-your-main-agent-loop)

**Verification rituals add cost on models that check their own work.** A verification ritual here is
a prompt line telling the model to double-check, re-verify, or look something up again before it
finishes or before a step. Earlier Claude models called work done without checking it, so harnesses
added such rituals. Anthropic's guide for Claude Opus 5 says it verifies and corrects its own work
unprompted, and says to remove verification and re-check instructions rather than rewrite them,
since on that model they cause over-verification; its general best practices still suggest a
self-check, naming Claude Opus 5 as the exception, and its guide for Claude Sonnet 5.5 adds a check
paragraph at `low` effort, where that model can report a change done without running a check. An
Anthropic post says that more advanced models, starting with the Opus 5 release, check their own
work without being asked, and measures the cost on a toy support-desk benchmark:

- An instruction telling Claude Opus 5.5 to look the order up again after any refund or escalation
  raised cost about 23%, with no gain in performance.
- On the same benchmark, where the post names no model, a reviewer checking every tool call raised
  cost about 89% without improving accuracy, and requiring delegation to a specialist raised it
  about 55%.
- A booster, the line "be extra careful on every ticket", raised cost about 11%.
- A 6,000-token budget shown to the model resolved 41% of the last five tickets in each 12-ticket
  shift (37 of 90), against all 90 with a 40,000-token budget.

The same post keeps a check, moved to the end: run checks on finished work against clear
completion criteria, and send specific failures back. It also reports that Claude Code removed over
80% of its system prompt for Claude Opus 5 and Claude Fable 5 with no measurable loss on coding
evaluations.
[Source: Unhobbling agent harnesses, December 2026](https://claude.dev/blog/unhobbling-agent-harnesses/);
[Prompting Claude Opus 5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5);
[Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices);
[Prompting Claude Sonnet 5.5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-5)

**Current models differ in how literally they take a prompt and how far they carry a task.** The
vendors describe these temperaments; none is measured here:

- Claude Opus 5 can widen a task beyond what was asked, narrates readily, and may follow "only
  report high-severity issues" literally in a review, reporting less; Anthropic suggests asking for
  every finding and filtering in a separate pass.
  [Source](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5)
- Claude Opus 5.5 generates output more than 30% faster than Opus 5 and tends to finish the same
  task with fewer tokens; at its default `medium` effort it matched or beat Opus 5 at `high` on
  multistep coding. Some of its progress updates end a turn with text, which stops an unattended
  loop that reads such a turn as the end of the task.
  [Source](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5)
- Claude Fable 5.2 treats an instruction containing "never" as absolute, follows writing style rules
  closely, spends according to a token budget shown in its prompt, and stops long tasks early more
  often at `low` and `medium` effort.
  [Source](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2)
- Google describes Gemini 4 Neon as finishing repository-level debugging and multi-file refactors in
  fewer steps, with fewer redundant file reads, fabricated claims and task shortcuts across long
  sessions.
  [Source](https://aistudio.google.com/docs/whats-new-gemini-4-neon)

In this project's own runs, Claude Opus 5.5 followed review fan-out and polish requirements
literally and spent extra turns fixing minor nits, while Gemini 4 Neon converged faster. That is
one observation, not a measurement.
[Source: issue #492](https://github.com/doodledood/manifest-dev/issues/492)

**A toy benchmark bounds, but does not settle, real work.** The post calls its support-desk
benchmark a toy, reports that its audits raised accuracy only about 0.8 points, and calls its own
audit results illustrative. Our inference, not a measured result: real software and product work
often has incomplete or unclear completion criteria, so a check of finished work by a context that
did not write it can still catch a misreading the writer's own check repeats. The harness-design
report above drew the same line for an earlier model: it dropped context resets and kept separate
evaluation. The findings support removing verification rituals, boosters, and mandated delegation,
and keeping one check of the finished work against stated criteria, sized to what rides on it.

## How this project uses those findings

These are project design choices, not claims that the sources prove manifest-dev works:

- Cut work into outcomes that can be exercised in their intended use. Size follows the
  outcome and its dependencies, not an arbitrary number of files, minutes, or agents.
- Preserve the goal, decisions, remaining work, and evidence across interruptions.
  Let the executing workflow choose how to manage its context.
- Keep connected reasoning together when shared information helps. Use another context
  when independent judgment, substantial separate reading, parallel work, or different
  permissions justify it.
- Inspect relevant source code and documentation before relying on claims about a system.
  Establish completion from the agreed criteria and relevant evidence; a confident summary
  or another agent's approval alone does not demonstrate the requested behavior. Make
  missing evidence and blocked work visible.
- Let agents act within delegated authority while preserving the choices the owner retains.
  A capability limitation does not determine who has authority to decide.
- Check finished work against the agreed criteria rather than adding verification rituals,
  narration, or boosters to each step on a model whose guide says to remove them; keep a person's or
  the harness's confirmation in front of risky or irreversible actions, as the vendor guides for
  Claude Opus 5.5 and Claude Fable 5.2 advise.
- Revise guidance when actual use shows that a restriction no longer helps, or that a
  simpler workflow loses something important.

The [North Star](../NORTH_STAR.md) states the project's direction; the skills and accepted
[decision records](adr/README.md) own their specific workflow rules. The [slicing decision](adr/20260726-deliverables-are-exercisable-slices-ordered-by-uncertainty.md)
remains grounded in exercisable acceptance; its historical capability claims are not current
limits on models.
