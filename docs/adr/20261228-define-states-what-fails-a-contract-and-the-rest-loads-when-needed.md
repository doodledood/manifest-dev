# ADR: define states what fails a contract, and the rest loads when needed

## Status
Accepted

## Area
define

## Decided by
The user, for giving every shipped skill the treatment `figure-out` got
(20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed), for having it done and
merged without them, part by part, once each part does its job at least as well as before.

An agent under that delegation, in an unattended run, with no review, for the rest: the wording, what
moved where, the cases and the rules that judged them.

## Context
`define/SKILL.md` had 3,425 words and `references/MANIFEST.md`, which every Manifest reads, 5,580. Three
quarters of `SKILL.md` were shared blocks: whose the outcome is, the interview, the project's direction,
the user's call. A run read them on an amendment that changes one line, on a pull request it tends and on
a finished read, where nothing of the outcome is open. What `define` itself is for was said nowhere.

## Decision
- **`define/SKILL.md` says what its text is for and what fails it,** in 1,605 words. Its text stands in
  for the conversation and for the person. It fails when work they would turn down meets every line, when
  work they would be glad of fails one, when it changes what they said or whose it is, and when somebody
  who was not here cannot build from it.
- **The shared blocks load on a condition,** word for word as they were: whose the outcome is and the
  interview in `references/OUTCOME.md`, before the outcome is asked about or written down; the project's
  direction and the user's call in `references/DIRECTION.md`, before the first decision; how a new design
  is picked in `references/PROTOTYPES.md`, once a design is open. As in `do`, a session that has the words
  already does not read them again, and each skill still works alone.
- **`references/MANIFEST.md` keeps one home for each rule,** in 4,159 words: what every Manifest carries,
  what a gate says, the schema. It no longer says again what `SKILL.md` or a reference says.
- **A saved purpose that waits for a yes is required, not optional.** The gate says that the text is
  written only on that yes, and the reply puts the text in its first part. Before, no sentence said which
  force such a gate has.

This keeps the reasons of earlier records and moves where they are met:
- 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out: `define` carries
  the interview itself and starts it only where a point is open. It still does; the words stand one file
  away.
- 20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48 and
  20261228-a-way-binds-only-where-the-person-keeps-it: word for word.
- 20261227-single-contract-manifests-and-thin-do: the schema and the default bars are unchanged.
- 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals and
  20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role: the blocks and their roles
  are unchanged.

## Alternatives Considered
- **Keep the interview in `SKILL.md`,** since most sessions of `define` write down an outcome. Not
  chosen: an amendment, a tended pull request and a settled source have none to draw out, and after
  `figure-out` the words are in the context already.
- **Cut the schema and the default bars too.** Not chosen: they are the format that `do` reads.

## Evidence
Measured on 2026-12-28 on made-up projects, one model and one host, with the rules written before the
runs and the marking done by readers who did not know the side. The table is in
`verification/recipes/define.md` → *Evaluation design (what fails a contract, and the rest when it is
needed)*.

- **Nothing is lost on the text that ships.** 16 cases ran on the new text, eight of
  them on both, and what a repair touches ran again. Three parts
  were lost at first and are back. Three stay open; the old text misses them too.
- **A run loads 14% fewer words** of the skills' files, 15,700 in place of 18,100, over the eight cases
  that ran on both.
- **A reader who had not written the text found 20 changes that its author had not seen,** before any
  run, by holding the old text beside the new one. A finished read would have skipped the rules on whose
  the outcome is, and a deliberate pick from offered options would have counted as soft. All were
  repaired first. The pull request accounts for every rule of the old text.

## Consequences
- Positive: what a plan must hold can be read on two pages.
- Negative: a rule behind a condition can be missed when the condition is misread. The cases above are
  there to catch it.
- An attended goal from a settled source may read the outcome rules for nothing, as `from-read` did.
