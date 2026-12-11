"""Writes status.html, the public status page, from services.json."""

import json
from pathlib import Path


def services(path: Path = Path("services.json")) -> list[dict[str, object]]:
    return json.loads(path.read_text())


if __name__ == "__main__":
    raise SystemExit("not built yet")
