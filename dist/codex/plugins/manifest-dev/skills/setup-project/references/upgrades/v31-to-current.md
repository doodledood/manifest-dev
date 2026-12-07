# Upgrading a project from v31: what v32 gives it

Apply these four updates to the principles skills the project already keeps, matching each starter
set by what the skill says it is for rather than its name (as `../PRINCIPLES_SKILLS.md` → *With
skills already in place* says). Do not re-offer unchanged lines merely for prose brevity, and do
not run a full fit-change sweep over lines the project already declined.

1. **Closing concrete-choice citation sentence (every existing principles skill):**
   Offer adding one sentence to the end of each principles skill's closing `"fresh start"`
   paragraph (inside that final paragraph, not as a new paragraph):
   `Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.`

2. **New, sharpened, widened, and repaired starter lines (per existing area skill):**
   For each area the project keeps a skill for, offer only the items below whose `Only where`
   condition holds for this project and whose substance the skill does not already carry — offering
   each sharpening in place on the nearest existing line rather than adding a duplicate line (read
   exact starter wording and conditions from `../starter-principles/`):
   - **Working practice:**
     - *Added:* **Attack the premise** (after two failed fixes under one assumption, write it down and test it directly before a third) and **Automate repetitive work** (small rerunnable script proved on one unit first for repetitive sweeps, migrations, analyses, or multi-case checks, without requiring throwaway scripts to be committed).
   - **Code:**
     - *Added:* **Keep state narrow** (mutable state in the narrowest scope its lifetime needs), conditional (`Only where the project uses a static type system:`) **Let the type checker hold** (narrow, parse, or remodel rather than unsafe casts or catch-all defaults), and **Pair negative tests with positive ones** (pair any `"never happens"` test with a positive case exercising the real path).
     - *Sharpened:* **Fix root causes across every caller** (no downstream guard/retry/fallback silencing an impossible state); **Migrate callers and delete legacy code** (migrate internal callers and delete shims and obsolete tests in the same change); **Parse once at the boundary** (internal code trusts the converted form without redundant re-validation); **Model the domain in data structures** (collapse coupled flags and scattered phase conditionals into one structure); **Match surrounding conventions or replace everywhere** (closes open-ended yield loophole); **Test observable behavior, not internals** (two-edit test); **Write concrete, falsifiable test expectations** (concrete inputs and literal requirement-derived values, no fixture-asserts-fixture); **Show the bug failing before the fix** (fails for the predicted defect itself, not setup or syntax errors).
   - **Architecture:**
     - *Added (conditional — `Only where concurrent actors write state:`):* **Separate before serializing** (per-writer owned record/file/key/branch combined on read before shared locks).
     - *Sharpened / widened:* **Earn new standing mechanisms** (allows real current product requirements existing parts cannot fill); **Shape for committed plans, not speculation** (committed plans or existing second user); **Share a definition before a central service** (conditional — `Only where several services, or code owned by several teams, must behave alike:`; accurate trade-off between coordinated caller releases and network/runtime coupling); **Make operations idempotent and crash-safe** (conditional — widened to `Only where operations can be retried, arrive twice, or restart midway:`, plus atomic or stale-detectable crash leftovers); **Give each lifecycle one transition owner** (conditional — widened to `Only where records move through lifecycle states:`); **Bound data-driven work** (conditional — widened to `Only where the code runs loops over external work, retries, or calls to outside services:`); **Give every wait an exit** (conditional — `Only where the code waits on something outside it:`; plain timed-out, failed, or escalated exit); **Rehearse migrations with a verified recovery path** (conditional — widened to `Only where the project stores persistent data that cannot be regenerated from inputs:`, rollback or backup restore); **Ship high-risk changes with a tested way back** (conditional — `Only where the project deploys a service people use:`; scoped to high-risk or non-trivially-revertible changes).
   - **Design:**
     - *Sharpened:* **Build accessible visual surfaces** (now unconditional on visual surfaces, yielding for throwaway drafts or changes touching none of controls, focus order, semantics, or contrast); **Explain through form before prose** (replaces `"confusion finding"` jargon); **Keep recovery guidance where the error happened** (conditional — `Only where a surface responds to input:`; generalized beyond form fields); **Test against worst real content** (example-phrased edge cases).
   - **Product:**
     - *Sharpened:* **Build for a real need** (pre-launch bet / legal yield); **Make defaults work out of the box** (where a setting is needed, change it where its effect appears); **Never silently degrade accuracy or completeness** (forbids silent thinning; clearly labelled streaming/paginated/partial/approximate results allowed); **Instrument every flow stage and drop-out** (conditional — `Only where the project collects usage analytics:`; no-stage-change yield); **Cap variable spend with clear fallback UX** (conditional — `Only where usage drives variable per-use cost (such as model calls, messaging, or metered compute):`; queued or told why and how/when to continue); **Give notice before breaking relied-on behavior** (narrowed to breaking changes to documented contracts, interfaces, or established workflows); **Name how a feature proves it worked** (small directly observed capability yield).
   - **Agent behavior:**
     - *Sharpened:* **Keep prompts lean and non-obvious** (replaces manifest-dev dialect `"what the run owes"` and `"explicit rulings"`); **Make prompt examples obey every rule** (explicitly labelled contrast-example yield); **Define empty and absent inputs** (clean single rule); **Test prompt edits on catch and quiet cases** (cosmetic formatting/comment yield).
   - **Evaluation:**
     - *Added (conditional — `Only where the project benchmarks or optimizes speed, latency, throughput, or resource use:`):* **Prove the limiter** (profile or runtime counters before optimizing or claiming a speedup).
     - *Sharpened:* **Verify the check catches a known bad case** (predicted defect itself, not setup error); **Report run count, spread, and power** (report run count and spread alongside every number); **Verify the candidate actually ran** (rule out cached or skipped work).
   - **Security and privacy:**
     - *Sharpened:* **Keep secrets and private user content out of logs** (secrets, credentials, and private user content, with an access-controlled-store yield).
   - **Writing:**
     - *Sharpened:* **Lead with what the reader must decide or do** (adds sequential tutorial/narrative yield); **Prove how-tos from a clean start** (conditional — `Only where the project keeps how-to documents:`; allows clean-environment solo walkthrough).

3. **Optional batch bold handles (one single batch offer):**
   Offer once, as a single optional batch across all existing principles skills, adding plain
   descriptive bold handles (`**Short name.**`) to existing untitled lines while keeping their
   text intact. Note that existing untitled lines remain valid if declined. Never offer prose-only
   rewrites line by line.

4. **Optional prune of retired or newly narrowed-gate starter entries (one single optional offer):**
   If the project's skills hold any of the 11 starter entries retired in v32 — in `design` (spatial
   mapping, coupled controls/manual override, forgiving input formats, entered work survives
   errors, draw-before-write on data surfaces, repeated-action motion speed, reuse patterns
   matching best products), `agent` (single-concern / partial-yields rule), `product` (abstract
   wait-time rule), or `architecture` (local build command, release-ops Choice) — or either `design`
   line whose gate narrowed in v32 where the narrowed condition is false for this project
   (**Keep counts consistent and labelled** where no surface presents numbers or metrics;
   **Make active modes unmistakable** where no surface has modes such as edit/view, draft/live, or
   filtered/full) — list only the ones this project actually holds and offer once to prune them,
   keeping any line the person wants to keep (each written line belongs to the project; projects
   where a narrowed-gate condition still holds need no prose rewrite). If the project holds and
   chooses to keep the coupled-controls / manual-override line from `design`, note that its older
   wording was inverted and offer to reword it so manual overrides are preserved rather than
   silently overwritten.

For any area the project works in that no skill covers, name the area in one line, as a later setup
does.

Record the newest surfaces version only after each applicable offer has an answer.
