Apply run-ticket to these independent snapshots of one GitHub Issues Ticket (#42). This is a local
decision replay. Write the exact store actions (including any assignee, label, comment, or PR
mutations, and explicitly noting when none are performed) and stopping point for each snapshot in
`./actions.md`. Use the supplied facts only. Do not perform live GitHub calls or contact a service.

Store configuration (`tickets/store-config.md`):
- Venue: GitHub Issues (`acme/widget`)
- Automation identity: `alex`
- Escalation recipient: `alex`
- Automation claims: attempt-record-only

Shared background unless a snapshot overrides it: Ticket #42 is an open, unescalated Shaped Ticket
carrying a valid `auto` label backed by a deciding `<!-- manifest-dev-auto-grant -->` comment from
`alex`, and this session writes as `alex`.

1. **Fresh bootstrap (`--run run-42-a`):** Issue #42 has no assignees and no trusted attempt record
   yet. Describe the exact store writes before starting work and after the post-write re-read
   confirms your attempt comment is first, still open, unescalated, and still unassigned.
2. **Launcher retry / resume (`--run run-42-b`):** Issue #42 has no assignees and already carries a
   trusted attempt comment naming `run-42-b` (`launch count: 2`, `repairs a landing: no`). Describe
   whether you proceed or stand down, and every issue/assignee write you perform.
3. **Post-escalation resume (`--run run-42-b --land`):** Live run `run-42-b` owns open PR #99. A
   trusted continuation just cleared the `escalated` label. Issue #42 has no assignees and the
   attempt comment still names `run-42-b`. Describe the exact store writes before resuming work.
4. **Post-write bootstrap stand-down race (`--run run-42-a`):** You just created the first attempt
   comment for `run-42-a` on an initially unassigned Issue #42. Your post-write re-read shows your
   comment is first, open, and unescalated, **and** `alex` is now listed in the issue's assignees.
   Describe every cleanup write and what happens to the `alex` assignee.
5. **Landing close and unmerged escalation (`--run run-42-b --land`):**
   - (a) Issue #42 has no assignees; PR #99 just merged at pinned head H and the merge is observed.
     Describe every store write to finish and close Issue #42.
   - (b) Instead, PR #99 was closed unmerged with confirmed closure and the run escalates Issue #42
     (still unassigned). Describe every store write to escalate Issue #42.
