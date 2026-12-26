# Post-read handoff and records (`audit-customer-anxiety`)

Post-read follow-up offers and rejection-record rules for after `figure-out`'s read has been
presented to the person. Execute neither offer until the person chooses — or, with no person to
answer (such as another workflow
running this skill), list applicable offers in the result and invoke `ticket-up` or `define` only
after the read returns and only where that caller's assignment explicitly authorizes it; any other
post-read action belongs to the caller after this skill returns.

## Follow-up offers

When a project or codebase is in reach, offer two next steps:
- **Tickets (`ticket-up` skill):** turn selected findings into Tickets — self-contained work items
  in the project's tracker or files, each carrying what its fix could cost the aim and the number
  that would show its gain:
  - Shaped Tickets recorded as debt (issues found and not yet fixed) for safe trust, copy, or
    clarity fixes;
  - ungranted Question Tickets (open questions waiting on a human decision, with no unattended Auto
    grant) for product-shape, pricing, deal, direction, or ruling calls.
- **In-place fixes (`define` skill):** fix selected safe findings in place through the `define`
  skill.

On a live-sources-only audit with no repository in reach, stop at the read unless the person names
a tracker for Tickets.

## Recording an outright rejection

Where the person rejects a proposed change outright — they do not want it, not only not now —
record it in the audited project under its decision-record conventions, so the next audit does not
propose it again: its title opening `Rejected:`, them as decider, the date, what they rejected,
their reason in their own words or that they gave none, and when to revisit it where they said. For
a rejection at this stage, show them that exact record and write it on their yes; one given in the
request that started the audit is that yes given in advance, so write it and show its text in the
result. With no repository in reach, no writable branch, a `--no-docs` the person passed
themselves, an out-of-repo `no-repo-writes` mode under `~/.manifest-dev/projects/<repo-key>/mode.md`
(resolved via `setup-project`'s `PRIVATE_SURFACES.md`), or no yes to a record offered at this
stage, name the record with its exact text in the result instead; in `private` mode, write an
accepted rejection record under `~/.manifest-dev/projects/<repo-key>/docs/adr/` rather than inside
the repository.
