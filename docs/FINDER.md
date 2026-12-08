# Finding and verifying cyclic-tag values

## Check one machine

The finder tries earlier halting and nonhalting certificates before it starts a new search. A single-machine check reads the published proof inputs directly. It needs Python 3 on Linux or macOS. Add `--build` with the pinned Lean toolchain on your path to generate and kernel-check the theorem.

**Verify the size-12 transfer from the size-10 halting witness**

```sh
python3 -m finder.search --program 1_00_1001 --initial 10 --steps 0 --build
```

With the default reuse window, the target reaches the size-10 witness after two steps. The first halt is at 1,626,864 steps. The result gives the source machine, both prefix lengths and the checked Lean theorem. The discovery step limit can be zero because the reuse pass has a separate budget.

## Run a census

```sh
python3 -m finder.search --size 12 --mode variable --seconds 3600
python3 -m finder.search --size 12 --mode variable --status
python3 -m finder.search --size 12 --mode variable --retry-unresolved --reuse-steps 256 --steps 20000 --case-seconds 15
```

Choose `--mode fixed` for programs that start on the word `1`. The default mode is `variable`. In that convention the input length counts toward the size.

A census appends its completed attempts to `runs/{mode}-{size}.proofs.jsonl`. Running the same command resumes the census. Retries take unresolved cases in order of their last attempt. Ctrl-C preserves finished cases. Supply `--journal PATH` to choose another file. Existing SQLite checkpoints also work with `--db PATH`. Use a separate checkpoint for each size and convention.

The finder reads the published registry, the archived size-10, 11 and 12 certificates, and lower-size finder checkpoints in `runs/` and beside the current checkpoint. If the lower-size check finds no proof, the finder also checks any archived certificate for that exact machine and size. A successful new certificate becomes available to the next size automatically. Open cases provide no evidence.

For each machine, the finder looks up its periodic rule sequence, including rotations and repetitions. It checks for an earlier start or a common queue with aligned rule phases. If the target reaches an earlier halter after `t` steps at source step `u`, and the source first halted at `H`, the target first halts at `t + H - u`. It also tests whether a queue enters a previously certified step language, whole-pass language, or protected-factor set. For step automata from the published registry, the finder also tests different rule lists. It checks which productions preserve the language at each phase, then checks whether the current queue enters it. Each transfer checks its own hypotheses. A matching program name alone establishes nothing.

`--reuse-steps` defaults to 64 steps on each trajectory. A later merger can escape this search. If reuse finds no certificate, the normal discovery methods run. The default discovery limit is 2,000 steps. The per-case limit is three seconds and the queue cap is 20,000 bits. A timeout or cutoff leaves the case unresolved.

During search, the finder also tests whether the next two complete passes empty the queue. It scans the productions at their actual output phases and returns the exact first halting time. The ordinary halting checker verifies that time.

When simpler methods leave a case open, the finder searches for a fresh invariant. It learns a finite automaton over bits, production words, or the descendants of those words over several passes. It also searches for protected substrings and checks a successor for every possible output phase. The backward search builds automata for queues that can empty within a few passes. It groups queues by start phase, end phase, and automaton state, then follows all possible pass transitions backward from the empty queue. If an observed queue falls outside this set, its complement supplies a whole-pass invariant. Each result goes through the existing certificate checker and is saved in the census journal. Retries also try wider factors and longer intervals between matches. Use `--deep` for this search on a single machine. The step, queue and time limits bound each attempt.

For a concrete transfer, the fixed-size-12 program `11_111_1_0_` runs forever from `1`. The variable-size-14 program below consumes its initial zero and reaches the same queue and rule order after one step. This command uses only the saved evidence.

```sh
python3 -m finder.search --mode variable --size 14 --initial 01 --program _11_111_1_0 --steps 0
```

## Build the Lean proof

Run a census and build its proof in one command:

```sh
python3 -m finder.search --size 4 --mode fixed --build
```

To build from an existing checkpoint, use:

```sh
python3 tools/reproduce.py census --size 12 --mode variable --journal runs/variable-12.proofs.jsonl --build
```

A complete census produces a typed and axiom-audited exact theorem. An incomplete census produces a proof for the certified subset. The finder reports which one it built. The published results and their independent reproduction commands are in the [size-11 report](../research/size-11/README.md) and [size-12 report](../research/size-12/README.md).

The fixed-input size-10 journal round trip reproduced all 19,683 descriptions with the discovery step limit at zero. Of these, 4,048 used smaller-size evidence and 15,635 used the archived fixed-input size-10 certificates. Lean checked the generated theorem `CyclicTag.FixedSearch.Size10.exact_value : ExactFixedValue 10 1626862`. Its axiom report lists `propext` and `Quot.sound`.

For staged builds with logs and a source-hashed receipt, export first with `python3 -m finder.export_lean --journal PATH`, then run `python3 tools/build_found.py --size N --mode fixed --jobs 2` (or use `--mode variable`).
