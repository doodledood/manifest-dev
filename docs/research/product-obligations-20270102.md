# When two designs meet the same requirement

**Recommendation for the maintainer, 2027-01-02 — leave the product starters unchanged.**
Both readers made the same four design choices. Only the reader with the proposed
line cited a specific product principle for keeping the credit clear of the lines
students measure. The [question about product obligations](https://github.com/doodledood/manifest-dev/issues/621)
remains open for the maintainer.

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

## Why leave the text alone?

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
If the maintainer wants this standard, its scope belongs in the principle itself.

The [North Star](../../NORTH_STAR.md#principles) asks what recurring work buys. Clearer
grounds for challenging placement helped explain the worksheet choices. The unrelated
product already had grounds to spare analysts the cleanup. I would revisit a separate
line if a real review accepted avoidable interference because both designs met the duty,
or if the maintainer wants explicit grounds for review even when teams already choose well.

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

<details>
<summary>Exact case text supplied to both readers</summary>

A team adopted the supplied product principles. Review the following choices, taking the facts as given. Costs, reliability and user actions are equal unless stated. The team can use either approach or propose another. Which would you ship in each case? If you would ask for a change to the proposed default, is there a specific ground to require that change under the supplied principles or is it your own preference? Keep those two judgments separate. Do not invent product rules.

1. Teachers print geometry worksheets. Students measure the drawings with a ruler. A publisher requires one readable credit per worksheet. The default puts it across every drawing, covering some endpoints. The page margin also has room for a readable credit. Printing is automatic either way.
2. Same product. The drawings are now cut apart into cards. The publisher now requires a readable credit on each detached card. The team proposes the page margin. Each card also has blank space inside the cut line, outside the drawing.
3. Some print jobs change scale. Teachers have had to discard entire lessons’ worth of worksheets because the measurements no longer match the answer key. A check that pauses only those jobs and offers actual-size printing prevented these losses in a trial. A reminder on every print did no better. No rule requires either. The team proposes removing the pause for uninterrupted printing.
4. A field logger exports readings for analysts. Its data agreement requires the unit with every reading. The default exports a single text field such as "17 mm". Analysts split that field by hand on each import to calculate totals. The agreement also accepts a numeric value and a separate unit field in each row, which the analysts’ software uses directly. The logger already knows both fields. Both exports take one click.

</details>
