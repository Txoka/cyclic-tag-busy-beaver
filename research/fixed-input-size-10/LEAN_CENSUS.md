# Lean coverage certificate for the fixed-input size-10 census

This page records the earlier partial result. The [exact size-ten proof](exact/README.md) resolves all nine exceptions.

This is a **partial census theorem**, not an exact fixed-input Busy Beaver
value at size 10. The initial data word is `1`. Generated source includes proof-carrying records for all 19,674 archived
classifications. The aggregate target explicitly excludes the nine open
programs (six distinct remaining trajectories).

**Kernel verification complete for the partial census.** Lean 4.35.0
checked all 19,674 individual proofs (14,368 halters and 5,306
nonhalters), all 81 coverage shards, and both aggregate theorems below.
The [verification receipt](LEAN_RECEIPT.json) records the source archive
hashes and the axiom audit: only `propext` and `Quot.sound`. The local
verification reused the previously kernel-checked champion through a
separate Lean proof of the identical first-halt statement; the published
source bundle can rebuild that witness from its checkpoint data. The nine
exceptions are unchanged.

The theorem entry points are:

- `CyclicTag.FixedCensus.Aggregate.classified_except`: every fixed-size-10
  program outside the nine listed exceptions is either nonhalting or
  halts first at a time at most 1,626,862.
- `CyclicTag.FixedCensus.Aggregate.bounded_except`: any first halt time
  outside those exceptions is at most 1,626,862.
- The generator's manifest maps every certified rule string to its
  individual `HaltsAt` or `Nonhalting` theorem. The known champion
  `1001_1_00` still gives a lower bound, not an upper bound on the nine
  open programs.

## Verify the archived Lean sources

From a fresh checkout with the pinned Lean toolchain installed:

```sh
cd lean
for archive in ../research/fixed-input-size-10/lean-source/*.tar.gz; do
  tar -xzf "$archive"
done
lake build CyclicTag.FixedCensus.Aggregate.Census
```

The three archives are source, not trusted .olean binaries. Lean validates
the supplied certificates. Allow substantial build time for the full proof;
the long-halting witness and substantial invariant checks are split into
independent modules. For an individual coverage shard, replace the final
target with `CyclicTag.FixedCensus.Aggregate.Block000` through `Block080`.
The build requires no external Lean libraries. Rerunning the same build
resumes from existing successful modules. From the repository root,
`python3 finder/fixed_lean_receipt.py` counts artifact files for a **fresh**
verification workspace; it is a progress report, not a proof validator.

Alternatively regenerate the same modules (including the manifest):

```sh
python3 -m finder.prove --mode fixed --size 10 --census research/fixed-input-size-10 --build
```

Omit `--build` for generation only, or pass `--block 0 --build` for
a single verified shard. The command dispatches fixed-input size 10 to
both exporters and reports the partial scope. A matching variable-input
finder database uses `--mode variable --size N --db FILE --build`;
the older shipped exact proofs use `--mode fixed --size N --build`
for sizes 1–9. Unsupported mode/size/input combinations fail clearly.

## Why it covers the stated domain

Lean itself enumerates the trit codes from fixed-size descriptions. In
each shard it decodes every code, verifies that its nonempty proof record
names exactly that program, and checks its status against its theorem.
A missing record is accepted only for a program in the explicit exception
list. The exception list is checked for duplicates and genuine size-10
programs. A proof connects the 81 suffix shards to any nonempty program of
fixed size 10. All case classifications use the original cyclic-tag step
semantics. No bounded-survival result is interpreted as nonhalting.

Use the original numerical results table for the exact smaller-size
theorems. Neither the extracted artifact nor the partial census extends
those exact values to fixed-input size 10.
