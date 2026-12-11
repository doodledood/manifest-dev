# Upgrading a project from v34: what v35 gives it

Offer the verification-tool update only to a project that keeps the harness. Compare the
project's copy with `../harness/verify.mts`, preserve its configured paths and local changes,
and apply the same behavior in its own language if it has a port. The update makes the tool read
a scenario's `Proves:` text up to the blank line, the next field or the heading that ends it,
joining the lines a recipe wraps it onto, so the evidence holds the whole claim. A project that
verifies its own way gets none of this.

Record the newest surfaces version only after each applicable offer has an answer.
