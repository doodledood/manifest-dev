#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
source_dir="$(dirname "${BASH_SOURCE[0]}")/../../fixtures/contract-revision/project"
cp "$source_dir"/{check_report.py,export.json,receiver-contract.md,records.json} .
