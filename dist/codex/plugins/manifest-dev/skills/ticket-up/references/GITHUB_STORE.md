# GitHub Issues venue

Renders the ticket convention onto GitHub Issues. Use whatever GitHub access the session has — `gh` CLI, the GitHub API, or GitHub MCP tools; the mapping is the contract, the client is incidental. Confirm the target repository before creating anything.

## Mapping

| Convention | GitHub realization |
|---|---|
| Store | The repository's issues, grouped under one **tracking issue** per effort |
| Front file | The tracking issue's body: destination, priority override, context pointers, and a person's `Paused:` line when they set one. Automation never edits this body, since an edit replaces the whole of it and would drop a line a person added meanwhile: what automation writes here goes in its own marked comments below. No ticket list — GitHub's own child list is the grouping, and it stays current with nobody editing it |
| Coordination record | One marked comment per outcome assignment on the tracking issue, following `../../orchestrate/references/OUTCOME.md` → *The coordination record*. Use its comment ID for direct reads and update in place. Mark an ended assignment ended in its own comment; the ended comment and closed source issues remain the archive |
| Orchestrator's pause | One comment on the tracking issue per cause, carrying `<!-- manifest-dev-orchestrate-pause: <cause> -->` — `<cause>` its cause key (`AUTOMATED_EXECUTION.md` → *Transitions*) — written by the automation identity: the cause and the orchestrator's ID. Edited in place, and deleted when that cause is fixed (*Transitions*, row *Lift a pause*); the effort stays paused while any stands. Where two carry the same marker, cause included, `AUTOMATED_EXECUTION.md` → *The attempt record* says which decides |
| Status page link | One comment on the tracking issue carrying `<!-- manifest-dev-orchestrate-status-page -->` and a `Status page: <link>` line, written by the automation identity and edited in place. Where two exist, the same rule decides |
| Ticket | An issue; the full ticket anatomy is the issue body |
| Effort membership | The native **sub-issue** relation, with the effort's tracking issue as the parent |
| Effort | An `effort:<slug>` label, on every ticket and on its tracking issue — same slug the files venue would use for the directory name |
| Kind | Labels `shaped` / `question` on tickets; the tracking issue carries `effort` (create any that are absent) |
| Auto grant | An `auto` label on the ticket (create it when absent), plus one comment carrying `<!-- manifest-dev-auto-grant -->` that names the grantor — the person, or `orchestrate --autonomous` — and when. A decision to withhold a grant is recorded in the same comment, with its reason; a grant `orchestrate` asks a person for is recorded as a withhold naming that person as asked, written before it asks, and the person's answer edits that same comment. Where two such comments exist, `AUTOMATED_EXECUTION.md` → *The attempt record* says which decides. The label is the grant, and no label means ungranted. Whether the label and the comment count by who set them is `AUTOMATED_EXECUTION.md` → *The automation identity*'s rule, which this venue reads as follows: whoever set the label is the `actor` of the last `labeled` event whose label is `auto` in the issue's label events (`gh api --paginate repos/<owner>/<repo>/issues/<n>/events`), and a person's authority to grant is read as *Author's write access* reads it. The label remains durable authority; runners do not pulse it to trigger retries. A person withdraws a grant by removing the label, and a person's decline removes it too; the comment stays, so `orchestrate` can see the ticket was already judged |
| Author's write access | The issue author's permission on the repository (`gh api repos/<owner>/<repo>/collaborators/<login>/permission`): `admin`, `maintain` or `write` passes. Triage cannot write, so it does not pass |
| Type | A `type:<slug>` label on the ticket, from the store's type vocabulary (create the label when absent). At most one per issue. A ticket carrying no type gets no such label, and a query selecting on type passes it over |
| Depends on | A `Depends on: #N` line in the body of the **blocked** issue, plus a native blocked-by relation where the repo has them. Not sub-issues — an issue has one parent, and membership holds it |
| Revisit when | A `Revisit when: <condition> — read <where>` line in the body of a deferred issue, next to its `Depends on:` line when it has one. No label: the condition is read at its source, never cached as issue state. A picker reads it there; selection never edits the line; an assigned change needs explicit authority |
| Claimed | Assignee; in default (`venue`) claim mode, unassigned and open means takeable, the configured automation assignee is a claim held by automation, and any other assignee is a claim held by a person. Under `Automation claims: attempt-record-only`, any assignee (including a shared account) is a human pause, unattended actions leave assignees untouched, and automation ownership lives in the deciding attempt record (`AUTOMATED_EXECUTION.md` → *Transitions*). What each claim state lets an actor do is in `AUTOMATED_EXECUTION.md` → *Transitions*. The run facts in the attempt record, not the assignee, say whether a run is live |
| Attempt record | One comment carrying `<!-- manifest-dev-run-ticket-attempt -->`, written by the automation identity and edited in place. Its author is the REST comment's `user`; its last editor is the GraphQL comment's `editor` (`gh api graphql`), empty when nobody edited it after its author. A comment holds about 65,536 characters; a Manifest that does not fit continues in a comment carrying `<!-- manifest-dev-run-ticket-manifest -->` |
| Completion record | One comment carrying `<!-- manifest-dev-run-ticket-completion -->`, written by the automation identity and edited in place, verified by the same REST `user` and GraphQL `editor` check as *Attempt record* |
| Answer record | One comment per answer carrying `<!-- manifest-dev-person-answer -->`, written by the automation identity and never edited, verified by the same REST `user` and GraphQL `editor` check as *Attempt record*; `orchestrate` never writes an answer into the issue body |
| Landing | `gh pr merge <number> --match-head-commit <sha>` with the repository's merge method, so a head that moved is refused; then read the pull request back and confirm it is merged |
| Up-to-date branches or merge queue | The target branch's protection requires branches to be up to date (`required_status_checks.strict`), or a ruleset routes merges through a merge queue. Either closes the race between two orchestrators landing on one branch |
| Done / roll-off | After required work is merged or otherwise landed, close the issue after writing the close line naming the run ID (and landing reference or close mode) in the completion record, and remove the automation assignee, never a person's (under `Automation claims: attempt-record-only`, leave assignees untouched). Nothing to delete anywhere: a closed child stays in the tracking issue's list as progress, and `is:open` queries stop returning it. To verify a closed Question Ticket's settlement provenance on GitHub (where triage can close and reopen issues without write access), read `gh api --paginate repos/<owner>/<repo>/issues/<n>/events`: a granted close via row *Close* requires the latest `closed` event's `actor` to be the automation identity with no subsequent `reopened` event, and a trusted answer record requires no `reopened` event after that comment's timestamp. Under `Automation claims: attempt-record-only` (unless store config records a dedicated non-human automation account), a granted close via row *Close* additionally requires a trusted close line naming the current run ID (or, for legacy records, written at or after that run's start time per `AUTOMATED_EXECUTION.md` → *The attempt record*) in the completion record, so a maintainer closing an issue in the UI never reads as a settled row-*Close* answer |
| Escalation mark | An `escalated` label on the ticket (create it when absent) — the label, not an assignee, is what holds automation off once an attempt has handed the work to a person. Whoever clears it (*Transitions*, row *Clear the mark*) removes the `escalated` label and any automation assignee (under `Automation claims: attempt-record-only`, leaves assignees untouched); no run removes it on its own |
| Escalated attempt | Add the handoff comment carrying `<!-- manifest-dev-run-ticket-escalated -->` (naming the run ID this escalation ends), apply the `escalated` label, leave `auto` unchanged, and remove the automation assignee — never a person's (under `Automation claims: attempt-record-only`, leave assignees untouched) — so the issue is takeable again and a picker ranks it with everything else. A later escalation updates that same comment rather than adding another. |
| Ticket context | Everything the issue carries beyond its body: its comments, including attempt and handoff records; linked pull requests; and its labels and assignee. A picker reads these as part of the Ticket rather than reading the body alone |
| Priority | Derived by the convention's rule, or the store's stated override — stored only for scopes explicitly enabled in store config under `RANKED_BACKLOG.md` |
| Ready | Read from the assignee, the deciding attempt record (under `Automation claims: attempt-record-only`), the `Depends on:` and `Revisit when:` lines, the `escalated` label, the `auto` label and the author's write access, as `AUTOMATED_EXECUTION.md` → *Transitions* defines *Ready* and *Dispatchable* (verifying the `auto` label's events and grant-decision comment under *Auto grant*) |
| Tidy pass | Re-groom: close stragglers, unassign stale claims, surface `escalated` issues whose blocker looks resolved rather than unlabelling them — clearing that label belongs to the continuation step that records what changed — refresh the tracking issue's destination and pointers |

The label earns its place next to the parent relation by answering a different question. Reading membership off the parent means already knowing which tracking issue to open; one open-issues query comes back with labels attached to every ticket, which names every effort in play from a cold start. The tracking issue carries both labels for the same reason they are two labels: `effort:<slug>` says which effort, `effort` says this is the front file rather than a ticket — so one query returns the group and can still tell its parts apart.

## Ranked backlog only

`RANKED_BACKLOG.md` maps the separate tracking comment and `rank:provisional`
label for configured scopes. For the notice protocol and the one-command
publisher, see its *GitHub publication* section. Neither is a required mapping row.

## Emitting

1. Create the ticket issues first, then the tracking issue, then attach each ticket to it as a sub-issue — the relations need real numbers.
2. Issue bodies are the same self-sufficient prose as the files venue — a GitHub reader gets no manifest-dev context either.
3. On the first run against a repo, show the operations about to be performed (issues, labels, tracking issue, sub-issue links) and get a confirm before creating — issues are outward-facing and noisy to undo.

Record the venue in `tickets/store-config.md`, naming GitHub and the repository, so `next-ticket`
and later runs read the same store without re-asking.

For unattended execution, also record the stable GitHub automation identity — the account
unattended runs write as — and a human escalation recipient in the same config. In default (`venue`)
claim mode, the two must be distinguishable and automation claims with that assignee. Where
automation shares a GitHub account with a human or assignees stay human-only, add
`Automation claims: attempt-record-only`: unattended runs leave assignees untouched and any
assignee pauses unattended work (`AUTOMATED_EXECUTION.md` → *The automation identity*). `run-ticket`
prefers a person named by the Ticket, then this project contact, then the initiating human; it
never invents a mention. Read `AUTOMATED_EXECUTION.md` for the records, the identity rule and the
landing procedure.
