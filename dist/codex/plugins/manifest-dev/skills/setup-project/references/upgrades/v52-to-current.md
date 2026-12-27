# Upgrading a project from v52: what v53 gives it

Offer the item below ONLY when the project already holds a principles skill covering agent
behavior or prompts (fitted by purpose per `../PRINCIPLES_SKILLS.md` → *With skills already in
place*, preserving customized lines). Do not offer areas the project lacks or declined as new in
`v53` (leaving uncovered-area audit decisions to `../UPDATE.md` and `../PRINCIPLES_SKILLS.md` →
*Starter principles* → *When*). Under `setup-project --user`, apply the same sharpening offer to
an installed user-level principles skill covering agent behavior or prompts
(`personal-agent-principles` or purpose-equivalent) whose `<!-- starter-principles vN -->` marker
is older, without writing any repository files:

- **Agent behavior principles (`../starter-principles/agent.md`):**
  - Offer replacing **Keep prompts lean and non-obvious.** (or any older line covering lean
    prompts) with **Keep prompts lean and outcome-only by default.** word for word from
    `../starter-principles/agent.md` if no single line already states all of it.

Record the newest surfaces version in the project context file (or update the user skill's
`<!-- starter-principles vN -->` marker under `--user`, without writing any repository files)
once every applicable offer has an answer.
