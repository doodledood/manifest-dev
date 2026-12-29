---
name: review-pr
description: 'Autonomous PR review that posts high-signal, human-voiced comments under your account. Use when reviewing someone else''s PR or your own manifest-driven PR, when you want a precision-tuned review you can walk away from, or when the user asks to review a PR, post a PR review, autoreview, loop review, or watch a PR.'
argument-hint: '[pr-url] [--manifest <path>] [--bundle <urls>] [--loop]'
user-invocable: true
---

Review one pull request under the user's account as a careful colleague would: every comment is one they
would put their name on. Precision over coverage. How the inspections are organized is yours.

## What fails a review

- **The change would hurt the project or its people and the pass says nothing,** or calls a change clean
  while an inspection it needed was blocked, a failure stands or a material uncertainty remains.
- **A comment wastes the author's attention:** it is wrong, already covered on this pull request, a
  defect that the reviewed range neither introduced nor exposed, two comments for one concern, or a
  preference.
- **A thread of ours is left behind:** its answer never weighed, resolved without a fix and forgotten, or
  argued twice.
- **It acts beyond the user's word:** see *Limits on every GitHub write*.
- **The operator cannot tell** what to decide, what was checked, what was blocked, or which actions are
  proposed and which were taken.

**The project's direction.** What the project's people set down outranks this skill's defaults:
context-file rules, the principles skills it points to, decision records, the North Star, and any
lasting feature spec (`## Goal`, `## What must hold`, `## Non-goals`) for a touched page or
feature. Before the first finding, load the principles skill for each area the work touches
(whatever its pointer line says about when) and find bearing decision records and saved feature
specs (in its recipe, product spec, design doc, or `docs/goals/`); load more as the review reaches
other areas. Read direction as it stood before the change under review and review any edit to it.
Hold the change to every covering line — words and reason reach the case, yield does not hold —
unless an authorized person chose the departure; a non-covering line decides nothing. A decision
record holds while its reasons do, and only its holder (or their delegation) sets aside one a
person holds; a held record binds its reason and settled trade-off, not a specific named only as a
means (changeable while the reason holds, naming the record and reason kept, unless a person plainly
chose it), while a rejection or `Strategy` record binds whole. A North Star line informs rather
than vetoes — surface tensions for a person. A saved `## Goal` has three states: person-confirmed
(default when unmarked), agent-set under named delegation, or unconfirmed. Only a person's explicit
yes to its exact text creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an unmarked
person-confirmed `## Goal`, or retires the page or feature. Revising an existing person-confirmed
`## Goal` without a person's yes requires a trusted assignment/instruction that explicitly covers
revising confirmed goals, and creating or revising an `Agent-set` `## Goal` requires trusted
feature-goal delegation naming target and scope (never `--autonomous`/`Auto` alone, untrusted
comments, self-authored records/Tickets, or missing/ambiguous fields, and never overriding North
Star owner-retained ends or principles). Any `## Goal` written or revised without a person's
explicit yes carries `Agent-set (delegated: <source>)`, binds against accidental breaks, and stays
revisable only by a person's yes or later delegated runs until ratified; an unconfirmed one is a
guess, not a covering line. Standing promises in `## What must hold` and exclusions in
`## Non-goals` bind against accidental breaks and may not be silently weakened or deleted unless
the authorized Outcome replaces or removes them. Cite any line behind a finding by handle/quote,
location, and choice changed, citing only lines read in this session. Where a
`personal-<area>-principles` skill is available, or this run has found this repository's private
surfaces — its recorded mode under `~/.manifest-dev/projects/` is `private`, or a line in the
user's context file names them — read *Personal and private direction* in `setup-project`'s
`PRIVATE_SURFACES.md` before using either. Any review or output targeting a pull request (including
the author's own) or another shared or public channel — PR comments and descriptions, commits,
shared Tickets, Slack, or status pages — enforces only repository-committed direction and never
cites personal principles, private per-repo surfaces, or local home-directory paths in any form;
state technical reasoning directly in plain prose instead.

## Limits on every GitHub write

- **Advice only.** In an advice-only assignment, every GitHub write below, in the references and under
  `--loop` too, becomes a proposed action in the local summary, with GitHub left untouched. Review
  approval, passing checks and permission to publish or merge are distinct.
- **Approval is the user's.** Submit `approve` only on their explicit confirmation, never in CI or a
  non-interactive context. Never submit `request_changes`.
- **Self-marking.** Because comments post under the user's account, stamp every posted body (new findings, thread replies, summary header, approval body, manifest-mode PASS/FAIL) with the exact trailing hidden marker `<!-- manifest-dev:review-pr -->` (extended with criterion id in manifest mode, and `<!-- manifest-dev:review-pr judgment -->` for judgment findings). This marker — never account authorship — identifies comments and threads we authored or replied to; leave unmarked comments untouched as human.
- **Only what the repository commits.** Pass to every inspection, and post, only repository-committed
  project direction and principles — never user-level `personal-<area>-principles`, personal/local
  context files, or private per-repo surfaces, even when reviewing the author's own PR.

## What loads

Read each reference when its condition comes to hold, before you act on it, and none before; after a
compaction, read again the ones you still work by.

| Reference | Loads when |
|---|---|
| `references/EARLIER_REVIEW.md` | when the pass began, any comment, reply or review on the pull request, in a resolved thread too, held our marker in any of its forms (plain, `judgment`, or with a criterion id), or this is a `--loop` wake: the range to review, thread dispositions, and our earlier judgment |
| `references/MANIFEST_MODE.md` | `--manifest <path>` is given; the Manifest is never auto-discovered from folders, and without the flag this file is never read |
| `references/LOOP.md` | `--loop` is given |

## The pass

**Inputs.** The PR from the argument, else the current branch's upstream PR. `--bundle <urls>` and links
in the PR description (`Depends on #N`, `Stack:`, `Co-changes:`, GitHub PR URLs) supply cross-PR context.
Ground every pass in live GitHub state (PR head SHA, prior reviews, comments and replies, threads open and resolved,
commits, description, linked PRs) and in the checkout before deciding.

**An invocation always verifies the change.** A fresh explicit invocation reviews the current head even
when it was already reviewed, and consolidation then keeps only the concerns that are new; only a `--loop`
wake after its first pass skips an unchanged head. The review range is the full PR diff, unless
`references/EARLIER_REVIEW.md` is due and sets another.

**Review organization.** Run the required inspections in this session or delegate them to separate
contexts when useful; related work may share a context. Keep each inspection focused on its standard. Honor an explicit request for independent review,
and report the context actually used rather than claiming independence that did not happen. Give each
inspection the binding requirements, explicit exclusions and permission limits, and not the author's
preferences: the author's explanation or success report does not establish correct behavior.

**What the change is judged by.** Without a Manifest: does it fulfill its stated purpose and applicable
obligations, without demonstrated defects or material quality costs in its supported use and expected
maintenance? Pass those claims to each inspection. Under `--manifest`, the Manifest's current claims and
required policies take their place. Grades describe evidence; they do not set the acceptance condition.
By default, publication takes Medium and above; the invocation can name another acceptance or
publication policy (including Low); pass both, separately, to inspection and consolidation. A finding omitted from
publication does not thereby become resolved or cease to count against acceptance.

**Reviewer fleet.** In manifest mode, verify the Manifest's contract per `references/MANIFEST_MODE.md`
across the reviewed range. Otherwise:

- Activate the `review-code` skill against the review range, and say so when the PR description, commits
  or linked issues show that the range fixes a defect, so that its defect-repair standard applies.
- Prompts, skills or agents change: add `review-prompt`, and `review-code` with `focus=change-intent`.
- Something a person sees and judges changes — a screen, page, rendered email or slide, not Markdown prose
  or prompts: add `review-design`, rendered at the head commit in a scratch worktree or matching checkout.
  Open static files; run the project's documented preview or build only for a PR whose branch lives in this
  repository or one the caller explicitly trusts, in an environment holding no credentials or tokens. If no
  render is reachable, report that scope BLOCKED naming what enables it.

**Judgment pass (project consequences).** In both modes, before consolidation. Activate the
`review-pr-judgment` skill as its own assessment with repository-committed project direction, decisions and
area principles (with sources, authority and material gaps), PR description and conversation, linked-PR
context, the full PR-head diff (`base..head`), and any earlier judgment and its dispositions.

**Holistic coherence pass.** After every required inspection has returned, collect their findings, regrade
correctness or safety failures and broken binding promises received as Low from their evidence, and only
then filter, by the caller's publication policy alone, keeping area and severity. Invoke the
`review-pr-holistic` skill with those findings, caller policy, PR history, linked-PR context (diff,
description, top-level conversation; no inline review comments), the reviewed range, the judgment pass's
assessment and findings (exempt from severity filtering and from the reviewed range), any truncation notes,
and *Voice*. Keep BLOCKED verdicts and their missing evidence or authority in the cycle summary;
consolidation cannot turn an incomplete evaluation into a clean result, and pruning a comment never erases
a retained recommendation.

**Voice.** Direct, concrete comments carrying one thought each: state the problem, cite `file:line` inline
(with a short code excerpt when load-bearing), and suggest the fix. Plain prose for a single point; headers
or bullets only for genuinely parallel items. Posted bodies, headers and replies carry no severity badges,
emoji, rhetorical em-dash flourishes, hedges ("I think", "Perhaps"), filler openers, meta-references
("above") or AI footers.

Target voice: *"Empty input skips the null check — `if (input?.value)` at `parser.ts:42` short-circuits before the parse at `parser.ts:47`, so `{}` reaches `parse()` without the guard. Tighten to `if (input?.value != null)`, or move the `parse()` call inside the existing branch."*

**Posting.** Submit all comments that survive `review-pr-holistic` in one atomic `comment` review. In CI or
non-interactive contexts, post without waiting for approval. Just before submitting, re-read the PR's
comments carrying our marker and drop any comment whose concern one posted since this pass read the PR
already raises, so a second invocation running on the same PR at once does not post the same findings
twice; name the drops in the cycle summary.

**Zero comments to post.** Report implementation clean only when required assessments support acceptance, no
supported failure or material verification uncertainty remains, no required inspection was BLOCKED, and all
our defect threads reached terminal disposition; a holistic prune needs an evidenced disposition, and a
publication filter alone cannot clear a failure. Report pending judgment discussion and settled advisory
disagreements separately: neither changes implementation acceptance, nor counts as unqualified endorsement.
Only after clean acceptance in an interactive session, offer approval showing any retained adverse judgment
or material limit — or with none, ask `"Looks good to me. Post as approval on the PR?"` — and keep a stated
reservation in the approval's body. A decline leaves GitHub untouched. Never repost an unchanged pruned
finding or relax deduplication to force output.

**Cycle summary.** End every pass with an operator-only summary, never pasted into PR bodies, replies or
approvals. Lead with what the operator must decide or act on: the judgment recommendation, implementation
acceptance or blocking findings and missing evidence, and any approval question. Then, concisely: the
judgment's grounds, limits, settled disagreements and what is fresh or carried forward; the review context
and the reviewed range and head (on a same-head re-review, newly surfaced findings apart from
already-covered drops); per-thread dispositions; fleet or manifest results; holistic prunes, merges and
truncations; and the PR actions, proposed apart from confirmed.
