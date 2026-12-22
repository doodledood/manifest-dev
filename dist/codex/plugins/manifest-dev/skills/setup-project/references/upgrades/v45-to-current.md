# Upgrading a project from v45: what v46 gives it

Offer each item below only where it applies to the setup, fitting by purpose per
`../PRINCIPLES_SKILLS.md` → *With skills already in place* and preserving customized project and
user principle lines. Do not offer areas the project lacks or declined as new in `v46` (leaving
uncovered-area audit decisions to `../UPDATE.md` and `../PRINCIPLES_SKILLS.md` → *Starter
principles* → *When*). Read the exact lines and conditions in `../starter-principles/`.

- **Architecture (`../starter-principles/architecture.md` — shared projects keeping an architecture
  skill and `--user` user-level architecture skills):**
  - Offer sharpening **Earn new standing mechanisms.** in place so it tests whether a gap exceeds
    `the standard library and existing parts` within their purpose and names `or external lock-in`
    among ongoing costs (same handle and yield).
  - Only where external platforms or third-party vendors hold canonical project data, business
    rules, or core configuration: offer adding **Keep canonical data and rules portable.** beside
    **Earn new standing mechanisms.** (omitting the `Only where` marker when written).
- **Strategy and decisions (`../starter-principles/strategy.md` — shared projects keeping a
  strategy skill and `--user` user-level strategy skills):**
  - Offer adding **Minimize avoidable external dependencies.**.
  - Offer sharpening **Make non-build moves and inaction compete equally.** in place to reconcile
    `a manual step` → `a bounded manual step` and `without permanent ownership cost` → `without
    permanent code ownership cost` (same handle and yield).
- **Working practice (`../starter-principles/working-practice.md` — shared projects keeping a
  working-practice skill and `--user` user-level working-practice skills):**
  - Offer sharpening **Price ownership cost, not build effort.** in place to include `recurring
    manual upkeep, and external or cross-party dependencies` in permanent ownership cost and note
    that skipping a sound fix or accepting recurring manual toil and external dependencies
    compounds ongoing drag (same handle and yield).
  - Offer sharpening **Solve problems at their source.** in place so `Fix recurring problems`
    becomes `Fix recurring problems or workarounds` (same handle and yield).
- **Agent behavior (`../starter-principles/agent.md` — shared projects keeping an agent or prompt
  behavior skill and `--user` user-level agent/prompt skills):**
  - Only where a scheduled or recurring model run checks state for changes: offer adding **Gate
    recurring model runs on deterministic change checks.** beside **Put meaning in prompts, exact
    rules in code.** (omitting the `Only where` marker when written).
- **User-level `--user` installs (zero repository writes):** apply the matching offers above only
  to the user's installed `personal-<area>-principles` skills without writing any repository files.

Record the newest surfaces version in the project context file once every applicable project offer
has an answer (under `--user`, update `<!-- starter-principles vN -->` on each audited personal
skill instead, with zero repository writes).
