---
name: review-pr
description: 'Autonomous PR review that posts high-signal, human-voiced comments under your account. Use when reviewing someone else''s PR or your own manifest-driven PR, when you want a precision-tuned review you can walk away from, or when the user asks to review a PR, post a PR review, autoreview, loop review, or watch a PR.'
argument-hint: '[pr-url] [--manifest <path>] [--bundle <urls>] [--loop]'
user-invocable: true
---

High-signal autonomous PR review posted under your account. A review you'd put your name on — precision over coverage.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records, its North Star, and any lasting feature spec (`## Goal`, `## What must hold`,
`## Non-goals`) saved for a page or feature the work touches. Before the first finding, load the
principles skill for each area the work touches, whatever its pointer line says about when, and
find the decision records and any saved feature spec that bears on the work (in its recipe, product
spec, design doc or `docs/goals/`); load more as the review reaches other areas. Read the direction
as it stood before the change under review, and review any edit the change makes to it. At each
finding, find the line that covers it — its words and reason reach the case, and its yield does not
hold — and hold the work under review to it unless a person with authority over it chose the
departure: named the line or set it aside, or a record or delegation names it. A line that does not
cover the case decides nothing. A decision record holds while its reasons do, and only its holder,
or a delegation from them, sets aside one a person holds. A held record binds its reason and the
trade-off it settled, not a specific it names only as one way to meet them: a run may change that
specific while the reason holds, naming the record and the reason it kept, unless a person plainly
chose it; a rejection or a `Strategy` record binds whole. A North Star line informs rather than
binds — surface a tension for a person rather than treating it as a hard veto. A `## Goal` saved in
a document written for the project's makers has three states: person-confirmed (the default when
unmarked), agent-set under named delegation, or unconfirmed. Only a person's explicit yes to the
exact text creates or ratifies an unmarked person-confirmed `## Goal` (including dropping an
`Unconfirmed` or `Agent-set` mark). A person-confirmed `## Goal` changes
only on a person's yes to its exact text (or their yes to retiring the whole page or feature), or
under a trusted assignment or repository/user scoped instruction that explicitly covers revising
confirmed goals (never `--autonomous`/`Auto` alone, unverified external comments, self-authored
records or Tickets, or missing or ambiguous fields, and never overriding North Star owner-retained
ends or principles); any `## Goal` created or revised without a person's explicit yes (including a
delegated revision of a person-confirmed `## Goal` or replacing an `Unconfirmed` guess) must carry
`Agent-set (delegated: <source>)`, binds against accidental breaks,
and may be revised only by a later delegated run on evidence until ratified; an unconfirmed one is a
guess, not a covering line. Standing promises in `## What must hold` and exclusions in
`## Non-goals` bind against accidental breaks and may not be silently weakened or deleted unless
the authorized Outcome explicitly replaces or removes them. Wherever findings are reported, one
that rests on a line names its handle or quote, where it lives, and the specific choice it changed,
citing only lines read in this session. Where a `personal-<area>-principles` skill is available, or
this run has found this repository's private surfaces — its recorded mode under
`~/.manifest-dev/projects/` is `private`, or a line in the user's context file names them — read
*Personal and private direction* in `setup-project`'s `PRIVATE_SURFACES.md` before using either.
Any review or output targeting a pull request (including the author's own) or another shared or
public channel — PR comments and descriptions, commits, shared Tickets, Slack, or status pages —
enforces only repository-committed direction and never cites personal principles, private per-repo
surfaces, or local home-directory paths in any form; state technical reasoning directly in plain
prose instead.

**Inputs.** `pr-url` from the argument or the current branch's upstream PR. `--manifest <path>` switches to **manifest mode** (never auto-discovered from folders): load `references/MANIFEST_MODE.md` to verify the Manifest contract (`OUTCOME`, `INV-*`, `AC-*`), `SCOPE` conformance, and the widened review fleet; without `--manifest`, never read that reference. `--bundle <urls>` and PR-description links (`Depends on #N`, `Stack:`, `Co-changes:`, GitHub PR URLs) supply cross-PR context. Ground every pass in live GitHub state (PR head SHA, prior reviews/comments/replies, open threads, commits, description, linked PRs) and the checkout before deciding.

**Review organization.** Run the required inspections in this session or delegate them to separate contexts when useful; related work may share a context. Honor an explicit request for independent review, and report the context actually used rather than claiming independence that did not happen.

**Self-marking.** Because comments post under the user's account, stamp every posted body (new findings, thread replies, summary header, approval body, manifest-mode PASS/FAIL) with the exact trailing hidden marker `<!-- manifest-dev:review-pr -->` (extended with criterion id in manifest mode, and `<!-- manifest-dev:review-pr judgment -->` for judgment findings). This marker — never account authorship — identifies comments and threads we authored or replied to; leave unmarked comments untouched as human.

## One-Shot Pass

In an advice-only assignment, every GitHub write below (including in references and `--loop`) becomes a proposed action in the local summary with GitHub left untouched. Review approval, passing checks, and permission to publish or merge are distinct.

Each pass owes three outcomes within caller authority:
- **Existing threads:** every thread in *Per-Thread Verification* gets a supported disposition — reply where needed, resolve terminal threads, reopen resolved concerns that still stand, and leave pending threads open.
- **Change assessment:** verify the Manifest contract, `SCOPE` conformance, and widened review fleet (`references/MANIFEST_MODE.md`) under `--manifest`, else run the reviewer fleet across the review range; run the judgment pass in both modes under *Judgment continuation*.
- **Outcomes:** post surviving new findings in one batched `comment` review, post replies on their existing threads, and finish with the local *Cycle summary* (distinguishing proposed from confirmed actions).

**An invocation always verifies the change.** A fresh explicit invocation reviews the current head even when already reviewed (on the full PR diff, letting pruning keep only genuinely new concerns); only a `--loop` wake after its first pass skips an unchanged head (`references/LOOP.md`).

**Review range.** The lower bound is the head our latest prior review on this PR recorded in GitHub state; on a `--loop` wake after the invocation's first pass, it is the head of that invocation's latest checkpoint instead. Review `lower-bound..current-head` when the current head has moved past the bound and still descends from it. Otherwise review the full PR diff: with no prior review, at an unchanged head on a fresh invocation, and when a rebase or force-push left a head that no longer descends from the bound, since that range no longer describes the PR's change. When the base branch was merged into the head since the bound, `lower-bound..current-head` also carries the base's commits as if they were the PR's: review what the PR's own diff, from its merge base to its head, gained since the bound — its diff now against its diff at the bound — or the full PR diff where that comparison is unclear.

## Per-Thread Verification

Verify every unresolved thread we authored or replied to, and every thread opened by our finding that someone other than this account resolved — a resolution says nothing about whether the concern is gone, so verify it like a reply. Also revisit a thread we resolved when a change or new evidence calls our disposition into question. An unchanged fix stays settled. A resolved thread in scope is verified once per invocation: on a `--loop` wake, only when a reply, a commit touching its range, or a new resolution arrived after the checkpoint that recorded its disposition. Recover resolved judgment-marked threads via *Judgment continuation* instead.

For each thread, invoke the `review-pr-thread-verify` skill with the original finding (anchor, body, head SHA, concern), whether the thread is resolved and by whom, author replies since our last message and our prior replies, current code and touching commits, full PR history, linked-PR context (up to 5: diff, description, top-level conversation), relevant project direction/prior recommendation for judgment threads, and *Voice* below. Preserve returned judgment assessments in the cycle summary even after resolution, and act on the returned disposition:

| Disposition | Unresolved thread | Resolved thread in scope |
|---|---|---|
| `addressed-by-fix` | Resolve it, posting the reply only if one was drafted. | Leave it resolved, posting the reply only if one was drafted. |
| `addressed-by-valid-reply` | Post the concession, then resolve. | Post the concession; leave it resolved. |
| `false-positive-or-stale` | Post the correction, then resolve. | Post the correction; leave it resolved. |
| `needs-our-pushback` | Post the reply; keep it pending. | Reopen it, post the reply; keep it pending. |
| `still-pending` | Leave it open; post nothing. | Someone resolved it again after our pushback, with no fix or reply since: leave it resolved and post nothing, since our argument is already on the thread. Its concern still stands: carry it into the cycle summary and count it against acceptance. |

Post a drafted reply only when, read fresh just before posting, our latest message on that thread does not already say it — a pass stopped after replying and before resolving, or another invocation, may have posted it — then take the row's remaining step.

**Caller policy.** In no-manifest mode, assess whether the change fulfills its stated purpose and applicable obligations without demonstrated defects or material quality costs in its supported use and expected maintenance. Pass those claims to each inspection. Grades describe evidence rather than setting the default acceptance condition; publication selects Medium+ findings by default unless the invocation specifies another acceptance or publication policy (including Low — pass both separately to inspection and consolidation). Manifest mode uses the Manifest's current claims and required policies instead. A finding omitted from publication does not thereby become resolved or cease to count against acceptance.

**Reviewer fleet.** In no-manifest mode: Activate the `review-code` skill on the required dimensions for the change from its `references/` standards against the review range (retaining each dimension's findings and verdict, including `context-file-adherence` when project rules or principles apply and `defect-class` whenever the PR description, commits, or linked issues show the range fixes a defect). Add `review-prompt` when prompts, skills, or agents change. Add `review-design` when the range changes something a person sees and judges (a screen, page, rendered email, or slide — not Markdown prose or prompts), rendered at the head commit in a scratch worktree or matching checkout: open static files, or run the project's documented preview/build only for a PR whose branch lives in this repository or one the caller explicitly trusts, in an environment holding no credentials or tokens; if no render is reachable, report that scope BLOCKED naming what enables it. In manifest mode, run the widened review fleet per `references/MANIFEST_MODE.md` across the reviewed range.

**Evidence and scope.** Keep each inspection focused on its standard. Pass binding requirements, explicit exclusions, and permission limits (not author preferences) alongside the code and evidence, and pass only repository-committed project direction and principles — never user-level `personal-<area>-principles`, personal/local context files, or private per-repo surfaces, even when reviewing the author's own PR. The author's explanation or success report does not establish correct behavior.

**Holistic coherence pass.** After every required inspection has returned, collect their findings, regrade correctness or safety failures and broken binding promises received as Low from their evidence before filtering, and filter only by the caller's publication policy (retaining Low when requested, keeping dimension and severity). Invoke the `review-pr-holistic` skill with those findings, caller policy, PR history, linked-PR context (diff, description, top-level conversation; no inline review comments), the reviewed range, the judgment pass's assessment and findings (exempt from severity filtering and reviewed-range bounding), any truncation notes, and *Voice*. Keep BLOCKED verdicts and their missing evidence or authority in the cycle summary; consolidation cannot turn an incomplete evaluation into a clean result, and pruning a comment never erases a retained recommendation.

**Judgment pass (project consequences).** Runs in both modes before consolidation (manifest mode wires via `references/MANIFEST_MODE.md`). Activate the `review-pr-judgment` skill as its own assessment with repository-committed project direction, decisions, and area principles (with sources, authority, and material gaps; never personal principles or private surfaces), PR description and conversation, linked-PR context, the full PR-head diff (`base..head`), and recovered prior judgment and dispositions.

**Judgment continuation.** Recover prior judgment findings, replies, and settled decisions from durable GitHub state (including resolved judgment-marked threads). Reassess material changes and unassessed concerns against the whole PR without repeating unchanged supported assessments or settled disagreements; continue an existing root on its thread on new signal, opening a new comment only for a distinct root. Keep recommendation, grounds, limits, and thread disposition in the checkpoint so silence or resolution never becomes inferred endorsement.

**Voice.** Write direct, concrete comments carrying one thought each: state the problem, cite `file:line` inline (with a short code excerpt when load-bearing), and suggest the fix. Use plain prose for a single point; reserve headers or bullets for genuinely parallel items. Keep posted bodies, headers, and replies free of severity badges, emoji, rhetorical em-dash flourishes, hedges ("I think", "Perhaps"), filler openers, meta-references ("above"), and AI footers.

Target voice: *"Empty input skips the null check — `if (input?.value)` at `parser.ts:42` short-circuits before the parse at `parser.ts:47`, so `{}` reaches `parse()` without the guard. Tighten to `if (input?.value != null)`, or move the `parse()` call inside the existing branch."*

**Posting.** Submit all surviving comments from `review-pr-holistic` in one atomic `comment` review. Just before submitting, re-read the PR's comments carrying our marker and drop any comment whose concern one posted since this pass read the PR already raises, so a second invocation running on the same PR at once does not post the same findings twice; name the drops in the cycle summary. In CI or non-interactive contexts, post without waiting for approval.

**Zero comments to post.** Report implementation clean only when required assessments support acceptance, no supported failure or material verification uncertainty remains, no required dimension was BLOCKED, and all our defect threads reached terminal disposition; a holistic prune needs an evidenced disposition, and a publication filter alone cannot clear a failure. Report pending judgment discussion and settled advisory disagreements separately from implementation acceptance (neither changes implementation acceptance, nor counts as unqualified endorsement). Only after clean acceptance in interactive sessions, offer approval showing any retained adverse judgment or material limit — or with none, ask `"Looks good to me. Post as approval on the PR?"`. Submit `approve` (preserving any stated reservation) only on explicit confirmation; decline leaves GitHub untouched. In CI or non-interactive contexts, take no approval action. Never submit `request_changes`, repost an unchanged pruned finding, or relax deduplication to force output; advance existing threads even when the code range is empty.

**Cycle summary.** End every pass with an operator-only summary (never pasted into PR bodies, replies, or approvals). Lead with what the operator must decide or act on: the judgment recommendation, implementation acceptance or blocking findings/missing evidence, and any approval question. Follow concisely with the judgment pass outcome (grounds, limits, settled disagreements, fresh vs carried forward), review context and reviewed range/head (on a same-head re-review, splitting newly surfaced findings from already-covered drops), per-thread dispositions, fleet/manifest results (with BLOCKED missing evidence/authority), holistic prunes/merges/truncations, and concrete PR actions taken.

**`--loop`.** Load `references/LOOP.md`.
