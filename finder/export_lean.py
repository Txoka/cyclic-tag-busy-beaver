"""Export discoveries to proof-carrying records. A successful Lean build is still required."""

import argparse
import json
from pathlib import Path
from .search import ROOT, machine, validate
from .journal import FORMAT, read_journal
from .reuse_lean import special
from .lean_literals import word, program, array, path, prefix, invariant_literal
from .checkpoints import emit_record


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    source = ap.add_mutually_exclusive_group(required=True)
    source.add_argument("--db", type=Path)
    source.add_argument("--journal", type=Path)
    ap.add_argument("--checkpoint", type=int, default=256)
    ap.add_argument("--root", type=Path, default=ROOT)
    args = ap.parse_args()
    if args.checkpoint < 1:
        ap.error("--checkpoint must be positive")
    root = args.root.resolve()
    if args.db:
        import sqlite3

        with sqlite3.connect(args.db.resolve().as_uri() + "?mode=ro", uri=True) as db:
            meta = dict(db.execute("SELECT key,value FROM metadata"))
            rows = {
                rank: (json.loads(row), json.loads(inv) if inv else None)
                for rank, row, inv in db.execute(
                    "SELECT rank,row_json,invariant_json FROM cases WHERE kind!='unresolved'"
                )
            }
    else:
        with args.journal.open() as stream:
            meta = json.loads(stream.readline())
            if meta.get("format") != FORMAT:
                ap.error("invalid proof journal")
            latest = {r["rank"]: r for r in read_journal(stream)}
        rows = {
            rank: (r, validate(r))
            for rank, r in latest.items()
            if r["kind"] != "unresolved"
        }
    n = int(meta["size"])
    mode = meta.get("mode", "variable")
    fixed = mode == "fixed"
    digits = n - int(fixed)
    if mode not in ("variable", "fixed") or n < 1:
        ap.error("invalid checkpoint convention or size")
    for rank, (r, _) in rows.items():
        if (
            not 0 <= rank < 3**digits
            or not r["P"]
            or (r["W"], tuple(r["P"])) != machine(rank, n, mode)
        ):
            ap.error("row does not match census rank")
    total = 3**digits if fixed else 3**n - 2**n
    complete = len(rows) == total
    bound = max((r["t"] for r, _ in rows.values() if r["kind"] == "halt"), default=0)
    ns = ("CyclicTag.FixedSearch" if fixed else "CyclicTag.Found") + f".Size{n}"
    out = (root / "lean").joinpath(*ns.split("."))
    out.mkdir(parents=True, exist_ok=True)
    test = "Reuse.fixedRecord" if fixed else "checkRecordCode"
    d = min(5, digits)
    modules = []
    chunks = []
    record_arrays = []
    long_records = {}
    stages = {
        k: [] for k in ("headers", "states", "segments", "proofs", "batches", "final")
    }
    groups = [{} for _ in range(3**d)]
    for rank, record_data in rows.items():
        groups[rank % len(groups)][rank] = record_data
    for j, group in enumerate(groups):
        if not group and not complete:
            continue
        module = f"{ns}.Batch{j:03d}"
        modules.append(module)
        stages["batches"].append(module)
        imports = [
            "import CyclicTag.Reuse" if fixed else "import CyclicTag.ProofRecords"
        ]
        lines = []
        entries = ["none"] * (3 ** (digits - d)) if complete else []
        seen_inv = {}
        for rank, (r, inv) in sorted(group.items()):
            p = r["P"]
            w = r["W"]
            stem = f"case{rank}"
            record = f"record{rank}"
            rich = r.get("proof") in ("pass_dfa", "factor_set")
            duration = (
                r["t"]
                if r["kind"] == "halt"
                else r["entry"] + r["period"]
                if r["proof"] == "cycle"
                else r["entry"]
                if rich
                else inv["entry"]
            )
            if rich or duration > args.checkpoint:
                if rich or r["kind"] == "halt":
                    long = special(root / "lean", ns + f".Evidence{rank}", r)
                else:
                    long = emit_record(
                        root,
                        n,
                        rank,
                        r,
                        inv,
                        args.checkpoint,
                        namespace=ns + f".Long{rank}",
                    )
                long_records[rank] = long
                imports.append("import " + long["module"])
                for stage, targets in long["stages"].items():
                    stages[stage].extend(targets)
                lines.append(
                    f"noncomputable def {record} : BoundRecord := {long['record']}"
                )
            else:
                if r["kind"] == "halt":
                    cert = f".halt {r['t']}"
                elif r["proof"] == "cycle":
                    cert = f".cycle {r['entry']} {r['period']}"
                else:
                    assert inv
                    signature = json.dumps(
                        {k: v for k, v in inv.items() if k != "entry"}, sort_keys=True
                    )
                    if signature not in seen_inv:
                        name = f"invariant{rank}"
                        seen_inv[signature] = name
                        lines += [
                            f"noncomputable def data{rank} : InvariantData := {invariant_literal(inv)}",
                            f"noncomputable def {name} : VerifiedInvariant := {{ toInvariantData := data{rank}, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }}",
                        ]
                    cert = f".direct {seen_inv[signature]} {inv['entry']}"
                lines += [
                    f"noncomputable def {stem} : Certificate := {cert}",
                    f"noncomputable def {record} : BoundRecord := BoundRecord.ofCertificate #[] {program(p)} {word(w)} {bound} {stem} (by decide +kernel)",
                ]
            if complete:
                entries[rank // 3**d] = f"(some {record})"
            if not complete:
                lines.append(
                    f"theorem checked{rank} : checkRecord {record} {program(p)} {word(w)} {bound} = true := by decide +kernel"
                )
        name = f"records{j}"
        chunk = f"chunk{j}"
        record_arrays.append((j, name))
        chunks.append(chunk)
        if complete:
            lines.append(
                f"noncomputable def {name} : Array (Option BoundRecord) := {array(entries)}"
            )
            pre = "[" + ",".join(prefix(j, d)) + "]"
            lines += [
                f"noncomputable def {chunk} : Bool := (codes {digits - d}).all (fun suf => {test} (fun s => {name}.getD (rank (s.drop {d})) none) {bound} ({pre} ++ suf))",
                f"theorem {chunk}_ok : {chunk} = true := by decide +kernel",
            ]
        text = (
            imports
            + [
                "set_option maxRecDepth 1000000",
                "set_option maxHeartbeats 0",
                f"namespace {ns}",
            ]
            + lines
            + [f"end {ns}"]
        )
        (out / f"Batch{j:03d}.lean").write_text("\n".join(text) + "\n")
    lines = ["import " + m for m in modules] + [
        "set_option maxRecDepth 1000000",
        "set_option maxHeartbeats 0",
        f"namespace {ns}",
    ]
    if complete:
        lines.append("noncomputable def pick : List Symbol → Option BoundRecord")
        for j, name in record_arrays:
            lines.append(
                "  | "
                + " :: ".join(prefix(j, d) + ["s"])
                + f" => {name}.getD (rank s) none"
            )
        if d:
            lines.append("  | _ => none")
        expression = "true"
        for c in reversed(chunks):
            expression = f"({c} && {expression})"
        lines += [
            "theorem all_checked : "
            + (
                f"(codes {digits}).all (Reuse.fixedRecord pick {bound})"
                if fixed
                else f"checkAllRecords pick {bound} {n}"
            )
            + " = true := by",
            f"  have h : (codes {d}).all (fun pre => (codes {digits - d}).all (fun suf => {test} pick {bound} (pre++suf))) = true := by",
            f"    change {expression} = true",
            "    simp only ["
            + ", ".join(c + "_ok" for c in chunks)
            + ", Bool.true_and]",
            f"  exact all_of_chunks ({test} pick {bound}) {digits - d} {d} h",
        ]
        wrank, witness = next(
            (rank, r)
            for rank, (r, _) in rows.items()
            if r["kind"] == "halt" and r["t"] == bound
        )
        p = witness["P"]
        w = witness["W"]
        if wrank in long_records:
            attainment = long_records[wrank]["halts"]
            namespace = long_records[wrank]["record"].rsplit(".", 1)[0]
            pp = namespace + ".prog"
            ww = long_records[wrank].get("word", namespace + ".inputWord")
        else:
            pp = program(p)
            ww = word(w)
            literal, _, _ = path(w, p, 0, bound)
            lines.append(f"noncomputable def witnessPath : List State := {literal}")
            attainment = "haltPathCheck_sound _ _ witnessPath (by decide +kernel)"
        if fixed:
            lines += [
                f"theorem exact_value : ExactFixedValue {n} {bound} :=",
                f"  ⟨Reuse.fixed_records_sound pick {bound} {digits} all_checked, {pp}, by decide, by decide, {attainment}⟩",
            ]
        else:
            lines += [
                f"theorem exact_value : ExactValue {n} {bound} :=",
                f"  ⟨checkAllRecords_sound pick {bound} {n} all_checked, {pp}, {ww},",
                f"    by decide, by decide, {attainment}⟩",
            ]
        lines.append("#print axioms exact_value")
    if not modules:
        lines.insert(0, "import CyclicTag.ProofRecords")
    lines.append(f"end {ns}")
    target = "Upper" if complete else "Partial"
    (out / f"{target}.lean").write_text("\n".join(lines) + "\n")
    stages["final"] = [ns + "." + target]
    manifest = {
        "size": n,
        "mode": mode,
        "resolved": len(rows),
        "total": total,
        "discovery_complete": complete,
        "bound": bound,
        "lean_verified": False,
        "build_target": stages["final"][0],
        "stages": {k: sorted(set(v)) for k, v in stages.items()},
    }
    (out / "build-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(json.dumps({k: v for k, v in manifest.items() if k != "stages"}))


if __name__ == "__main__":
    main()
