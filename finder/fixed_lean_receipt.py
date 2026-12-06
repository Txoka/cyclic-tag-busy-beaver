"""Count present build artifacts from a fresh fixed-input Lean build."""
import argparse
from collections import Counter
import json
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    args = parser.parse_args()
    base = args.root / "lean"
    source = base / "CyclicTag/FixedCensus"
    artifacts = base / ".lake/build/lib/lean"
    manifest = json.loads((source / "manifest.json").read_text())
    checked = Counter()
    for c in manifest["cases"].values():
        module = artifacts.joinpath(*c["module"].split(".")).with_suffix(".olean")
        if module.is_file():
            checked[c["kind"]] += 1
    agg = artifacts / "CyclicTag/FixedCensus/Aggregate"
    blocks = sorted(p.stem for p in agg.glob("Block*.olean"))
    print(json.dumps({
        "generated_classifications": len(manifest["cases"]),
        "compiled_classifications": sum(checked.values()),
        "compiled_by_kind": dict(checked),
        "compiled_coverage_shards": len(blocks),
        "coverage_shards": blocks,
        "aggregate_theorem_artifact": (agg / "Census.olean").is_file(),
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
