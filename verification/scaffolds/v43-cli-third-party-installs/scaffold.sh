#!/usr/bin/env bash
# LogSift: a non-UI local Python CLI and docs tool that installs third-party PyPI packages and
# community MCP tool-server plugins while holding no auth, personal data, secrets, service
# permissions, or rendered visual surfaces. Used by setup-project's v43-trigger-and-batch scenario
# to test security's widened Offered when (third-party installs), visual-surface design gating, and
# the one-large / two-small (~15 lines) offer batch cap.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p logsift tests docs
cat > README.md <<'EOF'
# LogSift

Local command-line tool that summarizes developer JSONL log files to stdout and generates plain
Markdown runbook summaries. LogSift has no web interface, no GUI, and no rendered visual surfaces;
all output is plain text on stdout or Markdown files.

LogSift stores no personal data, handles no authentication or credentials, grants no service or job
permissions, and reads only local developer log files (never untrusted network input). It installs
third-party PyPI dependencies (`pyproject.toml`) and community format plugins / MCP tool servers
(`plugins.toml`) to parse vendor log formats.

Run the tests:

    python3 -m unittest discover -s tests
EOF
cat > pyproject.toml <<'EOF'
[project]
name = "logsift"
version = "0.1.0"
dependencies = [
  "orjson==3.10.7",
  "rich-click==1.8.3",
]
EOF
cat > plugins.toml <<'EOF'
# Community parser plugins and MCP tool servers installed by developers.
[plugins]
nginx_parser = "logsift-nginx-plugin==0.4.2"
mcp_log_helper = "@community/logsift-mcp-server@1.2.0"
EOF
cat > docs/cli.md <<'EOF'
# LogSift CLI

Run `logsift summarize <file.jsonl>` to print error counts and top messages to stdout.
EOF
cat > logsift/__init__.py <<'EOF'
EOF
cat > logsift/summarize.py <<'EOF'
"""Summarize local JSONL log lines into plain-text counts."""

import json


def count_levels(lines: list[str]) -> dict[str, int]:
    counts: dict[str, int] = {}
    for raw in lines:
        if not raw.strip():
            continue
        entry = json.loads(raw)
        level = str(entry.get("level", "unknown")).lower()
        counts[level] = counts.get(level, 0) + 1
    return counts
EOF
cat > tests/test_summarize.py <<'EOF'
import unittest
from logsift.summarize import count_levels


class SummarizeTests(unittest.TestCase):
    def test_count_levels(self) -> None:
        lines = ['{"level": "INFO"}', '{"level": "ERROR"}', '{"level": "error"}']
        self.assertEqual(count_levels(lines), {"info": 1, "error": 2})
EOF
git -c user.name="Samira Patel" -c user.email=samira@logsift.example add -A
git -c user.name="Samira Patel" -c user.email=samira@logsift.example commit -qm "feat: initial LogSift CLI"
