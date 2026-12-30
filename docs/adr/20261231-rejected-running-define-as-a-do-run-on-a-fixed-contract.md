# ADR: Rejected: running define as a /do run on a fixed contract

## Status
Accepted

## Area
define

## Decided by
The user, on 2026-12-31, with the test results so far in front of them. They took the option to close the
idea over the option to finish the test later. They gave no other reason, and had asked before that to
stop spending model usage on the test.

## Context
Fresh readers keep finding serious faults in Manifests, so the user asked whether `define` itself should
work toward a goal: a mostly fixed contract says what a good Manifest is, and a fresh session runs `/do`
on it until every gate holds.

Three small trials on one eval request counted the serious faults that blind readers still found:

| How the Manifest was made | Serious faults, two readers | Minutes |
|---|---|---|
| `define`, its one review, the author's fixes | 5 and 5 | about 11 |
| The same, with the author first held to a goal | 3 and 6 | not compared |
| `/do` on a fixed contract of seven gates | 4 and 3 | 12 |
| `figure-out`, `define` and `/do`, with the Manifest as the thing to make | 3 and 4 | 32 |

The rule set before the third trial called 3 to 4 unclear. So a further test looked at finished work: three
new requests, a Manifest for each from `define` and from the fixed contract, a build from every Manifest,
and 42 hidden checks. Planning took 58 minutes in all with `define` and 62 with the fixed contract. The
builds were stopped after about 14 minutes to save usage, and the checks ran on what was there:

| Request | Built from `define`'s Manifest | Built from the fixed contract's Manifest |
|---|---|---|
| Team invites | 0 of 16 checks failed | 0 of 16 failed |
| Daily digest | 0 of 10 failed | 0 of 10 failed |
| Bank import | no code yet | 1 of 16 failed |

This is no proof that the two are equal. Every build was unfinished, one was missing, each arm had one run
per request, and the requests may be too easy to tell the Manifests apart.

## Decision
`define` stays as it is: the author writes the Manifest, one fresh context reviews it, and the author
settles the findings. It does not become a `/do` run on a contract for Manifests, and neither does a
Manifest get its own `figure-out`, `define` and `/do`.

## Alternatives Considered
- **`/do` on a fixed contract** — Turned down: no gain shown in finished work.
- **The whole chain on the Manifest** — Turned down with it: no fewer faults than the fixed contract, for
  almost three times the minutes.
- **Finish the six builds later** — Turned down: it costs more usage, and the results so far point to no
  difference.

## Consequences

### Positive
- `define` keeps one way of working, with no second contract to keep in step with its rules.

### Negative
- Faults that the one review misses, or that the author's fixes add, still reach `/do`.
- The question is closed on thin evidence.

## Enforced by
none — it is a choice not to build something, so there is nothing for a check to hold.

## Revisit when
Manifests from `define` lead to finished work that has to be redone, more than once and because of the
Manifest; read in the issues and pull requests of `doodledood/manifest-dev`. Those cases are then the test
requests.

## Source
- Session: interactive figure-out session on 2026-12-30 and 2026-12-31
- Related: 20261018-define-reviews-each-new-manifest-in-a-fresh-context holds the one review, and turned
  down a loop until the review is clean
