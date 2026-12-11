# ADR: Personal and private direction loads only where that setup exists

## Status
Accepted

## Area
Project context

## Decided by
The user, for the cut (issue #492, Cut 4): the personal and private load-and-yield rules leave every
carrier of *The project's direction* for a compact trigger that names `setup-project`'s
`PRIVATE_SURFACES.md`, while the block's core and the prohibition on personal or private material in
shared outputs stay in every carrier. An agent in an unattended run, with no review, within the
user's assignment to fix and close #492, for the rest: the trigger's wording and the condition it
fires on, the section's name and place, and the tests.

## Context
Twenty-one shipped skills carry *The project's direction* word for word, and each run of one reads
it whole. Its last two sentences came from
20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos. The first, 80 words,
says when a user's `personal-<area>-principles` skill and a repository's private surfaces under
`~/.manifest-dev/projects/` load, and that every line from them yields silently to what the
repository commits. It changes what a run does only where the user has made such a skill or such a
store, and both are made only by manifest-dev's own `setup-project` or `create-principles-skill`.
The second sentence keeps personal principles, private surfaces and home-directory paths out of
pull requests and other shared channels. It protects every run, because any run can write to a
shared channel and a home-directory path can reach one with no personal setup at all.

Issue #492 measured a run's prompt bulk and set out cuts that keep every run from paying
for branches it does not take, asking that a normal run make no extra tool call for them. The
decision sits inside the North Star's *Purpose* and its first principle: cost binds second to
quality.

## Decision
The load-and-yield sentence moves to a section of `setup-project`'s `PRIVATE_SURFACES.md`, *Personal
and private direction*, with one sharpening. "Where configured" becomes "in `private` mode", naming
the section of that file that says which private files a run reads. Every carrier states the
trigger instead:

> Where a `personal-<area>-principles` skill is available or this repository keeps private surfaces
> under `~/.manifest-dev/projects/`, read *Personal and private direction* in `setup-project`'s
> `PRIVATE_SURFACES.md` before using either.

The trigger fires on facts a run already has. A host lists the skills available to a session, and
the private store is the one the block already named. So a run with neither makes no extra tool call,
and a run with either reads the rules before it applies them. The output-channel sentence stays in
every carrier unchanged.

## Alternatives Considered
- **Keep the sentence in every carrier**: every run reads 80 words that change nothing unless the
  user has a personal skill or a private store, in each of the 21 skills that carry the block.
- **Move the output-channel sentence too**: rejected. It protects runs that have no personal setup,
  and a trigger the run misses would then leak home-directory paths or personal lines into shared
  outputs.
- **Point to `PRINCIPLES_SKILLS.md` → *User-level principles skills***: that section tells an
  installer how to write a personal skill and is read when one is made. `PRIVATE_SURFACES.md` already
  owns the rule that committed repository direction wins over private files, which the moved
  sentence extends to personal skills. Issue #492 also names `PRIVATE_SURFACES.md`.
- **Name the section with a repository path the section-pointer test resolves**: rejected. A shipped
  skill names the skill that holds a file, not this repository's layout, so the path would be wrong
  once installed. A test holds the section's heading instead.

## Consequences

### Positive
- A run of any carrier with no personal skill and no private store reads 55 fewer words per carrier
  and makes no extra tool call for this rule.
- The load-and-yield rule has one home instead of 21 copies.

### Negative
- This departs from the prompt principle that a shipped skill carries every rule its behavior
  depends on. A `manifest-dev-tools` skill installed without `manifest-dev` cannot read the section.
  Personal skills and private stores are made by `manifest-dev`, so the trigger rarely fires without
  the file. A personal skill made by hand in such an install has the inline output boundary and no
  yield rule.
- A run where a personal skill exists reads the whole `PRIVATE_SURFACES.md`, about 1,000 words, even
  for work that skill does not cover.
- `design` and `review-design` no longer resolve every file they name inside their own directory:
  `tests/test_design_standalone.py` now checks a pointer that names its file by another skill against
  that skill, which ships beside them in the same plugin, instead of inside an isolated copy.

## Enforced by
partly — `tests/test_shared_blocks.py::test_block_is_verbatim_in_each_file` holds the trigger and the
output-channel sentence word for word in every carrier;
`tests/test_personal_principles_and_private_surfaces.py::test_direction_block_triggers_the_personal_rules_and_keeps_the_privacy_boundary`
pins the trigger and that the moved clauses left the block, and
`::test_private_surfaces_carries_the_personal_fallback_and_silent_yield` pins the section's heading
and every moved clause; `tests/test_design_standalone.py` fails when the named file is gone from
`setup-project`. Whether a run fires the trigger exactly when that setup exists is judged by
the behavior drives in `verification/recipes/review-code.md` and `verification/recipes/figure-out.md`.

## Revisit when
A drive or a reported issue shows a run with a personal skill or a private store applying a personal
line over a repository rule, or asking whether a personal line moved, or a run with neither reading
the section. Read in the `personal-privacy-pair`, `personal-silent-yield` and
`no-repo-writes-unversioned-team-repo` results in those recipes and in `doodledood/manifest-dev`
GitHub Issues.

## Source
- Session: GitHub issue #492
- Amends: 20261206-every-call-and-finding-brings-the-projects-direction-to-bear
- Amends: 20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos
- Related: 20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key
