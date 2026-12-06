"""Generate Lean's fixed-input size-10 coverage theorem from per-case proofs.

Run finder.export_fixed_census first. All row definitions are proof-carrying;
archive omissions, wrong program mappings, and extra exceptions are rejected.
"""
import argparse
import json
from pathlib import Path
import re

from .export_fixed_census import CENSUS, ROOT, kind_data, load_census, rank
from .lean_literals import array, prefix, program

BASE = "CyclicTag.FixedCensus"
MOD = BASE + ".Aggregate"


def want(yes, msg):
    if not yes:
        raise ValueError(msg)


def symbolize(n, width):
    return "[" + ",".join(prefix(n, width)) + "]"


def modules_of(source):
    # This includes support for older manifests without a per-case module key.
    modules = {}
    for path in source.glob("*.lean"):
        for name in re.findall(r"^theorem (case[0-9]+)\b", path.read_text(), re.M):
            want(name not in modules, f"Ambiguous case theorem {name}; use a fresh output directory")
            modules[name] = BASE + "." + path.stem
    return modules


def render(root, census, lo, requests, out):
    raw, certs = load_census(census)
    open_codes = sorted(c for c in raw if kind_data(c, raw, certs)[0] == "open")
    code_groups = [[] for _ in range(3**(9-lo))]
    for code in sorted(raw, key=rank):
        code_groups[rank(code) // (3**lo)].append(code)
    closed = {c for c in raw if c not in open_codes}
    src = root / "lean/CyclicTag/FixedCensus"
    paths = modules_of(src)
    default_manifest = src / "manifest.json"
    manifest = json.loads(default_manifest.read_text())
    known = manifest["cases"]
    selected = [c for i, g in enumerate(code_groups) if not requests or i in requests for c in g if c in closed]
    for code in selected:
        want(code in known, f"Missing generated classification for {code}")
        name = f"case{rank(code):05d}"
        want(name in paths and known[code]["theorem"] == BASE + "." + name,
             f"Wrong generated theorem or missing source: {code}")
        want(known[code]["kind"] == kind_data(code, raw, certs)[0],
             f"Manifest misclassified {code}")
    want(not set(open_codes).intersection(known), "Unexpected claims for open descriptions")
    max_halt = max(d[0] for tag,d in raw.values() if tag == "H")
    admin_imports = ["CyclicTag.FixedCensusCheck"]
    opts = ["set_option maxHeartbeats 0", "set_option maxRecDepth 1000000"]

    def put(name, imports, lines):
        out.mkdir(parents=True, exist_ok=True)
        (out / f"{name}.lean").write_text(
            "\n".join(["import "+i for i in imports] + opts
                      + ["open CyclicTag CyclicTag.FixedCensusCheck",
                         "namespace "+MOD] + lines + ["end "+MOD])+"\n")

    put("Open", admin_imports, [
        "-- These are explicit exceptions, not assumed nonhalters.",
        f"def openPrograms : List Program := [{','.join(program(c.split('_')) for c in open_codes)}]",
        f"def bound : Nat := {max_halt}",
        f"theorem exceptions : openPrograms.Nodup ∧ openPrograms.length = {len(open_codes)} ∧",
        "    ∀ p ∈ openPrograms, p ≠ [] ∧ fixedSize p = 10 := by",
        "  refine ⟨by decide +kernel, by decide +kernel, ?_⟩",
        "  intro p h",
        "  simp [openPrograms] at h",
        "  rcases h with " + " | ".join("rfl" for _ in open_codes),
        "  all_goals decide +kernel",
    ])
    module_names=[]
    for group, block in enumerate(code_groups):
        if requests and group not in requests:
            continue
        name=f"Block{group:03d}"
        module_names.append(MOD + "." + name)
        imports = {MOD + ".Open"}
        records = []
        want(len(block) == 3**lo, f"Incomplete block {group}")
        for code in block:
            if code not in closed:
                records.append("none")
                continue
            k,d = kind_data(code, raw, certs)
            claimant = f".halt {d[0]}" if k == "halt" else ".nonhalt"
            row = f"case{rank(code):05d}"
            imports.add(paths[row])
            records.append(f"(some ⟨{program(code.split('_'))}, {claimant}, {BASE}.{row}⟩)")
        # If any record is moved to the wrong trit code or omitted, the
        # executable kernel check fails rather than weakening the theorem.
        suffix = symbolize(group,9-lo)
        put(name, sorted(imports), [
            f"def block{group:03d} : Array (Option Record) := {array(records)}",
            f"theorem block{group:03d}_ok : checkBlock openPrograms bound {lo} {suffix} block{group:03d} = true := by decide +kernel",
        ])
    if not requests:
        put("Census", module_names, [
            f"theorem checkedBlocks : ∀ suffix ∈ codes {9-lo}, ∃ rows,",
            f"    checkBlock openPrograms bound {lo} suffix rows = true := by",
            "  intro suffix h",
            "  simp [codes] at h",
            "  rcases h with " + " | ".join("rfl" for _ in module_names),
            *[f"  · exact ⟨block{i:03d}, block{i:03d}_ok⟩" for i in range(len(module_names))],
            f"theorem classified_except (p : Program) (hp : p ≠ []) (hs : fixedSize p = 10)",
            "    (ho : p ∉ openPrograms) : Classified p bound :=",
            f"  classified_except_of_blocks openPrograms bound {lo} {9-lo} checkedBlocks p hp hs ho",
            "theorem bounded_except (p : Program) (hp : p ≠ []) (hs : fixedSize p = 10)",
            "    (ho : p ∉ openPrograms) (n : Nat) (hn : HaltsAt p (initial [true]) n) : n ≤ bound :=",
            "  classified_bound (classified_except p hp hs ho) hn",
            "#print axioms classified_except",
            "#print axioms bounded_except",
        ])
    print(f"Generated {len(module_names)} coverage shards for {len(selected)} case theorems."
          f" Explicit exceptions: {len(open_codes)}. Maximum halt in the archive: {max_halt}.")
    if requests:
        print("Kernel-check with: lake build "+" ".join(module_names))
    else:
        print("Kernel-check with: lake build "+MOD+".Census")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--census", type=Path, default=CENSUS)
    parser.add_argument("--low-width", type=int, default=5)
    parser.add_argument("--block", action="append", type=int, default=[])
    args = parser.parse_args()
    if not 4 <= args.low_width <= 6 or any(i < 0 or i >= 3**(9-args.low_width) for i in args.block):
        parser.error("Use --low-width 4, 5 or 6 and an in-range --block")
    try:
        render(args.root, args.census, args.low_width, set(args.block),
               args.root / "lean/CyclicTag/FixedCensus/Aggregate")
    except ValueError as e:
        parser.error(str(e))


if __name__ == "__main__":
    main()
