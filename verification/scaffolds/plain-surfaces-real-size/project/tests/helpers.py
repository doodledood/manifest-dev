from __future__ import annotations

import sqlite3
import tempfile
from pathlib import Path

from moorline import db


def fresh_db() -> sqlite3.Connection:
    path = Path(tempfile.mkdtemp()) / "moorline.db"
    conn = db.connect(path)
    db.migrate(conn)
    conn.execute("INSERT INTO members (id, name, email) VALUES (1, 'Ada', 'ada@example.org')")
    conn.commit()
    return conn
