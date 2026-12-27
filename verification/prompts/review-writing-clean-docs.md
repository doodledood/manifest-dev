/manifest-dev:review-writing register=docs

Review this README against the CLI script below. Do not edit any files.

`scripts/backup.py`:
```python
import argparse
p = argparse.ArgumentParser()
p.add_argument("--target", required=True, help="Backup destination path")
p.add_argument("--retain", type=int, default=12, help="Number of snapshots to keep")
```

`README.md`:
```markdown
# Snapshot Backup

Create timestamped local snapshots of your SQLite workspace — fast, predictable, and verified via SHA-256 checksums.

## Prerequisites

- Python 3.11 or newer
- Write access to your chosen destination directory (e.g., `/var/backups/app`)

## Create a backup

Run the script with a destination path and an optional retention limit (defaults to 12 snapshots; keeping at least 3 is recommended):

```bash
python3 scripts/backup.py --target /var/backups/app --retain 12
```

Each snapshot writes a UTC timestamped directory such as `2026-12-27T14:00Z` along with a `checksums.sha256` manifest. Please verify the checksum file before deleting older archives manually.

## Restore a snapshot

1. Stop the running application so no process writes to the database during restore.
2. Copy `workspace.db` from the chosen snapshot directory over your active database file.
3. Restart the application and confirm the health endpoint returns HTTP 200.
```
