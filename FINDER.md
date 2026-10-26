# Finding further values

Python 3 standard library only; Linux/macOS (POSIX timers and optional address-space limit).
The search is resumable and writes each finished case to SQLite. A timeout,
queue cap, memory cap, or failed certificate is **unresolved**, never nonhalting.

From the repository root, start size 11 with a one-hour budget:

```sh
python3 -m finder.search --size 11 --db runs/n11.sqlite --steps 2000 --seconds 3600
```

Run the same command to continue unattempted descriptions. Ctrl-C is safe:
finished cases remain in the database. The time budget is checked between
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

The exporter prints the exact Lean build target. If discovery is incomplete,
this is `CyclicTag.Found.Size11.Partial`; it checks only resolved cases and
proves no exhaustive upper bound. If every description is classified, it is
`CyclicTag.Found.Size11.Upper`:

```sh
cd lean
lake build CyclicTag.Found.Size11.Upper
```

Only a successful build of `Upper` establishes the theorem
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
