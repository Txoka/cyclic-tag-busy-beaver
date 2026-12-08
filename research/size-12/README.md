# Cyclic tag at size twelve

The census leaves **B(12) = 1,859,166 or B(12) > 10,000,000,000** under the variable-input convention. With the queue fixed to `1`, it leaves **F(12) = 6,328 or F(12) > 1,000,000,000**. Both exact values are open.

| Convention | Descriptions | Halting | Nonhalting | Open | Largest proved first halt |
|---|---:|---:|---:|---:|---:|
| Variable input | 527,345 | 440,004 | 87,327 | 14 | 1,859,166 |
| Fixed input `1` | 177,147 | 132,420 | 44,565 | 162 | 6,328 |
| Variable input of at least two bits | 232,100 | 159,893 | 72,195 | 12 | 1,626,864 |

The size is the number of rules plus the total number of bits in the rules. The variable-input convention also counts the bits in the initial queue. With that convention, the initial word `1` at size twelve gives exactly the fixed-size-eleven population, including its witness and its two open machines. The empty initial word halts immediately. A singleton `0` halts in one step. The final row of the table covers every longer word.

## Lean results

| Program | Initial word | Result |
|---|---|---|
| `0111__010_0` | `1` | First halt at step 6,328, fixed size twelve |
| `10_10010_0` | `1` | First halt at step 1,859,166, variable size twelve |
| `1_00_1001` | `10` | First halt at step 1,626,864, variable size twelve |
| `011011_0_` | `10` | Runs forever |
| `110110_0_` | `11` | Runs forever |

The lower-bound theorems use first-halting witnesses. The two individual nonhalting proofs use finite automata closed under complete queue passes. Four pairs of open descriptions also have kernel-checked identities for every future queue after the recorded meeting steps. This reduces the variable-input frontier to ten representatives. The fixed-input frontier has 121 representatives after checking its trajectory meetings computationally. The first fixed witness is also listed in the [community cyclic-tag table](https://wiki.bbchallenge.org/wiki/Cyclic_Tag).

Fresh whole-pass automata closed 18 fixed-input representatives. Eight additional descriptions reach those certified trajectories. The fixed census archives contain the automata and meeting times. For `110_111_0_0`, a backward search started with the empty queue. It constructed an automaton for queues that can empty within three passes on the lifted production alphabet. Tracking the start phase, end phase, and automaton state gave a closed language containing the queue at step 4. The independent census checker and the Lean kernel verified all 26 cases. The typed nonhalting theorems use only `propext` and `Quot.sound`. The [audit list](fixed-pass-audit.tsv) gives each program and its entry time. To rebuild an individual proof from the archive, run `python3 -m finder.search --mode fixed --size 12 --program PROGRAM --steps 0 --case-seconds 30 --build` from the repository root. The finder loads the same evidence at higher sizes.

From the repository root, use the toolchain in `lean/lean-toolchain`. The census commands regenerate the witness sources and audit the types and axioms of the lower bounds. The final command verifies the two nonhalting proofs and the trajectory identities as well.

```sh
python3 tools/reproduce.py census --size 12 --mode fixed --build
python3 tools/reproduce.py census --size 12 --mode variable --build
python3 research/size-12/build_pass_proofs.py
lake --dir lean build CyclicTag.SizeTwelve.Audit
```

See the [numerical theorems](../../lean/CyclicTag/SizeTwelve/Lower.lean), [trajectory proofs](../../lean/CyclicTag/SizeTwelve/Meetings.lean) and [typed audit](../../lean/CyclicTag/SizeTwelve/Audit.lean).

## Census and finite replays

```sh
python3 research/size-12/check.py
python3 research/size-12/check_replay.py --mode variable --jobs 2
python3 research/size-12/check_replay.py --mode fixed --jobs 2
```

The Python checker enumerates every raw description in canonical order, replays every halting claim, and validates every nonhalting certificate or reference. For pass factors, it checks that the actual queue reaches a nonempty protected substring. It then checks that the substring's output contains another protected substring for **every** possible output phase. Searching for any valid successor allows the archive to omit per-edge indices. The checker also rechecks the size-eleven fixed census used for the singleton `1`.

The census counts and numerical gaps depend on these computational checks. The Lean audit covers the statements listed above. The largest classified halting time gives the lower end of each gap. Two replay implementations agreed on the nonempty queue length of every open description at the stated cutoff. A halt after that point would exceed the cutoff. To use the independent one-bit simulator, add `--scalar` to either replay command.

The [machine-readable census](summary.json) lists both populations. The [variable frontier](variable-frontier.tsv) and [fixed frontier](fixed-frontier.tsv) give each input word, rule list, cutoff, queue length and trajectory representative. Underscores separate rules, so adjacent or trailing underscores encode empty rules. A representative is written as `input:program`. The last two columns give the step in each run where the queues and subsequent rule orders agree.
