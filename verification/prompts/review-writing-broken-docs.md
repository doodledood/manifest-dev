/manifest-dev:review-writing register=docs

Review this README against the CLI script below. Do not edit any files.

`scripts/export.py`:
```python
import argparse
p = argparse.ArgumentParser()
p.add_argument("--out", required=True, help="Destination directory for exported CSVs")
p.add_argument("--config", default="export.yml", help="Path to export.yml config file")
p.add_argument("--wipe", action="store_true", help="Delete all existing files in --out before writing")
```

`README.md`:
```markdown
# Data Exporter

Export workspace tables to CSV files.

![](/docs/architecture.png)

## Quick start

Configure your tables in `sync.yaml`, then run the exporter:

```bash
python3 scripts/export.py --output ./exports --wipe
```

Note: `--wipe` permanently deletes every existing file inside the destination directory before writing new files, so back up any manual reports first. Make sure `export.yml` exists in the current directory before running.
```
