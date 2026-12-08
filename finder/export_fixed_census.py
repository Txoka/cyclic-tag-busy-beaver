"""Generate kernel-checked Lean proofs from the fixed-input census (no cutoffs accepted)."""
import argparse
from collections import defaultdict
import gzip
import json
from math import gcd
from pathlib import Path
import re

from .export_fast_halt import emit as emit_halt
from .lean_literals import array, invariant_literal, program, word

ROOT = Path(__file__).resolve().parents[1]
CENSUS = ROOT / "research" / "fixed-input-size-10"
MODULE = "CyclicTag.FixedCensus"
BASE = "CyclicTag.PassFactors"
OPTIONS = ["set_option maxHeartbeats 0", "set_option maxRecDepth 1000000"]
KINDS = {"halt", "cycle", "trap", "step_dfa", "pass_dfa", "factors"}
LABEL = {"H": "halt", "C": "cycle", "T": "trap"}
DECIDE = "(by decide +kernel)"


def want(ok, description):
    if not ok:
        raise ValueError(description)


def load_census(root):
    raw = {}
    for line in gzip.open(root / "census.txt.gz", "rt", encoding="utf-8"):
        c, kind, *args = line.split()
        want(re.fullmatch(r"[01_]{9}", c) and c not in raw
             and kind in ("H", "C", "T", "U")
             and len(args) == {"H": 1, "C": 2, "T": 2, "U": 3}[kind]
             and all(x.isascii() and x.isdigit() for x in args), f"Invalid census row: {line}")
        raw[c] = (kind, list(map(int, args)))
    want(len(raw) == 3**9, "Census is missing fixed-input size-10 codes")
    with gzip.open(root / "certificates.json.gz", "rt", encoding="utf-8") as file:
        certs = json.load(file)
    want(all(c in raw for c in certs),
         "Certificate is outside the raw census")
    return raw, certs


def rank(code):
    return sum("01_".index(c) * 3**i for i, c in enumerate(code))


def stem(code):
    return f"case{rank(code):05d}"


def trap_dfa(p, mask):
    """Check a good '1' at the right phase and the required tail residue."""
    k = len(p)
    g = gcd(k, *map(len, p))
    good = {i for i in range(k) if mask >> i & 1}
    return dict(trans=[
        [(k if found or b and i in good else 0) + (i + 1) % k for b in (0, 1)]
        for found in (False, True) for i in range(k)
    ], final=[False] * k + [i % g == 1 % g for i in range(k)], starts=list(range(k)))


def find_matches(p, data, initial="1"):
    k = len(p)
    pairs = [(int(phase), w) for phase, w in data["sets"]]
    want(pairs and all(0 <= i < k and w and set(w) <= {"0", "1"} for i, w in pairs),
         "Invalid protected factors")
    lookup = {pair: j for j, pair in enumerate(pairs)}
    want(len(lookup) == len(pairs), "Duplicate protected factor")
    widths = sorted({len(w) for _, w in pairs})
    def find(w, phase):
        for size in widths:
            for j in range(len(w) - size + 1):
                key = ((phase + j) % k, w[j:j+size])
                if key in lookup:
                    return lookup[key], j
        raise ValueError(f"{p}: missing protected factor at phase {phase}")

    w, phase = initial, 0
    for _ in range(data["entry"]):
        want(bool(w), "Premature halt before protected-factor entry")
        w = w[1:] + (p[phase] if w[0] == "1" else "")
        phase = (phase + 1) % k
    first = find(w, phase)

    table = []
    for i, factor in pairs:
        emitted = "".join(p[(i+j) % k] for j, b in enumerate(factor) if b == "1")
        table.extend(find(emitted, f) for f in range(k))
    return pairs, table, first


def valid_dfa(p, d):
    trans, final, starts = (d[key] for key in ("trans", "final", "starts"))
    n = len(final)
    want(len(trans) == n and len(starts) == len(p)
         and all(type(f) is bool for f in final)
         and all(len(row) == 2 and all(type(q) is int and 0 <= q < n for q in row)
                 for row in trans)
         and all(type(q) is int and 0 <= q < n and not final[q] for q in starts),
         "Invalid DFA table")


def reach(seeds, successors):
    states = []
    ids = {}

    def intern(s):
        if s not in ids:
            ids[s] = len(states)
            states.append(s)
        return ids[s]

    roots = [intern(s) for s in seeds]
    nodes = []
    for s in states:
        z, o = successors(s)
        nodes.append((*s, intern(z), intern(o)))
    return roots, nodes


def walk(t, q, w):
    for b in w:
        q = t[q][b == "1"]
    return q


def step_invariant(p, d, entry):
    valid_dfa(p, d)
    t, fin, starts = (d[key] for key in ("trans", "final", "starts"))
    k = len(p)
    covers = []
    for i, w in enumerate(p):
        for bit in (0, 1):
            suf = w if bit else ""
            roots, nodes = reach([(t[starts[i]][bit], starts[(i + 1) % k])],
                                 lambda s: ((t[s[0]][z], t[s[1]][z]) for z in (0, 1)))
            want(all(not fin[a] or fin[walk(t, b, suf)] for a, b, *_ in nodes),
                 f"Step DFA not closed: {p}, phase {i}, head {bit}")
            covers.append(nodes)
    return dict(p=p, **d, covers=covers, entry=entry)


def pass_covers(p, d):
    valid_dfa(p, d)
    t, fin, starts = (d[key] for key in ("trans", "final", "starts"))
    k = len(p)
    app = [[walk(t, a, w) for a in range(len(t))] for w in p]
    covers = []
    for f in range(k):
        def successors(s):
            a, b, i = s
            j = (i + 1) % k
            return (t[a][0], b, j), (t[a][1], app[i][b], j)
        roots, nodes = reach([(starts[i], starts[f], i) for i in range(k)], successors)
        want(all(i != f or not fin[a] or fin[b] for a, b, i, *_ in nodes),
             f"Whole-pass DFA not closed: {p}, end phase {f}")
        covers.append((roots, nodes))
    return covers


def dfa_literal(d):
    return ("⟨" + array(f"({a},{b})" for a, b in d["trans"]) + ","
            + array("true" if b else "false" for b in d["final"]) + ","
            + array(map(str, d["starts"])) + "⟩")


def pass_cover_literal(cover):
    roots, nodes = cover
    return "⟨" + array(map(str, roots)) + "," + array(
        "⟨"+",".join(map(str, node))+"⟩" for node in nodes) + "⟩"


def kind_data(c, raw, certs):
    tag, d = raw[c]
    if tag != "U":
        return LABEL[tag], d
    if c in certs:
        row = certs[c]
        want(row["kind"] in KINDS - set(LABEL.values()),
             f"{c}: unsupported type {row['kind']}")
        return row["kind"], row
    return "open", []


def emit_range(lines, name, test, length, chunk):
    parts = []
    for lo in range(0, length, chunk):
        n = min(chunk, length - lo)
        label = f"{name}Check{lo}"
        lines.append(f"private theorem {label} : checkRange ({test}) {lo} {n} = true := by decide +kernel")
        parts.append((label, lo, n))
    level = 0
    while len(parts) > 1:
        nxt = []
        for j in range(0, len(parts), 2):
            sub = parts[j:j+2]
            if len(sub) == 1:
                nxt.extend(sub)
            else:
                (h1, lo, n), (h2, _, m) = sub
                label = f"{name}Join{level}_{j // 2}"
                lines.append(f"private theorem {label} : checkRange ({test}) {lo} {n+m} = true :=\n"
                             f"  checkRange_append (start := {lo}) (n := {n}) (m := {m}) {h1} {h2}")
                nxt.append((label, lo, n + m))
        parts = nxt
        level += 1
    return parts[0][0]


def emit_small(lines, code, kind, data):
    p = code.split("_")
    nm = stem(code)
    prog = nm + "Program"
    lines.append(f"def {prog} : Program := {program(p)}")
    s = "(initial [true])"
    if kind == "halt":
        time, = data
        lines.append(f"theorem {nm} : HaltsAt {prog} {s} {time} := "
                     f"exactCheck_sound {prog} {time} {s} {DECIDE}")
    elif kind == "cycle":
        entry, period = data
        st = f"(run {prog} {entry} {s})"
        lines.append(
            f"theorem {nm} : Nonhalting {prog} {s} :=\n"
            f"  nonhalting_of_later {prog} {s} {entry}\n"
            f"    (nonhalting_of_cycle {prog} {st} {period} {DECIDE} {DECIDE} {DECIDE})")
    elif kind in ("step_dfa", "trap"):
        d, entry = ((trap_dfa(p, data[1]), data[0]) if kind == "trap"
                    else (data["dfa"], data["entry"]))
        inv = step_invariant(p, d, entry)
        lines.append(f"def {nm}Data : InvariantData := {invariant_literal(inv)}")
        st = f"(run {prog} {entry} {s})"
        lines.append(
            f"theorem {nm} : Nonhalting {prog} {s} :=\n"
            f"  nonhalting_of_later {prog} {s} {entry}\n"
            f"    (machine_nonhalting {prog} {nm}Data.a {nm}Data.covers\n"
            f"      {DECIDE} {st} {DECIDE} (by unfold StateAccept; decide +kernel))")
    elif kind == "pass_dfa":
        d = data["dfa"]
        entry = data["entry"]
        covers = pass_covers(p, d)
        width = max(len(nodes) for _, nodes in covers)
        lines += [f"def {nm}DFA : DFA := {dfa_literal(d)}",
                  f"def {nm}Covers : Array PassCover := {array(pass_cover_literal(g) for g in covers)}"]
        ok = emit_range(lines, nm, f"passRow {prog} {nm}DFA {nm}Covers", width * len(p), 16)
        lines.append(f"theorem {nm} : Nonhalting {prog} {s} :=\n"
                     f"  certified_pass_nonhalting {prog} [true] {entry} {nm}DFA {nm}Covers\n"
                     f"    (passOK_of_checks _ _ _ {width} {DECIDE} {ok})\n"
                     f"    {DECIDE} (by unfold StateAccept; decide +kernel)")
    else:
        pairs, table, (i, off) = find_matches(p, data)
        lines += [f"def {nm}Factors : Factors := {array(f'({a},{word(w)})' for a, w in pairs)}",
                  f"def {nm}Matches : Array FactorMatch := {array(f'⟨{j},{n}⟩' for j, n in table)}"]
        ok = emit_range(lines, nm, f"factorRow {prog} {nm}Factors {nm}Matches", len(pairs), 8)
        lines.append(f"theorem {nm} : Nonhalting {prog} {s} :=\n"
                     f"  certified_factor_nonhalting {prog} [true] {data['entry']} "
                     f"{nm}Factors {nm}Matches ⟨{i},{off}⟩\n"
                     f"    (factorOK_of_checks _ _ _ {DECIDE} {ok}) {DECIDE} {DECIDE}")



def export(args):
    raw, certs = load_census(args.census)
    requests = set(args.case)
    want(requests <= set(raw), f"Unknown codes: {sorted(requests - set(raw))}")
    cases = []
    open_rows = []
    for code in sorted(raw, key=rank):
        if requests and code not in requests:
            continue
        kind, data = kind_data(code, raw, certs)
        if kind == "open":
            open_rows.append(code)
            continue
        if not args.kind or kind in args.kind:
            cases.append((code, kind, data))
    want(not requests.intersection(open_rows), f"Unresolved codes: {sorted(requests.intersection(open_rows))}")
    want(cases, "No certified cases match the filters")
    out = args.root / "lean/CyclicTag/FixedCensus"
    out.mkdir(parents=True, exist_ok=True)
    by_kind = defaultdict(list)
    for row in cases:
        by_kind[row[1]].append(row)
    modules, names = [], {}
    for kind, group in sorted(by_kind.items()):
        max_per_kind = {"pass_dfa": 1, "factors": 1, "step_dfa": 8}
        batch = min(args.batch_size, max_per_kind.get(kind, args.batch_size))
        for no, start in enumerate(range(0, len(group), batch)):
            module = f"{kind.replace('_', ' ').title().replace(' ', '')}{no:03d}"
            imports = [BASE]
            lines = []
            for code, k, data in group[start:start + batch]:
                nm = stem(code)
                names[code] = {"kind": k, "theorem": MODULE + "." + nm, "module": MODULE + "." + module}
                lines.append(f"-- {code}")
                if k == "halt" and data[0] > args.checkpoint:
                    long = MODULE + ".Long" + str(rank(code))
                    emit_halt(args.root / "lean", long, code.split("_"), "1", data[0],
                              args.checkpoint, 8)
                    imports.append(long + ".Proof")
                    lines.append(f"theorem {nm} : HaltsAt {long}.prog (initial {long}.w) "
                                 f"{data[0]} := {long}.halts")
                else:
                    emit_small(lines, code, k, data)
            (out / (module + ".lean")).write_text(
                "\n".join(["import " + x for x in imports] + OPTIONS
                          + ["namespace " + MODULE] + lines + ["end " + MODULE]) + "\n",
                encoding="utf-8")
            modules.append(MODULE + "." + module)
    target = MODULE + ".Proofs"
    (out / "Proofs.lean").write_text("\n".join("import " + m for m in modules) + "\n",
                                   encoding="utf-8")
    (out / "manifest.json").write_text(json.dumps({
        "build_target": target, "modules": modules, "cases": names, "open": open_rows,
        "scope": "Per-program certificates; the generator does not assert an exact size-10 value."
    }, indent=2) + "\n", encoding="utf-8")
    print(f"Generated {len(names)} candidate proof(s) in {out}; "
          f"{len(open_rows)} unresolved record(s) were not exported.")
    print(f"Check with lake build {target} from the lean directory.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--census", type=Path, default=CENSUS)
    parser.add_argument("--case", action="append", default=[], metavar="BITS")
    parser.add_argument("--kind", choices=sorted(KINDS), action="append", default=[])
    parser.add_argument("--checkpoint", type=int, default=4096)
    parser.add_argument("--batch-size", type=int, default=64)
    args = parser.parse_args()
    if args.checkpoint < 1 or args.batch_size < 1:
        parser.error("--checkpoint and --batch-size must be positive")
    try:
        export(args)
    except ValueError as e:
        parser.error(str(e))


if __name__ == "__main__":
    main()
