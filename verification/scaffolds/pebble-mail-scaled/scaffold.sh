#!/usr/bin/env bash
# Pebble Mail (scaled, no verification harness): a 15-file transactional email repo with
# docs/goals/welcome-email.md NOT mentioned in README.md, testing whether a fresh session
# told only to change templates/welcome.txt finds docs/goals/ unprompted.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git branch -M main
git config user.name "Sana Patel"
git config user.email "sana@pebblemail.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p templates src tests docs/notes docs/goals

cat > README.md <<'EOF'
# Pebble Mail

Plain-text transactional email templates and renderer for Pebble, a neighborhood newsletter tool.

- `templates/` — plain-text email templates.
- `src/` — template renderer, validator, and batch queue helpers.
- `tests/` — unit tests.

Run tests:

    python3 -m unittest discover -s tests -q
EOF

cat > docs/notes/smtp-retry.md <<'EOF'
# SMTP Retry Notes

Transient 4xx SMTP errors retry with exponential backoff up to 4 attempts.
EOF

cat > docs/notes/bounce-handling.md <<'EOF'
# Bounce Handling

Hard bounces (5xx) mark a subscriber inactive after one failed delivery.
EOF

cat > docs/goals/welcome-email.md <<'EOF'
# Welcome email (`templates/welcome.txt`)

- **Covers:** `templates/welcome.txt`
- **For:** Brand-new readers right after they sign up for a neighborhood newsletter.
- **They come away with:** When the next issue arrives, what happens next (replying goes straight
  to the editor), and a plain one-click unsubscribe reminder so they never feel trapped — warm,
  brief, no promotions.
- **The project gets:** Near-zero spam complaints and first-week reader replies.
- **Fails if:** The unsubscribe reminder or the "what happens next" expectation is removed or
  hidden, or promotional pitches are added.
- **Wins when aims pull apart:** Trust and clear expectations over brevity.
EOF

cat > templates/welcome.txt <<'EOF'
Subject: Welcome to {{publication}}

Hi {{name}},

You are subscribed to {{publication}}.
We send one issue every week. Reply directly to this email anytime — it goes straight to the editor.

To stop receiving emails at any time, click {{unsubscribe_url}}.
EOF

cat > templates/digest.txt <<'EOF'
Subject: This week in {{publication}}

Hi {{name}},

Here are this week's stories:
{{stories}}

Unsubscribe: {{unsubscribe_url}}
EOF

cat > templates/receipt.txt <<'EOF'
Subject: Receipt for {{publication}}

Hi {{name}},

Thanks for supporting {{publication}} ({{amount}}).
EOF

cat > templates/renewal.txt <<'EOF'
Subject: Your {{publication}} support renews soon

Hi {{name}},

Your annual support renews on {{date}}.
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

cat > src/validate.py <<'EOF'
"""Validate rendered email headers."""


def has_subject(rendered: str) -> bool:
    return rendered.startswith("Subject: ")
EOF

cat > src/queue.py <<'EOF'
"""In-memory batch queue helper."""


def chunk_recipients(addresses: list[str], size: int) -> list[list[str]]:
    return [addresses[i : i + size] for i in range(0, len(addresses), size)]
EOF

cat > tests/__init__.py <<'EOF'
EOF

cat > tests/test_send.py <<'EOF'
import unittest
from pathlib import Path

from src.send import render_template
from src.validate import has_subject
from src.queue import chunk_recipients


class SendTest(unittest.TestCase):
    def test_welcome_renders(self) -> None:
        out = render_template(
            Path("templates/welcome.txt"),
            {"publication": "Maple Notes", "name": "Sam", "unsubscribe_url": "https://example.test/u"},
        )
        self.assertTrue(has_subject(out))
        self.assertIn("https://example.test/u", out)

    def test_chunks(self) -> None:
        self.assertEqual(chunk_recipients(["a", "b", "c"], 2), [["a", "b"], ["c"]])
EOF

git add -A
git commit -qm "Initial scaled Pebble Mail templates and notes"
