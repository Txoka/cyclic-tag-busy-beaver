# Cyclic-tag proof artifact

Private research repository, 26 October 2026. Not submitted to a journal or community record process.

## Verified build status

The complete Lean build and axiom audit passed on 2026-10-26. All nineteen
exact-value theorems and eighteen explicit holdout nontermination theorems
were checked. The reported axioms are only `propext` and `Quot.sound`; the
holdout theorems use only `propext`. See BUILD_LOG.txt and
INVARIANT_BUILD_LOG.txt. The final endpoint/audit build took 713 seconds;
invariant compilation is additional. Runtime depends on hardware.

## Search beyond size ten

See [FINDER.md](FINDER.md) for checkpointed search, resource limits, resuming
survivors, and export to new Lean proofs. The search-to-Lean round trip has
been tested at size five; discovery alone never marks a new value formally proved.

## Numerical results

- **Fixed input `F`:** the initial word is `1`. Size is the number of rules
  plus the total number of bits in their productions.
- **Variable input `B`:** size also includes the length of the initial word.

| Size | Fixed input `F` | Variable input `B` |
|---:|---:|---:|
| 1 | 1 | 0 |
| 2 | 2 | 1 |
| 3 | 3 | 2 |
| 4 | 4 | 4 |
| 5 | 7 | 6 |
| 6 | 8 | 9 |
| 7 | 13 | 12 |
| 8 | 28 | 16 |
| 9 | 717 | 36 |
| 10 | ≥ 1,626,862 | 717 |
| 11 | — | ≥ 1,626,862 |

Numeric entries without `≥` are exact Lean theorems: `CyclicTag.Results.fixed_1`
through `fixed_9` and `variable_1` through `variable_10`. Each includes a
universal first-halting-time upper bound and a witness attaining it.
Published champions are credited in the manuscript. Novelty and priority
require independent community review.

The [fixed-input size-10 computational census](research/fixed-input-size-10/README.md)
verifies 19,674 of 19,683 raw descriptions. The [Lean coverage theorem](research/fixed-input-size-10/LEAN_CENSUS.md)
kernel-checks those 19,674 classifications and the bound on their halters.
The nine unresolved descriptions reduce to six trajectories, so `F(10)`
remains open. The published champion
`1001_1_00` halts after 1,626,862 steps from `1`. It also witnesses the
lower bound on `B(11)`, because that convention counts the starting bit
toward size. This first-halt witness has been checked by the Lean kernel
using the [fixed-input proof exporter](research/fixed-input-size-10/LEAN.md).
Neither value is exact. The dash marks a value not covered by this artifact.

To reproduce the checked lower-bound witness:

```sh
python3 -m finder.export_fixed_census --case 1001_1_00
(cd lean && lake build CyclicTag.FixedCensus.Proofs)
```

## Build the proofs

Install the official Lean toolchain specified by `lean/lean-toolchain`
(Lean 4.35.0). With `lake` on PATH:

```
cd lean
lake build
lake build CyclicTag.Audit CyclicTag.Holdouts
```

The project has no external package dependencies. Generated certificate Lean
sources for the exact results above are included, so Python is unnecessary to
verify those exact results. The fixed-input size-10 proof exporter above generates
additional per-program proofs. The
larger exhaustive checks use kernel reduction and can take substantial time.
A successful build, not this README, is the verification result.

## Trusted proof boundary

- `Semantics.lean`: queue semantics, halting, nonhalting and finite cycles.
- `Automata.lean`: finite graph inclusion certificates and invariant soundness.
- `Checker.lean`: executable checker, explicit-path checks and soundness theorems.
- `ProofRecords.lean`: composable run checkpoints and a proved proof-record checker for larger searches.
- `Enumeration.lean`: encoding coverage and exhaustive-check soundness.
- `Exact.lean`: witness checks and exact-value characterization.
- `Generated/`: certificate literals and checks by `decide +kernel`.
- `Results.lean`: nineteen numerical endpoint theorems.
- `Holdouts.lean`: eighteen explicit nontermination theorems.
- `Audit.lean`: axiom reports for checker and endpoints.

No `sorry`, custom axioms, or `native_decide` are used. Python discovery and
compilation are untrusted: their outputs must pass the proved Lean checker.
This does not prove the original Python implementation correct as software.

## Optional regeneration

Run from the artifact root with Python 3 (standard library only):

```
python3 tools/compile_certificates.py
python3 tools/generate_lean.py
python3 tools/generate_tables.py
python3 tools/generate_results.py
python3 tools/generate_holdouts.py
```

`data/discovery/` preserves input certificates. `data/registry.json` contains
2,787 DFA invariants; `data/machines.json` maps all descriptions through size
ten to certificates. The separate community-holdout CSV is a review aid.
`PROOF_METHODS.md` explains reusable discovery methods. Its prose is explanatory;
the formal invariant theorem and checked certificates establish the results.

## Publication contents and remaining decisions

`manuscript/main.tex` is the paper source; open its folder in Codex for the
built-in compiled preview. `REVIEW_CHECKLIST.md` describes release preparation.
The author is Asier Cabello, with no affiliation. Code is MIT licensed; the
paper and original data are CC BY 4.0 (see LICENSE.md). The author must review
the AI-assisted claims and approve submission.

## ZFC bound

The conditional upper size is **36,202,752**, for our variable-input
convention. `zfc/` preserves the pinned K215 transition table, Cook-compiler
construction, quotient certificate, finite verifier and derivations. The
generic tag-quotient simulation, the concrete 3,270-symbol homomorphism,
and one-hot encoding sizes are proved in Lean. `CyclicTag.ZFCMachine` defines
the actual compiled word/program and proves their exact size is 36,202,752.
The compressed expanded machine is `zfc/ct_zfc_machine.json.gz`; recreate it
with `python3 zfc/export_machine.py`. These size and quotient proofs do not
establish the remaining compiler halting equivalence.

The entire K215 → tag → cyclic-tag halting-preservation chain and the
internal ZFC proof-syntax argument are **not** claimed as Lean theorems.
Do not treat this conditional upper bound as the exact independence threshold.
Rule 110 lives in the separate `Txoka/rule110-busy-beaver` repository.
Python census percentages and novelty claims remain outside the formal scope.

