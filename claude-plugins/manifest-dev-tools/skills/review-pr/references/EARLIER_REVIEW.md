# We have been on this pull request before

What a pass owes when the pull request already carries a comment, reply or review with our marker, or on
a `--loop` wake: which part of the change to review, what becomes of each thread, and what stays of our
earlier judgment.

**Review range.** The lower bound is the head our latest prior review on this PR recorded in GitHub state; on a `--loop` wake after the invocation's first pass, it is the head of that invocation's latest checkpoint instead. Review `lower-bound..current-head` when the current head has moved past the bound and still descends from it. Otherwise review the full PR diff: with no prior review, at an unchanged head on a fresh invocation, and when a rebase or force-push left a head that no longer descends from the bound, since that range no longer describes the PR's change. When the base branch was merged into the head since the bound, `lower-bound..current-head` also carries the base's commits as if they were the PR's: review what the PR's own diff, from its merge base to its head, gained since the bound — its diff now against its diff at the bound — or the full PR diff where that comparison is unclear.

## Every thread gets a supported disposition

Reply where needed, resolve terminal threads, reopen resolved concerns that still stand, and leave
pending threads open. Advance threads even when the code range is empty.

Verify every unresolved thread we authored or replied to, and every thread opened by our finding that someone other than this account resolved — a resolution says nothing about whether the concern is gone, so verify it like a reply. Also revisit a thread we resolved when a change or new evidence calls our disposition into question. An unchanged fix stays settled. A resolved thread in scope is verified once per invocation: on a `--loop` wake, only when a reply, a commit touching its range, or a new resolution arrived after the checkpoint that recorded its disposition. Recover resolved judgment-marked threads via *Judgment continuation* instead.

For each thread, invoke the `review-pr-thread-verify` skill with the original finding (anchor, body, head SHA, concern), whether the thread is resolved and by whom, author replies since our last message and our prior replies, current code and touching commits, full PR history, linked-PR context (up to 5: diff, description, top-level conversation), relevant project direction/prior recommendation for judgment threads, and `SKILL.md`'s *Voice*. Preserve returned judgment assessments in the cycle summary even after resolution, and act on the returned disposition:

| Disposition | Unresolved thread | Resolved thread in scope |
|---|---|---|
| `addressed-by-fix` | Resolve it, posting the reply only if one was drafted. | Leave it resolved, posting the reply only if one was drafted. |
| `addressed-by-valid-reply` | Post the concession, then resolve. | Post the concession; leave it resolved. |
| `false-positive-or-stale` | Post the correction, then resolve. | Post the correction; leave it resolved. |
| `needs-our-pushback` | Post the reply; keep it pending. | Reopen it, post the reply; keep it pending. |
| `still-pending` | Leave it open; post nothing. | Someone resolved it again after our pushback, with no fix or reply since: leave it resolved and post nothing, since our argument is already on the thread. Its concern still stands: carry it into the cycle summary and count it against acceptance. |

Post a drafted reply only when, read fresh just before posting, our latest message on that thread does not already say it — a pass stopped after replying and before resolving, or another invocation, may have posted it — then take the row's remaining step.

**Judgment continuation.** Recover prior judgment findings, replies, and settled decisions from durable GitHub state (including resolved judgment-marked threads). Reassess material changes and unassessed concerns against the whole PR without repeating unchanged supported assessments or settled disagreements; continue an existing root on its thread on new signal, opening a new comment only for a distinct root. Keep recommendation, grounds, limits, and thread disposition in the checkpoint so silence or resolution never becomes inferred endorsement.
