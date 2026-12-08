"""Export independently kernel-checked applications of earlier certificates."""

from functools import lru_cache
import hashlib
import importlib.util
import json
import tarfile
from pathlib import Path

from .export_fast_halt import emit
from .export_fixed_census import (
    CENSUS,
    dfa_literal,
    emit_range,
    find_matches,
    pass_cover_literal,
    pass_covers,
)
from .lean_literals import array, program, word
from .proof_library import family
from .reuse import at


@lru_cache(maxsize=1)
def factor_exporter():
    spec = importlib.util.spec_from_file_location(
        "factor_export", CENSUS / "exact/export.py"
    )
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def write(root, module, content):
    path = root.joinpath(*module.split(".")).with_suffix(".lean")
    path.parent.mkdir(parents=True, exist_ok=True)
    text = "\n".join(content) + "\n"
    if not path.exists() or path.read_text() != text:
        path.write_text(text)


def indexed_pass_invariant(root, ns, p, w, entry, dfa, covers):
    """Emit packed table lookups so each kernel check reads only its own rows."""
    exporter = factor_exporter()
    prefix = [
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 1000000",
        "namespace " + ns,
        "open CyclicTag.IndexedPass",
        "set_option linter.unusedVariables false",
    ]
    data = [f"def prog : Program := {program(p)}", f"def inputWord : Word := {word(w)}"]
    sizes = [len(nodes) for _, nodes in covers]
    offsets = []
    flat = []
    for _, nodes in covers:
        offsets.append(len(flat))
        flat.extend(nodes)
    fields = list(zip(*flat))
    widths = [max(1, max(field).bit_length()) for field in fields]
    packed = [sum(v << sum(widths[:i]) for i, v in enumerate(node)) for node in flat]
    for name, items in (
        ("nodeBits", packed),
        ("offset", offsets),
        ("count", sizes),
        ("roots", [v for roots, _ in covers for v in roots]),
        ("startState", dfa["starts"]),
        ("finalState", list(map(int, dfa["final"]))),
        ("zeroState", [q[0] for q in dfa["trans"]]),
        ("oneState", [q[1] for q in dfa["trans"]]),
    ):
        data.extend(exporter.packed_field(name, items))
    columns = [
        f"((x >>> {sum(widths[:i])}) % {1 << width})" for i, width in enumerate(widths)
    ]
    data.extend(
        [
            "def table : Table where",
            f"  states := {len(dfa['trans'])}",
            "  nextPair q := (zeroState q, oneState q)",
            "  final q := finalState q == 1",
            "  start := startState",
            "  size := count",
            f"  seed f i := roots (f*{len(p)}+i)",
            "  node f q := let x := nodeBits (offset f + q); ⟨"
            + ",".join(columns)
            + "⟩",
        ]
    )
    write(
        root,
        ns + ".Data",
        ["import CyclicTag.IndexedPass", *prefix, *data, "end " + ns],
    )
    imports = []
    for f, size in enumerate(sizes):
        mod = ns + f".Phase{f}"
        imports.append("import " + mod)
        lines = ["import " + ns + ".Data", *prefix]
        test = f"testRow prog table {f}"
        proof = emit_range(lines, "closure", test, size, 32)
        lines.extend(
            [
                f"theorem rows{f} (q : Nat) (hq : q < table.size {f}) : Row prog table {f} q := by",
                f"  have h := checkRange_sound {proof} (show q < {size} from hq)",
                "  simpa only [Nat.zero_add, testRow, decide_eq_true_eq] using h",
                "end " + ns,
            ]
        )
        write(root, mod, lines)
    body = [
        f"private theorem entry_eq : run prog {entry} (initial inputWord) = "
        f"FastHalt.toState (FastHalt.runQueue prog {entry} ⟨inputWord,[],0⟩) := "
        f"(FastHalt.run_correct prog {entry} ⟨inputWord,[],0⟩).symm",
        "theorem nonhalting : Nonhalting prog (initial inputWord) := by",
        f"  apply certified prog table inputWord {entry} (by decide +kernel)",
        f"  · intro f hf; change f < {len(p)} at hf",
    ]
    for f in range(len(p)):
        body += [f"    by_cases h : f = {f}", f"    · subst f; exact rows{f}"]
    body += [
        "    omega",
        "  · rw [entry_eq]; decide +kernel",
        f"  · change accept table (read table (table.start (run prog {entry} (initial inputWord)).phase) "
        f"(run prog {entry} (initial inputWord)).word) = true",
        "    rw [entry_eq]; decide +kernel",
    ]
    return imports, prefix, body


def factor_invariant(root, ns, p, w, t, patterns):
    sets = [(i, s) for s, mask in patterns for i in range(len(p)) if mask & 1 << i]
    pairs, edges, (j, off) = find_matches(p, dict(sets=sets, entry=t), w)
    rows = [
        (s, i, edges[q * len(p) : (q + 1) * len(p)]) for q, (i, s) in enumerate(pairs)
    ]
    exporter = factor_exporter()
    prefix = [
        "set_option maxRecDepth 1000000",
        "set_option maxHeartbeats 0",
        "namespace " + ns,
        "open CyclicTag.IndexedFactors",
    ]
    end = ["end " + ns]
    write(
        root,
        ns + ".Data",
        [
            "import CyclicTag.IndexedFactors",
            *prefix,
            *exporter.table_source(p, rows),
            *end,
        ],
    )
    intervals = []
    imports = []
    for lo in range(0, len(rows), exporter.ROWS_PER_MODULE):
        hi = min(len(rows), lo + exporter.ROWS_PER_MODULE)
        parts = [(a, min(a + 16, hi)) for a in range(lo, hi, 16)]
        name = ns + f".Check{lo}"
        imports.append("import " + name)
        intervals.append((lo, hi))
        checks = [
            f"theorem range{a}_{b} : checkRange check {a} {b - a} = true := by decide +kernel"
            for a, b in parts
        ]
        write(
            root,
            name,
            [
                "import " + ns + ".Data",
                *prefix,
                *checks,
                *exporter.joined_checks(parts),
                *end,
            ],
        )
    lines = exporter.joined_checks(intervals) + [
        f"def inputWord : Word := {word(w)}",
        "theorem closed : FactorOK prog (factors table) (edges table prog.length) := by",
        "  apply valid (by decide)",
        "  intro i hi",
        f"  have h := checkRange_sound range0_{len(rows)} hi",
        "  simpa only [Nat.zero_add, check, decide_eq_true_eq] using h",
        "theorem nonhalting : Nonhalting prog (initial inputWord) :=",
        f"  from_entry (time := {t}) (m := ⟨{j},{off}⟩) closed (by decide +kernel) (by decide +kernel)",
    ]
    return imports, prefix, lines


@lru_cache(maxsize=1)
def fixed_inputs():
    return json.loads((CENSUS / "exact/proof-inputs.json").read_text())


def restore_archived_witness(root, module):
    folder = Path(*module.split(".")[:-1])
    archive = CENSUS / "lean-source/halts.tar.gz"
    receipt = json.loads((CENSUS / "LEAN_RECEIPT.json").read_text())
    if (
        hashlib.sha256(archive.read_bytes()).hexdigest()
        != receipt["verified_source_archives_sha256"][archive.name]
    ):
        raise ValueError("archived halting proof differs from its receipt")
    with tarfile.open(archive) as source:
        for member in source:
            path = Path(member.name)
            if path.parent == folder and path.suffix == ".lean" and member.isfile():
                target = root / path
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(source.extractfile(member).read())


def source_theorem(root, r, origin):
    q = tuple(origin["P"])
    w = origin["W"]
    data = fixed_inputs()
    if r["kind"] == "halt":
        h = origin["source_time"]
        witness = data["witness"]
        if (w, "_".join(q), h) == ("1", witness["program"], witness["time"]):
            module = witness["module"]
            if not root.joinpath(*module.split(".")).with_suffix(".lean").exists():
                restore_archived_witness(root, module)
            return module, witness["theorem"]
        from .size_eleven import FIXED_WITNESS
        from .size_twelve import WITNESSES

        known = {
            (initial, tuple(p), t): name
            for name, p, initial, t in (FIXED_WITNESS, *WITNESSES)
        }
        name = known.get((w, q, h))
        if not name:
            sig = json.dumps([w, q, h], separators=(",", ":")).encode()
            name = "CyclicTag.Reused.H" + hashlib.sha256(sig).hexdigest()
        if not root.joinpath(*name.split("."), "Proof.lean").exists():
            emit(root, name, q, w, h, 4096, 8)
        return name + ".Proof", name + ".halts"
    if w == "1":
        for holdout in data["holdouts"]:
            if holdout["program"] == "_".join(q):
                module = holdout["module"]
                if not root.joinpath(*module.split(".")).with_suffix(".lean").exists():
                    code = module.split(".")[-2][1:]
                    factor_exporter().export(
                        CENSUS / "exact/certificates" / (code + ".json.gz"), root
                    )
                return module, holdout["theorem"]
    return None


def special(root, ns, r):
    p = tuple(r["P"])
    w = r["W"]
    origin = r.get("reuse", {})
    source = None
    prefix = [
        "set_option maxRecDepth 1000000",
        "set_option maxHeartbeats 0",
        "namespace " + ns,
    ]
    lines = [
        f"def prog : Program := {program(p)}",
        f"def inputWord : Word := {word(w)}",
    ]
    imports = []
    if origin.get("method") == "meeting":
        source = source_theorem(root, r, origin)
    if source:
        q = tuple(origin["P"])
        z = origin["W"]
        a = origin["steps"]
        b = origin["source_steps"]
        k = len(family(p)[0])
        d = (b - a) % k
        if (
            family(p)[0] != family(q)[0]
            or at(w, p, a) != at(z, q, b)
            or (family(p)[1] + a - family(q)[1] - b) % k
        ):
            raise ValueError("invalid claimed trajectory meeting")
        imports = ["import CyclicTag.Reuse", "import " + source[0]]
        args = (
            f"prog {program(q)} (initial inputWord) (initial {word(z)}) {a} {b} {k} {d}"
        )
        if r["kind"] == "halt":
            h = origin["source_time"]
            lines += [
                f"theorem halts : HaltsAt prog (initial inputWord) {r['t']} :=",
                f"  Reuse.halt_of_meeting {args} {h}"
                + " (by decide +kernel)" * 6
                + " "
                + source[1],
            ]
        else:
            lines += [
                "theorem nonhalting : Nonhalting prog (initial inputWord) :=",
                "  Reuse.nonhalt_of_meeting "
                + args
                + " (by decide +kernel)" * 5
                + " "
                + source[1],
            ]
    elif r["kind"] == "halt":
        emit(root, ns, p, w, r["t"], 4096, 8)
        return dict(
            module=ns + ".Proof",
            record=ns + ".boundRecord",
            halts=ns + ".halts",
            word=ns + ".w",
            stages={"proofs": [ns + ".Proof"]},
        )
    elif r["proof"] == "pass_dfa":
        imports = ["import CyclicTag.PassAutomata", "import CyclicTag.FastHalt"]
        d = r["certificate"]
        t = r["entry"]
        g = pass_covers(p, d)
        width = max(len(n) for _, n in g)
        if sum(len(nodes) for _, nodes in g) > 2048:
            imports, prefix, lines = indexed_pass_invariant(root, ns, p, w, t, d, g)
        else:
            lines += [
                f"private def a : DFA := {dfa_literal(d)}",
                f"private def c : Array PassCover := {array(map(pass_cover_literal, g))}",
            ]
            ok = emit_range(lines, "closure", "passRow prog a c", width * len(p), 64)
            lines += [
                f"private theorem entry_eq : run prog {t} (initial inputWord) = FastHalt.toState (FastHalt.runQueue prog {t} ⟨inputWord,[],0⟩) := (FastHalt.run_correct prog {t} ⟨inputWord,[],0⟩).symm",
                "theorem nonhalting : Nonhalting prog (initial inputWord) :=",
                f"  certified_pass_nonhalting prog inputWord {t} a c (passOK_of_checks _ _ _ {width} (by decide +kernel) {ok})",
                "    (by rw [entry_eq]; decide +kernel) (by rw [entry_eq]; unfold StateAccept; decide +kernel)",
            ]
    else:
        imports, prefix, lines = factor_invariant(
            root, ns, p, w, r["entry"], r["certificate"]
        )
    if r["kind"] == "halt":
        lines.append(
            f"noncomputable def boundRecord := BoundRecord.ofHalts prog inputWord {r['t']} halts"
        )
    else:
        lines.append(
            "def boundRecord : BoundRecord := ⟨prog,inputWord,0,fun t h => False.elim (nonhalting t h.1)⟩"
        )
    write(root, ns + ".Proof", imports + prefix + lines + ["end " + ns])
    return dict(
        module=ns + ".Proof",
        record=ns + ".boundRecord",
        halts=ns + ".halts",
        word=ns + ".inputWord",
        stages={"proofs": [ns + ".Proof"]},
    )


def build_machine(root, row, invariant):
    from .checkpoints import emit_record
    from .lean_build import build_exact

    p, w = row["P"], row["W"]
    digest = hashlib.sha256(json.dumps([p, w]).encode()).hexdigest()
    namespace = "CyclicTag.Reused.C" + digest
    lean = root / "lean"
    if row["kind"] == "halt" or row.get("proof") in ("pass_dfa", "factor_set"):
        module = special(lean, namespace, row)["module"]
    else:
        module = emit_record(root, 0, 0, row, invariant, namespace=namespace)["module"]
    if row["kind"] == "halt":
        theorem = namespace + ".halts"
        prop = (
            f"CyclicTag.HaltsAt {program(p)} (CyclicTag.initial {word(w)}) {row['t']}"
        )
    else:
        theorem = namespace + ".nonhalting"
        prop = f"CyclicTag.Nonhalting {program(p)} (CyclicTag.initial {word(w)})"
    build_exact(lean, module, theorem, prop)
    return theorem
