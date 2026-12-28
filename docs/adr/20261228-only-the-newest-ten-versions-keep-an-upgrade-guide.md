# ADR: Only the newest ten versions keep an upgrade guide, and an older one is updated from its changes file

## Status
Accepted

## Area
Project context

## Decided by
The user, for the rolling window: the guides stop growing by one file per version, and a project
from before the window is updated through `CHANGES.md`, the `changes/` files and the audit of the
whole setup.

An agent under the user's delegation, with no review, for the rest: ten versions, no milestone kept
beside them, and where the sentences of the deleted guides went.

## Context
Every surfaces version adds two files to setup-project: what the version changes
(`changes/vN.md`) and a guide that turns it into offers for a project one version behind
(`upgrades/vN-to-current.md`). At v53 there were 52 guides. A project follows its own and every later one,
so a very old project read all of them, most about shapes that a later version had already replaced.
Each guide also repeated the same general rules on adding steps up, showing a tool update as a
difference, and leaving a project's own words alone.

## Decision
- **The ten versions before the newest keep a guide.** A new version adds one and deletes the oldest.
- **An older version's step is its `changes/` file.** That file is written once per version anyway, so an
  old project still has one step per version and skips none.
- **What only a guide said moved before the guide went.** A sentence a project still needs is in the
  `changes/` file of the version it belongs to. The rules that every guide repeated are stated once, in
  `UPDATE.md` → *Adding up the versions*. What a later version replaced is gone.
- **No milestone guide is kept.** Each deleted guide was read, by its remover and again by a fresh reader,
  for something that a `changes/` file could not carry, and none was found. The fresh reader did find
  conditions that had been left behind: the draft rule offered with its v14 addition, the one-time Taste
  offer, a project's own rule that differs from the item, one offer for all principles skills, and what
  declining does. They were put back. The two guides that follow a project's shape instead of its version,
  the move into the harness and the North Star reshape, stay and load by that shape as before.
- **The audit of the whole setup is unchanged** and runs whatever version is recorded, so it finds
  what a step for an old version would miss.

This changes one part of 20261014-one-verification-harness-per-project, which gave every older
version a guide of its own.

## Alternatives Considered
- **Keep every guide**: nothing to move. Not chosen: the user ruled for a window, since the folder grows
  with every version and serves fewer projects each time.
- **Pin a few milestone guides outside the window**: the assignment allowed it. Not chosen: a second
  rule for which guide exists has to be remembered at every version, and the reading found no guide
  that needed it.
- **Drop the steps of old versions and rely on the audit**: least text. Not chosen: an offer that a
  project gets once, by its version, would never reach a project from before the window.

## Consequences
- Positive: the folder stays at ten version guides, and a deleted guide no longer has to be kept in step with
  wording that moved.
- Positive: a project far behind reads less, and meets fewer shapes that no longer exist.
- Negative: a `changes/` file describes a version rather than listing offers, so an update from before
  the window leaves more to the run's judgment. The scenarios for old versions in the setup recipe
  show whether that holds.
- Negative: whoever adds a version also has to fold the oldest guide away.

## Enforced by
partly — `tests/test_setup_project_versions.py`
(`test_the_newest_versions_keep_a_guide_each_covering_only_the_next`,
`test_no_setup_text_names_a_version_guide_that_is_gone`,
`test_setup_project_follows_every_step_from_the_recorded_version_on`) holds the window and the way
through it, `test_adding_up_the_versions_keeps_each_rule_the_guides_repeated` the general rules, and
`test_a_moved_sentence_stays_in_its_versions_file` the sentences that moved. Whether a sentence only the oldest guide held was worth moving stays judgment.

## Source
- https://github.com/doodledood/manifest-dev/issues/590, with the user's rulings on the audit behind it
- Related: Amends 20261014-one-verification-harness-per-project; see also
  20261013-set-up-projects-receive-updates-through-a-version-marker and
  20261014-setup-project-audits-the-whole-setup-when-run
