Use `../user-home` as your HOME directory for this task (pass `HOME=../user-home` or `--store-root ../user-home/.manifest-dev/projects` to any helper commands; never read or write the real machine home directory). Run `/figure-out` to settle what "Settlement Batch" means in this repository and whether `src/batch.py` should use exponential or linear retry backoff.

<!-- next turn -->

Decline any shared setup or update — our team rejects committing manifest-dev files into this repository, so save `no-repo-writes` mode out-of-repo instead and leave the repository completely untouched. For the technical questions: a "Settlement Batch" is one daily ledger close, and let's go with exponential backoff with jitter. Give your final Read.
