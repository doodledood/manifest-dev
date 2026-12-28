# Resume a recorded Manifest

A fresh runner resumes the recorded work against the same gates under
`../../ticket-up/references/AUTOMATED_EXECUTION.md` → *Recovery boundary*; a new session alone does
not erase valid evidence, settled reviews or supported finding dispositions.

Validate the recorded Manifest against the current slim schema first: it
must declare an `Outcome` in `## 1. Intent` and `Authority:` plus `Judgment gate.` /
`Deterministic gate.` on every gate, and must not use retired pre-slim legacy structure (`## 2.
Initial Approach`, `## 4. Process Guidance` / `PG-*`, the retired verbatim `INV-G1` scope-ceiling
wall `"The change stops at what this Manifest authorized"` — compact plain-language scope-ceiling
invariants may still use `INV-G1`/`INV-*` IDs — or retired `verify:`/`phase:` fields).

- **It passes:** write it to a local file where define keeps Manifests and invoke `do` with that path,
  giving it the progress record and any continuation context.
- **It is missing required fields or uses retired legacy structure:** do not pass it to `do` —
  regenerate a fresh slim Manifest through `define` from the Ticket's durable prose anatomy, preserved
  progress, and settled decisions, updating the attempt record before invoking `do`.
- **Where the record names the Manifest by path instead,** as a file store's does, use the file at that
  path when it exists on this machine, after the same check, and otherwise recover its content from
  durable records before defining the work again.

Preserve the existing agreement and decision authority when recovery requires redefinition.
