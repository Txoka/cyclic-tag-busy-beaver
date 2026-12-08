"""Resumable discovery. A finite cutoff never certifies nontermination."""

import argparse
import json
import math
import signal
import sys
import time
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / "discovery"), str(ROOT / "tools")]
from tag_census import classify
from tag_proofs import trap, block_proof, morphism
from tag_refine import power_certificate, backward
from tag_skeleton import skeleton_proof, zero_cycle_proof
from compile_certificates import compile_invariant
from automata import covers
from .journal import connect as connect


def decode(rank, n):
    fields = [""]
    for _ in range(n):
        rank, d = divmod(rank, 3)
        if d == 2:
            fields.append("")
        else:
            fields[-1] += str(d)
    return fields[0], tuple(fields[1:])


def halt_within_two_passes(word, program, phase):
    """Return the first halt time from this state if its second pass is empty."""
    phases = len(program)
    output_length = 0
    second_phase = (phase + len(word)) % phases
    for offset, bit in enumerate(word):
        if bit == "0":
            continue
        production = program[(phase + offset) % phases]
        # Check the emitted production in its actual place in the second pass.
        for j, emitted in enumerate(production):
            if emitted == "1" and program[(second_phase + output_length + j) % phases]:
                return None
        output_length += len(production)
    return len(word) + output_length


def discover(
    w, p, limit, max_queue=20000, seen_bytes=8000000, backward_cap=1000, *, deep=False
):
    if classify(w, p, 0) == "nonhalt":
        return {"kind": "nonhalt", "proof": "elementary"}
    extra = skeleton_proof(w, p) or zero_cycle_proof(w, p)
    if extra:
        return extra
    original = w
    phase = 0
    seen = {}
    stored = 0
    k = len(p)
    g = math.gcd(k, *map(len, p))
    e = len(w) % g
    good = trap(p, e)
    for t in range(limit + 1):
        if not w:
            return {"kind": "halt", "t": t}
        if len(w) > max_queue:
            break
        if good and any(b == "1" and (phase + i) % k in good for i, b in enumerate(w)):
            return {
                "kind": "nonhalt",
                "proof": "productive",
                "entry": t,
                "good": sorted(good),
                "gcd": g,
                "end_residue": e,
            }
        if t in (0, 20, 32, 64, 128, 256, 512, 1024):
            if limit:
                remaining = halt_within_two_passes(w, p, phase)
                if remaining is not None:
                    return {"kind": "halt", "t": t + remaining}
            cert = power_certificate(w, p, phase)
            if cert:
                return {
                    "kind": "nonhalt",
                    "proof": "power_pass",
                    "entry": t,
                    "certificate": cert,
                }
            cert = block_proof(w, p, phase)
            if cert:
                return {
                    "kind": "nonhalt",
                    "proof": "block_morphism",
                    "entry": t,
                    "certificate": cert,
                }
        state = w, phase
        if state in seen:
            return {
                "kind": "nonhalt",
                "proof": "cycle",
                "entry": seen[state],
                "period": t - seen[state],
            }
        if stored + len(w) <= seen_bytes:
            seen[state] = t
            stored += len(w) + 64
        if t == limit:
            break
        w = w[1:] + (p[phase] if w[0] == "1" else "")
        phase = (phase + 1) % k
    stop = "queue_limit" if len(w) > max_queue else "step_limit"
    if backward_cap and stop == "step_limit":
        result = backward(original, p, cap=backward_cap, length_cap=min(500, max_queue))
        if result:
            return result
    if limit:
        from .pass_discovery import search_passes

        result = search_passes(original, p, t, max_queue, deep=deep)
        if result:
            return result
    return {"kind": "unresolved", "t": t, "reason": stop}


@lru_cache(maxsize=16384)
def check_halt(w, p, t):
    from .reuse import at

    if at(w, p, t):
        raise AssertionError("queue nonempty at claimed halt")


def check_meeting(row, w, p):
    from .proof_library import family
    from .reuse import at

    origin = row["reuse"]
    q = tuple(origin["P"])
    z = origin["W"]
    t = origin["steps"]
    u = origin["source_steps"]
    key, phase = family(p)
    other, offset = family(q)
    if not (
        key == other
        and (phase + t - offset - u) % len(key) == 0
        and at(w, p, t) == at(z, q, u)
    ):
        raise ValueError("invalid trajectory transfer")
    if row["kind"] == "halt":
        h = origin["source_time"]
        if not (u < h and row["t"] == t + h - u):
            raise ValueError("invalid halting proof transfer")
        check_halt(z, q, h)


def validate(row):
    """Discovery sanity check; Lean remains the formal verification boundary."""
    p = tuple(row["P"])
    w = row["W"]
    kind = row["kind"]
    if kind == "unresolved":
        return None
    from .reuse import at

    meeting = row.get("reuse", {}).get("method") == "meeting"
    if meeting:
        check_meeting(row, w, p)
    if kind == "halt":
        if not meeting:
            check_halt(w, p, row["t"])
    elif row["proof"] == "cycle":
        t = row["entry"]
        d = row["period"]
        a = at(w, p, t)
        if type(d) is not int or d <= 0 or d % len(p) or not a or at(w, p, t + d) != a:
            raise AssertionError("invalid cycle")
    elif row["proof"] in ("step_dfa", "pass_dfa"):
        from .export_fixed_census import step_invariant, pass_covers, walk

        d = row["certificate"]
        t = row["entry"]
        s = at(w, p, t)
        if row["proof"] == "step_dfa":
            inv = step_invariant(p, d, t)
        else:
            pass_covers(p, d)
            inv = None
        if not d["final"][walk(d["trans"], d["starts"][t % len(p)], s)]:
            raise ValueError("DFA entry rejected")
        return inv
    elif row["proof"] == "factor_set":
        from .factor_sets import audit

        audit(
            p,
            w,
            dict(entry=row["entry"], patterns=row["certificate"]),
            lambda p, t, w: at(w, p, t),
        )
    else:
        a, entry = compile_invariant(row)
        graphs = covers(p, a)
        return {
            "p": p,
            "trans": a.trans,
            "final": a.final,
            "starts": a.starts,
            "covers": graphs,
            "entry": entry,
        }
    return None


def summary(db, n):
    counts = dict(db.execute("SELECT kind,count(*) FROM cases GROUP BY kind"))
    mode = dict(db.execute("SELECT key,value FROM metadata")).get("mode", "variable")
    total = 3 ** (n - 1) if mode == "fixed" else 3**n - 2**n
    maximum = (
        db.execute(
            "SELECT max(json_extract(row_json,'$.t')) FROM cases WHERE kind='halt'"
        ).fetchone()[0]
        or 0
    )
    return {
        "size": n,
        "total_descriptions": total,
        "classified_or_attempted": sum(counts.values()),
        "counts": counts,
        "lower_bound": maximum,
        "discovery_complete": sum(counts.values()) == total
        and not counts.get("unresolved", 0),
        "lean_verified": False,
    }


def machine(rank, n, mode):
    if mode == "fixed":
        _, p = decode(rank * 3 + 2, n)
        return "1", p
    return decode(rank, n)


def solve(w, p, args, reuse):
    if reuse:
        for candidate in reuse.candidates(w, p):
            row = dict(candidate, W=w, P=p)
            try:
                return row, validate(row)
            except (ValueError, AssertionError, KeyError, IndexError):
                continue
    row = dict(
        discover(
            w,
            p,
            args.steps,
            args.max_queue,
            args.seen_bytes,
            args.backward_cap,
            deep=getattr(args, "retry_unresolved", False) or getattr(args, "deep", False),
        ),
        W=w,
        P=p,
    )
    return row, validate(row)


def progress(rows, n, mode):
    from collections import Counter

    total = 3 ** (n - 1) if mode == "fixed" else 3**n - 2**n
    counts = Counter(r[0] for r in rows.values())
    return dict(
        size=n,
        mode=mode,
        total_descriptions=total,
        classified_or_attempted=len(rows),
        counts=dict(counts),
        reused=sum(r[2] for r in rows.values()),
        lower_bound=max((t for k, t, _ in rows.values() if k == "halt"), default=0),
        discovery_complete=len(rows) == total and not counts["unresolved"],
        lean_verified=False,
    )


def main():
    from .journal import Journal, SQLiteCheckpoint, summary_rows
    from .proof_library import Library
    from .reuse import Reuse

    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--size", type=int)
    ap.add_argument("--mode", choices=("variable", "fixed"), default="variable")
    dest = ap.add_mutually_exclusive_group()
    dest.add_argument("--db", type=Path)
    dest.add_argument("--journal", type=Path)
    ap.add_argument("--program", help="check a single underscore-separated rule list")
    ap.add_argument("--initial", default="1")
    ap.add_argument(
        "--build",
        action="store_true",
        help="export and kernel-check the resulting proof in Lean",
    )
    ap.add_argument(
        "--reuse-steps",
        type=int,
        default=64,
        help="finite meeting search on each trajectory",
    )
    ap.add_argument("--steps", type=int, default=2000)
    ap.add_argument("--max-queue", type=int, default=20000)
    ap.add_argument("--seen-bytes", type=int, default=8000000)
    ap.add_argument("--case-seconds", type=float, default=3)
    ap.add_argument("--memory-mb", type=int, default=2048)
    ap.add_argument("--backward-cap", type=int, default=1000)
    ap.add_argument("--seconds", type=float, default=0)
    ap.add_argument("--cases", type=int, default=0)
    ap.add_argument("--retry-unresolved", action="store_true")
    ap.add_argument(
        "--deep",
        action="store_true",
        help="include wider and longer deferred factor searches (enabled on retries)",
    )
    ap.add_argument("--status", action="store_true")
    args = ap.parse_args()
    if not __debug__:
        ap.error("certificate verification requires Python assertions enabled")
    single = None
    if args.program is not None:
        if args.db or args.journal or args.status or args.retry_unresolved:
            ap.error("single-machine check does not use a checkpoint")
        if set(args.program) - set("01_") or set(args.initial) - set("01"):
            ap.error("invalid binary description")
        if args.mode == "fixed" and args.initial != "1":
            ap.error("fixed input is 1")
        single = tuple(args.program.split("_"))
        size = (
            len(args.program)
            + 1
            + (len(args.initial) if args.mode == "variable" else 0)
        )
        if args.size is not None and args.size != size:
            ap.error("description size mismatch")
        args.size = size
    if single is None and args.initial != "1":
        ap.error("--initial applies to --program")
    if args.build and args.status:
        ap.error("--status only reads the checkpoint")
    n = args.size
    if (
        n is None
        or n < 1
        or min(
            args.reuse_steps,
            args.steps,
            args.max_queue,
            args.seen_bytes,
            args.backward_cap,
            args.cases,
            args.case_seconds,
            args.seconds,
            args.memory_mb,
        )
        < 0
    ):
        ap.error("invalid size or resource limit")
    if args.db and 3 ** (n - int(args.mode == "fixed")) - 1 > 2**63 - 1:
        ap.error("ranks at this size exceed SQLite integer storage; use --journal")
    mode = args.mode
    folder = ROOT / "runs"
    path = args.db or args.journal or folder / f"{mode}-{n}.proofs.jsonl"
    checkpoint = None
    if not single:
        if args.status and not args.db:
            rows = summary_rows(path, n, mode)
        else:
            checkpoint = (SQLiteCheckpoint if args.db else Journal)(path, n, mode)
            rows = checkpoint.rows
        if args.status:
            print(json.dumps(progress(rows, n, mode), indent=2))
            if checkpoint:
                checkpoint.close()
            return
    if args.memory_mb:
        import resource

        previous_memory_limit = resource.getrlimit(resource.RLIMIT_AS)
        _, hard = previous_memory_limit
        cap = args.memory_mb * 1024 * 1024
        resource.setrlimit(
            resource.RLIMIT_AS, (min(cap, hard) if hard > 0 else cap, hard)
        )
    library = (
        Library(n, [single] if single else None)
        .bundled()
        .checkpoints([folder, path.parent], exclude=path if not single else None)
    )
    reuse = Reuse(library, args.reuse_steps, args.max_queue)

    def alarm(*_):
        raise TimeoutError("per-case time limit")

    signal.signal(signal.SIGALRM, alarm)
    if single:
        ranks = [0]
    elif args.retry_unresolved:
        ordered = sorted(rows, key=checkpoint.order.get)
        ranks = [i for i in ordered if rows[i][0] == "unresolved"]
    else:
        ranks = range(3 ** (n - 1 if mode == "fixed" else n))
    started = time.monotonic()
    attempted = 0
    try:
        for rank in ranks:
            w, p = (args.initial, single) if single else machine(rank, n, mode)
            if not p or (not single and rank in rows and not args.retry_unresolved):
                continue
            try:
                if args.case_seconds:
                    signal.setitimer(signal.ITIMER_REAL, args.case_seconds)
                row, invariant = solve(w, p, args, reuse)
            except (AssertionError, ValueError, TimeoutError, MemoryError) as exc:
                reason = (
                    "case_timeout"
                    if isinstance(exc, TimeoutError)
                    else "memory_limit"
                    if isinstance(exc, MemoryError)
                    else "certificate_rejected"
                )
                row = dict(W=w, P=p, kind="unresolved", reason=reason, detail=str(exc))
                invariant = None
            finally:
                signal.setitimer(signal.ITIMER_REAL, 0)
            trap.cache_clear()
            morphism.cache_clear()
            if single:
                result = {k: v for k, v in row.items() if k != "certificate"}
                if args.build:
                    if row["kind"] == "unresolved":
                        ap.exit(1, "No certificate found for this machine.\n")
                    if args.memory_mb:
                        resource.setrlimit(resource.RLIMIT_AS, previous_memory_limit)
                    from .reuse_lean import build_machine

                    result["theorem"] = build_machine(ROOT, row, invariant)
                    result["lean_verified"] = True
                else:
                    result["lean_verified"] = False
                print(
                    json.dumps(dict(size=n, mode=mode, **result), separators=(",", ":"))
                )
                return
            attempted += 1
            checkpoint.save(dict(row, rank=rank), invariant, args.steps)
            if attempted % 1000 == 0:
                print(
                    f"Checked {attempted} descriptions this run",
                    file=sys.stderr,
                    flush=True,
                )
            if (
                args.cases
                and attempted >= args.cases
                or args.seconds
                and time.monotonic() - started >= args.seconds
            ):
                break
    except KeyboardInterrupt:
        print("Stopped; completed cases are checkpointed.", file=sys.stderr, flush=True)
    finally:
        if checkpoint:
            checkpoint.close()
    if not single:
        print(json.dumps(progress(rows, n, mode), indent=2), flush=True)
        if args.build:
            if args.memory_mb:
                resource.setrlimit(resource.RLIMIT_AS, previous_memory_limit)
            from .prove import command

            command(
                "finder.prove",
                "--size",
                n,
                "--mode",
                mode,
                "--db" if args.db else "--journal",
                path.resolve(),
                "--build",
            )


if __name__ == "__main__":
    main()
