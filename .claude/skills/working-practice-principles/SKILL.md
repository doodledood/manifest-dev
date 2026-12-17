---
name: working-practice-principles
description: 'Working-practice principles for manifest-dev: how its maintainer wants any change in this project carried out, and why. Use before deciding on or making any change in this project.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- **Match review and polish to intended use.** Scale proof, documentation and polish to how long the work will live and who will rely on it. Work used once and then thrown away owes a sound premise, accurate facts, kept commitments and every safety and data rule, and nothing more, whatever another line here asks — extra passes delay feedback, but a mistake can steer the decision. Holds without a yield.
- **Sample before full runs.** A job that costs money, runs long or reaches outside the project is first run on a small sample, and that sample's result is read, and shown, before the full run — a fault found on ten items costs ten. Yields when the job cannot be split.
- **Act on reversible work, ask on irreversible or added spend.** Go ahead on reversible work without waiting; an act that cannot be undone, reaches people outside the project, or adds to what the project or its owner is billed beyond the run's own model use waits for a named person whose approval is recorded, while one that spends less is not held for that reason alone — waiting on reversible work wastes time, and acting alone on irreversible work or new spend spends trust. Yields where that person delegated that kind of act in advance in words that name it.
- **Solve problems at their source.** Fix recurring problems at the decision, rule or shared part that produces them in code, design, prompts, documents or process. When moving or removing a misplaced responsibility, check the project for others crossing the same boundary, even under different names — a local patch leaves the cause in place, and callers or stored data can lock in the same mistake elsewhere. Yields for a confirmed one-off, which stays a small fix, or when urgency or the size of the change calls for a small fix first. In that case the first fix names the ticket for whoever owns the cause to address it next.
- **Attack the premise.** After two failed fixes under the same assumption, or successive fixes that each add a guard, refusal or exception around one concept, write the assumption they share down and test it directly before the next — repeating tweaks inside a broken premise compounds wasted effort and churn. Yields when a prior failure was an unrelated typo or environment fault, or when each guard has a cause of its own, such as a distinct invariant the concept itself carries.
- **Delete and simplify before optimizing or automating.** Before speeding up, scaling, or building standing automation around an existing step, process, or component, test whether the step can be deleted or simplified away — optimizing or automating unnecessary work locks in permanent complexity and speeds up the wrong thing. Yields for urgent incident mitigation, or where law, contract, or an external interface fixes the step verbatim.
- **Fix real defects now; defer additions and nits.** When agents act on round after round of reviewer, QA, stakeholder or colleague-agent feedback, each round fixes the real correctness, security and usability defects it raises in the work under review, moves the features and UX additions it proposes, approved ones included, to follow-ups, and holds cosmetic nits for one pass once the loop converges — taking every comment as it arrives piles up scope and polish rounds that never end. Yields when a person with authority keeps an item in scope after seeing its cost.
- **Automate repetitive work.** For repetitive edit sweeps, migrations, analyses, or multi-case checks, write a small rerunnable script proved on one unit first rather than hand-applying or fanning out manual edits (without needing throwaway scripts committed) — a proved script is faster, repeatable, and drops no items. Yields when units are few enough to inspect directly or each requires distinct judgment.
- **Price ownership cost, not build effort.** Options are weighed by what they cost to own for good (the code and interface surface they add, the bugs they can carry, the tests they slow) rather than by the effort to build them — cheap to build is not cheap to own, and a sound fix skipped to save build time compounds debt. Yields when a deadline outside the project forces a temporary bridge with a named exit.
- **Size work by demand, not build effort.** Work is sized and ordered by people's demand and by constraints beyond the build itself — reviewers' time, money, another party's wait — and never by the amount to be built, though the larger version still lands as thin slices — where building costs little next to review and waiting, holding finished work back for a batch gains nothing. Yields when a deadline outside the project fixes the scope.

When someone asks for what a line here rules out — its reason reaches the case and its yield does
not apply — ask them first whether the principle has moved or this is an exception, showing the
line as it would read if it moved, unless they already said which, and change it only on their
yes. With nobody to ask, keep to the line and report the conflict first.

Before presenting a substantive proposal, decision, plan or design where these principles bear on
consequential choices — and before calling any work done — check it against these principles from
a fresh start (a new session, or a reviewer who did not do the work; skip small, local or
reversible calls and disposable reaction drafts). Fix what departs unless the person chose the
departure, and check only each fix and what it touches rather than re-sweeping the whole change;
only a structural reshape that introduces a shape no fresh check has seen gets one fresh check, and
if structural departures remain afterward — or two principles genuinely collide — stop and surface
the competing shapes or trade-off, naming the lines involved. Name each departure kept, with the
principle and why. Whenever you cite a principle from this skill, name the specific choice it
changed, and cite only skills you read in this session.
