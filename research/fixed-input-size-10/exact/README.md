# Exact fixed-input size ten

Starting from the queue `1`, the maximum first halting time at fixed size ten is **1,626,862**. The program `1001_1_00` attains it. The exact Lean theorem is `CyclicTag.Results.fixed_10 : ExactFixedValue 10 1626862` in [FixedTen.lean](../../../lean/CyclicTag/FixedTen.lean).

The earlier partial census covered 19,674 descriptions. The five certificates here prove nonhalting for all nine exceptions. This gives 14,368 halters and 5,315 nonhalters among 19,683 descriptions. The counts come from the computational census. The value and the individual nonhalting statements have Lean proofs. The same witness gives the lower bound 1,626,862 for variable-input size eleven.

## Why a protected factor proves nonhalting

A pass reads exactly the bits in the queue at the start of the pass. A factor is a contiguous word in that queue, together with the rule phase that will read its first bit. Its output is contiguous in the next queue because the machine appends productions in order.

Each certificate row specifies a nonempty factor. For each of the three possible phases at the start of its output, the row supplies a successor row and an offset. The checker recomputes the output and checks that the successor word occurs there with the specified phase. A finite replay shows that the actual start reaches one of the rows. Induction now gives a nonempty queue after every pass. An empty queue is absorbing, so the machine cannot halt between passes either. The Lean development reuses the repository's [protected-factor theorem](../../../lean/CyclicTag/PassFactors.lean).

## What changed in discovery

Requiring every sampled 40-bit word to produce another sampled word in one pass can discard useful factors. The search lets the complete output run for up to nine passes before it must contain a surviving sampled factor. At each intervening pass it considers every possible output phase. It then inserts the intermediate words as explicit rows. The resulting certificates require only ordinary one-pass checks.

The six previously distinguished trajectories use five rule lists up to rotation. In particular, `1011_0_10` and `10_1011_0` use the same closure table but enter it independently. The checker replays each of the nine original descriptions from phase zero.

| Rule order used for the table | Certified starts | Factor rows |
|---|---|---:|
| `01011_0_1` | `01011_0_1`, `1_01011_0` | 17,098 |
| `01_0_1101` | `01_0_1101`, `1101_01_0` | 7,935 |
| `1011_00_1` | `1011_00_1`, `1_1011_00` | 8,884 |
| `10_1011_0` | `10_1011_0`, `1011_0_10` | 8,557 |
| `11010_1_0` | `11010_1_0` | 14,288 |

## Build the generated Lean proof directly

The [expanded source archive](lean-source.tar.gz) contains the numerical theorem, all 1,071 local modules it imports or defines, and a typed axiom audit. It is self-contained with the pinned Lean 4.35.0 toolchain. From the repository root, run the following commands.

```sh
mkdir -p runs/fixed-ten-source
tar -xzf research/fixed-input-size-10/exact/lean-source.tar.gz -C runs/fixed-ten-source
cd runs/fixed-ten-source/cyclic-tag-fixed-10-lean
sha256sum --check --quiet SHA256SUMS
python3 verify.py --jobs 4
```

The [source build log](lean-verification.log) records the archive hash, module checks, and the final audit.

## Reproduce the checks

Run these commands from the repository root. The first command uses Python's standard library. It rechecks the earlier census, runs a literal string checker over all 56,762 new factor rows, and compares the nine covered starts with the earlier exception list.

```sh
python3 research/fixed-input-size-10/exact/verify.py
python3 tools/reproduce.py census --size 10 --build
```

The second command uses the pinned Lean 4.35.0 toolchain. It verifies the earlier source archive hashes, extracts those sources under `lean/CyclicTag/FixedCensus`, generates the new sources under `lean/CyclicTag/Frontier`, and builds `CyclicTag.FixedTen`. The default is four simultaneous modules. To set a different limit, run `python3 research/fixed-input-size-10/exact/build.py --build --jobs 8`. The typed audit at the end checks the exact proposition and prints its axiom dependencies. The build reuses completed Lake modules on a retry.

To rediscover the certificates from scratch, run the following command. The output directory is separate from the shipped certificates so the two can be compared.

```sh
python3 research/fixed-input-size-10/exact/discover.py --output runs/rediscovered-fixed-ten
diff -qr research/fixed-input-size-10/exact/certificates runs/rediscovered-fixed-ten
```

The [build receipt](receipt.json) identifies the base revision, toolchain, certificate hashes, and exact theorem checked.
