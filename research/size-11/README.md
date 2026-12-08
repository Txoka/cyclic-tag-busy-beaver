# Cyclic tag at size eleven

| Convention | Result | Program | Initial word |
|---|---:|---|---|
| Variable input | **B(11) = 1,626,862** | `1001_1_00` | `1` |
| Fixed input | **F(11) ≥ 1,859,166** | `10_10010_0` | `1` |

## Reproduce the Lean proofs

From the repository root, put the pinned Lean toolchain on your PATH and run the command for the desired convention.

```sh
python3 tools/reproduce.py census --mode variable --size 11 --build
python3 tools/reproduce.py census --mode fixed --size 11 --build
```

The variable-input theorem is `CyclicTag.VariableEleven.exact_value : ExactValue 11 1626862`. The proof splits on the length of the initial word. The empty word halts at zero, and the single zero halts at one. The single one uses the exact fixed-input size-ten theorem, including its witness. For longer words, the checker takes the first two bits and splits the remaining nine symbols into a four-symbol prefix and a five-symbol suffix. Its 324 blocks cover 78,732 codes. Of those, 2,048 have no program and 76,684 describe machines. Each valid slot must supply a certificate for the decoded program and initial word. The Lean code proves that the blocks cover every case in this part of the enumeration. See [the coverage theorem](../../lean/CyclicTag/VariableEleven/Check.lean) and [the exact theorem](../../lean/CyclicTag/VariableEleven/Exact.lean).

The [source archive](variable-lean.tar.gz) contains the 408 generated block, coverage and invariant modules. It includes the proof inputs for 15 of the original multi-bit holdouts as whole-pass automata. The sixteenth uses a rotated step invariant. The build also reconstructs the fixed-input size-ten dependencies. Both size-eleven endpoints passed a typed axiom audit with only `propext` and `Quot.sound`.

The [portable multi-bit census](long-census.jsonl.gz) contains all 76,684 variable-input descriptions whose initial word has at least two bits. It records 52,879 first halts and 23,805 nonhalting certificates, including the 16 resolved holdouts. The finder reads these certificates directly when checking larger sizes.

The fixed-input command builds the proofs for both open machines through the finite cutoffs below. It also regenerates the checkpointed first-halting proof for the [community witness](https://wiki.bbchallenge.org/wiki/Cyclic_Tag). The [lower-bound theorem](../../lean/CyclicTag/FixedEleven/Lower.lean) applies any purported exact upper bound to that witness.

## Fixed-input census

```sh
python3 research/size-11/check_fixed.py
```

The [certificate file](fixed-census.jsonl.gz) contains one row for every ten-character string over `0`, `1` and `_`. The checker enumerates these strings independently. It replays halting and cycle claims, checks nonhalting invariants, and checks both states of every claimed trajectory merger. The factor verifier checks each successor and its offset for every possible output phase. It checks that the original queue reaches a certified factor. The [Python verification result](fixed-summary.json) is separate from the two Lean results above.

| Fixed-input outcome | Descriptions |
|---|---:|
| Halting | 43,915 |
| Nonhalting | 15,132 |
| Open | 2 |
| Total | 59,049 |

The two open programs are `11011_1__0` and `110_111_0_`. Two simulations agreed on their queue lengths after exactly ten billion steps. The [recorded replay](replay-10b.txt) can be repeated with the repository's scalar pass simulator.

```sh
c++ -O3 -std=c++17 research/fixed-input-size-10/replay-10b/replay_scalar_pass.cpp -o /tmp/cyclic-tag-replay
printf '%s\n' '11011_1__0' '110_111_0_' | /tmp/cyclic-tag-replay 10000000000
```

Lean checked 52 complete passes from the fixed input `1` for each holdout.

| Program | Steps completed | Bits left in queue |
|---|---:|---:|
| `11011_1__0` | 1,921,630 | 477,223 |
| `110_111_0_` | 2,065,120 | 519,090 |

The [cutoff theorem](../../lean/CyclicTag/FixedEleven/HoldoutBounds.lean) proves any first halt occurs strictly after the corresponding step count. Either halter would therefore beat the 1,859,166-step witness. The [checkpoint generator](../../finder/export_survival.py) encodes each queue as a length and a binary integer. The [Lean verifier](../../lean/CyclicTag/PackedPass.lean) checks a production table for all 256 byte values at every phase, checks every pass against the previous queue, and proves agreement with the single-bit semantics. The cutoff theorem uses only `propext` and `Quot.sound`.

Two further simulations, one using complete passes and one using a FIFO queue, agreed at 100 billion steps. The queue lengths were 24,999,987,300 for `11011_1__0` and 25,000,262,557 for `110_111_0_`. To replay this cutoff with the scalar simulator above, use `100000000000` as its argument.

A bounded SAT search allowed an arbitrary deterministic binary automaton with a separate start state for each rule phase. It required the automaton to accept the actual queue after 18 passes, reject the empty queue in every phase, and preserve acceptance under every complete pass. CaDiCaL reported unsatisfiable through five states for each program. The six-state searches timed out. Larger invariants and later entry points remain possible.

If both run forever, F(11) is 1,859,166. If either halts, F(11) exceeds 100 billion.

## Hand analysis of the fixed-input holdouts

The [Lean analysis](../../lean/CyclicTag/FixedEleven/HandAnalysis.lean) treats each nonempty production as one token. A pass consumes the old queue once. For both machines, `Z = 0` always emits nothing. The table gives the sequence emitted by each other token at its starting phase.

| Start phase | `11011_1__0` X = 11011 | Y = 1 | `110_111_0_` X = 110 | Y = 111 |
|---:|---|---|---|---|
| 0 | XYZX | X | XY | XYZ |
| 1 | YXY | Y | YZ | YZ |
| 2 | ZY | empty | Z | ZX |
| 3 | ZXZ | Z | X | XY |

For `110_111_0_`, a queue made of whole productions empties within two passes exactly when it contains no Y and every X begins in phase 2. Every other X, and every Y, emits a token that survives the next pass. For both programs, the phase-zero input `(0011)^m` first halts at step `5m` for every `m ≥ 0`. One pass produces exactly `m` zeroes. This gives arbitrarily large halting inputs with half of their bits set. The finder automatically tests for extinction within two passes on any program and input. Whether either fixed run from `1` eventually empties remains open.

Build the hand proofs with `lake --dir lean build CyclicTag.FixedEleven.HandAnalysis`. The [inverse-pass finder](../../finder/inverse_pass.py) searches backward from the empty queue for a closed nonhalting language. Running it on both size-eleven holdouts did not settle them. It proved the size-twelve program `110_111_0_0`, whose last production is a single zero.
