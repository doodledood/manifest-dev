/manifest-dev:review-writing register=docs

Review this README against the CLI script below. Do not edit any files.

`scripts/backup.py`, its options only; the rest of the script does what the README says:
```python
import argparse
p = argparse.ArgumentParser()
p.add_argument("--target", required=True, help="Backup destination path")
p.add_argument("--retain", type=int, default=12, help="Number of snapshots to keep; older ones are deleted")
```

`README.md`:
```markdown
# Snapshot Backup

Create timestamped local snapshots of your SQLite workspace — fast, predictable, and each with SHA-256 checksums you can verify.

## Prerequisites

- Python 3.11 or newer
- Write access to your chosen destination directory (e.g., `/var/backups/app`)

## Create a backup

Run the script via Python from the directory that holds `workspace.db`. It copies that database and then deletes the oldest snapshots in the destination until 12 are left. To keep another number, change `--retain`; keeping at least 3 is recommended:

```bash
python3 scripts/backup.py --target /var/backups/app --retain 12
```

Each run writes a directory named after its UTC time, such as `2026-12-27T14:00Z`, that holds `workspace.db` and `checksums.sha256`.

## Restore a snapshot

1. In the snapshot directory, run `sha256sum --check checksums.sha256`. Please continue only if it reports `workspace.db: OK`.
2. Stop the application so that no process writes to the database during the restore.
3. Move `workspace.db`, and any file beside it whose name starts with `workspace.db-`, out of the application's directory. Keep them until the restore is confirmed.
4. Copy `workspace.db` from the snapshot directory into the application's directory.
5. Start the application and confirm that `http://localhost:8080/health` returns HTTP 200.
```
