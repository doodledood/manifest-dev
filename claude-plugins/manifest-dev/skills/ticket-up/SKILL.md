---
name: ticket-up
description: 'Author self-sufficient Tickets in the project''s store from a finished Manifest, a direct work request, an open question, or findings from an audit, a review or another Ticket. A Manifest becomes one coherent Shaped Ticket by default; split it by Deliverable only when the caller explicitly wants delegation or parallel pickup. Use when creating Tickets, ticketing up a plan, recording follow-up work, or handing work to a teammate, agent, or later session.'
---

# ticket-up

Leave Tickets that somebody holding nothing else can pick up, carry out and close. How is yours.

## What it is for

A reader starting from the Ticket alone knows why the work exists, whose progress matters and in what
circumstances, what result settles it, the evidence that takes, and whose permission reaches which
action. `ticket-up` is the single Ticket-authoring boundary: every skill that has work to record hands
it here. It takes a finished Manifest; a direct work request; one or more questions that
need separate management; or findings an audit or review hands over, or that a run discovered on a
source Ticket, with their source identified. Without explicit input, use a recent Manifest only when
the conversation already establishes it as the intended source; otherwise ask what should become a
Ticket.

## What fails a Ticket

- **The stranger is stuck.** They may not have manifest-dev. The source is rewritten into the
  convention's anatomy, not excerpted, and carries the assignment, the authority, the alternatives and
  trade-offs, and what is observed versus assumed. Reduced to tasks and checks, an inquiry's answer or
  a Manifest is lost. A gate that names evaluator machinery becomes done prose a stranger can judge.
- **An open question reads as settled.** Preserve it, even when one proposed implementation seems
  obvious.
- **There is nothing to run.** Wherever work splits, each Shaped Ticket is a slice somebody can
  exercise end to end; the convention's *The Ticket unit* says how to cut one, and what to do with a
  boundary somebody required.
- **More Tickets than there are things to manage.** Whatever the input, search the open set first: work
  that an open Ticket already covers goes there. One Ticket is one independently schedulable lifecycle;
  not every Deliverable, question or minor finding is one.
  - **A Manifest becomes one Shaped Ticket for the whole Manifest by default.** Split it into one
    Ticket per Deliverable only when the caller explicitly asks for delegation or parallel pickup.
  - **Question input gets a separate Question Ticket only when the question needs its own lifecycle.**
    A question that the current work can answer, or that merely records an execution choice, stays
    inside the containing Ticket. Related questions managed together become one Question Ticket. An
    explicit request to track or delegate a question establishes that separate lifecycle; a list of
    small questions does not.
  - **Findings** that no open Ticket covers are grouped by cause. A remedy that is still a person's decision goes on a Question Ticket of its own.
- **It raises again what a person turned down.** Before authoring proposed work from any input, check
  the project's decision records. **A rejected proposal stays out:** Leave out work a rejection record
  covers, naming the record. Only a strong case that something material changed since brings it back,
  and only to its person, as `references/FROM_FINDINGS.md` says.
- **A follow-up blurs into its source.** Current-scope work stays on the source Ticket; a blocker to
  its definition of done escalates it. Every emitted follow-up carries the source's effort membership
  unless the finding genuinely belongs elsewhere.
- **Auto stands where nobody entitled gave it**, or where the work still needs a person (*Auto grant*).
- **An edge says what is only a preference.** Encode `Depends on:` only when one Ticket's outcome is
  required to do or judge another; a follow-up that is merely related links to its source without
  blocking on it. Work that waits until
  something holds in the world — a number crossing a line, a release shipping, a date passing —
  carries `Revisit when`: the condition and where a picker can read it, such as a dashboard, a file, a
  release page or a date, since one no picker can read keeps the Ticket in front of the person on every
  pick. Neither stands in for the other, and neither carries a preferred order. A Ticket may carry both
  when each has its own job — for example, a post-ship check-back Question Ticket that structurally
  `Depends on:` its delivery Ticket landing and waits via `Revisit when:` for the observation window
  to mature.

## Auto grant

Before granting or withholding Auto, or recording a grant decision, read
`references/AUTOMATED_EXECUTION.md` → *The automation identity* and *Transitions*: they say whose
grant counts. Who may grant is `references/AUTOMATED_EXECUTION.md` → *Transitions*, row *Grant*.

Apply the convention's Auto criterion: every decision needed for this assignment's completion
is settled or delegated, and the grantor chooses to trust unattended execution. A retained
acceptance keeps Auto off even when direction and implementation decisions are delegated. A person
grants here by authoring the Ticket or by explicitly reviewing and authorizing Auto for it;
`orchestrate --autonomous` invokes this skill for a Ticket an agent wrote — such as debt, follow-up,
doc-upkeep, or commissioned work — and grants only where the criterion above holds. Record the grantor
with the grant, as the venue renders it, so a person can tell an `orchestrate` grant from their own and
withdraw it. A follow-up gets Auto only as that row says. Shaped never implies Auto, and neither does a
type.

## Filing

Resolve the venue from `references/STORE_CONFIG.md`, reusing existing choices, and render the Tickets
through its venue reference. Configuration alone creates no work; this invocation's authoring
assignment supplies the scope. Give each Ticket one type from the store vocabulary when one fits,
otherwise none.

## What loads

Read each when its condition holds, before authoring.

| Reference | Loads when |
|---|---|
| `references/TICKET_CONVENTION.md` | always: the unit, kinds, anatomy, lifecycle and priority every venue preserves |
| `references/DIRECTION.md` | always, unless its block, *The project's direction*, is in your context word for word, from this skill or another. The one meant is the full block, where *a covered call is decided, not asked*; a review skill's is shorter |
| `references/STORE_CONFIG.md`, then the venue reference it names | before rendering, filing or recording a grant |
| `references/FROM_A_MANIFEST.md` | the input is a Manifest |
| `references/FROM_FINDINGS.md` | the input is findings from an audit, a review or a source Ticket; or a Ticket would put a decision to a person, or a decision record covers the proposed work |
| `references/PRODUCT_BET.md` | the input predicts a result to check after release: a signal, where it is read, and by when |
| `references/AUTOMATED_EXECUTION.md` | you grant, withhold or record Auto |
| `references/RANKED_BACKLOG.md` | only where the store config's `Ranked backlog:` line covers this work: before filing, for *Intake* on the saved result, and *Publish with the helper* (`scripts/ranked-backlog.py publish`) for GitHub publication |

## Report

Present what was authored in a short table: ID, title, kind, type, Auto and its grantor, dependencies,
and any `Revisit when` condition, plus where each Ticket landed. In Manifest mode, state whether the
default coherent unit or explicit Deliverable split was used. For findings input, name each source and
which findings were grouped or deduplicated. Name each item left out under a rejection record, with the
record.
