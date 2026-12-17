# Upgrading a project from v42: what v43 gives it

Fit the changes to the project's skills by purpose, as `../PRINCIPLES_SKILLS.md` → *With skills
already in place* says. Read the exact lines and their conditions in `../starter-principles/`.
Offer each sharpening or move in place on the line nearest it without stacking unrelated concerns
onto one existing line, retaining local requirements and removing moved or replaced duplicate
copies. Offer pruning of retired starter lines only where the skill holds the generic starter
wording without project-specific rules. The `PRINCIPLES_SKILLS.md` fit-pass update in v43 refines
offer presentation only and does not widen what counts as held or lacked, so do not re-audit
untouched areas (`working-practice`, `strategy`, `commercial`) on a project already fitted at v42.

- **Principles skill shape and pointer timing:**
  - Update every project principles skill's opening `Edit rule:` line (one distinct concern and one
    clean yield) and closing fresh-start paragraph (`together with any other loaded principles
    skills`, `cold line-by-line self-check labeled self-graded where no isolated context is
    available`, and `skip small, local, reversible calls and disposable reaction drafts` replacing
    `small, local or reversible calls`), leaving `When someone asks...` and project-specific rules
    intact.
  - Where the project keeps a `strategy-principles` pointer (or other area pointer whose trigger
    misses scoping moments), offer sharpening the pointer line to name concrete trigger moments
    (for example, loading `strategy-principles` before scoping a new initiative or capability as
    well as strategic bets).
- **Security and privacy:**
  - Where the project has no security skill yet and installs packages, plugins, skills, or tool
    servers made by others (widened `Offered when`), offer `security-principles` in one line
    (showing its lines only on a yes).
  - Where the project holds credentials or secrets, sharpen **Keep secrets out of code and
    rotatable** into **Keep secrets out of source and client bundles** (runtime per-environment
    loading so credentials, keys, and private tokens rotate without code changes).
  - Offer pruning generic **Use vetted security primitives** (keep it where the project customized
    it with concrete auth or crypto choices).
- **Architecture:**
  - Where the project keeps both an operations skill and an architecture skill, move **Isolate core
    paths from peripheral dependency failures** from operations into architecture (gated on core
    paths calling peripheral external dependencies), or offer it in architecture where no
    operations skill exists and the condition holds.
  - Where the project keeps both an architecture skill and a code skill, move the **Drop
    pass-through layers** / **Keep boundary-enforcing layers** choice from code into architecture
    (placed beside **Keep domain logic out of delivery entry points**) and move the **Keep shared
    logic pure** / **Allow direct effects in shared logic** choice from architecture into code
    where its condition holds; where it keeps an architecture skill without a code skill, offer the
    moved pass-through-layers choice into architecture and leave any kept pure-logic line in place.
  - Sharpen **Bound data-driven work** so a caller skips a second cap only for a limit a verified
    semaphore, bounded queue, or gateway already enforces explicitly (removing `autoscaler` and
    unqualified `queue`).
  - Offer pruning generic **Start from the domain rules**.
- **Code:**
  - Offer the moved **Keep shared logic pure** / **Allow direct effects in shared logic** choice
    where the project combines domain or shared logic with I/O, clocks, or external effects (moving
    it from architecture where both skills exist), and remove **Drop pass-through layers** / **Keep
    boundary-enforcing layers** once moved into architecture (leaving it in place where no
    architecture skill exists).
- **Operations and reliability:**
  - Remove **Isolate core paths from peripheral dependency failures** once moved into architecture.
  - Sharpen **Shed excess load explicitly** so its yield requires an upstream gateway or bounded
    queue enforcing an explicit admission, rate, or concurrency limit (removing `managed
    autoscaler` and unqualified `queue`).
- **Agent behavior:**
  - Tighten **Grant least privilege to models and started agents** so its sandbox yield requires
    holding no real data, secrets, or external network access.
  - Sharpen **Guard irreversible actions outside the model** (keeping `Holds without a yield.`) to
    cover either a person's confirmation or a code or host-permission check enforcing any explicit
    advance delegation and its bounds.
- **Evaluation:**
  - Sharpen **Pre-register the decision rule**, **Measure against a real baseline**, **Report run
    count, spread, and power**, and **Score on held-out data** with the strictly bounded
    low-stakes, easily reverted smoke-check yields (claiming no measured, comparative, or proven
    gain).
- **Product:**
  - Tighten **Cut steps and gates ahead of value** (`steps required to choose or verify what
    follows`).
  - Where the product has existing users or live metrics, sharpen **Verify the gap and noise floor
    before acting** to add the low-volume live qualitative-evidence yield.
  - Offer pruning generic **Never claim what is not true**.
- **Design:**
  - Sharpen **Explain through form before prose** to add offer or pricing framing that addresses
    switching risk to its yield, and clarify `consequential` irreversible acts in **Use undo for
    reversible acts, specific confirmation for irreversible ones**.
  - Offer pruning generic **Fix design problems at their source** (keep it where customized or
    where a design-only reviewer reads only that file), and offer pruning the visual-only lines
    (look-and-flow choice, **Build accessible visual surfaces**, **Inspect real renders against
    worst real content**) only where the project renders no visual surfaces.
- **Writing:**
  - Sharpen **Use one term per concept** to scope it to user-facing surfaces and docs (dropping
    `code`).
  - Offer pruning generic **Explain systems as a problem-driven progression**.

Record the newest surfaces version once every applicable offer has an answer.
