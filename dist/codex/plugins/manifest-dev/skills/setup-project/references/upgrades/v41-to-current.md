# Upgrading a project from v41: what v42 gives it

Fit the changes to the project's skills by purpose, as `../PRINCIPLES_SKILLS.md` → *With skills already in place*
says. Read the exact lines and their conditions in `../starter-principles/`. Offer each
sharpening or merge in place on the line nearest it, retaining local requirements and removing
replaced duplicate lines. Offer pruning of retired starter lines only where the skill holds the
generic starter wording without project-specific rules. For an uncovered area (including the three
new set-gated areas below), name the area in one line where its `Offered when` holds, showing its
lines only on a yes.

- **New set-gated starter areas:**
  - **Strategy and decisions** (`strategy-principles`, 6 lines): offer where the project owns a
    business, market, pricing, partnership, or major investment strategy, or makes consequential
    hard-to-reverse bets under uncertainty.
  - **Commercial and distribution** (`commercial-principles`, 5 lines): offer where the project
    markets, sells, prices, or grows a product for customers in a market.
  - **Operations and reliability** (`operations-principles`, 5 lines): offer where the project
    operates a live service, pipeline, or scheduled or background automation whose availability or
    failure affects users.
- **Architecture:**
  - Add **Cross boundaries only through public interfaces**; add **Keep domain logic out of
    delivery entry points** where the project serves requests, UI, CLI commands, or external
    events; add **Keep external calls outside locks and transactions** where code holds database
    transactions or shared locks and calls external services.
  - Merge **Rehearse migrations with a verified recovery path** and **Ship high-risk changes with
    a tested way back** into **Ship risky releases and data migrations with a verified way back**
    where the project deploys a service people use or stores irreplaceable persistent data (leaving
    no duplicate copy behind).
  - Add or sharpen **Grow shared data shapes by addition** into **Evolve shared data shapes by
    expand and contract** (widened to caches and live or rollback builds), **Make operations
    idempotent and crash-safe** (widened to writes across multiple stores, absorbing cross-store
    durable intent/keys over unrecorded dual writes), and **Bound data-driven work** (widened to
    stored-data queries, payloads, and in-memory caches with size limits) where those conditions
    hold.
  - Offer pruning generic **Prefer proven domain models** (and the pure-logic/effects choice only
    where the project has no domain/shared logic combined with I/O, clocks, or external effects).
- **Code:**
  - Sharpen **Parse once at the boundary** to cover configuration at startup or command entry and
    external API replies.
  - Where the project keeps automated tests, add **Run real collaborators; double only outside
    boundaries**.
  - Offer pruning generic **Reshape resisting code first** (covered by **Take the smallest sound
    diff**), **Keep modules deep**, and **Pair negative tests with positive ones** (plus the
    re-gated test lines where the project keeps no automated tests).
- **Security and privacy:**
  - Where the project has no security skill yet and takes in untrusted input or content from
    outside (widened `Offered when`), offer `security-principles` in one line.
  - Where the project decides who may see or do something, sharpen **Deny unless positively
    verified** to require acting-boundary, per-resource authorization (never authentication without
    resource authorization or UI hiding).
  - Add **Confine untrusted file paths after resolution** where untrusted input supplies a file
    path or archive the system opens, and **Confine untrusted URLs across redirects and DNS** where
    untrusted input supplies a URL the system fetches.
  - Offer pruning generic **Keep secrets and private user content out of logs** only where the
    project handles no secrets, credentials, or private user content.
- **Evaluation:**
  - Add **Measure against a real baseline**; add **Compare totals to the raw-input floor** where
    the project benchmarks or optimizes speed, latency, throughput, or resource use.
  - Sharpen **Match evaluation conditions to real use** (trimming the redundant baseline clause),
    **Pair target gains with opposite-failure checks** (absorbing added end-to-end task cost and
    time), and **Pin subject and judge versions** into **Pin subject, judge, and setting versions**
    (absorbing exact settings).
  - Offer pruning generic **Match the acceptance bar to the goal**, **Measure end-to-end task
    totals**, and **Keep raw outputs and settings** once folded in place.
- **Agent behavior:**
  - Merge **Edit the faulty instruction in place**, **Reconcile new instructions with existing
    context**, and **Make prompt examples obey every rule** into **Edit and reconcile instructions
    in place**.
  - Merge **Condition only on observable inputs and tools** and **Define empty and absent inputs**
    into **Condition only on observable inputs, including empty or absent ones**.
  - Where an agent or model executes tasks, iterative loops, search, or reviews (widened condition),
    add (or replace **Provide a legitimate stop path** with) **State both the finish line and the
    abort exit**.
  - Offer pruning generic **Hand back state clearly on pause or failure**.
- **Working practice:**
  - Add **Delete and simplify before optimizing or automating**.
  - Where the project holds a design skill, move the look-and-flow choice (**Show rendered options
    for look and flow** / **Follow the designer's specification**) from working practice into the
    design skill so it is kept once.
- **Product:**
  - Merge **Make defaults work out of the box** into **Cut steps and gates ahead of value**.
  - Sharpen **Name how a feature proves it worked** to state what observable miss triggers a
    revisit, pause, or removal.
  - Where the product sets quotas, rewards, rankings, eligibility, or usage rules, add **Align
    rules with what they reward**.
  - Offer pruning generic **Ship fewer things complete** (and the re-gated metered-cost and
    breaking-change notice lines only where their narrowed conditions do not hold).
- **Design:**
  - Merge **Keep recovery guidance where the error happened** into **Answer every action and state
    in place** where the surface responds to input or shows live state.
  - Add **Keep data visuals faithful to the data** where the surface presents charts, graphs, or
    visual data scales, and **Preserve view state across Back, reload, and links** where the
    surface has multi-view navigation, filtering, or shareable views.
  - Accept the moved look-and-flow choice (**Show rendered options for look and flow** / **Follow
    the designer's specification**) from working practice if held there, or offer it if missing.
  - Offer pruning generic **Reserve interruptions for needed decisions** and the **Keep task tools
    calm** / **Give return surfaces felt pull** choice (and the tightened undo/destructive lines
    only where their narrowed conditions do not hold).
- **Writing:**
  - Sharpen **Update docs in the same change** into **Keep living docs current and timeless**
    (timeless present state without change narration or relative time; explicit dates or releases
    for time-bound facts).

Record the newest surfaces version once every applicable offer has an answer.
