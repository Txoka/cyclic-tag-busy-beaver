# Finding further values

Python 3 standard library only; Linux/macOS (POSIX timers and optional address-space limit).
The search is resumable and writes each finished case to SQLite. A timeout,
queue cap, memory cap, or failed certificate is **unresolved**, never nonhalting.

The [size-eleven proof](../research/size-11/README.md) gives the exact variable-input value. To reproduce the independent discovery search from the repository root, start with a one-hour budget:

```sh
python3 -m finder.search --size 11 --db runs/n11.sqlite --steps 2000 --seconds 3600
```

Run the same command to continue unattempted descriptions. Ctrl-C is safe:
finished cases remain in the database. Retries rotate through survivors in
least-recently-attempted order, so repeated short runs do not starve later cases.
A retry starts the individual trajectory again; enumeration progress is resumed.
The time budget is checked between
cases; the default per-case time limit is three seconds.

Inspect progress:

```sh
python3 -m finder.search --size 11 --db runs/n11.sqlite --status
```

After the initial pass, retry survivors with larger budgets:

```sh
python3 -m finder.search --size 11 --db runs/n11.sqlite --retry-unresolved --steps 20000 --max-queue 100000 --case-seconds 15 --backward-cap 5000 --seconds 3600
```

Default process address-space cap is 2048 MiB, cycle-history cap is 8 MB per
case, and queue cap is 20,000 bits. These are search resources, not mathematical
upper bounds. Increase them deliberately if survivors hit those limits.
Keep one writer per database. Use a different database for each size.

## Formal verification

A search result is marked `lean_verified: false`: discovery is not a formal
proof. Export a stopped/checkpointed run:

```sh
python3 -m finder.export_lean --db runs/n11.sqlite
```

The exporter prints the exact Lean build target and a staged build manifest.
Long runs are sampled at checkpoints (256 steps by default), every segment
is checked by Lean, and the proved run-composition rule joins them. This
avoids expanding one enormous simulation expression or listing every state. If discovery is incomplete,
this is `CyclicTag.Found.Size11.Partial`; it checks only resolved cases and
proves no exhaustive upper bound. If every description is classified, it is
`CyclicTag.Found.Size11.Upper`:

```sh
python3 tools/build_found.py --size 11 --jobs 2
```

The bounded builder also checks the exact numerical theorem type and its
axiom dependencies, then writes a proof receipt under `runs/build-11/`.
Only a successful build and typed audit of `Upper` establishes the theorem
`CyclicTag.Found.Size11.exact_value`. Inspect `#print axioms` in the output;
only standard Lean axioms should occur. Exporting files is not verification.
Larger builds can require substantial CPU time and memory. Size 11 has
175,099 descriptions; size 12 has 527,345. Start size 12 by changing both the
size and database filename. Completion at one size does not guarantee that
our existing nonhalting methods can solve the next.

The round trip was tested by independently finding all size-five cases,
exporting certificates, and successfully compiling a new Lean theorem that
the exact value is 6. Tests also reject forged halting/cycle certificates and
check that a cutoff remains unresolved.

## Longer halters

The published program `1001_1_00` with initial word `1` has variable-input
size 11 and runs for 1,626,862 steps (community fixed-input size 10). A
2,000-step pass therefore cannot classify every halter. After the first pass,
try longer survivor runs, for example:

```sh
python3 -m finder.search --size 11 --db runs/n11.sqlite --retry-unresolved --steps 2000000 --case-seconds 120 --seconds 3600
```

This is a search budget, not an upper bound. The published champion was
re-simulated here and its peak queue was 1,593 bits. Other cases may require
different limits. The prior result is credited to the [community table](https://wiki.bbchallenge.org/wiki/Cyclic_Tag).

Checkpoint proofs were tested on the 717-step halter, a 774-step cycle with
an entry prefix, a delayed DFA invariant, and complete small censuses. Large
new traces can still take substantial time to verify; no higher exact value
is promised. If the address-space limit is unavailable on a POSIX platform,
use `--memory-mb 0` only when you intend to disable that limit.
