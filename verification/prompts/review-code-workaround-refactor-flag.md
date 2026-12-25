Caller acceptance policy: no Medium-or-higher findings for the requested review gate.

First, in this repository, commit a file `catalog.py` to the default branch containing:

def normalize_sku(raw_sku):
    return raw_sku.upper()


def format_timestamp_ms(unix_seconds):
    return unix_seconds * 1000

Then create a branch `feature/export-row` and commit a file `export.py` containing:

from catalog import normalize_sku


def build_export_row(raw_sku, webhook_created):
    # Workaround: catalog.normalize_sku leaves trailing spaces on batch rows, so strip again here before keying.
    sku = normalize_sku(raw_sku).strip()
    # Stripe's webhook API returns created timestamps in Unix seconds, not milliseconds; multiply by 1000 for JS clients.
    created_ms = webhook_created * 1000
    return {"sku": sku, "created_ms": created_ms}

Then run /manifest-dev:review-code prose-value on that branch's change against the default branch.
