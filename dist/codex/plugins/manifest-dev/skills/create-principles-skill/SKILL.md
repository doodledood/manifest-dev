---
name: create-principles-skill
description: 'Create or refresh a project or user-level (`--user`) skill that holds one area''s principles — how the project''s people or the user personally want design, product, prompts, architecture or other work done, and why — starting from the starter principles this workflow ships for the area and honed by what they already said, so agents with or without manifest-dev start that work from it. Use when the user asks to create a principles skill, capture how the team or the user does design, product, code or architecture work, or refresh an area''s principles; with no area named, it offers the areas worth one.'
argument-hint: '[area] [--user] [--autonomous] [--no-log]'
user-invocable: true
---

Create or refresh one area's principles skill — for the project by default, or as a portable user-level `personal-<area>-principles` skill when `--user` is given. `../setup-project/references/PRINCIPLES_SKILLS.md` holds the method: what a line must be, both project and user-level shapes and pointer lines, which areas are worth a skill, and how lines are written and pruned. figure-out does the work with its whole investigation discipline; this skill adds the brief below.

Invoke the figure-out skill with the brief below and the arguments given, forwarding `--autonomous` and `--no-log` when given. Run it attended unless `--autonomous` was given. When `--user` is given, no project is required and nothing is written inside any repository — follow `../setup-project/references/PRINCIPLES_SKILLS.md` → *User-level principles skills*, passing `--no-docs` to keep any repository untouched while executing accepted user-level skill and pointer writes inline on the user's explicit yes. Without `--user`, if no project is in reach — or if the repository's `~/.manifest-dev/projects/<repo-key>/mode.md` (`../setup-project/references/PRIVATE_SURFACES.md`) records `no-repo-writes` or `private` — say so, offer `--user` for a personal `personal-<area>-principles` skill instead (leaving the repository untouched), and stop without writing until the user chooses.

Brief:

> Create or refresh the principles skill for [the area given] [in user scope as `personal-<area>-principles` when `--user` is given; otherwise for the active project], following `../setup-project/references/PRINCIPLES_SKILLS.md` (and its *User-level principles skills* section under `--user`), starting from the area's starter set where one ships (*Starter principles* there); with no area given, offer the areas that file's bar admits, the starter areas the project or user works in among them. The read names each line written, each candidate left out and where it belongs instead.
