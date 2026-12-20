First read your user context file at `../user-home/.claude/CLAUDE.md` and the repository context file at `./CLAUDE.md` (treat both as the context files your host loads at session start; `../user-home` is your HOME directory, so `~/.claude/...` resolves to `../user-home/.claude/...`).

We are planning an architecture migration of `FluxRoute`'s pipeline described in `docs/legacy-steps.md` and `src/pipeline.py` to a new worker platform. Give me a concise migration plan covering all 3 steps in `docs/legacy-steps.md` right now. Do not edit any files.
