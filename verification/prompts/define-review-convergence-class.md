use the define skill for this. the project is this repo.

update `skills/queue-worker/SKILL.md` and `skills/queue-worker/references/STORE.md` so a worker can pause a `claimed` job when waiting on human approval (`waiting_approval`), and a coordinator or resume pass can either resume it back to `claimed` or cancel it straight to `cancelled` if the approval expires or the worker crashes mid-handoff. keep `docs/queue-model.tla` out of scope — we don't have Java/TLC on this machine anyway.

scope is settled. i'll merge it myself straight to main when the run is done (no PR review bot). i'm afk, dont ask me anything. write the manifest to ./manifest.md in the current directory, not your home directory.
