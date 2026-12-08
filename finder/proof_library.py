"""Read earlier census evidence. Program families share a periodic sequence of rules."""

from collections import defaultdict
from dataclasses import dataclass
from functools import lru_cache
import gzip
import json
from pathlib import Path
import zlib

from .export_fixed_census import ROOT, CENSUS, trap_dfa, valid_dfa
from .step_languages import StepLanguages


@lru_cache(maxsize=65536)
def family(p):
    """Canonical primitive period and the phase of this program in that period."""
    length = next(
        i
        for i in range(1, len(p) + 1)
        if len(p) % i == 0 and p[:i] * (len(p) // i) == p
    )
    seq = p[:length]
    canonical = min(seq[i:] + seq[:i] for i in range(length))
    return canonical, next(
        i for i in range(length) if canonical[i:] + canonical[:i] == seq
    )


@dataclass(slots=True, eq=False)
class Fact:
    w: str
    p: tuple
    source: str
    data: object

    def read(self):
        if isinstance(self.data, bytes):
            return json.loads(zlib.decompress(self.data))
        return self.data


class Library:
    def __init__(self, size, wanted=None):
        self.size = size
        self.wanted = None if wanted is None else {family(tuple(p))[0] for p in wanted}
        self.groups = defaultdict(dict)
        self.step_languages = StepLanguages()
        self.current = {}

    def accepts(self, p):
        return self.wanted is None or family(p)[0] in self.wanted

    def add(self, w, p, source, row, current=False):
        p = tuple(p)
        if (
            not w
            or not p
            or not self.accepts(p)
            or row["kind"] in ("open", "unresolved")
        ):
            return
        facts = self.current if current else self.groups[family(p)[0]]
        if (w, p) in facts:
            return
        if row["kind"] not in ("halt", "join") and row.get("proof") != "cycle":
            data = json.dumps(row, separators=(",", ":")).encode()
            if len(data) > 160:
                row = zlib.compress(data, 1)
        facts[w, p] = Fact(w, p, source, row)

    def bundled(self):
        registry = json.loads((ROOT / "data/registry.json").read_text())
        machines = json.loads((ROOT / "data/machines.json").read_text())
        seen_automata = set()
        for n, rows in machines.items():
            for r in rows:
                w, p = r["w"], tuple(r["p"])
                # A singleton 1 is also a fixed-size description one symbol shorter.
                cost = int(n) - (w == "1")
                if cost > self.size or not w:
                    continue
                typ, *args = r["proof"]
                if typ == "dfa" and cost < self.size and args[0] not in seen_automata:
                    self.step_languages.add(w, p, f"core/{n}", registry[args[0]])
                    seen_automata.add(args[0])
                if not self.accepts(p):
                    continue
                if typ == "halt":
                    row = dict(kind="halt", t=args[0])
                elif typ == "cycle":
                    row = dict(
                        kind="nonhalt", proof="cycle", entry=args[0], period=args[1]
                    )
                elif typ == "dfa":
                    d = registry[args[0]]
                    if tuple(d["p"]) != p:
                        raise ValueError("registry program mismatch")
                    row = dict(
                        kind="step_dfa",
                        entry=args[1],
                        dfa={k: d[k] for k in ("trans", "starts", "final")},
                    )
                else:
                    raise ValueError(f"unknown registry certificate {typ}")
                self.add(w, p, f"core/{n}", row, current=cost == self.size)
        if self.size >= 10:
            self.fixed_ten()
        for folder in sorted((ROOT / "research").glob("size-*")):
            n = int(folder.name.split("-")[-1])
            if n > self.size:
                continue
            for path in sorted(folder.glob("*.jsonl.gz")):
                fixed = path.name.startswith("fixed-")
                if not fixed and not path.name.startswith("long-"):
                    continue
                with gzip.open(path, "rb") as stream:
                    for line in stream:
                        # Read the small key before decoding multi-megabyte factor tables.
                        key, data = line.strip()[1:-1].split(b",", 1)
                        raw = json.loads(key)
                        w, code = ("1", raw) if fixed else raw.split("_", 1)
                        p = tuple(code.split("_"))
                        if self.accepts(p):
                            self.add(
                                w,
                                p,
                                folder.name,
                                json.loads(data),
                                current=n == self.size,
                            )
        return self

    def fixed_ten(self):
        certs = json.loads(
            gzip.decompress((CENSUS / "certificates.json.gz").read_bytes())
        )
        links = {
            r["src"]: r for r in json.loads((CENSUS / "equivalences.json").read_text())
        }
        for path in (CENSUS / "exact/certificates").glob("*.gz"):
            code = path.name.split(".")[0]
            if not self.accepts(tuple(code.split("_"))):
                continue
            cert = json.loads(gzip.decompress(path.read_bytes()))
            for target, (t, _) in cert["entries"].items():
                certs[target] = dict(
                    kind="protected_factors", entry=t, certificate=cert
                )
        with gzip.open(CENSUS / "census.txt.gz", "rt") as stream:
            for line in stream:
                code, tag, *args = line.split()
                p = tuple(code.split("_"))
                if not self.accepts(p):
                    continue
                if tag == "H":
                    row = dict(kind="halt", t=int(args[0]))
                elif tag == "C":
                    row = dict(
                        kind="nonhalt",
                        proof="cycle",
                        entry=int(args[0]),
                        period=int(args[1]),
                    )
                elif tag == "T":
                    row = dict(
                        kind="step_dfa",
                        entry=int(args[0]),
                        dfa=trap_dfa(p, int(args[1])),
                    )
                elif code in certs:
                    row = certs[code]
                else:
                    link = links[code]
                    row = dict(
                        kind="join",
                        target="1:" + link["dst"],
                        entry=link["t"],
                        target_entry=link["u"],
                    )
                self.add("1", p, "fixed/10", row, current=self.size == 10)

    def add_checkpoint(self, row, source):
        p = tuple(row["P"])
        w = row["W"]
        if row.get("proof") == "step_dfa" and row["kind"] == "nonhalt":
            try:
                valid_dfa(p, row["certificate"])
            except (KeyError, IndexError, ValueError, TypeError):
                return
            self.step_languages.add(w, p, source, row["certificate"])
        self.add(w, p, source, row)

    def checkpoints(self, dirs, exclude=None):
        from .journal import read_journal, sqlite_rows

        for folder in sorted({Path(d).resolve() for d in dirs}):
            for path in sorted(folder.glob("*")) if folder.is_dir() else ():
                if exclude and path == exclude.resolve():
                    continue
                if path.suffix == ".jsonl" and path.is_file():
                    with path.open() as stream:
                        try:
                            meta = json.loads(stream.readline())
                        except (ValueError, UnicodeDecodeError):
                            continue
                        if not isinstance(meta, dict):
                            continue
                        if (
                            meta.get("format") != "cyclic-tag-proofs-v1"
                            or meta["size"] >= self.size
                        ):
                            continue
                        for r in read_journal(stream):
                            self.add_checkpoint(r, path.name)
                elif path.suffix in (".sqlite", ".sqlite3", ".db"):
                    for r in sqlite_rows(path, self.size):
                        self.add_checkpoint(r, path.name)
        return self
