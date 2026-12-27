# ADR: Personal and private direction loads only where that setup exists

## Status
Accepted; amended by 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals: drops the `PRIVATE_SURFACES.md` trigger from the five `DIRECTION_TERMINAL_OR_HELPER` carriers while keeping the trigger in the 16 deciding and reviewing carriers and keeping the inline output-channel privacy sentence in all 21 carriers; amended by 20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role: moves AFK PR wrapper `babysit-pr` to `DIRECTION_TERMINAL_OR_HELPER`, shifting the split to 15 deciding/reviewing carriers carrying the `PRIVATE_SURFACES.md` trigger and six `DIRECTION_TERMINAL_OR_HELPER` carriers keeping the inline output-channel privacy sentence

## Area
Project context

## Decided by
The user, for the cut and its two conditions (issue #492, Cut 4): the personal and private
fallback tail of *The project's direction* leaves its carriers for a compact trigger pointing to
`setup-project`'s `PRIVATE_SURFACES.md`, leaving the block's core safety rails intact, without
breaking the personal and private fallback and without extra tool calls on ordinary runs. An agent
in an unattended run, with no review, within the user's assignment to fix and close #492, for the
rest: keeping the output-channel sentence inline in every carrier as one of those rails, the
trigger's wording and the facts it fires on, the section's name and place, the private-notes line
that meets both conditions, and the tests.

## Context
Twenty-one shipped skills carry *The project's direction* word for word, and each run of one reads
it whole. Its last two sentences came from
20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos. The first, 80 words,
says when a user's `personal-<area>-principles` skill and a repository's private surfaces load, and
that every line from them yields silently to what the repository commits. Private surfaces here are
the files a repository in `private` mode keeps under `~/.manifest-dev/projects/<repo-key>/`; a
repository in `no-repo-writes` mode keeps only its recorded mode there, which no run reads as
direction. The sentence changes what a run does only where the user has made such a skill or chosen
`private` mode, and both are normally made by manifest-dev's own `setup-project` or
`create-principles-skill`. The second sentence, called here the output-channel sentence, keeps
personal principles, private surfaces and home-directory paths out of pull requests and other shared
channels. It protects every run, because any run can write to a shared channel and a home-directory
path can reach one with no personal setup at all.

Issue #492 measured a run's prompt bulk and set out cuts that keep every run from paying
for branches it does not take, asking that a normal run make no extra tool call for them. The
decision sits inside the North Star's *Purpose* and its first principle: cost binds second to
quality.

## Decision
The load-and-yield sentence moves to a section of `setup-project`'s `PRIVATE_SURFACES.md`, *Personal
and private direction*, with two sharpenings. "Where configured" becomes `private` mode, naming the
section of that file that says which private files a run reads and the sections that say where a
repository's recorded mode lives; and the read of private surfaces gets a sentence of its own,
since private surfaces are not tied to one area of work. Every carrier states the trigger instead:

> Where a `personal-<area>-principles` skill is available, or this run has found this repository's
> private surfaces — its recorded mode under `~/.manifest-dev/projects/` is `private`, or a line in
> the user's context file names them — read *Personal and private direction* in `setup-project`'s
> `PRIVATE_SURFACES.md` before using either.

The trigger fires only on facts a run already has. A host lists the skills available to a session;
`define`, `do`, `figure-out` and `setup-project` read a repository's recorded mode as part of their
own work; and a user context file is loaded in every session. So a run with neither setup makes no
extra tool call for this rule, and a run that has either reads the rules before it applies them.

A carrier that never reads the recorded mode, such as `review-code`, finds private surfaces through
the user's context file. So every skill that records `private` mode — `setup-project --private`, or
figure-out saving a decline — writes one line for the repository under `## Private project notes`
in that file, naming the repository, the folder it is checked out in and its store, as
`PRIVATE_SURFACES.md` → *The private-notes line and output privacy* gives; choosing the mode is the
yes for it. Switching to `no-repo-writes` or to shared setup removes the line. A store set up before
the line was written has none: setup-project's private update offers it, and a run that reads a
`private` mode with no line naming the repository says so in its local report. Every carrier thus
keeps the fallback the block's "where configured" gave, on a fact its host loads in every session.
The output-channel sentence stays in every carrier unchanged.

## Alternatives Considered
- **Keep the sentence in every carrier**: every run reads 80 words that change nothing unless the
  user has a personal skill or private surfaces, in each of the 21 skills that carry the block.
- **Move the output-channel sentence too**: rejected. It protects runs that have no personal setup,
  and a trigger the run misses would then leak home-directory paths or personal lines into shared
  outputs.
- **Fire on "this repository keeps private surfaces"**: rejected. A carrier that does not already
  read the recorded mode would have to look under the home directory on every run to know, an extra
  tool call #492 rules out, or skip the look and never fire.
- **Keep the context-file line optional, as before**: rejected. In a `private` repository whose user
  skipped it, every carrier that does not read the recorded mode would work without the private
  surfaces, breaking the fallback #492 keeps.
- **Point to `PRINCIPLES_SKILLS.md` → *User-level principles skills***: that section tells an
  installer how to write a personal skill and is read when one is made. `PRIVATE_SURFACES.md` already
  owns the rule that committed repository direction wins over private files, which the moved
  sentence extends to personal skills. Issue #492 also names `PRIVATE_SURFACES.md`.
- **Name the section with a repository path the section-pointer test resolves**: rejected. A shipped
  skill names the skill that holds a file, not this repository's layout, so the path would be wrong
  once installed. A test reads the section's title from the trigger instead.

## Consequences

### Positive
- A run of any carrier with no personal skill and no private surfaces reads about 35 fewer words per
  carrier and is meant to make no extra tool call for this rule; the behavior drives below judge
  that.
- The load-and-yield rule has one home instead of 21 copies.

### Negative
- This departs from the prompt principle **Keep shipped skills standalone.** A `manifest-dev-tools`
  skill installed without `manifest-dev` cannot read the section. Personal skills and private
  surfaces are normally made by `manifest-dev`, so the trigger rarely fires without the file. A
  personal skill made by hand in such an install has the output-channel sentence and no yield rule.
- A run where a personal skill exists reads the whole `PRIVATE_SURFACES.md`, about 1,000 words, even
  for work that skill does not cover.
- `private` mode now writes a line in the user's context file, outside any repository, one per
  repository; the user can no longer keep the mode without it and still have every skill read the
  private surfaces. A store set up before this change keeps the gap until the private update adds
  the line, and a run that reads its mode says so until then.
- A clone or worktree in a folder the line does not name is matched only through its recorded mode,
  until the mode is recorded there too.
- `design` and `review-design` no longer resolve every file they name inside their own directory:
  `tests/test_design_standalone.py` checks the direction block's pointer to another skill's file
  against that skill, which ships beside them in the same plugin, instead of inside an isolated
  copy; any other pointer into another skill still fails.

## Enforced by
partly — `tests/test_shared_blocks.py::test_block_is_verbatim_in_each_file` holds the trigger word
for word in the 15 deciding and reviewing carriers (`DIRECTION_DECIDE` and `DIRECTION_REVIEW`) and
the output-channel sentence word for word in all 21 carriers (including the six
`DIRECTION_TERMINAL_OR_HELPER` carriers);
`tests/test_personal_principles_and_private_surfaces.py::test_direction_block_triggers_the_personal_rules_and_keeps_the_privacy_boundary`
pins the trigger on deciding and reviewing blocks, keeps the output-channel privacy boundary across
all three role-scoped direction blocks, and ensures the moved clauses stay out of all three,
`::test_every_writer_of_private_mode_writes_the_private_notes_line` holds every skill that records
`private` mode to writing the context-file line, and
`::test_private_surfaces_carries_the_personal_fallback_and_silent_yield` reads the section's title
from the trigger, finds that section, pins every moved clause with its opening condition, and checks
that each section it names exists; `tests/test_design_standalone.py` fails when the named file is
gone from `setup-project` or when a pointer other than the block's leaves the skill. Whether a run
fires the trigger exactly when that setup exists is judged by the behavior drives in
`verification/recipes/review-code.md`, `private-surfaces-local-review` among them, and
`verification/recipes/figure-out.md`.

## Revisit when
A drive or a reported issue shows a run with a personal skill or private surfaces applying a
personal line over a repository rule, or asking whether a personal line moved, or a run with
neither reading the section, or a carrier in a `private` repository working without its private
surfaces. Read in the `personal-privacy-pair`, `private-surfaces-local-review`, `principles-hold`,
`personal-silent-yield` and `no-repo-writes-unversioned-team-repo` results in those recipes and in
`doodledood/manifest-dev` GitHub Issues.

## Source
- Session: GitHub issue #492
- Amends: 20261206-every-call-and-finding-brings-the-projects-direction-to-bear
- Amends: 20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos
- Amends: 20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key
