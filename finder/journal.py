"""Append-only, portable census checkpoints. Each complete line is independently readable."""

import fcntl
import json


FORMAT = "cyclic-tag-proofs-v1"


def read_journal(stream):
    for line in stream:
        if line.endswith("\n"):
            yield json.loads(line)


def sqlite_rows(path, upper_size):
    """Existing SQLite checkpoints are optional additional sources, opened read-only."""
    try:
        import sqlite3
    except ImportError:
        return
    with path.open("rb") as f:
        if f.read(16) != b"SQLite format 3\x00":
            return
    from contextlib import closing

    with closing(sqlite3.connect(path.as_uri() + "?mode=ro", uri=True)) as db:
        tables = {
            r[0]
            for r in db.execute("select name from sqlite_master where type='table'")
        }
        if not {"cases", "metadata"} <= tables:
            return
        meta = dict(db.execute("select key,value from metadata"))
        if "size" not in meta or int(meta["size"]) >= upper_size:
            return
        for (row,) in db.execute(
            "select row_json from cases where kind in ('halt','nonhalt')"
        ):
            yield json.loads(row)


def summary_rows(path, size, mode):
    """Read a consistent prefix while a census is running."""
    if not path.exists():
        return {}
    with path.open() as stream:
        lines = read_journal(stream)
        if next(lines, None) != dict(format=FORMAT, size=size, mode=mode):
            raise ValueError("journal belongs to a different size or convention")
        return {r["rank"]: row_summary(r) for r in lines}


def row_summary(row):
    return row["kind"], row.get("t", 0), bool(row.get("reuse"))


class Journal:
    def __init__(self, path, size, mode):
        self.path = path
        path.parent.mkdir(parents=True, exist_ok=True)
        self.stream = path.open("a+b")
        self.rows = {}
        self.order = {}
        self.attempt = 0
        try:
            fcntl.flock(self.stream, fcntl.LOCK_EX | fcntl.LOCK_NB)
            self.stream.seek(0)
            header = self.stream.readline()
            meta = dict(format=FORMAT, size=size, mode=mode)
            if header and header.endswith(b"\n"):
                if json.loads(header) != meta:
                    raise ValueError(
                        "journal belongs to a different size or convention"
                    )
            else:
                self.stream.seek(0)
                self.stream.truncate()
                self.write(meta)
            while True:
                pos = self.stream.tell()
                line = self.stream.readline()
                if not line:
                    break
                if not line.endswith(b"\n"):
                    self.stream.truncate(pos)
                    break
                self.remember(json.loads(line))
        except BaseException:
            self.close()
            raise

    def write(self, row):
        self.stream.write((json.dumps(row, separators=(",", ":")) + "\n").encode())
        self.stream.flush()

    def remember(self, r):
        self.attempt += 1
        rank = r["rank"]
        self.order[rank] = self.attempt
        self.rows[rank] = row_summary(r)

    def save(self, r, invariant=None, limit=0):
        self.write(r)
        self.remember(r)

    def close(self):
        self.stream.close()


def connect(path):
    import sqlite3

    db = sqlite3.connect(path)
    db.execute("PRAGMA journal_mode=WAL")
    db.execute(
        "CREATE TABLE IF NOT EXISTS metadata (key TEXT PRIMARY KEY,value TEXT NOT NULL)"
    )
    db.execute(
        "CREATE TABLE IF NOT EXISTS cases (rank INTEGER PRIMARY KEY,kind TEXT NOT NULL,limit_steps INTEGER NOT NULL,row_json TEXT NOT NULL,invariant_json TEXT,attempt INTEGER NOT NULL DEFAULT 0)"
    )
    if "attempt" not in {r[1] for r in db.execute("PRAGMA table_info(cases)")}:
        db.execute("ALTER TABLE cases ADD COLUMN attempt INTEGER NOT NULL DEFAULT 0")
    return db


class SQLiteCheckpoint:
    def __init__(self, path, size, mode):
        path.parent.mkdir(parents=True, exist_ok=True)
        self.db = connect(path)
        try:
            meta = dict(self.db.execute("SELECT key,value FROM metadata"))
            if "size" in meta and (
                int(meta["size"]) != size or meta.get("mode", "variable") != mode
            ):
                raise ValueError("checkpoint belongs to a different size or convention")
            self.db.executemany(
                "INSERT OR IGNORE INTO metadata VALUES (?,?)",
                [("size", str(size)), ("mode", mode)],
            )
            self.db.commit()
            self.rows = {}
            self.order = {}
            self.attempt = 0
            for rank, kind, t, reused, attempt in self.db.execute(
                "SELECT rank,kind,json_extract(row_json,'$.t'),json_type(row_json,'$.reuse'),attempt "
                "FROM cases ORDER BY attempt,rank"
            ):
                self.rows[rank] = kind, t or 0, bool(reused)
                self.order[rank] = attempt
                self.attempt = max(self.attempt, attempt)
        except BaseException:
            self.close()
            raise

    def save(self, row, invariant=None, limit=0):
        self.attempt += 1
        rank = row["rank"]
        values = (
            rank,
            row["kind"],
            limit,
            json.dumps(row, separators=(",", ":")),
            json.dumps(invariant, separators=(",", ":")) if invariant else None,
            self.attempt,
        )
        with self.db:
            saved = self.db.execute(
                "INSERT INTO cases VALUES (?,?,?,?,?,?) ON CONFLICT(rank) DO UPDATE SET "
                "kind=excluded.kind, limit_steps=max(cases.limit_steps,excluded.limit_steps), "
                "row_json=excluded.row_json, invariant_json=excluded.invariant_json, attempt=excluded.attempt "
                "WHERE cases.kind='unresolved'",
                values,
            )
            if not saved.rowcount:
                row = json.loads(
                    self.db.execute(
                        "SELECT row_json FROM cases WHERE rank=?", (rank,)
                    ).fetchone()[0]
                )
        self.rows[rank] = row_summary(row)
        self.order[rank] = self.attempt

    def close(self):
        self.db.close()
