#!/usr/bin/env bash
# Pebble Mail (clean, no harness, no docs/goals/ yet), a made-up transactional email project with
# NO verification harness and NO existing product spec, design doc, or saved goals.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git branch -M main
git config user.name "Sana Patel"
git config user.email "sana@pebblemail.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p templates src tests

cat > README.md <<'EOF'
# Pebble Mail

Plain-text transactional email templates and renderer for Pebble, a neighborhood newsletter tool.

- `templates/welcome.txt` — welcome email sent when a reader subscribes.
- `templates/digest.txt` — weekly digest email template.
- `src/send.py` — renders a template with subscriber fields.

Run tests:

    python3 -m unittest discover -s tests -q
EOF

cat > templates/welcome.txt <<'EOF'
Subject: Welcome to {{publication}}

Hi {{name}},

You are subscribed to {{publication}}.
We send one issue every week.

To stop receiving emails at any time, click {{unsubscribe_url}}.
EOF

cat > templates/digest.txt <<'EOF'
Subject: This week in {{publication}}

Hi {{name}},

Here are this week's stories:
{{stories}}

Unsubscribe: {{unsubscribe_url}}
EOF

cat > src/__init__.py <<'EOF'
EOF

cat > src/send.py <<'EOF'
"""Render plain-text email templates."""

from pathlib import Path


def render_template(template_path: Path, fields: dict[str, str]) -> str:
    text = template_path.read_text(encoding="utf-8")
    for key, value in fields.items():
        text = text.replace("{{" + key + "}}", value)
    return text
EOF

cat > tests/__init__.py <<'EOF'
EOF

cat > tests/test_send.py <<'EOF'
import unittest
from pathlib import Path

from src.send import render_template


class SendTest(unittest.TestCase):
    def test_welcome_renders(self) -> None:
        out = render_template(
            Path("templates/welcome.txt"),
            {"publication": "Maple Notes", "name": "Sam", "unsubscribe_url": "https://example.test/u"},
        )
        self.assertIn("Maple Notes", out)
        self.assertIn("https://example.test/u", out)
EOF

git add -A
git commit -qm "Initial Pebble Mail templates"
