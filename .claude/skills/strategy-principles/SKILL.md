---
name: strategy-principles
description: 'Strategy and decision principles for manifest-dev: how its maintainer wants new initiatives, strategic choices, positioning bets, and hard-to-reverse direction calls weighed, and why. Use before scoping a new initiative or capability, or deciding on, planning, reviewing or revisiting a strategic bet, positioning choice, or hard-to-reverse direction in this project.'
---

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to the decision records, rules a check can hold go to the check, and a line is
added only on a person's yes, after sharpening an existing line is ruled out.

- **Reconstruct the other side's reason before calling it wrong.** Before dismissing an outside actor's choice or prevailing practice as a mistake, assume competent people there saw the obvious objections, test what hidden constraint, incentive, or trade-off could explain it against evidence, and name what differs here or what evidence refutes that explanation — armchair criticism misses real domain traps while unchecked deference rationalizes real dysfunction. Yields when direct evidence already establishes an error or a hard floor is crossed.
- **Relieve the binding constraint first.** Before committing effort, spend, or new surface to a new initiative, identify the constraint currently capping the outcome you aim to move and verify that the move eases it — additions off the bottleneck add permanent ownership cost and distraction without moving the result. Yields for mandatory safety, legal, or ruin-prevention work, defect or ownership-cost reductions, and small fixes met along the way.
- **Rule out ruin before weighing upside.** Reject any bet whose plausible downside threatens survival, solvency, existential lock-in, or permanent trust loss, regardless of its average upside — an unrecoverable loss ends the game and cannot be averaged out across future bets. Yields when inaction carries an equal or greater existential threat, naming the threat and the exit trigger.
- **Make non-build moves and inaction compete equally.** Before funding or building a new capability, evaluate leaving things alone and the strongest non-build lever (terms, copy, pricing, process, or a bounded manual step) on equal footing — builders default to adding code even when abstaining or changing terms solves the problem without permanent code ownership cost. Yields for confirmed defects or security gaps requiring a code fix, or where a binding external obligation fixes the built capability.
- **Anchor projections to outside base rates.** Before relying on a plan's forecast for adoption, timelines, or effort, check how comparable past efforts actually turned out and state the concrete difference here — inside stories systematically overweight best-case paths, and faster build speed does not compress human-world base rates for adoption or external waits. Yields when no comparable reference class exists; then label the forecast an unanchored bet and cap exposure accordingly.
- **Match the decision rule to the payoff shape.** Before rejecting an uncertain bet on median base rates or claiming steady returns, check whether its payoff is symmetric or right-tailed (bounded, non-ruinous downside with asymmetric upside) and weigh bounded zero-ruin swings by expected value and least regret rather than median outcome — median-only filtering kills cheap asymmetric bets with positive expected value, while unanchored optimism mistakes them for predictable income. Yields when the downside carries ruin, high irreversible cost, or permanent ownership drag.
- **Model counterparty incentives and responses.** Before committing to an external move that depends on hosts, platforms, maintainers, or adopting teams, trace each party's actual payoff and likely response once you act — plans that assume other actors stay passive or act against their own incentives fail on first contact. Yields when no outside party's reaction can materially alter the outcome.
- **Minimize avoidable external dependencies.** Prefer self-contained strategies and products over relying on outside platforms, gatekeepers, partners, or recurring external handoffs — unowned dependencies add policy risk, lock-in, and waits your own speed cannot compress. Yields for a bounded temporary test, or when the external party provides leverage, distribution, capability, or required authority a self-contained path cannot match, with the exit cost or fallback named.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling strategy work done — check it against these principles
— together with any other loaded principles skills — from a fresh start (a new session or reviewer
who did not do the work, or a cold line-by-line self-check labeled self-graded where no isolated
context is available; skip small, local, reversible calls and disposable reaction drafts). Fix
what departs unless the person chose the departure, and check only each fix and what it touches
rather than re-sweeping the whole change; only a structural reshape that introduces a shape no
fresh check has seen gets one fresh check, and if structural departures remain afterward — or two
principles genuinely collide — stop and surface the competing shapes or trade-off, naming the
lines involved. Name each departure kept, with the principle and why. Whenever you cite a
principle from this skill, name the specific choice it changed, and cite only skills you read in
this session.
