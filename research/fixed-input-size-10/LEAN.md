# Export the fixed-input census to Lean

This page records the earlier partial result. The [exact size-ten proof](exact/README.md) resolves all nine exceptions.

The separate Python verifier replays the complete size-10 classification archive.
To have Lean independently prove an individual classification, export the
certificate and build it with the pinned toolchain. From the repository root:

```sh
python3 -m finder.export_fixed_census --case 1011_1_00 --case 1001_1_00
(cd lean && lake build CyclicTag.FixedCensus.Proofs)
```

Omit `--case` to generate all 19,674 currently certified cases, or select a
class with `--kind halt|cycle|trap|step_dfa|pass_dfa|factors` (one argument
per class). An explicit request for one of the nine open programs fails
rather than inventing a classification. `manifest.json` maps each code to its
theorem and lists the open cases when exporting the unfiltered census. File
generation is not Lean verification. A successful build checks the selected
theorems; it does not claim an exact size-10 value or run an independent search.
Generated files go to `lean/CyclicTag/FixedCensus` and are not source files.

- Halt records prove the first halt time. Short runs use `exactCheck_sound`;
  long runs use the kernel-checked two-stack FIFO in `FastHalt.lean`. The
  separate `finder.export_fast_halt` CLI also accepts arbitrary cyclic-tag
  programs and an explicit initial word and claimed halt time. The kernel
  checked the published `1001_1_00` witness at 1,626,862 steps; this
  supplies a lower bound, not an upper bound.
- Cycle records prove nonhalting from equality of an actual nonempty state
  (the word **and** phase) with a later state.
- Step DFA certificates use the existing checker. A residue trap is compiled
  to a DFA that tracks the running position and whether a productive one has
  been seen. The generated pair graph must pass all the same Lean checks.
- Pass DFAs use `PassAutomata.lean`. The product graph advances one state
  through the input and another through its emitted output, checking the
  actual ending phase before transferring acceptance.
- A protected factor uses `PassFactors.lean`: the Python exporter supplies
  occurrence indices and offsets, and Lean checks that each factor produces
  an accepted factor for *every* output phase. No DFA expansion is needed.
  A nonempty-factor invariant over passes implies that no intermediate
  step can halt, because the empty state is absorbing.

The generators are not in the proof trust base; they produce data for proved
Lean checkers. They use `decide +kernel`, not `native_decide`. Larger checkers
are split across finite ranges and joined by proof rather than evaluated as
one monolithic Boolean. The full census generates many independently
checkable modules and can be resource-intensive to compile; filters or the
individual module names in the manifest are useful when inspecting proofs.
The record-based exporter in [the finder guide](../../FINDER.md) remains
the path for the older variable-input SQLite workflow.
