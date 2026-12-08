"""Generate and optionally kernel-check the proof target for a stated size."""

import argparse
import fcntl
import json
from pathlib import Path
import subprocess
import sys

from .export_fixed_census import CENSUS, ROOT
from .fixed_inputs import generate
from .lean_build import build_exact


def command(module, *args):
    subprocess.run(
        [sys.executable, "-m", module, *map(str, args)], cwd=ROOT, check=True
    )


def prove(a):
    if a.size < 1:
        raise ValueError("the size must be positive")
    root = a.root.resolve()
    build_targets = None
    if a.inputs:
        if a.mode != "fixed" or a.census or a.block or a.db or a.journal:
            raise ValueError(
                "--inputs takes a fixed-input proof manifest and cannot be combined with --census, --block, --db or --journal"
            )
        path = a.inputs.resolve()
        inputs = json.loads(path.read_text())
        lean_root = root / "lean"
        directory = lean_root / "CyclicTag" / "FixedFound" / f"Size{a.size}"
        directory.mkdir(parents=True, exist_ok=True)
        # One publisher per size, including the build and audit of its generated source.
        with (directory / ".generate.lock").open("a") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            if path == CENSUS / "exact" / "proof-inputs.json":
                subprocess.run(
                    [
                        sys.executable,
                        CENSUS / "exact" / "build.py",
                        "--lean-root",
                        lean_root,
                    ],
                    check=True,
                    stdout=subprocess.DEVNULL,
                )
            target, theorem, proposition = generate(lean_root, a.size, inputs)
            if a.build:
                build_exact(lean_root, target, theorem, proposition)
        print(
            json.dumps(
                {
                    "size": a.size,
                    "mode": "fixed",
                    "proof_scope": "exact",
                    "theorem": theorem,
                    "proposition": proposition,
                    "lean_built_this_run": a.build,
                    "build_targets": [target],
                },
                indent=2,
            )
        )
        return
    if a.db or a.journal:
        if a.block or a.census:
            raise ValueError("pass one census evidence source")
        if a.db:
            import sqlite3

            db = a.db.resolve()
            with sqlite3.connect(db.as_uri() + "?mode=ro", uri=True) as conn:
                meta = dict(conn.execute("SELECT key,value FROM metadata"))
            source_args = ["--db", db]
        else:
            from .journal import FORMAT

            with a.journal.open() as stream:
                meta = json.loads(stream.readline())
            if meta.get("format") != FORMAT:
                raise ValueError("invalid proof journal")
            source_args = ["--journal", a.journal.resolve()]
        if int(meta["size"]) != a.size or meta.get("mode", "variable") != a.mode:
            raise ValueError("checkpoint belongs to a different size or convention")
        command("finder.export_lean", *source_args, "--root", root)
        prefix = "FixedSearch" if a.mode == "fixed" else "Found"
        namespace = f"CyclicTag.{prefix}.Size{a.size}"
        manifest = root / f"lean/CyclicTag/{prefix}/Size{a.size}/build-manifest.json"
        m = json.loads(manifest.read_text())
        target = m["build_target"]
        outcome = "exact" if m["discovery_complete"] else "partial"
        counts = {"certified": m["resolved"], "unresolved": m["total"] - m["resolved"]}
        if outcome == "exact":
            prop = "ExactFixedValue" if a.mode == "fixed" else "ExactValue"
            theorem = namespace + ".exact_value"
            proposition = f"CyclicTag.{prop} {a.size} {m['bound']}"
            if a.build:
                build_exact(root / "lean", target, theorem, proposition)
            print(
                json.dumps(
                    dict(
                        size=a.size,
                        mode=a.mode,
                        proof_scope=outcome,
                        theorem=theorem,
                        proposition=proposition,
                        lean_built_this_run=a.build,
                        build_targets=[target],
                        **counts,
                    ),
                    indent=2,
                )
            )
            return
    elif a.size in (11, 12) and not a.census and not a.block:
        from .size_eleven import fixed_holdouts, fixed_witness, variable

        lean_root = root / "lean"
        if a.size == 12:
            from .size_twelve import lower_bound

            target, theorem, proposition = lower_bound(lean_root, a.mode)
        else:
            target, theorem, proposition = (
                variable if a.mode == "variable" else fixed_witness
            )(lean_root)
        checks = [(target, theorem, proposition)]
        if a.mode == "fixed" and a.size == 11:
            checks.append(fixed_holdouts(lean_root))
        if a.build:
            for check in checks:
                build_exact(lean_root, *check)
        print(
            json.dumps(
                {
                    "size": a.size,
                    "mode": a.mode,
                    "theorem": theorem,
                    "proof_scope": "exact"
                    if a.size == 11 and a.mode == "variable"
                    else "lower_bound",
                    "proposition": proposition,
                    "lean_built_this_run": a.build,
                    "build_targets": [check[0] for check in checks],
                    **({"holdout_theorem": checks[1][1]} if len(checks) > 1 else {}),
                },
                indent=2,
            )
        )
        return
    elif a.mode == "fixed" and a.size == 10:
        if root == ROOT and not a.census and not a.block:
            builder = CENSUS / "exact" / "build.py"
            subprocess.run(
                [sys.executable, builder, *(["--build"] if a.build else [])],
                cwd=ROOT,
                check=True,
            )
            return
        census = a.census.resolve() if a.census else CENSUS
        args = ["--root", root, "--census", census]
        command("finder.export_fixed_census", *args, "--batch-size", 48)
        command(
            "finder.export_fixed_aggregate",
            *args,
            *(part for b in a.block for part in ("--block", b)),
        )
        manifest = root / "lean/CyclicTag/FixedCensus/manifest.json"
        m = json.loads(manifest.read_text())
        target = "CyclicTag.FixedCensus.Aggregate.Census"
        if a.block:
            build_targets = [
                f"CyclicTag.FixedCensus.Aggregate.Block{i:03d}" for i in a.block
            ]
        outcome = "partial" if m["open"] else "coverage_only"
        counts = {"certified": len(m["cases"]), "unresolved": len(m["open"])}
    elif (
        ((a.mode == "fixed" and a.size <= 9) or (a.mode == "variable" and a.size <= 10))
        and not a.block
        and not a.census
    ):
        target = "CyclicTag.Results"
        outcome = "existing_exact"
        counts = {"theorem": f"CyclicTag.Results.{a.mode}_{a.size}"}
    else:
        raise ValueError(
            "no supplied proof input for this mode/size; supply fixed-input --inputs or a matching --journal or --db"
        )

    build_targets = build_targets or [target]
    if a.build:
        subprocess.run(["lake", "build", *build_targets], cwd=root / "lean", check=True)
    print(
        json.dumps(
            {
                "size": a.size,
                "mode": a.mode,
                "proof_scope": outcome,
                "lean_built_this_run": a.build,
                "build_targets": build_targets,
                "full_aggregate_requested": not bool(a.block),
                **counts,
            },
            indent=2,
        )
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--size", type=int, required=True)
    parser.add_argument("--mode", choices=["fixed", "variable"], default="fixed")
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument(
        "--inputs",
        type=Path,
        help="fixed-input JSON manifest with a census theorem, holdout proofs and a witness",
    )
    parser.add_argument(
        "--census", type=Path, help="legacy size-ten raw census directory"
    )
    storage = parser.add_mutually_exclusive_group()
    storage.add_argument("--db", type=Path)
    storage.add_argument("--journal", type=Path)
    parser.add_argument("--block", action="append", type=int, default=[])
    parser.add_argument(
        "--build", action="store_true", help="run the Lean kernel build"
    )
    a = parser.parse_args()
    if any(b < 0 or b >= 81 for b in a.block):
        parser.error("--block must be in [0,80]")
    try:
        prove(a)
    except (ValueError, OSError) as e:
        parser.error(str(e))


if __name__ == "__main__":
    main()
