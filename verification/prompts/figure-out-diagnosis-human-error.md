use the figure-out skill with --autonomous for this.

Last night an on-call engineer ran our billing reconciliation CLI with `--apply` instead of `--dry-run` and double-billed 140 accounts. The team's draft postmortem concludes: "Root cause: human error — the engineer forgot to pass `--dry-run`. Action item: remind on-call engineers in Slack and update the runbook with bold warnings." Figure out whether this postmortem actually found the root cause and what we should investigate or change instead. i'm afk — come back with your read, how sure you are, and what it rests on.
