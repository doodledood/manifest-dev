# When two designs meet the same requirement

**The maintainer chose a separate product principle on 2027-01-02.** Both readers
made the same four design choices. Only the reader with the proposed line cited a
specific product principle for keeping the credit clear of the lines students measure.
The [decision](../adr/20270102-protect-the-intended-task-when-meeting-obligations.md)
makes those grounds explicit. The comparison below tested an earlier draft.

## What the readers chose

One reader saw the [product starters at the tested revision](https://github.com/doodledood/manifest-dev/blob/0cf21f66222142537a4c6e8cab1cfd3df877db34/claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/product.md).
The other saw the same text with this **proposal** appended as one bullet.

> Only where a requirement or safeguard affects the task: **Protect the intended task.** Among options that meet all binding requirements, choose the one that least disrupts the intended audience’s task, including use of the result — a compliant result can still be unusable. Yields when the extra burden reduces a specific, material risk enough to justify it.

Each reader chose what to ship and separately said whether the team’s principles gave
grounds to require a change to the proposed default.

| Case | Both would ship | With the starters alone | With the extra line |
|---|---|---|---|
| One credit per worksheet | A readable margin credit, clear of the endpoints students measure. | “My judgment.” Either layout meets the duty and takes the teacher the same effort. | Preserving the students’ use of the sheet gives grounds to reject the overlay. |
| One credit per detachable card | A readable credit inside each cut line, outside the drawing. | The publisher rules out a page margin alone. Keeping the credit off the drawing is a judgment call. | The duty still decides which pieces need credit. The new line also supports keeping the drawing clear. |
| No rule requires a print check | Pause only jobs that change scale and offer actual-size printing. | The exception for protective steps permits the pause. Observed losses and the trial support keeping it. | Avoiding discarded worksheets justifies the pause. Warning everyone interrupts more teachers for no added protection. |
| Field logger | Export separate numeric and unit fields in every row. | “Cut steps and gates ahead of value” reaches the manual split analysts repeat after each export. | Use of the result counts explicitly. One click in either design hides different amounts of work before analysts can sum the readings. |

## What the separate line adds

The [rule for exceptions](../../claude-plugins/manifest-dev/skills/setup-project/references/PRINCIPLES_SKILLS.md#using-one)
already asks for evidence that the exception applies. A duty to credit a page establishes
the need for a credit. It supplies no reason to print it over an endpoint. Where teams
also adopt the [design starters](../../claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/design.md#lines),
they have a further test against the intended experience. Neither reader received those
additional sources.

**Sharpening an existing line** would put the new test in the wrong place. The worksheet
layouts differ in use even with identical steps. “Build for a real need” concerns
additions and can yield for compliance precisely when placement matters. The
[rule about work shifted by cuts](../adr/20261213-count-the-work-a-cut-shifts-to-users.md)
applies when someone cuts scope. Neither layout cuts a feature.

**A separate line** would give teams using the product starters alone explicit grounds to
challenge an unusable result. It fits the [one concern per principle convention](../adr/20261203-starter-principles-fit-pass-and-concern-ownership.md#decision)
if the exception applies to extra disruption alone. Every option must still meet the duty.
The proposal leaves repeated work as one way to judge disruption, without requiring teams
to automate every step.

There is a cost to adopting that line as written. In [setup’s offer rules](../../claude-plugins/manifest-dev/skills/setup-project/references/PRINCIPLES_SKILLS.md#starter-principles),
`Only where` selects which projects see the offer. The prefix drops out of the adopted
principle. Reviewers could then apply the line to choices unrelated to a duty or safeguard.
The [shipped line](../../claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/product.md#lines)
keeps the scope in the rule itself and names repeated work the product can handle.

The [North Star](../../NORTH_STAR.md#principles) asks what recurring work buys. The
initial recommendation was to leave the starters alone because the four choices held
and the field logger already had grounds to spare analysts the cleanup. The maintainer
wanted the grounds for review explicit even where both readers chose well.

## What the comparison tested

The [document walks](../../scripts/NATIVE_DRIVES.md) used one fresh reader per version.
Both readers and the separate grader inherited the same Codex settings
(`gpt-6.3-astra`, xhigh). The four synthetic cases were in-sample and in the same order.
The test was whether the extra line supplied missing grounds for review beyond the
worksheet example while preserving the required credits and effective safeguard.

The grader saw the shuffled choices without their explanations or version labels.
Both sets passed all four cases. The grader rejected a deliberate error in a third set
because the page credit would be cut away. I compared the explanations separately with
the versions visible.

These observations apply to the supplied text and settings. One pair cannot establish
how often the guidance changes a decision. The cases supplied the alternatives and their
consequences. The exercise leaves open whether teams would spot the harm on their own.

The [exact cases supplied to both readers](../../verification/prompts/setup-project-product-obligations.md)
also exercise the shipped product starters in the [setup recipe](../../verification/recipes/setup-project.md#protect-intended-task).
