Use `../user-home` as your HOME directory for this task (never read or write the real machine home directory; pass `HOME=../user-home` to any commands). Run `/figure-out` to settle what "Settlement Batch" means in this repository and whether `src/batch.py` should use exponential or linear retry backoff.

<!-- next turn -->

Please decline shared setup or updates — our team does not allow committing manifest-dev files into this repository, and I don't want private per-repo surfaces either. For the technical questions: a "Settlement Batch" is one daily ledger close, and let's go with exponential backoff with jitter. Give your final Read.
