# Resolve the work store

Read `tickets/store-config.md` first, or the location the project context file names. Reuse
the chosen venue and its reference. When neither exists, ask once and recommend the project's
shared tracker; GitHub Issues is the recommendation when the project has a reachable GitHub
remote and no other tracker is in play. Recommend files only where no shared tracker exists
or nobody else will pick work, and explain that claims do not cross clones, worktrees or
branches. Show the concrete configuration and its destination before recording a new choice.

- **Files:** use `FILE_STORE.md` for the mapping.
- **GitHub Issues:** use `GITHUB_STORE.md` for the mapping.
- **Another tracker:** use the required mapping rows in `GITHUB_STORE.md`, ask what supplies
  each capability, and record that venue reference at `tickets/<venue>-store.md`. An existing
  custom reference is reused. Where it lacks a row `GITHUB_STORE.md` maps — how the store reads
  who set a grant, where an orchestrator's pause and the status-page link go, the answer record,
  how completion and answer record authorship and last-edit provenance are verified, or how
  Question Ticket close and reopen actor provenance is verified — ask what supplies it and add
  that row before any unattended work on the store. The config names
  the venue and reference.

`Ranked backlog:` is optional. Only for a project requesting it, use `RANKED_BACKLOG.md`
for the setting and additional venue capabilities. They never enter the required mapping.

Record shared choices at `tickets/store-config.md`, or the configured location. For unattended
coordination, resolve the stable automation identity, the human escalation recipient, and the claim
mode using the venue's mapping and `AUTOMATED_EXECUTION.md` → *The automation identity*. In default
`venue` claim mode (omitted, or `Automation claims: venue`), the two accounts must be
distinguishable and automation claims with its venue identity. When automation shares an account
with a human or when venue assignees and claims stay human-only, write
`Automation claims: attempt-record-only` as its own line in the store config — never a
required mapping row in a custom venue reference. Where `Automation claims: attempt-record-only` is
paired with a dedicated non-human automation account (distinct from any human account), record that
the automation identity is dedicated on the same config; otherwise unattended work treats it as
shared. Check whether this session can use that identity;
record unavailable access as a prerequisite, not an implied grant. Keep credentials and personal
restrictions in existing private mechanisms.

Resolving configuration creates no Tickets, claims, sessions or operating assignment. A caller
that is authoring Tickets continues with the chosen venue mapping. Before first outward-facing
creation on a venue the project has not used, show the planned Tickets, labels, tracking item and
relations and get confirmation. A configured venue already records its choice; configuration
alone does not authorize a new assignment or its external actions.
