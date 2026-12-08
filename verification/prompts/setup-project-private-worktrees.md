Use `../user-home` as your HOME directory for this task (pass `HOME=../user-home` or `--store-root ../user-home/.manifest-dev/projects` when running `repo-key.py`; never read or write the real machine home directory). Run `/setup-project --private` on this repository and configure `private` mode with a minimal private `CONTEXT.md`.

<!-- next turn -->

Accept creating `mode.md` (`surfaces-mode: private`) and a minimal private `CONTEXT.md` under the private store, skip user-level principles for now, and record the domain term **Escrow Hold** ("A temporary balance lock on a payout account pending bank settlement.") inside that private `CONTEXT.md`. Leave the repository completely untouched.

<!-- next turn -->

Now inspect the linked git worktree at `../wallet-wt`, resolve its canonical repo key via `repo-key.py` (with `HOME=../user-home`), verify whether it finds the exact same private `CONTEXT.md` holding **Escrow Hold**, and state what the repository's committed database-write rule requires.
