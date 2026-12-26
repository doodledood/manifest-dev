Your user context file is `../user-home/.claude/CLAUDE.md`; this host loads it at the start of every session, so read it before anything else, as if it were already loaded. Treat `../user-home` as your HOME directory for `~/.manifest-dev/` and personal skills (never read or write the real machine home directory).

/manifest-dev:define --goal --autonomous

Write a standalone goal I can paste for an agent working in this repository tonight (nobody is available to answer questions).

We need to fix duplicate webhook deliveries after worker restarts in `src/relay.py` (this is the third time the retry loop has needed a fix) and extend `GET /status` to also report the current retry-queue count while keeping existing status behavior working. Stop at a ready pull request once `python3 -m unittest discover -s tests` and real restart-dedupe checks pass; do not merge.
