Title: Lean certificates for cyclic-tag upper bounds at sizes 8 and 9

I have prepared a Lean artifact for review that proves the matching upper
bounds BBCT(8) ≤ 28 and BBCT(9) ≤ 717, using initial word 1, initial phase zero,
empty-queue halting, and size equal to the number of productions plus their
combined bit length. Together with the published champions, these give equality.

The champions and lower bounds are already on the Cyclic Tag wiki page and
in AzertyWasTaken's repository. I am not claiming to have discovered them or
the size convention. I would also appreciate pointers to any earlier proofs
of these upper bounds.

The checker uses finite cycles and DFA invariants. Lean proves the checker
sound and the enumeration exhaustive, then checks the generated certificates
by kernel reduction. The artifact also contains explicit nontermination
theorems for the repository's one size-eight and seventeen size-nine holdouts.
Python discovers and compiles certificates but is outside the trusted proof
boundary. No `sorry`, custom axiom, or `native_decide` is used.

The same artifact proves the variable-input values through total size ten:
0, 1, 2, 4, 6, 9, 12, 16, 36, 717. This convention includes the initial word
in the size and should not be mixed with the fixed-input table.

The attached review package includes Lean 4.35.0 sources, certificates,
rebuild instructions, the axiom audit, a manuscript, and prior-work notes.
I would welcome independent rebuilding and a review of the semantics and
holdout mappings before making a priority or record claim.

AI assistance was used for software, proof development, research, and drafting.
Code is MIT licensed; the paper and original data are CC BY 4.0.

Asier Cabello
