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
| 10 | 1,626,862 | 717 |
| 11 | ≥ 1,859,166 | 1,626,862 |

The [theorem index](docs/THEOREM_INDEX.md) gives the winning programs.
**Fixed-input size 10 is exact.** The earlier partial census classified 19,674
of 19,683 descriptions. Five protected-factor certificates now prove that all
nine remaining descriptions run forever. The known community champion
`1001_1_00` attains 1,626,862 steps. Lean combines its first-halting witness,
the exhaustive census, and the nine nonhalting proofs in `CyclicTag.Results.fixed_10`.
See the [proof and reproduction instructions](research/fixed-input-size-10/exact/README.md).

Charging the initial bit gives the same witness variable-input size 11.
Lean checks all initial words of length at least two in 324 blocks and proves
`CyclicTag.VariableEleven.exact_value`. For fixed input, `10_10010_0` first
halts at step 1,859,166. See the [size-eleven proofs](research/size-11/README.md).

At size twelve, the verified lower bounds are 1,859,166 for variable input and 6,328 for fixed input. The censuses leave 14 and 162 raw descriptions open, respectively. See the [size-twelve results and replays](research/size-12/README.md).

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

### Exact fixed-input size 10

```sh
python3 research/fixed-input-size-10/exact/verify.py
python3 tools/reproduce.py census --size 10 --build
```

The first command checks all 19,683 descriptions with the independent Python
verifiers. The second generates and builds the Lean proof and runs the typed
axiom audit. The [verification guide](research/fixed-input-size-10/exact/README.md)
explains the protected factors and how to reproduce their discovery.
The earlier [partial census](research/fixed-input-size-10/LEAN_CENSUS.md)
and [bounded replay](research/fixed-input-size-10/replay-10b/README.md)
remain available as historical artifacts.

### Assemble a fixed-input proof for any positive size

Supply the census theorem, a proof for each remaining program, and a witness in
one JSON file. This example regenerates the size-ten theorem from its component
proofs. The command restores the bundled size-ten inputs from a clean checkout.

```sh
python3 tools/reproduce.py census --size 10 \
  --inputs research/fixed-input-size-10/exact/proof-inputs.json --build
```

Use the [size-ten manifest](research/fixed-input-size-10/exact/proof-inputs.json)
as a template. For another size, make the referenced modules importable from
the Lean project. The top-level fields are `size`, `census`, `holdouts`, and
`witness`. Program strings use underscores between appendants. The empty
string encodes the single empty appendant.

| Input | Required evidence |
|---|---|
| Census | `module`, `theorem`, and a numerical `bound`. A complete census theorem has type `FixedUpperBound n bound`. For a partial census, add `exceptions` naming a Lean `List Program`. Its bound theorem takes `p hp hs (p ∉ exceptions) t ht` in that order. |
| Holdouts | An array of `program`, `module`, and `theorem` entries. A nonhalting entry proves `Nonhalting p (initial [true])`. A halting entry also supplies `time` and proves `HaltsAt p (initial [true]) time`. A witness that appears in the exceptions already covers that entry. |
| Witness | A `program` and its first halting `time`. Supply `module` and `theorem` to reuse a halting proof, or omit both to generate a checkpoint proof by replay. |

The witness time must meet or exceed the census bound and every halting
holdout time. With `--build`, Lean checks exception coverage and the statement
`CyclicTag.FixedFound.SizeN.exact_value : CyclicTag.ExactFixedValue N T`.
The audit rejects `sorry` and axioms outside the project's allowlist.
Omit `--build` to generate only the source under `lean/CyclicTag/FixedFound/SizeN/`.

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
| [`research/`](research/README.md) | Exact fixed-input size-10 proof, census and bounded replay |
| [`tools/`](tools/README.md) | Shared reproduction command and model-specific proof tools |
| [`tests/`](tests/README.md) | Computational regression suite |
| [`manuscript/`](manuscript/main.tex) | Draft paper and references |
| [`zfc/`](zfc/README.md) | Conditional compilation argument and its verification limits |
| [Finder guide](docs/FINDER.md) | Check a machine against earlier proofs, resume a census and build its Lean theorem |
| [`discovery/`](discovery) | Cyclic-tag discovery and verification scripts |

## Limitations and publication status

- Variable-input size 11 is exact. Fixed-input size 11 has a verified lower bound.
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
