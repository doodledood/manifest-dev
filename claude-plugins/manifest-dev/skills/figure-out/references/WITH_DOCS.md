# figure-out: docs mode

This reference loads when a session about the active project, or one of its mapped contexts, has something for its documents, is asked about its setup, or is about to name a read that implies a change to its files. It adds these behaviors: **bootstrap** (check out-of-repo mode, setup currency, and active `CONTEXT.md` / `NORTH_STAR.md`), **inline glossary captures** (write project vocabulary as terms surface), **ADR offers** (deferring `docs/adr/CONVENTIONS.md` / `ADR_FORMAT.md` until a durable choice or rejection surfaces), **North Star updates** (keep the project's standing strategy surface current, under its update asymmetry), **opt-in product reality surface upkeep** (keep `docs/PRODUCT_REALITY.md` current when the project keeps one), the **update offer** for an older setup, a **drift marker** on a recipe found drifting, **principles skills** — creating, growing and pruning a project skill that holds one area's principles — and **saved page or feature goals** (persist what a user-facing page or feature is for via `references/SAVED_GOAL.md`).

## Override: these writes ARE the action

`SKILL.md` makes this skill investigation, never execution: agreement is fuel for exploring, not a green light.

When project docs are active, that rule has five explicit exceptions. **Glossary captures, ADR offers, North Star updates, opt-in product reality surface updates, and the drift marker on a verification recipe are not deferred work — they are the action of this mode.** Execute them inline as they trigger. Do not batch to the end of the session. Do not wait for the user to ask. The writes are the deliverable; the deferred-action posture does not apply to them. For the North Star the carve-out covers exactly what its asymmetry permits: a status change on evidence executes inline, and a position rewrite executes inline only under an authorized ruling, including an applicable explicit delegation. For `docs/PRODUCT_REALITY.md`, the inline carve-out updates an existing file (or creates it once the user accepts creating one) with dated observations and bet outcomes — never touching `NORTH_STAR.md` positions or code. Across all five exceptions, when the session has no writable branch for project docs (such as a headless no-branch run), skip writing repository files and return the exact proposed update in the Read instead.

A write to a principles skill that the user accepted — or to a saved page or feature goal that the user accepted or an explicit trusted feature-goal delegation authorized — is the action too, executed when the yes or delegation lands.

(The default figure-out posture still applies to everything else — design documents written into the project, code edits, plan synthesis. Only these carve out, plus recording a declined update offer, below.)

## Bootstrap (when project relevance exists)

Everything below is for a project as `SKILL.md` → *Modes and what loads* defines it. A session found to have none — even after this mode loaded — skips the bootstrap, makes no offer, and leaves this mode; the rest of the investigation runs as usual.

**Check out-of-repo mode first (`~/.manifest-dev/projects/<repo-key>/mode.md`).** Resolve `<repo-key>` per `../../setup-project/references/PRIVATE_SURFACES.md` (surfacing any `legacy_store_dir` reported by `repo-key.py --json` for migration, and honoring `legacy_store_dir/mode.md` as active zero-repo-writes while migration is pending or declined; if `mode.md` is malformed or unreadable, report the exact path and parse error, treat the repo as zero-repo-writes, and ask whether to repair it to `no-repo-writes` or `private`):
- **`surfaces-mode: no-repo-writes`**: read any repository-committed surfaces as read-only evidence, skip all shared-setup and scaffold offers, and write ZERO surfaces anywhere beyond `mode.md` itself (no repo `CONTEXT.md`, ADRs, `Rejected:` records, `NORTH_STAR.md`, `docs/PRODUCT_REALITY.md`, repo `## Taste`, recipe `Drift` markers, saved page or feature goals (`docs/goals/` or recipe `## Goal` edits), or decline comments); return any proposed updates in the Read instead. User-level `personal-<area>-principles` skills still load on uncovered areas and receive single-area stated-reason offers (*Principles skills*, below).
- **`surfaces-mode: private`**: read both repository-committed surfaces and any existing files under `~/.manifest-dev/projects/<repo-key>/` (committed repo surfaces always win on conflicts; private fills gaps only), skip shared-setup offers, and write ZERO files inside the repository tree. Route eligible docs-mode writes (glossary captures, ADRs, `Rejected:` records, North Star drafts, and accepted saved page or feature goals under `docs/goals/` when no committed repository goal covers the surface) strictly into `~/.manifest-dev/projects/<repo-key>/`, keeping `docs/PRODUCT_REALITY.md`, verification recipe `Drift` markers, and proposed edits to already-committed repository goals or recipes out of the team repository (carry them in the Read instead).

**Defer ADR conventions until a decision or rejection candidate surfaces.** Do NOT read `docs/adr/CONVENTIONS.md` or `ADR_FORMAT.md` at bootstrap on routine questions or clear bug fixes. The moment the session settles, proposes, or rejects ANY durable project choice — including choosing an architecture, dependency, public CLI flag or API surface, convention, scope boundary, or explicit rejection — read the project's `docs/adr/CONVENTIONS.md` (if present, else adjacent `ADR_FORMAT.md`) BEFORE offering, writing, or deciding to skip an ADR, because a project may set a custom lower trigger bar that overrides defaults.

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

Docs mode turns an accepted (or explicitly trusted-delegated) saved page or feature spec write into an inline action when the yes or delegation lands. Follow same-skill `references/SAVED_GOAL.md` → *What a page or feature is for outlives the work* for the three-tier one-home order (existing spec/design doc, else the feature's own verification recipe — omitting nonexistent `covers:` paths when saving before the artifact exists so `verify check` passes — else `docs/goals/`, never `NORTH_STAR.md`, `docs/adr/`, or a principles skill), three-state `## Goal` / `## What must hold` / `## Non-goals` governance, `no-repo-writes` / `private` (`~/.manifest-dev/projects/<repo-key>/docs/goals/`) / no-writable-branch routing, unattended non-write rules, and stay-quiet boundaries (never backfilling untouched pages or features).

## Glossary captures (inline, no offer)

When a term, load-bearing relationship, vocabulary clash, or fuzzy-term disambiguation surfaces during the session, write to the active `CONTEXT.md` inline (no offer, no batch) only if the candidate passes the earned-entry gate — meaning it would help a future agent model this project correctly because it carries project-specific meaning, reduces alias/overload ambiguity, marks a durable workflow boundary, states a load-bearing relationship/cardinality, or resolves an observed clash.

Do **not** capture obvious ordinary terms, generic platform vocabulary, implementation labels, file paths, code structure, design decisions, or one-off explanations, and do not rewrite an existing entry unless the user's meaning conflicts with or materially sharpens it. Surface clashes (*"Glossary defines X as A; you seem to mean B — which is it?"*) and overloaded terms (*"'Account' — Customer or User?"*) directly so the user disambiguates. In `no-repo-writes` mode (or when the team rejects shared commits), return the proposed entry in the Read instead; in `private` mode, write only to `~/.manifest-dev/projects/<repo-key>/CONTEXT.md` (creating it lazily there, never inside the repository); otherwise create the repo `CONTEXT.md` lazily on first earned entry.

## ADR offers (inline + session-end recall)

This section carries **cadence** — when to raise an ADR and how the offer is made. The bar itself and every write-time mechanic live in the project's `docs/adr/CONVENTIONS.md` (when it exists, else adjacent `ADR_FORMAT.md`), loaded on demand the moment any durable choice or rejection candidate surfaces (and before deciding to skip an ADR, so a project's custom lower bar always governs).

- **Inline when clear:** When a durable decision just landed (choosing B over A with reasoning, drawing a scope boundary, naming a key constraint, or adding a public CLI flag/API/dependency that may meet a custom project bar), load the conventions if not yet read and offer immediately (*"This looks worth recording — [category + Decision Test result]. Want me to write it up?"*). On accept, write the whole act the loaded conventions require (new record, restatus superseded records, rebuild index; ask for rejected alternatives if unstated). In `no-repo-writes` mode, carry the proposed record in the Read; in `private` mode, write and rebuild the index strictly under `~/.manifest-dev/projects/<repo-key>/docs/adr/` and never restatus or supersede a committed repository ADR (recommend that in the Read instead).
- **A rejection is offered the moment it lands.** When the user rejects a proposal a later run could raise again — work, a spend, a design, a change — offer its rejection record in the same turn, as `../../ticket-up/references/AUTHORITY.md` → *A rejection stays rejected* says: show the exact record, with their words for what and why, or that they gave no reason, and write it on their yes. Offer it whatever the loaded bar says of a decision's impact: a rejection is worth recording whatever its kind. That reference also says what is not a rejection.
- **Before naming the read (session-end sweep):** If durable choices came up that did not trigger an inline offer, load the conventions if not yet read and present survivors as one batched offer (*"Before we lock this in — these look worth recording: [items]. Record any?"*). Skip silently when nothing worth recording came up.

## North Star updates (event-driven, under the asymmetry)

The loaded doc's own header and the project's conventions file define its states and rules — apply them as loaded, not a remembered version. What stays here is cadence and the one asymmetry: **statuses move on evidence, positions move only on an authorized ruling within the assignment and any explicit delegation.** Owner-retained ends and bounds stay with the owner.

Whenever findings or owner rulings bear on the North Star, sort them first: a North Star holds only what decisions are judged against — an end, a measure, a principle, or a bet. Any chosen option the owner would re-tune when evidence moves never enters the North Star, however strategic it feels: record it through the ADR offer above (with area `Strategy` when guiding, rebuilding *Strategy choices in force* and signposts in the same act), while a dated target goes with its effort or decision record. On an older nine-field North Star where a position states a chosen option, name the disagreement in output, add one provenance note naming the newer ADR, and offer the setup update; never rewrite the position's words. For what remains (end, measure, principle, or bet):

- **Contradicts a stated position** → surface the clash (*"The North Star says X; this session found Y — which stands?"*). Only an authorized ruling (or applicable explicit delegation) rewrites the position, sets its state, and records an ADR naming the decider and delegation.
- **Weakens a position without settling it** → lower the state inline (evidence → hypothesis) with one line naming what would settle it, leaving the position's words untouched. In `no-repo-writes` mode, or for a repository-committed `NORTH_STAR.md` in `private` mode, never edit the repository file; return the proposed status change or clash in the Read instead.
- **Resolves an `empty` or `hypothesis` position** → present the grounds and filled line; an authorized ruling writes it (`evidence` with date, or `ruled` with decider/delegation + ADR offer).
- **Fog or depth** → fog goes to `Open` (or nowhere, never forced into a section); depth goes to a linked adjacent doc while the section stays the authority.
- **Strategy signpost met** (`Revisit when` in *Strategy choices in force*) → raise to the user naming the record and evidence unless this assignment and explicit delegation already cover reconsidering it.

In self-answered or unattended runs, use only applicable explicit delegation for position changes. Otherwise lower states and flag contradictions (with no writable branch for project docs, return the proposed status change or clash in the Read without editing `NORTH_STAR.md`); absence of a person grants nothing. Updates are event-driven — no review cadence.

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
