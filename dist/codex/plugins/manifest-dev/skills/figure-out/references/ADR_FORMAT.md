# ADR Format

<!-- Fixed boundary: copying starts below this comment. setup-project reproduces the sentence
     below verbatim in a project's own `docs/adr/CONVENTIONS.md`, under a retitled heading,
     then pauses at the next boundary. Every boundary comment in this file marks where
     copying pauses or resumes, and the comments themselves are dropped from the copy.
     Renaming or rewording the text any boundary comment sits above breaks that copy —
     change the recipe in setup-project/references/INSTALL.md step 2 in the same edit. -->

Architecture Decision Records capture significant decisions with their context, alternatives, and consequences. Based on the MADR (Markdown Any Decision Records) standard.

<!-- Fixed boundary: copying pauses here. The recipe replaces the note below and the
     whole Precedence section with a short paragraph of its own, then resumes at the
     boundary further down. -->

This file is self-contained: it carries both the bar a decision must clear to deserve a record and the mechanics of writing one, so a reader with no tooling installed can follow it end to end.

## Precedence

A project may keep its own copy of these conventions at `docs/adr/CONVENTIONS.md`. **Where that file exists, it governs** — template, field set, naming, status lifecycle, immutability, cross-references, and index format are the project's to set, and a team that has edited them means it. Read it before writing an ADR into that project, and follow it where it differs from this file.

One thing is not the project's to set: **cadence** — when a session raises an ADR and how the offer is made. That is workflow behavior, it lives with the workflow that makes the offer, and a conventions file stating otherwise does not bind it.

<!-- Fixed boundary: copying resumes at the heading below and runs to the end of the file. -->

## When a decision deserves a record

The threshold is **downstream architectural impact** — decisions that shape the system's structure, constrain future options, or would be costly to reverse.

**Worth recording:**

| Source | What to capture |
|--------|----------------|
| **Architecture choices** | Technology, patterns, component structure, integration approach |
| **Trade-off resolutions** | When competing concerns were weighed and one was preferred |
| **Scope decisions with rationale** | Deliberate inclusion/exclusion that shapes the system boundary |
| **Key constraint decisions** | Invariants established from multiple valid options |
| **Approach pivots** | When implementation adjusts architecture based on reality |
| **Rejected proposals** | A person's rejection of a proposal a later run could raise again — work, a spend, a design, a change, whatever its kind, since neither the threshold above nor the table below applies to it: the date, what was rejected, their reason in their own words or that they gave none, and when to revisit where they said; its title opens `Rejected:` |

**Not worth recording:**

| Category | Why not |
|----------|---------|
| **Verification configuration** | Which checks run, and at what bar — not architecture |
| **Ways of working** | Process preferences, not system structure |
| **Mechanical choices** | Obvious implementations with no meaningful alternatives |
| **Defaults nobody weighed** | Chosen without deliberation — no alternatives to record |
| **Bug fixes** | Corrections, not decisions, unless the fix involves an architectural choice |
| **A surface's concrete layout, order or copy** | Cheap to reverse; the principle it serves goes in the project's design document or its interface checks, which hold it while the layout changes. The principle behind a layout stays recordable as a trade-off resolution, and a person's ruling on a new high-level look, and a rejection, are still recorded |

**Decision Test** (when uncertain): *"Would someone joining in six months benefit from knowing WHY this was decided this way?"* If yes, write one. If they would just accept it as obvious, skip it.

## What a record is for

A record gives grounds, not a veto. It keeps the reasons for a choice so that a later session thinks twice before it decides differently; it does not stop that session from deciding differently. A session whose work a record bears on weighs the record's reasons against the case:

- Where the reasons still hold, it follows the record and names the reason that holds. "A record says so" is never the whole reason.
- Where a premise no longer holds, or the case has a need the record did not weigh and that need makes sense, the choice is open again. The session shows the option beside the record's reasons, and never drops an option because a record cuts against it.
- A person can reopen a choice at any time. A run with no person present treats a record by who holds it (see **Decided by** below):
  - A record a person holds is never reopened by that run. A person holds a record whose `Decided by` names a person as the one who decided, a record of a person's rejection, a `Strategy` record (see **Area** below), since other decisions derive from it, and a record whose `Decided by` is missing or does not plainly say that an agent decided with no person's review; a choice an agent made under a person's delegation is the agent's (see **Decided by** below). The run follows such a record. Only on a strong case that something material changed since — a premise the record states no longer holds, or evidence it could not weigh, such as a change that adds another guard or exception to keep its decision working — does it raise the record to the person who holds it, as a decision for them, citing the record and giving its reasoning. An assignment that explicitly delegates that decision is the one exception; general leave to reopen records delegates no decision a person holds. Recording a ruling the person gives in the assignment or the session is their decision, not a reopening. The answer of the person who holds the record, given or accepted by them, is recorded as a new record naming them: a yes supersedes or narrows the held record and every record amending it; a no amends it, keeps its kind and names the evidence weighed; and "not yet" amends it the same way, with their condition as its `Revisit when`. While a raise of the same case is open, a run cites it rather than raising it again.
  - A held record binds its reason and the trade-off it settled. A concrete specific it names only as one way of meeting that reason (a placement, an order, a color, a word) binds nothing: an agent may change it while the reason still holds, and names the record and the reason it kept in its report. Where a person plainly chose the specific itself — their words name it as the point, or the record weighs it against alternatives — it is the decision and stays held. A rejection keeps its full force, what a person rejected staying rejected, and a `Strategy` record binds whole.
  - A record an agent decided with no person's review — or the part of a record an agent decided — is the run's to reopen, unless the reopening spends more money, which waits for a person: where a premise no longer holds or such a need makes sense, it reopens the choice and writes the new record, naming itself as decider. Reopening only an agent's part narrows the record and never supersedes it. Its report, and any pull request it opens, then lists each reopened record first among its decisions, and each record it raised next. Each reopened entry gives the reason set aside and what reversing would cost, counted by what depends on the change after it lands rather than by the effort to redo it.
- Reopening is a new record that supersedes or narrows the old one, under the lifecycle below.
- A rejection record keeps its proposal from coming back: a session checks the records before it proposes work, leaves out what a rejection covers and names the record, unless the strong case above holds, when it raises the proposal to the person who rejected it as a decision, citing the record. The proposal goes, not the evidence: a finding stays reported, and only its rejected remedy is left out.

Reopening a record grants no authority to publish, spend more or delete. Spending more money — what the project or its owner is billed beyond the run's own model usage, such as a new or bigger paid service, plan, seat, instance or quota, a purchase, a paid outside call or campaign, or an added recurring cost — is a person's decision: it waits for the person who pays, otherwise the project's owner, and a delegation that names the spend is that decision made in advance. Room in a budget, or a saving that offsets part of the cost, is not that decision: a change that cuts one charge and adds or raises another waits for the charge it adds, and a change whose added billing cannot be established counts as spending more. A run's own model usage follows its assignment and the project's ask-first rules. A run with no person present accepts no record that adopts a spending increase; it raises the spend instead. Spending less is not a person's decision by that fact alone; a cost cut still waits for a person when it would reopen a record a person holds, cannot be undone, or changes what people can do or are charged.

## Template

````markdown
# ADR: [Decision Title]

## Status
Accepted

## Area
[One short label naming the part of the system this decision governs.]

## Decided by
[The user | An agent in an unattended run, with no review | The user, for <the part they ruled>. An agent in an unattended run, with no review, for <the rest>.]

## Context
[What situation motivated this decision? What constraints, requirements, or tensions existed?]

## Decision
[What was decided and why this option was chosen.]

## Alternatives Considered
- **[Alternative A]**: [Description] — [Why not chosen]
- **[Alternative B]**: [Description] — [Why not chosen]

## Consequences

### Positive
- [What becomes easier or better]

### Negative
- [What becomes harder or is traded away]

## Enforced by
[The strongest check that holds the decision, and what it pins | partly — <check>; <what stays judgment> | not yet — <the check that would hold it> | none — <why no check can hold it>]

## Revisit when
[Optional; expected on a `Strategy` record. The observable condition that would reopen this choice, and where it is read.]

## Source
- Session: [transcript / conversation reference]
- Related: [Supersedes / Superseded by / See also]
````

**Area** is a single short label — reuse an existing one wherever the decision fits it, and mint a new one only when nothing fits. It is read by the index, so keep it stable: renaming a label means editing every record that carries it.

One label is reserved. A record of a guiding choice — one the project pursues its goal through, and that other decisions derive from — carries the area `Strategy`. Where the project's North Star (its standing statement of what it is for, `NORTH_STAR.md`) keeps a *Strategy choices in force* list, that list is derived from the `Strategy` records in effect — each one's title, with its `Revisit when` where it has one — and holds nothing else, so writing, superseding or retiring such a record, or editing its `Revisit when`, rebuilds that list in the same act, as the index is rebuilt. The exact rebuild rule is in the project's North Star conventions file where it keeps one, otherwise in the shipped North Star format. A North Star in an older form without that list gains none from it.

**Decided by** names who made the decision, so a later reader can tell a person's ruling from an agent's. Write `The user` when a person decided it or reviewed the record before it was accepted. Write `An agent in an unattended run, with no review` when a run with no person present accepts its own record. When an agent decides under explicit delegation, keep the agent as decider and name that delegation and its bounds beside it; delegation is not personal review, so the record is the agent's. When a person later reviews such a record and keeps its decision, change the value to `The user` in place; a person who changes the decision writes a new record instead. Where a decision splits, name each part's decider: the person for what they ruled, the agent for the rest. A rejection record names the person who rejected. A reader treats a record as a person's unless its `Decided by` plainly says an agent decided with no person's review, so a record with no `Decided by`, or one that names no one, counts as a person's; a person who knows who decided may add a missing `Decided by` in place.

**Context**, where the project keeps a North Star, also carries one check: compare the decision's subject with what the North Star's *Purpose* names, and where the decision sits outside it, say so in one line of the context. In a North Star of the older nine-field form, compare with its Diagnosis instead. This is how a North Star going stale without contradiction becomes visible: every record is locally consistent with the text, so nobody meets the mismatch. One decision outside the Purpose means nothing, so the line is a note — never a question to the owner, never an edit to the North Star — and what makes it actionable is a run of them across records, which the notes let a later reader see. Every writer of a record applies it, whichever workflow writes the record.

**Enforced by** names what makes the decision hold for contributors who never read the record. Name the strongest rung that applies: a type or structure that makes the wrong code fail to compile; a lint or architecture test that fails the build; an invariant test that states a property; one owning site that every caller goes through. Name the check by file and test or rule, and what it pins. Where a check holds only part of the decision, write `partly —` with the check and the part that stays judgment. Where a check could hold it but none does yet, write `not yet —` with the check that would; the run that implements or touches the decision builds it and replaces the line. Where no check can hold it — metric design, a deliberate non-action, a one-time operational choice — write `none —` with the reason. The check carries a comment citing the record, so someone about to weaken it meets the decision first. The line records current enforcement, not the decision, so it is editable in place.

**Revisit when** is the record's signpost: the observable condition in the world that would reopen the choice, and where it is read — for example, "the second channel brings more than a third of new sign-ups, read on the weekly funnel report". It is optional on any record and expected on a `Strategy` record, because a guiding choice made on today's evidence is the one most worth reopening when the evidence moves. Name a source a reader can open; a condition nobody can read is a reminder, not a signpost. A met condition is one named reason to look again, not the only one: a reader reopens the record as *What a record is for* above says. On a record a person holds, a `Strategy` record among them, a reader that finds the condition met may reopen the choice only within an assignment and explicit authority covering it; otherwise it brings the evidence and a recommendation to the person who holds it. Either way, reopening the choice is a new record, never a rewrite of the old decision, and the observation alone grants no authority. The field says when to look again, not what was decided, so it is editable in place.

## File Naming and Location

Write ADRs to `docs/adr/YYYYMMDD-kebab-case-title.md` — date prefix using the current date. Create `docs/adr/` lazily on the first ADR if it doesn't exist.

Examples: `docs/adr/20260518-decouple-adr-from-workflow.md`, `docs/adr/20260518-use-madr-format.md`.

**Multi-context repos** (where `CONTEXT-MAP.md` exists at root): per-context ADRs live in the relevant module alongside that context's `CONTEXT.md` rather than the root-level `docs/adr/`.

## Status Lifecycle

ADRs follow a four-state lifecycle: `Proposed` → `Accepted` → `Deprecated` → `Superseded`.

- **Proposed**: Decision drafted but not yet committed. Used when an idea is on the table but the team hasn't fully agreed.
- **Accepted**: Default for fresh ADRs. The decision is in effect.
- **Deprecated**: The decision no longer applies but hasn't been replaced. Use when something was true but the world moved on.
- **Superseded**: A newer ADR replaces this one. Always paired with `Superseded by [filename]` in the Status field, and the superseding ADR carries a matching `Supersedes [filename]` line.

Only an `Accepted` record is in effect, including one a later record narrows or amends. Whatever acts on records reads only those in effect: backfilling `Enforced by`, building a `not yet` check, citing a record as a binding ruling. A `Deprecated` or `Superseded` record is history; its check is retargeted or retired in the change that deprecated or superseded it, and its `Enforced by` line is not backfilled or kept current.

## Writing an ADR is one act, not three

Adding a record means doing all three of these in the same change:

1. **Write the new record** per the template above.
2. **Update every record it changes the standing of** — a superseded decision's Status becomes `Superseded by <filename>`; a decision narrowed, amended, or partly lifted by the new one says so in its own Status line. Retarget or retire the check named in the old record's `Enforced by` so it holds the new decision instead of the old one, and update that line. This is required by the lifecycle above, and it is the step that gets skipped: it means editing a published ADR, which the immutability rule below explicitly permits.
3. **Refresh the index** per *The index* below — and, for a `Strategy` record where the project's North Star keeps a *Strategy choices in force* list, rebuild that list, signposts included, from the `Strategy` records in effect.

Doing one or two of these leaves the corpus asserting something untrue. Treat them as a single act.

## Immutability

ADRs are append-only by convention. Once an ADR is **Accepted** and published, do not rewrite the body — the whole point is to capture what we decided, when, and why. Editing the decision destroys the historical record.

Immutability begins at publication, not at drafting: an ADR that has merged (or is otherwise visible outside the branch that authored it) is the historical record. An ADR still on its own open branch is a draft — edit, amend, or delete it in place as the decision evolves there; do not spawn supersede-chains or stack amendment ADRs for a decision that hasn't merged yet. Deleting a draft, or changing which records it supersedes, narrows or amends, takes back what step 2 of *Writing an ADR is one act* did for each record it no longer changes: that record gets back the Status and the `Enforced by` line it had before the draft, the check step 2 retargeted or retired holds that record's decision again, and the index, and the North Star's strategy list where it keeps one, are rebuilt in the same change.

When reality shifts, write a new ADR and update the old one's Status:

1. Write a new ADR capturing the new decision and its context.
2. Update the old ADR's Status to `Superseded by [new-filename]`.
3. The new ADR's Source field lists `Supersedes [old-filename]`.

**Editable in place** (no new ADR needed):
- Typo fixes, broken-link repairs, formatting
- Status changes and cross-references (e.g., `Related: 20260518-foo`)
- Adding or correcting the `Area` field
- Changing `Decided by` to `The user` after a person reviews an unattended record and keeps its decision
- Adding a missing `Decided by`, by a person who knows who decided
- Updating `Enforced by` when the check that holds the decision changes
- Adding or updating `Revisit when`
- Clarifying confusing prose without changing the decision

**NOT editable in place** (requires a new ADR):
- Changing the decision itself
- Retroactively rewriting the context to match current beliefs
- Deleting alternatives that were considered and rejected
- Backdating

**Practical diff test**: if someone reading the diff would think *"they changed their mind"* → new ADR. If they'd think *"they fixed a typo"* → in-place edit is fine.

## Cross-Reference Format

When an ADR supersedes or is superseded by another, reference the **full filename without the `.md` extension**:

```
## Status
Superseded by 20260518-use-event-bus

## Source
- Supersedes 20260301-direct-rpc-calls
- Related: 20260415-message-ordering
```

This is unambiguous, matches the actual filename exactly, and is what lets the index render the reference as a link without anyone inventing a label for it. Don't use numeric-only IDs, slug-only forms, or date-only references — they collide or hide the chronology.

## Granularity

**One decision per ADR.** Don't bundle related decisions into a single record. If two decisions share context but are independently reversible, give each its own ADR and link them with `Related:` in the Source field.

## Retroactive ADRs

Recording a decision that was already made informally — in chat, in code, in a pull request — is permitted. The Status remains `Accepted`. Mark the retroactivity in the Source field:

```
## Source
- Retroactive — decision was made implicitly in PR #142 / commit d8ffab7
- Session: (no session — captured post-hoc)
```

### When the rationale could not be recovered

A retroactive record reconstructed from history often preserves *what* was decided while the *why* is gone. That is worth recording anyway — but the record must say so, in the body, where a reader meets it before drawing conclusions:

```markdown
## Context
**Rationale not recovered.** This record was reconstructed from <sources>. The decision and its
date are evidenced; the reasoning behind it, and the alternatives weighed at the time, were not
found and are not reconstructed here.

## Alternatives Considered
_Not recovered._
```

Never leave `Alternatives Considered` merely empty. An empty section reads as *there were none*, which tells a future reader the decision was uncontested — the opposite of what an unrecovered rationale means, and precisely the misreading that would let someone overturn it without knowing what it cost.

## The index

The ADR directory carries an index at `docs/adr/README.md`. **It holds nothing the records don't** — every column is derived, so a stale index is a cosmetic lag rather than lost information, and anyone can rebuild it from the records at any time.

Refresh it in the same change that adds or restatuses a record.

**Rebuild rules** — following these twice produces the same bytes:

- **Rows**: every `*.md` file in the ADR directory except `README.md` and `CONVENTIONS.md`. Derive the list from the directory; never from a list written down elsewhere.
- **Order**: ascending by title — the record's `# ADR: ` heading with that prefix stripped, as the ADR column shows it — lowercased by Unicode rules and compared code point by code point; records whose titles match follow filename order. Titles spread new rows through the table, so two changes that each add a record touch different lines and merge without a conflict unless their titles sort next to each other, where date order would put every new row at the end and make every such pair collide. To read the records by date, sort by the Date column or list the directory by filename.
- **Date** column: the filename's `YYYYMMDD` prefix, rendered `YYYY-MM-DD`.
- **ADR** column: the record's `# ADR: ` heading with that prefix stripped, as a link to its filename.
- **Status** column: the record's `## Status` line verbatim, with every `YYYYMMDD-kebab-title` token in it rendered as a link to `YYYYMMDD-kebab-title.md`. Do not invent a shorter label for the link — the filename is the label, which is what keeps this derivable.
- **Area** column: the record's `## Area` value verbatim.

**The index file is exactly a title, a blank line, and the table** — no preamble prose, so a rebuild from an empty directory listing produces the same bytes as a rebuild over an existing file. Anything worth saying about the corpus belongs in this conventions file, which is where a reader looks for it anyway.

```markdown
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
```

The file ends with the last table row and a single trailing newline.

A project that merges locally may add `docs/adr/README.md merge=union` to its `.gitattributes`, so a local merge of two such changes keeps both rows. Hosting services such as GitHub ignore merge drivers when they decide whether a pull request conflicts, so the line helps local merges only, and a rebuild puts back in order any row a union merge misplaces.

An ADR records why a direction was chosen at the time it was chosen; current implementation state may lag a record when it describes a staged rollout. That is expected, and not a reason to edit the record.

A record missing `## Area` is a defect in that record, not a blank cell to paper over — add the field rather than leaving the column empty.
