# Cyclic-tag Busy Beaver

## Overview

How long can a small cyclic-tag program run before it halts? This repository
pairs exhaustive search with Lean proofs that bound the first halting time
of **every** program at a given size, not just the largest observed halter.
Cyclic tag is a compact queue model of computation. It also appears in
[Matthew Cook's proof of Rule 110 universality (2004)](https://www.complex-systems.com/abstracts/v15_i01_a01/).
The companion [Rule 110 Busy Beaver repository](https://github.com/Txoka/rule110-busy-beaver)
studies the cellular automaton directly, with different size and halting
conventions. The two tables are not interchangeable.

## Results and verification status

Numbers in the table are **exact Lean theorems** unless marked with a lower
bound. An exact theorem proves an upper bound on all first halting times at
that size and supplies a witness that attains the bound.

| Size | Fixed initial word `F` | Variable initial word `B` |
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

The [theorem index](docs/THEOREM_INDEX.md) gives the winning programs and
`CyclicTag.Results.fixed_1` through `fixed_9` and `variable_1` through
`variable_10`. A dash means no value is covered here.

**Fixed-input size 10 is open.** Lean verified 19,674 of the 19,683 raw
descriptions: 14,368 halters and 5,306 nonhalters. The
[partial census theorem](research/fixed-input-size-10/LEAN_CENSUS.md)
proves that any halter outside nine explicit exceptions first halts by step
1,626,862. The [Lean receipt](research/fixed-input-size-10/LEAN_RECEIPT.json)
records all 81 coverage shards and the axiom audit. The known community
champion `1001_1_00` from `1` was independently checked in Lean to first halt
at step 1,626,862. Its variable-input size is 11, so it proves both displayed
lower bounds, not either exact value.

The nine unresolved descriptions represent six distinct trajectories.
[Two independent bounded replays](research/fixed-input-size-10/replay-10b/README.md)
ran all **nine** descriptions to **10,100,000,000 steps** with nonempty
queues, agreeing on every final queue length. Combined with the checked
partial census, this gives a computational dichotomy: either `F(10)` is
1,626,862 or it is at least 10,100,000,001. It does **not** establish that any
of the nine runs never halts, and the 10.1-billion-step replay is not a Lean
theorem. The dichotomy does not apply to the variable-input size 11 census.

## Model and size convention

A program is a nonempty ordered list of binary production words, which may
be empty. The state is a binary FIFO queue and a production index, initially
zero. One step removes the first bit, appends the active production only
if the removed bit was `1`, then advances the index cyclically whether or
not anything was appended. Halting means an empty queue, including at step
zero if the initial word is empty.

- **Fixed input `F(n)`:** start from `1`. Size is the number of productions
  plus their total bit length. The initial word is not charged.
- **Variable input `B(N)`:** the initial word is part of the description,
  and its length is added to the same size formula.

Underscores delimit productions: `1001_1_00` is the ordered list
`[1001, 1, 00]`, of fixed size `3 + 7 = 10`. Empty productions count
toward size. Each function maximizes the first halting time over halting
descriptions of **exactly** its stated size.

## Reproduce the results

The shared interface in both Busy Beaver repositories is:

```sh
python3 tools/reproduce.py test
python3 tools/reproduce.py core
python3 tools/reproduce.py census --size 10
```

See the [documentation index](docs/README.md) for proof scope and archived build receipts.

Use the official Lean toolchain pinned in [lean/lean-toolchain](lean/lean-toolchain)
(4.35.0), with `lake` on your `PATH`. The Lean project has no external Lean
package dependencies.

### Exact results and audits

From the repository root:

```sh
(cd lean && lake build CyclicTag.Results CyclicTag.Holdouts CyclicTag.Audit)
```

The exact-size Lean inputs are shipped as source; this path does not need
Python. `CyclicTag.Holdouts` includes eighteen individually checked
nontermination theorems. See [BUILD_LOG.txt](BUILD_LOG.txt) and
[INVARIANT_BUILD_LOG.txt](INVARIANT_BUILD_LOG.txt) for the audited build.

### Fixed-input size-10 partial census

Generate the proof source and build the aggregate theorem with Python 3 and
Lean. Allow substantial time for the full check.

```sh
python3 tools/reproduce.py census --size 10 --build
# Equivalent model-specific command:
python3 -m finder.prove --mode fixed --size 10 --build
```

Add `--block 0` for one coverage shard; omit `--build` for source generation
only. The [census verification guide](research/fixed-input-size-10/LEAN_CENSUS.md)
also gives a verification route using the archived Lean source bundles, with
no Python generation, and explains how to locate per-description theorems.

To reproduce the separate bounded simulation, follow the
[10.1-billion-step replay instructions](research/fixed-input-size-10/replay-10b/README.md).
The [finder guide](docs/FINDER.md) documents checkpointed discovery for further
sizes; a timeout, resource ceiling, or failed proof search is always
unresolved.

## How the proofs work

1. **Check individual behavior.** A halting certificate gives reproducible
   finite run segments; Lean checks the queue and phase at their boundaries,
   rules out an earlier halt, and composes the segments. Exact cycles or
   inductive invariants, such as a finite automaton language closed under
   the transition, establish nonhalting.
2. **Check exhaustive coverage.** For the exact results, Lean connects an
   exhaustive encoding to the executable certificate checker. The separate
   fixed-size-10 checker decodes every description and checks the
   corresponding per-program proof record or its membership in the explicit
   exception list.
3. **Prove the numerical endpoint.** Combine coverage and a checked bound
   on all relevant halters with an attaining individual witness. With
   exceptions, this gives only a partial theorem and a lower bound.

See [Proof methods](docs/PROOF_METHODS.md) for invariant discovery and the
[Lean sources](lean/CyclicTag) for formal statements. Python generates
candidate data; its correctness is not assumed. The proof paths use
Lean kernel checking, not `native_decide`, `sorry`, or custom axioms.
The exact endpoints and fixed-input aggregate report only `propext` and
`Quot.sound`.

## Repository layout

| Path | Purpose |
|---|---|
| [`lean/`](lean) | Queue semantics, certificate checkers and Lean theorem endpoints |
| [`data/`](data/README.md) | Archived descriptions and certificate inputs |
| [`docs/`](docs/README.md) | Proof guides, attribution and release checklist |
| [`research/`](research/README.md) | Fixed-input size-10 census, partial Lean proof and bounded replay |
| [`tools/`](tools/README.md) | Shared reproduction command and model-specific proof tools |
| [`tests/`](tests/README.md) | Computational regression suite |
| [`manuscript/`](manuscript/main.tex) | Draft paper and references |
| [`zfc/`](zfc/README.md) | Conditional compilation argument and its verification limits |
| [`finder/`](finder) | Cyclic-tag Python package for checkpointed search and export |
| [`discovery/`](discovery) | Cyclic-tag discovery and verification scripts |

## Limitations and publication status

- Nine fixed-input size-10 descriptions remain unclassified. The variable
  size-11 statement is a lower bound only. Survival through any finite step
  budget is not proof of nontermination.
- [Certificate census totals](docs/CENSUS.md) for the older variable-input search
  are Python-derived review data, not separate Lean cardinality theorems.
  The corresponding exhaustive numerical bounds are Lean theorems.
- The [ZFC construction](zfc/README.md) gives a **conditional upper size of
  36,202,752** in the variable-input convention. Lean proves the generic
  tag-quotient simulation, the concrete 3,270-symbol homomorphism, and the
  size of the actual compiled cyclic-tag description. It does **not** prove
  the full K215 → tag → cyclic-tag halting equivalence or the internal ZFC
  proof-syntax argument. This is not an exact independence threshold.
- This is a private draft for independent review, not a journal submission
  or community record submission. See [Related work](docs/RELATED_WORK.md) for
  attribution and the [release checklist](docs/RELEASE_CHECKLIST.md) for remaining
  work. No priority claim is made. Read a successful build, not a README
  claim, as the verification result.

## Citation and license

Cite Asier Cabello, *Finite certificates for small cyclic-tag Busy Beaver
values* (2026), using [CITATION.cff](CITATION.cff) and the
[manuscript](manuscript/main.tex). Credit prior community champions separately.

[LICENSE.md](LICENSE.md) grants MIT for the Lean and Python code in
`lean/` and `tools/`, and CC BY 4.0 for the manuscript, original
documentation and original certificate/data contributions. The grant does
not explicitly cover code elsewhere, including the C++ replay sources;
clarify that scope before redistribution.
