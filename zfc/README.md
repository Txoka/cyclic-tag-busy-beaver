# ZFC compilation bound: proof status

This directory preserves the conditional mathematical construction and finite
checks. It is not an end-to-end Lean proof of ZFC independence. The source
K215 proof and Cook compiler correctness are external dependencies.

Run `python3 zfc/verify_reduction.py` from the repository root.

For cyclic tags, remove the six CA-only dummy symbols: q=2304, S=15701,
initial tag word length 8. One-hot cyclic encoding gives

    |W| = 8q = 18432
    rules = 4q = 9216
    production bits = q*S = 36175104
    total = q*(8+4+S) = 36202752.

The generic quotient theorem, concrete quotient homomorphism, initial-image
identity, one-hot size formulas, and exact size of the explicitly defined
compiled CT machine are Lean checked. The remaining
compiler proof must account for short tag queues explicitly: a general
delete-d tag system halts below length d, whereas the cyclic model halts
only on the empty queue. The source simulation's canonical configurations
and terminal draining argument are therefore essential. A generic one-hot
encoding alone does not establish the required halting equivalence.

The `optimized_derivation.md` file is retained as provenance for the related
Rule 110 bound. Its source-machine and Cook-compiler dependencies have not
been replaced by end-to-end formal theorems in this repository.
