# /do: execution logging

The execution log is what lets a run survive context loss and lets a later session audit it.
Execution history lives here, never in the Manifest, which stays the acceptance contract.

## Path

Use the path `SKILL.md` names, resolved before execution starts and surfaced at once. Create the
directory (`~` = `$HOME` / `%USERPROFILE%`), and fall back to a writable temp path only when the
home directory is not writable. The first line is a title naming the Manifest's topic, and the
next names the repository it is about — its remote URL, or its path when it has none — so a later
session's recall can match logs by repository and topic.

When a caller supplies a journal path other than the one `SKILL.md` names (for example, the
default `/babysit-pr` journal), that caller-supplied journal *is* the log, and the run's record goes nowhere else. Append one line to
the path `SKILL.md` names pointing to that journal, so a launch on this Manifest without the
caller — after compaction, in a new session, or resuming an escalation — opens that path, follows
its newest pointer, and keeps that journal as its log: it reads it and appends there. When the caller reinvokes `/do` on it for
a new run, append a `Run initialized` boundary. A supplied path that is the one `SKILL.md` names, such as the log an escalation
report named, is that log itself: keep it, and write no pointer. Recheck the applicability of prior evidence
against the current criteria and subject before carrying it forward. Preserve supported finding
dispositions and verified repairs; a new invocation alone does not erase them.

## Discipline

Append only; correct an old entry with a new one. Begin each entry with the time it is written,
read from the clock by the command that writes it. Read the log before deciding a retry in a
resumed run, and append after meaningful events, not play-by-play. Credentials, tokens and
personal data never enter it — it outlives the run and travels by path — so record where a secret
lives, never its value.

## What a resumed run needs from it

Record what the finished state will not reconstruct on its own:

- **Decisions** — material autonomous choices with their rationale, each reopened decision
  record first with the reason set aside and what reversing would cost, then each record a person
  holds that the run raised to them, with its case, then each rejection record the run could not
  write, with its exact text, then the user's calls (as
  `SKILL.md` defines them), each with the alternative not taken and what decided it; any
  Appetite revision with its benefit and added complexity.
- **Blockers** — the obligation, the evidence, the intervention needed, and whether it cleared.
- **Departures** — from the Initial Approach, the Deliverable order or a Process Guidance item,
  and why.
- **Dead ends** — fixes tried and reverted, approaches rejected that left no commit; group repairs by their underlying promise and its accepted source, with each attempt and outcome, so new finding IDs or commit wording do not reset the premise history.
- **Outcome and gate state** — assessed criteria, as the Manifest hash that *A changed Manifest*
  below names, and subject, verdicts and their evidence, staleness, and
  whether each judgment gate has taken its full look under its current criteria, and for each
  look-again gate carrying a single fresh full look, its latch state per required fresh-look
  evaluation (per dimension on a multi-dimension gate, or per gate for a single reviewer) — not yet
  taken, fresh look taken with repairs open, or fresh look and repair checks settled on head `<SHA>`
  — so a resumed run after compaction retries only missing evaluations, finishes open fresh-look
  repairs, or treats the gate as settled without launching another fresh look. Only a completed
  fresh full look (`PASS` or `FAIL`) spends that evaluation's latch (`BLOCKED` or aborted runs leave
  only its own latch `not yet taken`); append `fresh look taken with repairs open` with its findings
  after `FAIL` and before starting any repair edit or commit, or `fresh look and repair checks
  settled on head <SHA>` on `PASS` with no open findings, and record the gate settled on head
  `<SHA>` only once every required evaluation has completed and all open fresh-look findings are
  repaired and repair-checked. Identify relevant local work and external
  observations as well as the repository head. Keep the findings, their dispositions and support,
  and which repairs are verified, so a resumed run can determine what evidence still applies and
  what each continued evaluation must check.
- **Amendments** — what changed, the source authority, why a working revision better served the unchanged Outcome and hard requirements, and which evidence it invalidated.
- **Met on the way** — each pre-existing issue and below-bar finding met, where it came from, and
  whether it was fixed, applied, dismissed with the reason, or left — a first full look's below-bar
  Low, or a continued look's below-bar finding; and each gigantic issue with why it is a project of
  its own.
- **Operational steps** — retriggers, waits and environment actions.

## The closing line

The append that records how the run ended, on whichever path, ends with one line of what the run
cost, so cuts to review cost can be judged from real runs:

`Cost: wall <total> = build <t> + reviews and repairs <t> + checks and waits <t>; reviewer agents
started <n>; findings by pass: <gate> <first|continued|fresh> H<n> M<n> L<n>, …`

- **Wall time** runs from the log's first entry for this run to the closing append. Time spent
  running the project's checks — tests, lint, types, build — or waiting on something outside the
  run is checks and waits, wherever it falls; the rest before the first full look is build, and the
  rest from it on is reviews and repairs.
- **Reviewer agents started** counts the separate contexts the run started for reviews; a review
  run inline adds none.
- **Findings by pass** gives one entry per review pass — a gate's first full look, a continued look
  or a fresh look — with the High, Medium and Low counts it returned, the pre-existing issues it
  reported included; a Critical counts as High.

Every number comes from what the run already holds — the entries' times, the commands it ran, the
review reports it read — and the line goes into that same append, with no model turn of its own. A
number the run cannot recover is written `unknown`, never estimated.

## A changed Manifest

`define` rewrites the Manifest in place and the Manifest carries no version, so the log is what
tells a resumed run whether a verdict read the text that stands now. Record with each verdict the
SHA-256 of the Manifest file it was assessed against. Before invoking `define`, append an
`Amendment pending` entry carrying the current hash and the change asked of `define` with its
evidence, as passed to it; after re-reading the result, close it with
the new hash, the gates whose criteria — their text and every Manifest section their claim
reads — changed, and any look-again gates whose single fresh look has already run (whether repairs
are open or settled) and whose subject a work-adding amendment extended (resetting their fresh-look
latch to `not yet taken` for the new work). Record the same latch reset when an external Manifest
edit adds work extending a look-again gate's subject. On resume, hash the Manifest. A verdict carrying the current hash assessed the
current criteria; one carrying an older hash did too only where closed amendments lead from its
hash to the current one without changing that gate's criteria, or a copy of the Manifest it read
shows them unchanged, and is otherwise unverified. A
pending entry left open means its amendment may not have landed. When the Manifest still hashes to
the entry's hash, it did not: make it again from the entry. Otherwise re-read the Manifest and
confirm the change the entry names is there; where it is not, another write replaced it, and
`SKILL.md` → *Amendments* says how that stands.
