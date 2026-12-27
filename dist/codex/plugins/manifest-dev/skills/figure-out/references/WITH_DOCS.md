# figure-out: docs mode

The loading layer activates this reference only after the investigation is relevant to the active project or one of its mapped contexts. It adds these behaviors from that point: **bootstrap** (load the project's conventions; initialize CONTEXT.md if missing), **inline glossary captures** (write project vocabulary as terms surface), **ADR offers** (record decisions worth keeping), **North Star updates** (keep the project's standing strategy surface current, under its update asymmetry), **opt-in product reality surface upkeep** (keep `docs/PRODUCT_REALITY.md` current when the project keeps one), the **update offer** for an older setup, a **drift marker** on a recipe found drifting, **principles skills** — creating, growing and pruning a project skill that holds one area's principles — and **saved page or feature goals** (persist what a user-facing page or feature is for in its one lasting home on the person's yes).

## Override: these writes ARE the action

`SKILL.md` makes this skill investigation, never execution: agreement is fuel for exploring, not a green light.

When project docs are active, that rule has five explicit exceptions. **Glossary captures, ADR offers, North Star updates, opt-in product reality surface updates, and the drift marker on a verification recipe are not deferred work — they are the action of this mode.** Execute them inline as they trigger. Do not batch to the end of the session. Do not wait for the user to ask. The writes are the deliverable; the deferred-action posture does not apply to them. For the North Star the carve-out covers exactly what its asymmetry permits: a status change on evidence executes inline, and a position rewrite executes inline only under an authorized ruling, including an applicable explicit delegation. For `docs/PRODUCT_REALITY.md`, the inline carve-out updates an existing file (or creates it once the user accepts creating one) with dated observations and bet outcomes — never touching `NORTH_STAR.md` positions or code. Across all five exceptions, when the session has no writable branch for project docs (such as a headless no-branch run), skip writing repository files and return the exact proposed update in the Read instead.

A write to a principles skill or a saved page or feature goal that the user accepted is the action too, executed when the yes lands.

(The default figure-out posture still applies to everything else — design documents written into the project, code edits, plan synthesis. Only these carve out, plus recording a declined update offer, below.)

## Bootstrap (when project relevance exists)

Everything below is for a project as `SKILL.md` → *Modes and what loads* defines it. A session found to have none — even after this mode loaded — skips the bootstrap, makes no offer, and leaves this mode; the rest of the investigation runs as usual.

**Check out-of-repo mode first (`~/.manifest-dev/projects/<repo-key>/mode.md`).** Resolve `<repo-key>` per `../../setup-project/references/PRIVATE_SURFACES.md` (surfacing any `legacy_store_dir` reported by `repo-key.py --json` for migration, and honoring `legacy_store_dir/mode.md` as active zero-repo-writes while migration is pending or declined; if `mode.md` is malformed or unreadable, report the exact path and parse error, treat the repo as zero-repo-writes, and ask whether to repair it to `no-repo-writes` or `private`):
- **`surfaces-mode: no-repo-writes`**: read any repository-committed surfaces as read-only evidence, skip all shared-setup and scaffold offers, and write ZERO surfaces anywhere beyond `mode.md` itself (no repo `CONTEXT.md`, ADRs, `Rejected:` records, `NORTH_STAR.md`, `docs/PRODUCT_REALITY.md`, repo `## Taste`, recipe `Drift` markers, saved page or feature goals (`docs/goals/` or recipe `## Goal` edits), or decline comments); return any proposed updates in the Read instead. User-level `personal-<area>-principles` skills still load on uncovered areas and receive single-area stated-reason offers (*Principles skills*, below).
- **`surfaces-mode: private`**: read both repository-committed surfaces and any existing files under `~/.manifest-dev/projects/<repo-key>/` (committed repo surfaces always win on conflicts; private fills gaps only), skip shared-setup offers, and write ZERO files inside the repository tree. Route eligible docs-mode writes (glossary captures, ADRs, `Rejected:` records, North Star drafts, and accepted saved page or feature goals under `docs/goals/` when no committed repository goal covers the surface) strictly into `~/.manifest-dev/projects/<repo-key>/`, keeping `docs/PRODUCT_REALITY.md`, verification recipe `Drift` markers, and proposed edits to already-committed repository goals or recipes out of the team repository (carry them in the Read instead).

**Load the ADR conventions first.** Read the project's own `docs/adr/CONVENTIONS.md` when it exists — it governs, and a team that edited it meant to. Read the adjacent `ADR_FORMAT.md` when it does not. Either way the bar for what deserves a record is now in context, which is what lets the per-turn ADR check below run without another load.

**Load the project's `NORTH_STAR.md` when it exists** — the project's standing statement of what it is for, which the updates section below keeps current. Where the project context file already imports it, it is in context and needs no second read. Load the project's `docs/NORTH_STAR_CONVENTIONS.md` beside it when one exists: it owns the document's form — sections, states, rendering — and where it or the doc's own header differs from anything remembered here, the project's copy wins; cadence, below, stays this skill's. In `private` mode, also read `~/.manifest-dev/projects/<repo-key>/NORTH_STAR.md` when present (committed repo `NORTH_STAR.md` always wins).

**No CONTEXT.md and no `docs/adr/` at all** (and no `mode.md`) — the project has never been set up. Offer `setup-project`, which installs the conventions file, the glossary and the context-file wiring in one pass, installs a recommended verification harness the project may opt out of — or, where one is already on disk, adopts it and records its bullet — and can seed them from the project's own history. On accept, invoke it and continue from what it produced. On decline, ask whether this repository rejects shared manifest-dev commits — offering to record `no-repo-writes` (zero writes anywhere) or `private` (out-of-repo surfaces under `~/.manifest-dev/projects/<repo-key>/`) in `mode.md` alongside `setup-project --user` for portable personal principles skills — and if the user declines shared setup for a repo that rejects commits, write only `mode.md` out-of-repo (never touching the repository or falling through to an in-repo `CONTEXT.md`). Only when the user wants in-repo docs without full setup, fall through to the minimal path below and don't re-offer.

**Surfaces present, but the version is missing or old** (and no `mode.md`) — read the version line, and any decline line, from the context file on disk, as setup-project's *The surfaces version* explains. The project has a glossary or decision records, its context file records no surfaces version (no project-surfaces section counts as none) or one older than the newest version listed in setup-project's `references/CHANGES.md` (one line per version; the last is the newest), and no decline line names that newest version. Offer setup-project's update, listing what each version after the later of the recorded and the declined version gives, read from its file in `references/changes/` and no earlier one; when neither is recorded, list what the project lacks by comparison against the current defaults instead. Where the verification bullet names the project's own way, the offer leaves the harness out on either path: the project chose not to keep one, and only a setup-project run offers it again. On accept, invoke it and continue. On a decline of the whole offer:
- **When the project already records a surfaces version** (it already opted into shared setup): record the decline in the project context file — the project-level file the detected host reads, resolved per `../../setup-project/references/PRINCIPLES_SKILLS.md` → *Active-host repository context files*, never a user-global file and never the glossary — as the decline line `<!-- setup-project update declined through vN -->`, with N the newest version `CHANGES.md` lists: in place of an existing decline line, otherwise directly after the surfaces version line. The surfaces version line and the section stay as they are: the version says what the project carries, and only setup-project writes it.
- **When the project records no surfaces version** (for example, a team repository with its own pre-existing `docs/adr/` or `CONTEXT.md` that never opted into manifest-dev): NEVER edit or create the repository's context file. When the user declines shared setup or an update, save the decline in `~/.manifest-dev/projects/<repo-key>/mode.md` — `no-repo-writes`, or `private` when they opt into private surfaces, writing the repository's private-notes line with it (`../../setup-project/references/PRIVATE_SURFACES.md` → *The private-notes line and output privacy*) — so the offer is not repeated and the repository stays untouched; offer `setup-project --user` alongside for portable personal principles skills. `mode.md` records the decline and is not a private surface, so declining private surfaces too still saves `no-repo-writes`. Once `mode.md` is saved (or whenever the user declines shared setup because the team rejects commits), immediately apply that mode for this session — skip the repo-root `CONTEXT.md` scaffold and never lazily create an in-repo `CONTEXT.md` (`private` resolves its active glossary at `~/.manifest-dev/projects/<repo-key>/CONTEXT.md`; `no-repo-writes` writes nothing beyond `mode.md`). Continue.

**Surfaces current** — with the version current, or a decline line naming it, the setup needs nothing from this session, even when the user asks whether it is set up right: say so — current, or its update declined — and move on to the topic. In that reply, give the log path if logging and ask the next open question if there is one. Do not list what the project lacks, go through the setup item by item, or mention running setup-project: a missing item may be one it declined, and the whole-setup audit belongs to a setup-project run the user starts unprompted. The one exception: when a surface this session loads turns out plainly broken — the surfaces section names a path that does not exist (a verification bullet naming a harness command is not broken while no harness is on disk yet: the first run with something to check builds it), the decision index lists a record that is missing, the glossary defines a term against how the project uses it — say so once, naming what you found, and offer setup-project, which audits the whole setup when run. One offer per session; a decline ends it.

Then resolve the active context file and load it if it exists (skipping proactive repo-root `CONTEXT.md` scaffolding whenever `no-repo-writes` or `private` mode is active, or when shared setup was declined because the team rejects shared commits; in `private` mode, read any committed repo `CONTEXT.md` as authoritative and treat `~/.manifest-dev/projects/<repo-key>/CONTEXT.md` as the write target):

1. **`CONTEXT-MAP.md` at root** → the repo has multiple contexts. Follow the map to the relevant context's `CONTEXT.md`. Ask which context if unclear.
2. **No `CONTEXT-MAP.md`** → the active context is the repo-root `CONTEXT.md`.
3. **Active `CONTEXT.md` exists** → load it as evidence. Project vocabulary is a source the user is already working from.
4. **Active `CONTEXT.md` is missing** → offer minimal initialization for that context: *"No CONTEXT.md exists for this repo/context. Want a minimal scaffold I can grow as terms resolve?"* On accept, write a starter file at the active context path (context name, one-sentence purpose, empty Language section). On decline, skip the proactive scaffold and don't re-offer it for that context — but subsequent per-turn glossary captures may still create the active `CONTEXT.md` lazily on first earned resolution. (Declining the scaffold only declines the *proactive* write, not the inline captures that docs mode exists for.)
5. **Multiple distinct domains emerge mid-session** → propose splitting via `CONTEXT-MAP.md` + per-context `CONTEXT.md`. Don't do this preemptively; only when the conversation actually crosses domain boundaries. If the user accepts a split and a relevant per-context `CONTEXT.md` is missing, offer the same minimal initialization for that new context.

## Drift marker on a verification recipe (inline, no offer)

When the read finds a recipe drifting from what it describes, and the work this read implies will not touch it, add one line to that recipe naming what differs — `Drift (YYYY-MM-DD): <what differs>` — and change nothing else in it or anywhere in the project, so the next run that reads the recipe meets it. The next run that touches the recipe repairs it and removes the line. A recipe the work does touch is the work's to repair, so the read states that repair instead of marking it. In `no-repo-writes` or `private` mode, never edit repository recipes — report the observed drift in the Read instead.

## Principles skills (offered, written on a yes)

A principles skill is a project skill named `<area>-principles` — or a portable user-level skill named `personal-<area>-principles` when user-scoped or inside a `no-repo-writes`/`private` repository — holding how the project's people or the user want one area's work done; `../../setup-project/references/PRINCIPLES_SKILLS.md` is the method, and every step below follows it. Load it when one of these fires:

- **Asked** — the user asks to create or refresh one, directly or through the
  `create-principles-skill` skill.
- **A stated reason in one area** — a correction `TASTE.md` would offer as a project-level entry,
  whose reason guides only one area's work, is offered once, as that file says, in the line form for
  that area's skill (or the user's `personal-<area>-principles` skill when user-scoped or in a
  `no-repo-writes`/`private` repo), creating the skill and its pointer line on a yes when none
  exists. Its gate and timing are `TASTE.md`'s. A cross-cutting personal lean still goes to Taste,
  a rule for how any change is decided on or carried out goes to `working-practice-principles`,
  and only the few rules even read-only sessions need stay in the project context file (never edited
  in `no-repo-writes`/`private` mode).
- **A principle steered against** — the user steers against a principle this session loaded:
  ask, as the method says, whether it moved or this is an exception, before the next question
  (never raising this ask when a personal principle yielded silently to a repository-committed rule).
- **A failing line met** — a principles skill this session loaded holds a line failing the
  method's test: offer, once, to move it to its home or remove it.
- **User-level starter update** — when installed `personal-<area>-principles` skills carry
  `<!-- starter-principles vN -->` older than a version in `CHANGES.md` whose `changes/vM.md`
  changed a starter-principles set for an installed area or added a new starter set (and newer than
  any decline in `~/.manifest-dev/personal-state.md`),
  offer `setup-project --user` once; on decline, record `<!-- setup-project personal-principles update declined through vM -->`
  in `~/.manifest-dev/personal-state.md`, never in any repository or project context file.
- **Session end** — `TASTE.md`'s session-end sweep gathers this session's area candidates too;
  batch them per area as the method says, beside the ADR sweep, and offer each area that clears its
  bar.

With the user's yes, write as the method says. A session with no person present writes none and
names the candidates in the read.

## Saved page or feature goals (offered, written on a yes or named delegation)

When a user-facing page or feature — screen or screenless, such as a command or email — is new or
reworked with no saved goal and the person settles what it is for, offer in that turn (or before
naming the read) to save that exact `## Goal` text (plus any authorized `## What must hold`
standing promises and `## Non-goals` exclusions) to its one lasting home (`SAVED_GOAL.md` → *What a
page or feature is for outlives the work*):

1. the project's existing goal, product spec or design doc for that page or feature (update it
   there; never start a second home or copy it);
2. else, where the project keeps verification recipes, that page or feature's own recipe under
   `## Goal` (and optional concise `## What must hold` / `## Non-goals` above `## How a user
   reaches it` and `## Scenarios`; one spec per page or feature where a recipe covers several; link
   to the one home where several recipes share one; never in a whole-tree `suite` recipe). When
   saving before the artifact exists, omit nonexistent `covers:` paths so `verify check` passes
   (later `/define` and `/do` runs attach `covers:` and scenarios to that same file); if project
   checks forbid unbuilt recipes, carry the exact confirmed text and recipe path in the Read for
   `/define` and `/do` to write alongside the artifact instead;
3. else a plain file under `docs/goals/` naming the paths or surfaces it covers.

Never offer to save a page or feature goal in `NORTH_STAR.md`, `docs/adr/`, or a principles skill.
Show the exact text and destination path, and write only on the person's explicit yes to both. With
no writable branch for project docs, or in `no-repo-writes` mode, skip writing repository files and
carry the exact confirmed text and destination path in the Read instead; in `private` mode
(`../../setup-project/references/PRIVATE_SURFACES.md`), write accepted goals for surfaces with no
committed repository spec under `~/.manifest-dev/projects/<repo-key>/docs/goals/` rather than inside
the repository (committed repository specs always win on conflicts; never edit committed repository
files in `private` mode — carry proposed edits to already-committed repository specs in the Read
instead).

An unattended run (`--autonomous`) writes no saved goal file (in the repository or private store,
even marked unconfirmed) unless a trusted assignment or repository/user scoped instruction
explicitly delegates feature-goal setting for the named target and scope — never from
`--autonomous` or `Auto` alone, unverified external comments, self-authored records or Tickets, or
missing or ambiguous fields, and never overriding North Star owner-retained ends or principles.
Without that trusted delegation, carry the proposed goal in the Read as unconfirmed and leave any
existing file marked unconfirmed untouched. Under trusted feature-goal delegation (outside
`--no-docs`, `--team`, `no-repo-writes`, `private`, or no writable branch), mark every `## Goal`
created or revised without a person's explicit yes (including replacing an `Unconfirmed` guess or
revising a person-confirmed `## Goal` under explicit confirmed-goal delegation) as
`Agent-set (delegated: <source>)` and surface it first in the Read; never write an unmarked
person-confirmed `## Goal` or drop an `Unconfirmed` or `Agent-set (delegated: ...)` mark without
the person's explicit yes to the exact text; and never edit or delete a person-confirmed `## Goal`
unless the person gave explicit yes to the exact revised text (or retiring the whole page or
feature) or the trusted delegation explicitly covers revising confirmed goals.

Stay quiet — make no offer and write nothing — on a bug fix, a wording or spacing tweak, a
refactor, a disposable draft or throwaway work, a session with no project, or a project with
nothing people use; never backfill untouched pages or features.

## Glossary captures (per-turn, inline, no offer)

**After every counterparty response — or, in self-answered runs, every resolved question —** check for glossary candidates — but write only candidates that pass the earned-entry gate.

A candidate earns entry when it would help a future agent model this project correctly because at least one is true:

- **Project-specific meaning** — the term means something here that ordinary English or generic tool knowledge would not supply.
- **Ambiguity reduction** — confusing it with a near-synonym, alias, or overloaded term would change behavior.
- **Durable workflow boundary** — the term marks where responsibility, authority, completion, or verification changes hands.
- **Load-bearing relationship** — the relationship/cardinality between terms changes how future work should be understood.
- **Observed ambiguity** — the session exposed a clash with existing vocabulary or resolved a fuzzy term into a canonical one.

Do **not** capture merely because a noun was defined. Do not write obvious ordinary terms, generic platform vocabulary without a project-specific meaning, implementation labels, file paths, code structure, design decisions, or one-off explanations. If an existing entry already covers the term, do not rewrite it unless the user's meaning conflicts with it or materially sharpens it.

Signals that can trigger a write after the earned-entry gate passes:

- **A project-language term got defined** — user used a term with project-specific meaning and stated what they mean by it.
- **A load-bearing relationship got stated or changed** — user articulated a relationship or cardinality between project-language terms that would change future understanding.
- **A clash with the existing glossary** — user's term conflicts with an existing `CONTEXT.md` entry.
- **A fuzzy term got canonicalized** — agent or user proposed a canonical name for an overloaded term and it stuck.

If a signal fires and the candidate earns entry → **write to the active `CONTEXT.md` before asking the next question. No offer, no batch.** Capture as it happens. In `no-repo-writes` mode (or when the team rejects shared commits), write nothing and record the proposed entry in the Read instead; in `private` mode, write only to `~/.manifest-dev/projects/<repo-key>/CONTEXT.md` (creating it lazily there, never inside the repository). Otherwise create the repo `CONTEXT.md` lazily on the first resolution if it doesn't exist (per Bootstrap above). If the gate does not pass, do not write; keep figuring out.

When the user's term conflicts with the existing glossary, surface the clash as a lead: *"Glossary defines X as A; you seem to mean B — which is it?"*

When the user uses a fuzzy or overloaded term, propose a canonical one: *"'Account' — Customer or User? Different things."* The user's articulation, not your inference, disambiguates.

## ADR offers (two-pass capture)

This section carries the **cadence** — when to raise an ADR during a session, and how the offer is made. The bar itself, and every write-time mechanic, live in the conventions Bootstrap already loaded: the project's `docs/adr/CONVENTIONS.md` where it exists, `ADR_FORMAT.md` otherwise. Apply that bar as loaded rather than a remembered version of it, and where the project's copy differs, the project's copy wins.

Cadence is this file's alone. A project may set what deserves a record and how it is written; it does not set when a session offers to write one.

### Pass 1 — per-turn (high-confidence)

**After every counterparty response — or, in self-answered runs, every resolved question —** check the loaded bar. When it fires *clearly* on a decision just articulated — user chose B over A with explicit reasoning, a scope boundary just got drawn, a key constraint just got named — **offer immediately**:

> *"This looks worth recording — [name the category and the Decision Test result]. Want me to write it up?"*

On accept: write it as the loaded conventions specify — including their whole act, which is the new record plus restatusing whatever it supersedes plus refreshing the index, not the new file alone. In `no-repo-writes` mode, offer no file write and carry the proposed record in the Read; in `private` mode, write and rebuild the index strictly under `~/.manifest-dev/projects/<repo-key>/docs/adr/` and never restatus or supersede a committed repository ADR (name that recommendation in the Read instead). Capture alternatives from the conversation you just had — if the user picked B over A, that's exactly what goes in the Alternatives Considered section. If alternatives weren't articulated, ask before writing: *"What did we consider and reject? I want to capture that in Alternatives."*

**A rejection is offered the moment it lands.** When the user rejects a proposal a later run could raise again — work, a spend, a design, a change — offer its rejection record in the same turn, as `../../ticket-up/references/AUTHORITY.md` → *A rejection stays rejected* says: show the exact record, with their words for what and why, or that they gave no reason, and write it on their yes. Offer it whatever the loaded bar says of a decision's impact: a rejection is worth recording whatever its kind. That reference also says what is not a rejection.

### Pass 2 — session-end sweep (recall guarantee)

**Before naming the read** (or handing off to `/define`), review the session for candidates that didn't trigger Pass 1. Apply the same loaded bar. Present any survivors as a **batched offer**:

> *"Before we lock this in — these came up that look worth recording: [N items, one line each: title + why]. Record any?"*

For each accepted, write it the same way Pass 1 does. Skip the sweep if the conversation didn't actually produce decisions worth capturing — an empty sweep is fine.

The two-pass shape exists because per-turn alone misses subtle decisions (the check fires only at high confidence to keep interruption low), and sweep-only loses immediacy (alternatives are freshest right after the decision is made). Both passes together = inline coverage matches what a post-hoc sweep would catch.

## North Star updates (per-turn, under the asymmetry)

The loaded doc's own header and the project's conventions file define its states and
rules — apply them as loaded, not a remembered version. What stays here is cadence, and
the one asymmetry the bullets below branch on: **statuses move on evidence, positions
move only on an authorized ruling within the assignment and any explicit delegation.** Owner-retained ends and bounds stay with the owner.

After every counterparty response — or, in self-answered runs, every resolved question —
check whether the session's findings or the owner's rulings bear on the North Star. First sort
each one. A North Star holds only what decisions are judged against: an end (what the project
is for, or whom it serves), a measure (what it counts on one part of its goal, which way, and
any floor), a principle (a limit or trade-off held even when evidence says crossing it would
pay) or a bet (a belief that, if false, would change the goal or end one part of the project).
Anything the owner would re-tune when evidence moves is a chosen option, and a chosen option
never enters the North Star, however strategic it feels: record it through the ADR offer
above, with the area `Strategy` when it is a guiding choice other decisions derive from — and,
where the North Star keeps a *Strategy choices in force* list, rebuild that list, signposts
included, in the same act — while a dated target goes with the work that pursues it: the destination of its effort
(the named body of work) where the project keeps a Ticket store, otherwise the record of the
choice it serves. Its positions stay as they are. Where a North Star in the older nine-field form
still states that option as a position — a price under *Money*, a channel under *How they arrive*
— name in the output that the position now disagrees with the record, add one line to its
provenance note naming the record that holds the newer choice, and offer the setup update that
moves such lines out; never rewrite the position's words. The loaded conventions carry the full
test where they have it, and this sort applies on a North Star of any form. What remains is an end, a measure, a principle or a
bet, and the branches below apply to it:

- **A finding contradicts a stated position** → surface the clash as a lead, exactly like a
  glossary clash: *"The North Star says X; this session found Y — which stands?"* Only
  an authorized ruling rewrites the position. Use explicit applicable delegation where it
  already covers that choice; otherwise await the owner's ruling. Then write the new position,
  set its state and record why it moved under the ADR convention, naming the actual decider and
  any delegation. A position change always clears the record's bar.
- **A finding weakens a position without settling it** → lower the state inline, no offer
  needed (evidence → hypothesis), appending one line naming what would settle it. Never
  touch the position's words. In `no-repo-writes` mode, or for a repository-committed
  `NORTH_STAR.md` in `private` mode, never edit the repository file; return the proposed
  status change or clash in the Read instead.
- **A finding resolves an `empty` or `hypothesis` position** → present the grounds and the
  filled line. An authorized ruling writes it with the state its grounding earns — `evidence`
  with its date when something happened in the world, `ruled` for a choice with its actual decider
  and any applicable delegation named. A `ruled` fill is a position change: offer the decision record
  that remembers it, as on the contradiction branch.
- **Fog that fits no section** → the doc's `Open` section (with what would fill it), or
  nowhere — never forced into a section as content.
- **A resolution too big for its section** → the section keeps the short answer with its
  state; the depth goes to an adjacent linked doc, per the conventions' split rule. The
  section stays the authority the depth details — never the other way around.

**A strategy signpost the session's findings show met** — a `Revisit when` condition after a
title in the North Star's *Strategy choices in force* list — goes to the user as a lead naming
the record and what showed it met, unless this assignment and explicit delegation already
cover reconsidering it. In that case use the same evidence, ruling and new-record path. The
observation alone changes neither the decision nor the signpost.

In self-answered or unattended runs, use only applicable explicit delegation for position
changes. Otherwise lower states and flag contradictions (with no writable branch for project
docs, return the proposed status change or clash in the Read without editing `NORTH_STAR.md`);
absence of a person grants nothing. Updates are event-driven —
these checks are the whole trigger; there is no review cadence, and the dated states are what
keep staleness visible.

## Product reality surface (opt-in, on-demand)

`docs/PRODUCT_REALITY.md` is an optional, on-demand surface for projects that make product, growth, or business decisions. It is never imported into the resident project context file, never installed by `setup-project` defaults, and never offered on code-only or projectless work. Read it on demand when the topic touches product direction, bottlenecks, prioritization, or post-ship outcomes.

When a project already keeps `docs/PRODUCT_REALITY.md`, keep it structured into three bounded parts separated by decay rate:

1. **Sources map** *(slowest decay)* — where live product reality is read (analytics exports, funnel/retention reports, support summaries, billing/usage queries, closed check-back Ticket archive).
2. **Current bottleneck & snapshot** *(fastest decay)* — the active binding constraint and key current readings, each carrying `as-of YYYY-MM-DD` and its exact source (plus a freshness window). Past its freshness window, or whenever newer raw signals exist in the Sources map, treat the snapshot strictly as a stale lead and re-read the raw source before deciding.
3. **Bet ledger** *(medium decay, bounded)* — a compact table of shipped product bets (`Date | Bet | Predicted outcome | Observed outcome | Verdict & lesson | Source`). Keep the table bounded by rolling older resolved rows off to their linked closed post-ship check-back Question Tickets rather than letting the file grow unbounded.

**Upkeep (inline when present, offered once when missing):**
- When an existing `docs/PRODUCT_REALITY.md` is stale and this session reads fresher raw signals from the Sources map, or when a post-ship check-back Question Ticket resolves a shipped bet's outcome, update the `as-of YYYY-MM-DD` snapshot (naming its source) and append or update the Bet ledger row inline (rolling older resolved rows off to their linked closed check-back Tickets when the table grows long). This applies in interactive and `--autonomous` sessions alike when docs mode is active (`--no-docs`, `--team`, `no-repo-writes`, and `private` modes suppress repository writes; when suppressed or when the session has no writable branch for project docs — such as a headless no-branch run — return the exact proposed update in the Read without editing repository files, so the caller or a person can record and apply it).
- Keep standing direction out of `docs/PRODUCT_REALITY.md` and transient numbers out of `NORTH_STAR.md`: any bearing on a `NORTH_STAR.md` bet or measure still goes through *North Star updates* above under its update asymmetry.
- When product or strategy work recurs in a project that has no `docs/PRODUCT_REALITY.md`, offer once to create it with those three sections; on a no, leave it off. In `--autonomous` with no file present, keep findings in the Read and flag creation as a candidate rather than creating a new surface unattended.

## CONTEXT.md format

```md
# {Context Name}

{One or two sentences: what this context is and why it exists.}

## Language

**Order**:
A request placed by a customer for one or more items.
_Avoid_: Purchase, transaction.

**Customer**:
A person or organization that places orders.
_Avoid_: Client, buyer, account.

## Relationships

- An **Order** produces one or more **Invoices**.
- An **Invoice** belongs to exactly one **Customer**.

## Flagged ambiguities

- "account" used to mean both **Customer** and **User** — resolved: distinct concepts.
```

Rules:

- One sentence per definition. What it IS, not what it does.
- Bold term names; list aliases under `_Avoid_:` when multiple words competed.
- Show cardinality in Relationships when load-bearing.
- Project-specific vocabulary and conceptual relationships only — no architecture, file paths, code structure, or design decisions. Implementation belongs in ADRs.

## Multi-context repos

If `CONTEXT-MAP.md` exists at the root, the repo has multiple contexts. The map lists each context's path and inter-context relationships; each context's `CONTEXT.md` lives in its module with context-specific ADRs alongside.

When multiple contexts exist, infer which one the current topic belongs to. Ask if unclear.
